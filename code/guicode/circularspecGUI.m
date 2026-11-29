classdef circularspecGUI < matlab.apps.AppBase
    % App Designer style replacement for legacy GUIDE circularspecGUI.

    properties (Access = public)
        UIFigure matlab.ui.Figure

        LabelData matlab.ui.control.Label
        LabelDataName matlab.ui.control.Label

        PanelTest matlab.ui.container.Panel
        GroupLinLog matlab.ui.container.ButtonGroup
        RadioLinear matlab.ui.control.RadioButton
        RadioLog matlab.ui.control.RadioButton
        LabelMin matlab.ui.control.Label
        EditMin matlab.ui.control.EditField
        LabelMax matlab.ui.control.Label
        EditMax matlab.ui.control.EditField
        LabelSteps matlab.ui.control.Label
        EditSteps matlab.ui.control.EditField
        LabelInfo matlab.ui.control.Label

        PanelSliding matlab.ui.container.Panel
        LabelMonte matlab.ui.control.Label
        EditMonte matlab.ui.control.EditField

        GroupDistance matlab.ui.container.ButtonGroup
        RadioRandom matlab.ui.control.RadioButton
        RadioFixed matlab.ui.control.RadioButton

        GroupNoise matlab.ui.container.ButtonGroup
        RadioWhite matlab.ui.control.RadioButton
        RadioRed matlab.ui.control.RadioButton

        CheckSave matlab.ui.control.CheckBox
        CheckFlipX matlab.ui.control.CheckBox
        ButtonOK matlab.ui.control.Button
    end

    properties (Access = private)
        Context struct = struct()
        MonZoom double = 1
        sortdata
        val1 double = 1

        dat
        unit = ''
        unit_type double = 0
        slash_v
        acfigmain
        data_name = ''
        path_temp = ''
        listbox_acmain
        edit_acfigmain_dir
        filename = ''

        lang_choice double = 0
        lang_id = {}
        lang_var = {}

        dt double = 0
        fh double = 0
        sedmin double = 0
        sedmax double = 0
        numsed double = 100
        linLog double = 2 % 1=log 2=linear

        UIColorBg double = [0.94 0.94 0.94]
        UIColorBlue double = [0.08 0.12 0.92]
        UIFontSize double = 11.5
    end

    methods (Access = private)
        function screenSize = getScreenSizePixels(app)
            oldUnits = get(groot,'Units');
            set(groot,'Units','pixels');
            screenSize = get(groot,'ScreenSize');
            monitors = get(groot,'MonitorPositions');
            set(groot,'Units',oldUnits);
            if ~isempty(app.UIFigure) && isgraphics(app.UIFigure) && ~isempty(monitors)
                pos = app.UIFigure.Position;
                overlap = min(monitors(:,1:2)+monitors(:,3:4), pos(1:2)+pos(3:4)) ...
                    - max(monitors(:,1:2), pos(1:2));
                [area, idx] = max(prod(max(overlap,0),2));
                if area > 0
                    screenSize = monitors(idx,:);
                end
            end
        end

        function pos = normalizedToPixelPosition(app, normPos)
            screen = app.getScreenSizePixels();
            zoom = app.MonZoom;
            if isnumeric(zoom)
                if isscalar(zoom)
                    normPos = normPos * zoom;
                elseif numel(zoom) >= 4
                    normPos = normPos .* zoom(1:4);
                end
            end
            margin = 32; % Leave room for the OS window title and screen edges.
            room = max(1, screen(3:4)-2*margin);
            sz = min(max([960 420], normPos(3:4).*screen(3:4)), room);
            origin = screen(1:2)+margin;
            xy = min(max(screen(1:2)+normPos(1:2).*screen(3:4), origin), origin+room-sz);
            pos = round([xy sz]);
        end

        function openResultFigure(app, name, slot)
            screen = app.getScreenSizePixels();
            room = max(1, screen(3:4)-64);
            sz = min([820 640], room);
            offset = [0 0];
            if slot ~= 0 % White noise shows both Monte Carlo and chi-square results.
                gap = 16;
                if room(1) >= 2*600+gap
                    sz(1) = min(sz(1), floor((room(1)-gap)/2));
                    offset = slot * [(sz(1)+gap)/2 0];
                else
                    % On a narrow screen, keep both title bars accessible.
                    stagger = min(40, floor(min(room)/4));
                    sz = min(sz, room-stagger);
                    offset = slot * [stagger -stagger]/2;
                end
            end
            xy = screen(1:2)+(screen(3:4)-sz)/2+offset;
            figure('Name',name, 'NumberTitle','off', 'Color','white', ...
                'WindowStyle','normal', 'Units','pixels', 'Position',round([xy sz]));
        end

        function txt = getLang(app, key, fallback)
            txt = fallback;
            if isempty(app.lang_id) || isempty(app.lang_var)
                return
            end
            [~, idx] = ismember(key, app.lang_id);
            if idx > 0 && idx <= numel(app.lang_var)
                txt = app.lang_var{idx};
            end
        end

        function applyLayout(app)
            % Scroll instead of collapsing rows if the window is made very small.
            w = max(760, app.UIFigure.Position(3));
            h = max(320, app.UIFigure.Position(4));
            titleHeight = 24; % Reserve the title/border of each titled container.
            app.LabelData.Position = round([0.05*w h-38 0.10*w 24]);
            app.LabelDataName.Position = round([0.15*w h-38 0.80*w 24]);

            app.PanelTest.Position = round([0.05*w 156 0.90*w h-214]);
            testWidth = app.PanelTest.Position(3);
            testHeight = app.PanelTest.Position(4)-titleHeight;
            infoY = max(6, round(0.24*testHeight)-14);
            settingsY = max(infoY+34, round(0.68*testHeight)-14);
            row = @(x, width) round([x*testWidth settingsY width*testWidth 28]);
            app.GroupLinLog.Position = round([0.02*testWidth infoY 0.14*testWidth settingsY-infoY+28]);
            app.RadioLinear.Position = [6 settingsY-infoY app.GroupLinLog.Position(3)-12 28];
            app.RadioLog.Position = [6 0 app.GroupLinLog.Position(3)-12 28];
            app.LabelMin.Position = row(0.18, 0.14);
            app.EditMin.Position = row(0.32, 0.09);
            app.LabelMax.Position = row(0.43, 0.14);
            app.EditMax.Position = row(0.57, 0.10);
            app.LabelSteps.Position = row(0.70, 0.15);
            app.EditSteps.Position = row(0.86, 0.10);
            app.LabelInfo.Position = round([0.18*testWidth infoY 0.78*testWidth 28]);

            app.PanelSliding.Position = round([0.05*w 20 0.60*w 124]);
            optionsWidth = app.PanelSliding.Position(3);
            app.LabelMonte.Position = round([0.025*optionsWidth 26 0.21*optionsWidth 28]);
            app.EditMonte.Position = round([0.235*optionsWidth 26 0.145*optionsWidth 28]);
            app.GroupDistance.Position = round([0.405*optionsWidth 8 0.28*optionsWidth 82]);
            app.GroupNoise.Position = round([0.70*optionsWidth 8 0.28*optionsWidth 82]);
            radioWidth = app.GroupDistance.Position(3)-16;
            % Match the two rows without letting the noise buttons reach its title.
            app.RadioRandom.Position = [8 33 radioWidth 22];
            app.RadioFixed.Position = [8 7 radioWidth 22];
            app.RadioWhite.Position = [8 33 radioWidth 22];
            app.RadioRed.Position = [8 7 radioWidth 22];

            app.CheckSave.Position = round([0.67*w 79 0.15*w 26]);
            app.CheckFlipX.Position = round([0.67*w 44 0.15*w 26]);
            app.ButtonOK.Position = round([0.83*w 55 0.12*w 40]);
        end

        function createComponents(app)
            app.UIFigure = uifigure('Name','Acycle: Circular spectral analysis', ...
                'Color',app.UIColorBg, ...
                'Resize','on', ...
                'Scrollable','on', ...
                'Position', app.normalizedToPixelPosition([0.2,0.3,0.45,0.28]));
            app.UIFigure.AutoResizeChildren = 'off';
            app.UIFigure.SizeChangedFcn = @(~,~)app.applyLayout();

            app.LabelData = uilabel(app.UIFigure,'Text','Data:', ...
                'FontSize',app.UIFontSize+1,'FontWeight','bold','BackgroundColor',app.UIColorBg);
            app.LabelDataName = uilabel(app.UIFigure,'Text','', ...
                'FontSize',app.UIFontSize+1,'BackgroundColor',app.UIColorBg);

            app.PanelTest = uipanel(app.UIFigure,'Title','Test period', ...
                'FontSize',app.UIFontSize+1,'FontWeight','bold','BackgroundColor',app.UIColorBg, ...
                'AutoResizeChildren','off');

            app.GroupLinLog = uibuttongroup(app.PanelTest,'Title','', ...
                'BorderType','none','BackgroundColor',app.UIColorBg,'AutoResizeChildren','off', ...
                'SelectionChangedFcn',@(~,~)app.onLinLogChanged());
            app.RadioLinear = uiradiobutton(app.GroupLinLog,'Text','Linear', ...
                'FontSize',app.UIFontSize+1,'Value',true);
            app.RadioLog = uiradiobutton(app.GroupLinLog,'Text','Log', ...
                'FontSize',app.UIFontSize+1,'Value',false);

            app.LabelMin = uilabel(app.PanelTest,'Text','Minimum', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',app.UIColorBg);
            app.EditMin = uieditfield(app.PanelTest,'text','HorizontalAlignment','center', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',[1 1 1], ...
                'ValueChangedFcn',@(~,~)app.onMinChanged());

            app.LabelMax = uilabel(app.PanelTest,'Text','maximum', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',app.UIColorBg);
            app.EditMax = uieditfield(app.PanelTest,'text','HorizontalAlignment','center', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',[1 1 1], ...
                'ValueChangedFcn',@(~,~)app.onMaxChanged());

            app.LabelSteps = uilabel(app.PanelTest,'Text','Number of steps', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',app.UIColorBg);
            app.EditSteps = uieditfield(app.PanelTest,'text','HorizontalAlignment','center', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',[1 1 1], ...
                'ValueChangedFcn',@(~,~)app.onStepsChanged());

            app.LabelInfo = uilabel(app.PanelTest,'Text','', ...
                'FontSize',app.UIFontSize+1,'FontAngle','italic','BackgroundColor',app.UIColorBg);

            app.PanelSliding = uipanel(app.UIFigure,'Title','Sliding Window', ...
                'FontSize',app.UIFontSize+1,'FontWeight','bold', ...
                'ForegroundColor',app.UIColorBlue,'BackgroundColor',app.UIColorBg, ...
                'AutoResizeChildren','off');

            app.LabelMonte = uilabel(app.PanelSliding,'Text','Monte Carlo #', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',app.UIColorBg);
            app.EditMonte = uieditfield(app.PanelSliding,'text','HorizontalAlignment','center', ...
                'FontSize',app.UIFontSize+1,'FontColor',app.UIColorBlue,'BackgroundColor',[1 1 1]);

            app.GroupDistance = uibuttongroup(app.PanelSliding,'Title','', ...
                'BorderType','none','BackgroundColor',app.UIColorBg,'AutoResizeChildren','off', ...
                'SelectionChangedFcn',@(~,~)app.onDistanceModelChanged());
            app.RadioRandom = uiradiobutton(app.GroupDistance,'Text','Random distance', ...
                'FontSize',app.UIFontSize+1,'Value',false);
            app.RadioFixed = uiradiobutton(app.GroupDistance,'Text','Fixed distance', ...
                'FontSize',app.UIFontSize+1,'Value',true);

            app.GroupNoise = uibuttongroup(app.PanelSliding,'Title','Noise Model', ...
                'FontSize',app.UIFontSize+1,'FontWeight','bold', ...
                'BackgroundColor',app.UIColorBg,'Visible','off','AutoResizeChildren','off');
            app.RadioWhite = uiradiobutton(app.GroupNoise,'Text','White', ...
                'FontSize',app.UIFontSize+1,'Value',true);
            app.RadioRed = uiradiobutton(app.GroupNoise,'Text','Red', ...
                'FontSize',app.UIFontSize+1,'Value',false);

            app.CheckSave = uicheckbox(app.UIFigure,'Text','Save data','Value',true, ...
                'FontSize',app.UIFontSize+1);
            app.CheckFlipX = uicheckbox(app.UIFigure,'Text','Flip X-axis','Value',true, ...
                'FontSize',app.UIFontSize+1);
            app.ButtonOK = uibutton(app.UIFigure,'push','Text','OK', ...
                'FontSize',app.UIFontSize+1,'FontWeight','bold', ...
                'BackgroundColor',[0.08 0.02 0.95],'FontColor',[1 1 1], ...
                'ButtonPushedFcn',@(~,~)app.onRun());

            app.applyLayout();
        end

        function initializeState(app)
            c = app.Context;
            if isfield(c,'MonZoom'), app.MonZoom = c.MonZoom; end
            if isfield(c,'sortdata'), app.sortdata = c.sortdata; end
            if isfield(c,'val1'), app.val1 = c.val1; end
            if isfield(c,'current_data'), app.dat = c.current_data; end
            if isfield(c,'unit'), app.unit = c.unit; end
            if isfield(c,'unit_type'), app.unit_type = c.unit_type; end
            if isfield(c,'slash_v'), app.slash_v = c.slash_v; end
            if isfield(c,'acfigmain'), app.acfigmain = c.acfigmain; end
            if isfield(c,'data_name'), app.data_name = c.data_name; end
            if isfield(c,'path_temp'), app.path_temp = c.path_temp; end
            if isfield(c,'listbox_acmain'), app.listbox_acmain = c.listbox_acmain; end
            if isfield(c,'edit_acfigmain_dir'), app.edit_acfigmain_dir = c.edit_acfigmain_dir; end
            if isfield(c,'lang_choice'), app.lang_choice = c.lang_choice; end
            if isfield(c,'lang_id'), app.lang_id = c.lang_id; end
            if isfield(c,'lang_var'), app.lang_var = c.lang_var; end

            [~, app.filename, ~] = fileparts(app.data_name);
            app.LabelDataName.Text = app.filename;

            if app.lang_choice > 0
                app.UIFigure.Name = app.getLang('c00','Acycle: Circular spectral analysis');
                app.LabelData.Text = [app.getLang('main02','Data'),':'];
                app.PanelTest.Title = app.getLang('c02','Test period');
                app.PanelSliding.Title = app.getLang('main07','Sliding Window');

                app.RadioLinear.Text = app.getLang('main03','Linear');
                app.RadioLog.Text = app.getLang('main04','Log');
                app.LabelMin.Text = app.getLang('main05','Minimum');
                app.LabelMax.Text = app.getLang('main06','maximum');
                app.LabelSteps.Text = app.getLang('c07','Number of steps');

                app.LabelMonte.Text = app.getLang('main08','Monte Carlo #');
                app.RadioRandom.Text = app.getLang('c13','Random distance');
                app.RadioFixed.Text = app.getLang('c14','Fixed distance');
                app.GroupNoise.Title = app.getLang('c15','Noise Model');
                app.RadioWhite.Text = app.getLang('c16','White');
                app.RadioRed.Text = app.getLang('c17','Red');
                app.CheckSave.Text = app.getLang('main01','Save data');
                app.CheckFlipX.Text = app.getLang('main09','Flip X-axis');
            else
                app.UIFigure.Name = 'Acycle: Circular spectral analysis';
            end

            % keep original behavior: if more than one column, use first column
            [~, ncol] = size(app.dat);
            if ncol > 1
                if app.lang_choice == 0
                    msgbox('More than 1 column detected. The first column data was used','Info');
                else
                    msgbox(app.getLang('c08','More than 1 column detected. The first column data was used'), ...
                           app.getLang('c09','Info'));
                end
                app.dat = app.dat(:,1);
            end

            if numel(app.dat) < 2 || ~isreal(app.dat) || any(~isfinite(app.dat))
                app.ButtonOK.Enable = 'off';
                errordlg('Use at least two finite, real event coordinates.','Circular Spectral Analysis');
                return
            end
            % Fixed-distance surrogates permute the positive gaps of this
            % same sorted sequence, never the signed gaps of file order.
            app.dat = sort(app.dat(:));
            diffx = diff(app.dat);
            if any(diffx <= 0)
                app.ButtonOK.Enable = 'off';
                errordlg('Event coordinates must be distinct.','Circular Spectral Analysis');
                return
            end
            app.dt = min(diffx)/2;
            app.fh = (app.dat(end)-app.dat(1))/2;
            app.sedmin = app.dt;
            app.sedmax = app.fh;
            app.numsed = 100;
            app.linLog = 2;

            app.EditMin.Value = num2str(app.sedmin);
            app.EditMax.Value = num2str(app.sedmax);
            app.EditSteps.Value = num2str(app.numsed);
            app.EditMonte.Value = '10000';
            app.RadioLinear.Value = true;
            app.RadioLog.Value = false;
            app.GroupLinLog.SelectedObject = app.RadioLinear;
            app.RadioRandom.Value = false;
            app.RadioFixed.Value = true;
            app.GroupDistance.SelectedObject = app.RadioFixed;
            app.GroupNoise.Visible = 'off';

            app.CheckSave.Value = true;
            app.CheckFlipX.Value = true;

            app.UIFigure.Position = app.normalizedToPixelPosition([0.2,0.3,0.45,0.28]);
            app.applyLayout();
            app.updateSedInfo();
        end

        function onDistanceModelChanged(app)
            isRandom = app.RadioRandom.Value;
            if isRandom
                app.GroupNoise.Visible = 'on';
            else
                app.GroupNoise.Visible = 'off';
            end
        end

        function onLinLogChanged(app)
            if app.GroupLinLog.SelectedObject == app.RadioLog
                app.linLog = 1;
            else
                app.linLog = 2;
            end
            app.updateSedInfo();
        end

        function onMinChanged(app)
            v = str2double(app.EditMin.Value);
            if ~isfinite(v), return; end
            app.sedmin = v;
            if app.sedmin < app.sedmax
                if app.sedmin < app.dt
                    msgbox(['Minimum is beyond the detection limit ', num2str(app.dt)], 'Warning');
                end
                app.updateSedInfo();
            else
                msgbox('Minimum is larger than maximum','Warning');
            end
        end

        function onMaxChanged(app)
            v = str2double(app.EditMax.Value);
            if ~isfinite(v), return; end
            app.sedmax = v;
            if app.sedmax > app.sedmin
                if app.sedmax > app.fh
                    msgbox(['Maximum is beyond the detection limit ', num2str(app.fh), ' ', app.unit], 'Warning');
                end
                app.updateSedInfo();
            else
                msgbox('Maximum is smaller than minimum','Warning');
            end
        end

        function onStepsChanged(app)
            v = str2double(app.EditSteps.Value);
            if ~isfinite(v), return; end
            app.numsed = v;
            if app.numsed > 0
                if rem(app.numsed,1)
                    app.numsed = round(app.numsed);
                    app.EditSteps.Value = num2str(app.numsed);
                end
                if app.numsed < 2
                    msgbox('Number should be no less than 2','Warning');
                else
                    app.updateSedInfo();
                end
            else
                msgbox('Number should be large than 0','Warning');
            end
            if app.numsed > 2000
                msgbox('Large number, may be very slow','Warning');
            end
        end

        function sr = getPeriodArray(app)
            if app.linLog == 2
                sr = linspace(app.sedmin, app.sedmax, app.numsed);
            else
                sedinc = (log10(app.sedmax)-log10(app.sedmin))/(app.numsed-1);
                sr = zeros(1, app.numsed);
                for ii = 1:app.numsed
                    sr(ii) = 10^(log10(app.sedmin) + (ii-1)*sedinc);
                end
            end
        end

        function updateSedInfo(app)
            sr = app.getPeriodArray();
            tips3 = app.getLang('c10','test periods of');

            if numel(sr) > 3
                sedinfo = [tips3,' ',num2str(sr(1),'% 3.3f'),', ',num2str(sr(2),'% 3.3f'),', ',...
                    num2str(sr(3),'% 3.3f'),', ..., ',num2str(sr(end),'% 3.3f'),' ',app.unit];
            elseif numel(sr) == 3
                sedinfo = [tips3,' ',num2str(sr(1),'% 3.3f'),', ',num2str(sr(2),'% 3.3f'),', ..., ',...
                    num2str(sr(end),'% 3.3f'),' ',app.unit];
            else
                sedinfo = [tips3,' ',num2str(sr(1),'% 3.3f'),', ',num2str(sr(end),'% 3.3f'),' ',app.unit];
            end
            app.LabelInfo.Text = sedinfo;
        end

        function onRun(app)
            p1 = app.sedmin;
            p2 = app.sedmax;
            pn = app.numsed;
            mcn = str2double(app.EditMonte.Value);
            if ~isfinite(p1) || ~isfinite(p2) || p1 <= 0 || p1 >= p2 || pn < 2
                errordlg('Set a positive minimum below the maximum and use at least two period steps.','Circular Spectral Analysis');
                return
            end

            savedata = app.CheckSave.Value;
            flipx = app.CheckFlipX.Value;

            if app.RadioRandom.Value
                if app.RadioWhite.Value
                    clmodel = 2;
                else
                    clmodel = 3;
                    dlg_title = 'Robust AR(1)';
                    if app.lang_choice==0
                        prompt = {'Median smoothing window: default 0.2=20%'};
                    else
                        prompt = {app.getLang('c20','Median smoothing window: default 0.2=20%')};
                    end
                    answer = inputdlg(prompt, dlg_title, 1, {num2str(0.2)}, struct('Resize','on'));
                    if isempty(answer)
                        return
                    end
                    smoothwin = str2double(answer{1});
                    if ~isfinite(smoothwin) || smoothwin <= 0 || smoothwin > 1 || round(smoothwin*pn) < 1
                        errordlg('Enter a smoothing fraction that covers at least one period step, up to 1.','Circular Spectral Analysis');
                        return
                    end
                    nw = 2;
                    rho = 0.5;
                    linlog = app.linLog;
                end
            else
                clmodel = 1;
            end

            data = app.dat;
            plotn = 0;

            if clmodel < 3
                if ~isfinite(mcn) || mcn < 1 || mcn ~= fix(mcn)
                    errordlg('Enter a positive integer for Monte Carlo #.','Circular Spectral Analysis');
                    return
                end
                RR = zeros(mcn,pn);
                if clmodel == 1
                    t2 = diff(data);
                    for i = 1:mcn
                        tn3 = randperm(length(t2));
                        tn4 = [0; cumsum(t2(tn3))];
                        [~,Ri,~] = circularspec(tn4,p1,p2,pn,app.linLog,plotn);
                        RR(i,:) = Ri;
                    end
                elseif clmodel == 2
                    a = rand(length(data),mcn)*(max(data)-min(data)) + min(data);
                    for i = 1:mcn
                        [~,Ri,~] = circularspec(a(:,i),p1,p2,pn,app.linLog,plotn);
                        RR(i,:) = Ri;
                    end
                end

                prt = [50,90,95,99];
                Y = prctile(RR,prt,1);
                [P,R,~] = circularspec(data,p1,p2,pn,app.linLog,0);

                cl = zeros(1,pn);
                for j = 1:length(cl)
                    percj = [RR(:,j);R(j)];
                    cl(j) = length(percj(percj<R(j)))/(1+mcn);
                end

                if clmodel == 2
                    theowhite = ones(1,pn) * mean(Y(1,:));
                    nw = 2;
                    K = 2*nw -1;
                    nw2 = 2*(K);
                    chi90 = theowhite * chi2inv(0.90,nw2)/nw2;
                    chi95 = theowhite * chi2inv(0.95,nw2)/nw2;
                    chi99 = theowhite * chi2inv(0.99,nw2)/nw2;
                    chi999 = theowhite * chi2inv(0.999,nw2)/nw2;
                    pll = chi2cdf((R(:)./theowhite(:))*nw2,nw2);
                    Y1 = [theowhite',chi90',chi95',chi99',chi999'];
                end
            else
                datan = length(data);
                duration = max(data(:,1)) - min(data(:,1));
                fmax = 1/(2 * duration/datan);
                [P,R,~] = circularspec(data(:,1),p1,p2,pn,linlog,0);

                s0 = mean(R);
                ft = 1./P;
                ft = ft';
                pxxsmooth = moveMedian(R,round(smoothwin*length(R)));

                cospara = cos(pi.*ft./fmax);
                funrobust = @(v,f) v(1) * (1-v(2)^2)./(1-(2.*v(2).*cospara)+v(2)^2);
                v1 = [s0,rho];
                x = lsqcurvefit(funrobust,v1,ft,pxxsmooth);
                rhoM = x(2);
                s0M = x(1);
                theored1 = s0M * (1-rhoM^2)./(1-(2.*rhoM.*cos(pi.*ft./fmax))+rhoM^2);

                K = 2*nw -1;
                nw2 = 2*(K);
                chi90 = theored1 * chi2inv(0.90,nw2)/nw2;
                chi95 = theored1 * chi2inv(0.95,nw2)/nw2;
                chi99 = theored1 * chi2inv(0.99,nw2)/nw2;
                chi999 = theored1 * chi2inv(0.999,nw2)/nw2;
            end

            if clmodel < 3
                app.openResultFigure('CSA: Monte Carlo', -(clmodel == 2));
                subplot(2,1,1); hold on;
                plot(P,Y(4,:),'g-','LineWidth',1);
                plot(P,Y(3,:),'r-','LineWidth',3);
                plot(P,Y(2,:),'b-','LineWidth',1);
                plot(P,Y(1,:),'k-','LineWidth',1);
                plot(P,R,'LineWidth',1,'color',[0.9290 0.6940 0.1250]);
                hold off;
                if clmodel == 1
                    title('CSA with Confidence Levels (Monte Carlo, fixed distance)');
                else
                    title('CSA with Confidence Levels (Monte Carlo, random distance)');
                end
                xlabel(['Period (',app.unit,')']); ylabel('Power');
                xlim([p1,p2]); legend('99%','95%','90%','50%','power');
                if flipx, set(gca,'XDir','reverse'); end

                subplot(2,1,2); hold on;
                plot(P,ones(1,pn)*95,'r-','LineWidth',3);
                plot(P,ones(1,pn)*99,'g-','LineWidth',1);
                plot(P,cl*100,'LineWidth',1,'color',[0.9290 0.6940 0.1250]);
                hold off;
                ylim([90,100]); xlim([p1,p2]);
                xlabel(['Period (',app.unit,')']); ylabel('Confidence level (%)');
                if flipx, set(gca,'XDir','reverse'); end

                if clmodel == 2
                    app.openResultFigure('CSA: White noise (chi-square)', 1);
                    subplot(2,1,1); hold on;
                    plot(P,chi99,'g-','LineWidth',1);
                    plot(P,chi95,'r-','LineWidth',3);
                    plot(P,chi90,'b-','LineWidth',1);
                    plot(P,theowhite,'k-','LineWidth',1);
                    plot(P,R,'LineWidth',1,'color',[0.9290 0.6940 0.1250]);
                    hold off;
                    title('CSA with Confidence Levels (white, chi2, random distance)');
                    xlabel(['Period (',app.unit,')']); ylabel('Power');
                    xlim([p1,p2]); legend('99%','95%','90%','50%','power');
                    if flipx, set(gca,'XDir','reverse'); end

                    subplot(2,1,2); hold on;
                    plot(P,ones(1,pn)*95,'r-','LineWidth',3);
                    plot(P,ones(1,pn)*99,'g-','LineWidth',1);
                    plot(P,pll*100,'LineWidth',1,'color',[0.9290 0.6940 0.1250]);
                    hold off;
                    ylim([90,100]); xlim([p1,p2]);
                    xlabel(['Period (',app.unit,')']); ylabel('Confidence level (%)');
                    if flipx, set(gca,'XDir','reverse'); end
                end
            else
                app.openResultFigure('CSA: Robust AR(1)', 0);
                subplot(2,1,1); hold on;
                semilogy(P,chi999,'g--','LineWidth',1);
                semilogy(P,chi99,'b-.');
                semilogy(P,chi95,'r--','LineWidth',2);
                semilogy(P,chi90,'r-');
                semilogy(P,theored1,'k-','LineWidth',2);
                semilogy(P,pxxsmooth,'m-.');
                semilogy(P,R,'k');
                hold off; xlim([p1,p2]);
                xlabel(['Period (',app.unit,')']); ylabel('Power');
                title('CSA with Confidence Levels (red, chi2, random distance)');
                smthwin = [num2str(smoothwin*100),'%', ' median-smoothed'];
                legend('Robust AR(1) 99.9%','Robust AR(1) 99%','Robust AR(1) 95%','Robust AR(1) 90%',...
                       'Robust AR(1) median',smthwin,'Power');
                if flipx, set(gca,'XDir','reverse'); end

                subplot(2,1,2); hold on;
                chi2norm = R./theored1';
                chi2normnw2 = chi2norm' * nw2;
                pl = chi2cdf(chi2normnw2,nw2);
                plot(P,ones(1,pn)*90,'r-.','LineWidth',1);
                plot(P,ones(1,pn)*95,'r--','LineWidth',3);
                plot(P,ones(1,pn)*99,'b-.','LineWidth',1);
                plot(P,ones(1,pn)*99.9,'g--','LineWidth',1);
                plot(P,pl*100,'LineWidth',1,'color',[0.9290 0.6940 0.1250]);
                hold off; ylim([80,100]); xlim([p1,p2]);
                xlabel(['Period (',app.unit,')']); ylabel('confidence level (%)');
                if flipx, set(gca,'XDir','reverse'); end
            end

            if savedata
                if clmodel < 3
                    xx = [P',R',Y',cl'];
                    if clmodel == 1
                        name1 = [app.filename,'-CSA-fixed','.txt'];
                    else
                        % Use unambiguous new names rather than silently
                        % swapping the data under the old, inverted labels.
                        name1 = [app.filename,'-CSA-random-MonteCarlo-percentiles.txt'];
                        name2 = [app.filename,'-CSA-random-theoretical-white-chi2.txt'];
                    end
                    CDac_pwd;
                    dlmwrite(name1, xx, 'delimiter', ' ', 'precision', 9);
                    if clmodel == 2
                        dlmwrite(name2, Y1, 'delimiter', ' ', 'precision', 9);
                    end
                    app.refreshMainListbox();
                    cd(pre_dirML);
                    disp(['>> saved data: ',name1]);
                else
                    Y = [pxxsmooth';theored1';chi90';chi95';chi99';chi999'];
                    chi2norm = R./theored1';
                    chi2normnw2 = chi2norm' * nw2;
                    pl = chi2cdf(chi2normnw2,nw2);
                    xx = [P',R',Y',pl(:,1)];
                    name1 = [app.filename,'-CSA-random-robustAR1','.txt'];
                    CDac_pwd;
                    dlmwrite(name1, xx, 'delimiter', ' ', 'precision', 9);
                    app.refreshMainListbox();
                    cd(pre_dirML);
                    disp(['>> saved data: ',name1]);
                end

                if clmodel == 2
                    Y = [theowhite;chi90;chi95;chi99;chi999];
                    xx = [P',R',Y',pll(:,1)];
                    name1 = [app.filename,'-CSA-random-white','.txt'];
                    CDac_pwd;
                    dlmwrite(name1, xx, 'delimiter', ' ', 'precision', 9);
                    app.refreshMainListbox();
                    cd(pre_dirML);
                    disp(['>> saved data: ',name1]);
                end
            end
        end

        function refreshMainListbox(app)
            workDir = pwd;
            if ac_refresh_main_list(app.listbox_acmain,workDir)
                return
            end
            if isempty(app.listbox_acmain) || ~isgraphics(app.listbox_acmain)
                return
            end
            d = dir(workDir);
            d = d(~ismember({d.name},{'.','..'}));
            sortMode = app.val1;
            try
                mainHandles = guidata(app.listbox_acmain);
                if isstruct(mainHandles) && isfield(mainHandles,'val1') && ...
                        ~isempty(mainHandles.val1)
                    sortMode = mainHandles.val1;
                end
            catch
            end
            switch sortMode
                case {1,2,3,4,5,6}
                otherwise
                    sortMode = 1;
            end
            sd = ac_sort_dir_entries(d,sortMode);
            ac_update_listbox_acmain(app.listbox_acmain, ...
                {sd.name},[sd.isdir]);
            if ~isempty(app.edit_acfigmain_dir) && isgraphics(app.edit_acfigmain_dir)
                set(app.edit_acfigmain_dir,'String',workDir);
            end
            ac_working_directory('set',workDir);
            drawnow limitrate;
        end
    end

    methods (Access = public)
        function app = circularspecGUI(varargin)
            if nargin > 0 && isstruct(varargin{1})
                app.Context = varargin{1};
                if isfield(app.Context,'MonZoom')
                    app.MonZoom = app.Context.MonZoom;
                end
            else
                error('circularspecGUI requires a handles/context struct input.');
            end

            app.createComponents();
            app.initializeState();
            registerApp(app, app.UIFigure);
            if nargout == 0
                clear app
            end
        end

        function delete(app)
            if ~isempty(app.UIFigure) && isvalid(app.UIFigure)
                delete(app.UIFigure);
            end
        end
    end
end
