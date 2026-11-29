function varargout = ac_update_manager(action,varargin)
%AC_UPDATE_MANAGER Low-frequency, nonblocking Acycle update checks.

if nargin < 1 || ~(ischar(action) || (isstring(action) && isscalar(action)))
    error('Acycle:Update:InvalidAction','An update action is required.');
end

action = lower(strtrim(char(action)));
switch action
    case {'auto','manual'}
        figureHandle = varargin{1};
        if numel(varargin) >= 2
            options = varargin{2};
        else
            options = struct();
        end
        started = ac_start_check(action,figureHandle,options);
        if nargout > 0
            varargout{1} = started;
        end
    case 'refresh'
        figureHandle = varargin{1};
        if numel(varargin) >= 2
            options = varargin{2};
        else
            options = struct();
        end
        config = ac_update_config(options);
        ac_apply_cached_update(figureHandle,config.LocalVersion, ...
            ac_load_state(config.StatePath));
    case 'cancel'
        ac_cancel_check(varargin{1});
    case 'compare'
        varargout{1} = ac_compare_versions(varargin{1},varargin{2});
    case 'evaluate'
        varargout{1} = ac_evaluate_manifest(varargin{1},varargin{2});
    case 'isdue'
        varargout{1} = ac_check_is_due(varargin{1},varargin{2});
    case 'loadstate'
        varargout{1} = ac_load_state(varargin{1});
    case 'statepath'
        varargout{1} = ac_default_state_path();
    otherwise
        error('Acycle:Update:UnknownAction','Unknown update action: %s',action);
end
end


function ac_cancel_check(figureHandle)
try
    if ~isscalar(figureHandle) || ...
            ~isappdata(figureHandle,'AcycleUpdateTask')
        return
    end
    task = getappdata(figureHandle,'AcycleUpdateTask');
    if isstruct(task) && isscalar(task)
        % Cancel the continuation first so a late network result cannot
        % touch a figure that is already being destroyed.
        names = {'Continuation','Future'};
        for index = 1:numel(names)
            if isfield(task,names{index})
                try
                    cancel(task.(names{index}));
                catch
                end
            end
        end
    end
catch
end
ac_clear_active_check(figureHandle);
end


function started = ac_start_check(mode,figureHandle,options)
started = false;
try
    if ~isscalar(figureHandle) || ~isgraphics(figureHandle,'figure')
        return
    end

    config = ac_update_config(options);
    state = ac_load_state(config.StatePath);
    ac_apply_cached_update(figureHandle,config.LocalVersion,state);

    if strcmp(mode,'auto') && ...
            ~ac_check_is_due(state.nextCheckDatenum,config.NowDatenum)
        return
    end

    if ac_check_is_active(figureHandle)
        if strcmp(mode,'manual')
            setappdata(figureHandle,'AcycleUpdateMode','manual');
        end
        return
    end

    [available,pool] = ac_background_pool_available(strcmp(mode,'auto'));
    if ~available
        if strcmp(mode,'manual') && config.ShowDialogs
            ac_show_manual_unavailable();
        end
        return
    end

    % Save a seven-day retry before dispatch. An offline machine or an app
    % closed during the request must not try again on every launch.
    state.lastAttemptDatenum = config.NowDatenum;
    state.nextCheckDatenum = config.NowDatenum + config.FailureIntervalDays;
    saved = ac_save_state(config.StatePath,state);
    if strcmp(mode,'auto') && ~saved
        return
    end

    setappdata(figureHandle,'AcycleUpdateInProgress',true);
    setappdata(figureHandle,'AcycleUpdateMode',mode);
    future = parfeval(pool,@ac_fetch_manifest,1,config.ManifestURL, ...
        config.LocalVersion,config.TimeoutSeconds);
    continuation = afterEach(future,@(result) ...
        ac_complete_check(figureHandle,config,result),0);
    setappdata(figureHandle,'AcycleUpdateTask', ...
        struct('Future',future,'Continuation',continuation));
    started = true;
catch
    ac_clear_active_check(figureHandle);
end
end


function config = ac_update_config(options)
if nargin < 1 || ~isstruct(options)
    options = struct();
end
currentDatenum = now; %#ok<TNOW1>
config = struct( ...
    'ManifestURL','https://acycle.org/updates/stable.json', ...
    'StatePath',ac_default_state_path(), ...
    'LocalVersion',ac_local_version(), ...
    'NowDatenum',currentDatenum, ...
    'SuccessIntervalDays',30, ...
    'FailureIntervalDays',7, ...
    'TimeoutSeconds',5, ...
    'ShowDialogs',true);

names = fieldnames(config);
for index = 1:numel(names)
    if isfield(options,names{index})
        config.(names{index}) = options.(names{index});
    end
end
config.ManifestURL = ac_scalar_text(config.ManifestURL);
config.StatePath = ac_scalar_text(config.StatePath);
config.LocalVersion = ac_scalar_text(config.LocalVersion);
config.NowDatenum = ac_finite_scalar(config.NowDatenum,currentDatenum);
config.SuccessIntervalDays = ac_nonnegative_scalar( ...
    config.SuccessIntervalDays,30);
config.FailureIntervalDays = ac_nonnegative_scalar( ...
    config.FailureIntervalDays,7);
config.TimeoutSeconds = max(1,min(10, ...
    ac_nonnegative_scalar(config.TimeoutSeconds,5)));
config.ShowDialogs = isscalar(config.ShowDialogs) && logical(config.ShowDialogs);
end


function value = ac_finite_scalar(candidate,defaultValue)
if isnumeric(candidate) && isscalar(candidate) && isreal(candidate) && ...
        isfinite(candidate)
    value = double(candidate);
else
    value = defaultValue;
end
end


function value = ac_nonnegative_scalar(candidate,defaultValue)
value = ac_finite_scalar(candidate,defaultValue);
if value < 0
    value = defaultValue;
end
end


function [available,pool] = ac_background_pool_available(skipWhenBusy)
available = false;
pool = [];
try
    if exist('backgroundPool','builtin') ~= 5 || ...
            exist('parfeval','file') ~= 2
        return
    end
    pool = backgroundPool;
    if skipWhenBusy && pool.Busy
        pool = [];
        return
    end
    available = true;
catch
    pool = [];
end
end


function result = ac_fetch_manifest(manifestURL,localVersion,timeoutSeconds)
result = ac_empty_result('error');
try
    requestOptions = weboptions('Timeout',timeoutSeconds,'ContentType','text');
    manifestText = webread(manifestURL,requestOptions);
    result = ac_evaluate_manifest(manifestText,localVersion);
catch errorInfo
    result.errorIdentifier = errorInfo.identifier;
end
end


function result = ac_evaluate_manifest(manifestInput,localVersion)
result = ac_empty_result('invalid_manifest');
try
    if isstruct(manifestInput) && isscalar(manifestInput)
        manifest = manifestInput;
    else
        manifestText = ac_scalar_text(manifestInput);
        if isempty(manifestText) || numel(manifestText) > 65536
            return
        end
        manifest = jsondecode(manifestText);
    end
    if ~isstruct(manifest) || ~isscalar(manifest) || ...
            ~all(isfield(manifest,{'schema_version','latest_version'})) || ...
            ~isnumeric(manifest.schema_version) || ...
            ~isscalar(manifest.schema_version) || manifest.schema_version ~= 1
        return
    end

    latestVersion = ac_scalar_text(manifest.latest_version);
    if numel(latestVersion) > 64 || ...
            any(latestVersion(1) == ['v','V']) || ...
            ~ac_version_is_valid(latestVersion)
        return
    end
    if ac_compare_versions(latestVersion,localVersion) > 0
        result.status = 'update_available';
    else
        result.status = 'up_to_date';
    end
    result.latestVersion = latestVersion;
catch errorInfo
    result.errorIdentifier = errorInfo.identifier;
end
end


function result = ac_empty_result(status)
result = struct('status',status,'latestVersion','','errorIdentifier','');
end


function ac_complete_check(figureHandle,config,result)
try
    if ~isscalar(figureHandle) || ~isgraphics(figureHandle,'figure')
        return
    end
    mode = 'auto';
    if isappdata(figureHandle,'AcycleUpdateMode')
        mode = ac_scalar_text(getappdata(figureHandle,'AcycleUpdateMode'));
    end
    ac_clear_active_check(figureHandle);

    if isstruct(result) && isfield(result,'status') && ...
            any(strcmp(result.status,{'update_available','up_to_date'}))
        state = ac_load_state(config.StatePath);
        state.lastSuccessDatenum = config.NowDatenum;
        state.nextCheckDatenum = ...
            config.NowDatenum + config.SuccessIntervalDays;
        state.latestVersion = result.latestVersion;
        ac_save_state(config.StatePath,state);
        ac_apply_update_ui(figureHandle,config.LocalVersion, ...
            result.latestVersion);
    end

    if strcmp(mode,'manual') && config.ShowDialogs
        ac_show_manual_result(result,config.LocalVersion);
    end
catch
    ac_clear_active_check(figureHandle);
end
end


function tf = ac_check_is_active(figureHandle)
tf = false;
try
    tf = isappdata(figureHandle,'AcycleUpdateInProgress') && ...
        getappdata(figureHandle,'AcycleUpdateInProgress');
catch
end
end


function ac_clear_active_check(figureHandle)
try
    if ~isscalar(figureHandle) || ~isgraphics(figureHandle,'figure')
        return
    end
    keys = {'AcycleUpdateInProgress','AcycleUpdateMode','AcycleUpdateTask'};
    for index = 1:numel(keys)
        if isappdata(figureHandle,keys{index})
            rmappdata(figureHandle,keys{index});
        end
    end
catch
end
end


function ac_apply_cached_update(figureHandle,localVersion,state)
latestVersion = '';
if isstruct(state) && isfield(state,'latestVersion')
    latestVersion = ac_scalar_text(state.latestVersion);
end
ac_apply_update_ui(figureHandle,localVersion,latestVersion);
end


function ac_apply_update_ui(figureHandle,localVersion,latestVersion)
try
    if ~isscalar(figureHandle) || ~isgraphics(figureHandle,'figure') || ...
            ~ac_version_is_valid(localVersion)
        return
    end
    titleText = ['Acycle v',localVersion];
    if ac_version_is_valid(latestVersion) && ...
            ac_compare_versions(latestVersion,localVersion) > 0
        titleText = sprintf('%s (Update v%s available)', ...
            titleText,latestVersion);
    end
    set(figureHandle,'Name',titleText);
catch
end
end


function ac_show_manual_result(result,localVersion)
try
    if isstruct(result) && isfield(result,'status') && ...
            strcmp(result.status,'update_available')
        message = sprintf(['Your version is Acycle v%s.\n\n', ...
            'Acycle v%s is available.'],localVersion,result.latestVersion);
        choice = questdlg(message,'Acycle: Update Available', ...
            'Download','Later','Download');
        if strcmp(choice,'Download')
            ac_open_download_page();
        end
    elseif isstruct(result) && isfield(result,'status') && ...
            strcmp(result.status,'up_to_date')
        msgbox(sprintf('Acycle v%s is up to date.',localVersion), ...
            'Acycle: Find Updates','help');
    else
        ac_show_manual_unavailable();
    end
catch
end
end


function ac_show_manual_unavailable()
try
    choice = questdlg( ...
        ['Acycle could not check for updates. The application can ', ...
         'continue to be used offline.'], ...
        'Acycle: Find Updates','Open Downloads','Close','Close');
    if strcmp(choice,'Open Downloads')
        ac_open_download_page();
    end
catch
end
end


function ac_open_download_page()
try
    web('https://acycle.org/downloads/','-browser');
catch
end
end


function tf = ac_check_is_due(nextCheckDatenum,nowDatenum)
tf = true;
if isnumeric(nextCheckDatenum) && isscalar(nextCheckDatenum) && ...
        isreal(nextCheckDatenum) && isfinite(nextCheckDatenum) && ...
        isnumeric(nowDatenum) && isscalar(nowDatenum) && ...
        isreal(nowDatenum) && isfinite(nowDatenum)
    tf = nowDatenum >= nextCheckDatenum;
end
end


function state = ac_load_state(statePath)
state = ac_default_state();
try
    statePath = ac_scalar_text(statePath);
    if isempty(statePath) || exist(statePath,'file') ~= 2
        return
    end
    loaded = load(statePath,'state');
    if ~isfield(loaded,'state') || ~isstruct(loaded.state) || ...
            ~isscalar(loaded.state) || ~isfield(loaded.state,'schemaVersion') || ...
            loaded.state.schemaVersion ~= 1
        return
    end
    candidate = loaded.state;
    numericNames = {'lastAttemptDatenum','lastSuccessDatenum', ...
        'nextCheckDatenum'};
    for index = 1:numel(numericNames)
        name = numericNames{index};
        if isfield(candidate,name) && isnumeric(candidate.(name)) && ...
                isscalar(candidate.(name)) && isreal(candidate.(name)) && ...
                (isfinite(candidate.(name)) || isnan(candidate.(name)))
            state.(name) = double(candidate.(name));
        end
    end
    if isfield(candidate,'latestVersion')
        versionText = ac_scalar_text(candidate.latestVersion);
        if isempty(versionText) || ac_version_is_valid(versionText)
            state.latestVersion = versionText;
        end
    end
catch
    state = ac_default_state();
end
end


function state = ac_default_state()
state = struct( ...
    'schemaVersion',1, ...
    'lastAttemptDatenum',NaN, ...
    'lastSuccessDatenum',NaN, ...
    'nextCheckDatenum',0, ...
    'latestVersion','');
end


function saved = ac_save_state(statePath,state)
saved = false;
temporaryPath = '';
try
    statePath = ac_scalar_text(statePath);
    stateDirectory = fileparts(statePath);
    if isempty(stateDirectory)
        return
    end
    if exist(stateDirectory,'dir') ~= 7
        [created,~] = mkdir(stateDirectory);
        if ~created
            return
        end
    end
    temporaryPath = [tempname(stateDirectory),'.mat'];
    cleanup = onCleanup(@()ac_delete_quietly(temporaryPath));
    save(temporaryPath,'state','-mat');
    [saved,~] = movefile(temporaryPath,statePath,'f');
    if saved
        clear cleanup
    end
catch
    ac_delete_quietly(temporaryPath);
end
end


function ac_delete_quietly(path)
try
    if ~isempty(path) && exist(path,'file') == 2
        delete(path);
    end
catch
end
end


function statePath = ac_default_state_path()
try
    settingsDirectory = fileparts(ac_user_settings('path'));
catch
    settingsDirectory = fullfile(prefdir,'Acycle');
end
statePath = fullfile(settingsDirectory,'update_state.mat');
end


function versionText = ac_local_version()
versionText = '';
try
    sourceDirectory = fileparts(mfilename('fullpath'));
    versionPath = fullfile(sourceDirectory,'..','bin','ac_version.txt');
    if exist(versionPath,'file') ~= 2
        versionPath = which('ac_version.txt');
    end
    if ~isempty(versionPath) && exist(versionPath,'file') == 2
        candidate = strtrim(fileread(versionPath));
        if ac_version_is_valid(candidate)
            versionText = candidate;
        end
    end
catch
end
end


function comparison = ac_compare_versions(firstVersion,secondVersion)
first = ac_parse_version(firstVersion);
second = ac_parse_version(secondVersion);
if ~first.valid || ~second.valid
    error('Acycle:Update:InvalidVersion','Invalid Acycle version string.');
end

count = max(numel(first.core),numel(second.core));
firstCore = [first.core,zeros(1,count-numel(first.core))];
secondCore = [second.core,zeros(1,count-numel(second.core))];
different = find(firstCore ~= secondCore,1);
if ~isempty(different)
    comparison = sign(firstCore(different)-secondCore(different));
elseif isempty(first.prerelease) && isempty(second.prerelease)
    comparison = 0;
elseif isempty(first.prerelease)
    comparison = 1;
elseif isempty(second.prerelease)
    comparison = -1;
else
    comparison = ac_compare_prerelease(first.prerelease,second.prerelease);
end
end


function comparison = ac_compare_prerelease(first,second)
firstParts = strsplit(first,'.');
secondParts = strsplit(second,'.');
sharedCount = min(numel(firstParts),numel(secondParts));
for index = 1:sharedCount
    firstPart = firstParts{index};
    secondPart = secondParts{index};
    firstNumeric = ~isempty(regexp(firstPart,'^[0-9]+$','once'));
    secondNumeric = ~isempty(regexp(secondPart,'^[0-9]+$','once'));
    if firstNumeric && secondNumeric
        comparison = ac_compare_numeric_text(firstPart,secondPart);
    elseif firstNumeric
        comparison = -1;
    elseif secondNumeric
        comparison = 1;
    else
        comparison = ac_compare_text(firstPart,secondPart);
    end
    if comparison ~= 0
        return
    end
end
comparison = sign(numel(firstParts)-numel(secondParts));
end


function comparison = ac_compare_numeric_text(first,second)
first = regexprep(first,'^0+(?=\d)','');
second = regexprep(second,'^0+(?=\d)','');
if numel(first) ~= numel(second)
    comparison = sign(numel(first)-numel(second));
else
    comparison = ac_compare_text(first,second);
end
end


function comparison = ac_compare_text(first,second)
sharedCount = min(numel(first),numel(second));
for index = 1:sharedCount
    if first(index) ~= second(index)
        comparison = sign(double(first(index))-double(second(index)));
        return
    end
end
comparison = sign(numel(first)-numel(second));
end


function parsed = ac_parse_version(versionText)
parsed = struct('valid',false,'core',[],'prerelease','');
versionText = ac_scalar_text(versionText);
if isempty(versionText) || numel(versionText) > 64
    return
end
if any(versionText(1) == ['v','V'])
    versionText = versionText(2:end);
end

buildPosition = strfind(versionText,'+');
if numel(buildPosition) > 1
    return
elseif ~isempty(buildPosition)
    buildText = versionText(buildPosition+1:end);
    versionText = versionText(1:buildPosition-1);
    if isempty(regexp(buildText, ...
            '^[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*$','once'))
        return
    end
end

prereleasePosition = strfind(versionText,'-');
if numel(prereleasePosition) > 1
    return
elseif ~isempty(prereleasePosition)
    parsed.prerelease = versionText(prereleasePosition+1:end);
    versionText = versionText(1:prereleasePosition-1);
    if isempty(regexp(parsed.prerelease, ...
            '^[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*$','once'))
        return
    end
end

coreParts = strsplit(versionText,'.');
core = zeros(1,numel(coreParts));
for index = 1:numel(coreParts)
    if isempty(regexp(coreParts{index},'^[0-9]+$','once'))
        return
    end
    value = str2double(coreParts{index});
    if ~isfinite(value) || value < 0 || value > flintmax
        return
    end
    core(index) = value;
end
parsed.core = core;
parsed.valid = ~isempty(core);
end


function tf = ac_version_is_valid(versionText)
tf = ac_parse_version(versionText).valid;
end


function text = ac_scalar_text(value)
if isstring(value) && isscalar(value)
    text = char(value);
elseif ischar(value) && (isrow(value) || isempty(value))
    text = value;
else
    text = '';
end
text = strtrim(text);
end
