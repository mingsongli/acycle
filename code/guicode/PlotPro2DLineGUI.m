
function PlotPro2DLineGUI(varargin)
% Plot Pro GUI for 2D line plot
% Mingsong Li
% Peking Univeristy
% msli@pku.edu.cn
% Dec 16, 2022 - Jan. 4, 2023

%%
%% read data and unit type
%MonZoom = varargin{1}.MonZoom;
MonZoom = 1;
%% language
lang_choice = varargin{1}.lang_choice;
handles.lang_choice = lang_choice;
lang_id = varargin{1}.lang_id;
lang_var = varargin{1}.lang_var;
handles.lang_id = lang_id;
handles.lang_var = lang_var;
handles.main_unit_selection = varargin{1}.main_unit_selection;

[~, plt20] = ismember('plt20',lang_id);
[~, plt21] = ismember('plt21',lang_id);
[~, plt22] = ismember('plt22',lang_id);
[~, plt23] = ismember('plt23',lang_id);
[~, plt24] = ismember('plt24',lang_id);
[~, plt25] = ismember('plt25',lang_id);
[~, plt26] = ismember('plt26',lang_id);
[~, plt27] = ismember('plt27',lang_id);
[~, plt28] = ismember('plt28',lang_id);
[~, plt29] = ismember('plt29',lang_id);
[~, plt30] = ismember('plt30',lang_id);
[~, plt31] = ismember('plt31',lang_id);
[~, plt32] = ismember('plt32',lang_id);
[~, plt33] = ismember('plt33',lang_id);
[~, plt34] = ismember('plt34',lang_id);
[~, plt35] = ismember('plt35',lang_id);
[~, plt36] = ismember('plt36',lang_id);
[~, plt37] = ismember('plt37',lang_id);
[~, plt38] = ismember('plt38',lang_id);
[~, plt39] = ismember('plt39',lang_id);
[~, plt40] = ismember('plt40',lang_id);
[~, plt41] = ismember('plt41',lang_id);
[~, plt42] = ismember('plt42',lang_id);
[~, plt43] = ismember('plt43',lang_id);
[~, plt44] = ismember('plt44',lang_id);
[~, plt45] = ismember('plt45',lang_id);
[~, plt46] = ismember('plt46',lang_id);
[~, plt49] = ismember('plt49',lang_id);

handles.selectcolortext = lang_var{plt49};
handles.selecttext =  lang_var{plt34};

[~, plt50] = ismember('plt50',lang_id);
handles.warnplt50 =  lang_var{plt50};
[~, plt51] = ismember('plt51',lang_id);
handles.warnplt51 =  lang_var{plt51};
[~, plt52] = ismember('plt52',lang_id);
handles.warnplt52 =  lang_var{plt52};
handles.alphatext =  lang_var{plt45}; % alpha text
handles.edgetext =  lang_var{plt39}; % edge text
%% GUI settings

[~, menu41] = ismember('menu41',lang_id);
h_PlotPro2DLineGUI = figure('MenuBar','none','Name',['Acycle: ',lang_var{menu41}],'NumberTitle','off');

handles.h_PlotPro2DLineGUI = h_PlotPro2DLineGUI;
set(h_PlotPro2DLineGUI,'units','norm') % set location
set(0,'Units','normalized') % set units as normalized
set(h_PlotPro2DLineGUI,'position',[0.02,0.2,0.6,0.7] * MonZoom,'Color','white') % set position
% color map

handles.c_map0 = [0 0.4470 0.7410
            0.8500 0.3250 0.0980
            0.9290 0.6940 0.1250
            0.4940 0.1840 0.5560
            0.4660 0.6740 0.1880
            0.3010 0.7450 0.9330
            0.6350 0.0780 0.1840
            0.5700 0.6900 0.3000
            0.89 0.88 0.57
            0.76 0.49 0.58
            0.47 0.76 0.81
            0.21 0.21 0.35
            0.28 0.57 0.54
            0.07 0.35 0.40
            0.41 0.20 0.42
            0.60 0.24 0.18
            0.76 0.84 0.65
            0.77 0.18 0.78
            0.21 0.33 0.64
            0.88 0.17 0.56
            0.20 0.69 0.28
            0.26 0.15 0.47
            0.83 0.27 0.44
            0.87 0.85 0.42
            0.85 0.51 0.87
            0.99 0.62 0.76
            0.52 0.43 0.87
            0.00 0.68 0.92
            0.26 0.45 0.77
            0.98 0.75 0.00
            0.72 0.81 0.76
            0.77 0.18 0.78
            0.28 0.39 0.44
            0.22 0.26 0.24
            0.64 0.52 0.64
            0.87 0.73 0.78
            0.94 0.89 0.85
            0.85 0.84 0.86];
handles.c_map1 = [0.57, 0.69, 0.30
         0.89, 0.88, 0.57
         0.76, 0.49, 0.58
         0.47, 0.76, 0.81
         0.21, 0.21, 0.35
         0.28, 0.57, 0.54
         0.07, 0.35, 0.40
         0.41, 0.20, 0.42
         0.60, 0.24, 0.18
         0.76, 0.84, 0.65];
handles.c_map2 = [0.77, 0.18, 0.78
          0.21, 0.33, 0.64
          0.88, 0.17, 0.56
          0.20, 0.69, 0.28
          0.26, 0.15, 0.47
          0.83, 0.27, 0.44
          0.87, 0.85, 0.42
          0.85, 0.51, 0.87
          0.99, 0.62, 0.76
          0.52, 0.43, 0.87
          0.00, 0.68, 0.92
          0.26, 0.45, 0.77
          0.98, 0.75, 0.00    
          0.72, 0.81, 0.76
          0.77, 0.18, 0.78
          0.28, 0.39, 0.44
          0.22, 0.26, 0.24
          0.64, 0.52, 0.64
          0.87, 0.73, 0.78
          0.94, 0.89, 0.85
          0.85, 0.84, 0.86];
textcolor = [140 0 0]/255; % Peking University logo color (Beida Red)
%% data panel
% All panel
[~, plt01] = ismember('plt01',lang_id);
handles.panel_datapanel = uipanel(h_PlotPro2DLineGUI,'Title',lang_var{plt01},'FontSize',12,...
    'Position',[0.05 0.85 0.9 0.12],'BackgroundColor','white','FontWeight','bold');
[~, plt02] = ismember('plt02',lang_id);
handles.panel_datapanel_full_text = uicontrol('Parent',handles.panel_datapanel,'Style','text','String',lang_var{plt02},...
    'units','norm','Position',[0.02 0.55 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
% all panel
tooltip = 'Format: row,col';
handles.panel_datapanel_full_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','1,1',...
    'units','norm','Position',[0.12 0.6 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'Callback',@callbk_panel_datapanel_full_input,...
    'tooltip',tooltip,'BackgroundColor','white');
% set panel
[~, plt03] = ismember('plt03',lang_id);
handles.panel_datapanel_set_text = uicontrol('Parent',handles.panel_datapanel,'Style','text','String',lang_var{plt03},...
    'units','norm','Position',[0.25 0.55 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_datapanel_set_input = uicontrol('Parent',handles.panel_datapanel,'Style','pop','String','1',...
    'units','norm','Position',[0.35 0.55 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'Callback',@callbk_panel_datapanel_set_input,'BackgroundColor','white');
% Data file
[~, plt04] = ismember('plt04',lang_id);
handles.panel_datapanel_data_text = uicontrol('Parent',handles.panel_datapanel,'Style','text','String',lang_var{plt04},...
    'units','norm','Position',[0.46 0.55 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');

handles.panel_datapanel_data_input = uicontrol('Parent',handles.panel_datapanel,'Style','pop','String','',...
    'units','norm','Position',[0.56 0.55 0.4 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'Callback',@callbk_panel_datapanel_data_input,'BackgroundColor','white');

% set x axis
[~, dd14] = ismember('dd14',lang_id);
handles.panel_datapanel_x_text = uicontrol('Parent',handles.panel_datapanel,'Style','text','String',lang_var{dd14},...
    'units','norm','Position',[0.02 0.12 0.1 0.3],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_datapanel_x_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','1',...
    'units','norm','Position',[0.12 0.2 0.1 0.3],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_datapanel_x_input,'BackgroundColor','white');

% set y axis
[~, dd15] = ismember('dd15',lang_id);
handles.panel_datapanel_y_text = uicontrol('Parent',handles.panel_datapanel,'Style','text','String',lang_var{dd15},...
    'units','norm','Position',[0.25 0.12 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_datapanel_y_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','2',...
    'units','norm','Position',[0.35 0.2 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'Callback',@callbk_panel_datapanel_y_input,'BackgroundColor','white');

% set y axis data id LIST
[~, plt05] = ismember('plt05',lang_id);
handles.panel_datapanel_y_i_text = uicontrol('Parent',handles.panel_datapanel,'Style','text','String',lang_var{plt05},...
    'units','norm','Position',[0.46 0.12 0.1 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_datapanel_y_i_input = uicontrol('Parent',handles.panel_datapanel,'Style','pop','String',' ',...
    'units','norm','Position',[0.56 0.12 0.4 0.3],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'Callback',@callbk_panel_datapanel_y_i_input,'BackgroundColor','white');

%% Error plot 
%set x error negative
handles.panel_datapanel_xneg_chk = uicontrol('Parent',handles.panel_datapanel,'Style','checkbox','String',['-',lang_var{plt46}],...
    'units','norm','Position',[0.12 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_xneg_chk,'BackgroundColor','white');
function callbk_panel_datapanel_xneg_chk(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
handles.panel_datapanel_xneg_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','',...
    'units','norm','Position',[0.17 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_xneg_input,'BackgroundColor','white');
function callbk_panel_datapanel_xneg_input(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
% set x error positive
handles.panel_datapanel_xpos_chk = uicontrol('Parent',handles.panel_datapanel,'Style','checkbox','String',['+',lang_var{plt46}],...
    'units','norm','Position',[0.22 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_xpos_chk,'BackgroundColor','white');
function callbk_panel_datapanel_xpos_chk(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
handles.panel_datapanel_xpos_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','',...
    'units','norm','Position',[0.27 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_xpos_input,'BackgroundColor','white');
function callbk_panel_datapanel_xpos_input(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

% set y error negative
handles.panel_datapanel_yneg_chk = uicontrol('Parent',handles.panel_datapanel,'Style','checkbox','String',['-',lang_var{plt46}],...
    'units','norm','Position',[0.42 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_yneg_chk,'BackgroundColor','white');
function callbk_panel_datapanel_yneg_chk(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
handles.panel_datapanel_yneg_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','',...
    'units','norm','Position',[0.47 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_yneg_input,'BackgroundColor','white');
function callbk_panel_datapanel_yneg_input(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

% set y error positive
handles.panel_datapanel_ypos_chk = uicontrol('Parent',handles.panel_datapanel,'Style','checkbox','String',['+',lang_var{plt46}],...
    'units','norm','Position',[0.52 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_ypos_chk,'BackgroundColor','white');
function callbk_panel_datapanel_ypos_chk(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
handles.panel_datapanel_ypos_input = uicontrol('Parent',handles.panel_datapanel,'Style','edit','String','',...
    'units','norm','Position',[0.57 0.2 0.05 0.3],'Value',0,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_datapanel_ypos_input,'BackgroundColor','white');
function callbk_panel_datapanel_ypos_input(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

%% title
[~, plt06] = ismember('plt06',lang_id);
handles.panel_font = uipanel(h_PlotPro2DLineGUI,'Title',lang_var{plt06},'FontSize',12,...
    'Position',[0.05 0.5 0.6 0.32],'BackgroundColor','white','FontWeight','bold');
% title
[~, plt07] = ismember('plt07',lang_id);
handles.panel_font_title_text = uicontrol('Parent',handles.panel_font,'Style','text','String',lang_var{plt07},...
    'units','norm','Position',[0.02 0.72 0.1 0.12],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_font_title_input = uicontrol('Parent',handles.panel_font,'Style','edit','String','',...
    'units','norm','Position',[0.12 0.75 0.3 0.12],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_font_title_input,'BackgroundColor','white');
% legend
[~, plt08] = ismember('plt08',lang_id);
handles.panel_font_legend_input = uicontrol('Parent',handles.panel_font,'Style','checkbox','String',lang_var{plt08},...
    'units','norm','Position',[0.02 0.54 0.1 0.12],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_font_legend_input,'BackgroundColor','white');
handles.panel_font_legend_text = uicontrol('Parent',handles.panel_font,'Style','edit','String',' ',...
    'units','norm','Position',[0.12 0.55 0.3 0.12],'Enable','off',...
    'FontSize',11,'Callback',@callbk_panel_font_legend_text,'BackgroundColor','white');
function callbk_panel_font_legend_text(source,eventdata)
    saveControls()
    redrawPreview()
end
% legend box
[~, plt09] = ismember('plt09',lang_id);
handles.panel_font_legendbox_input = uicontrol('Parent',handles.panel_font,'Style','checkbox','String',lang_var{plt09},...
    'units','norm','Position',[0.51 0.54 0.2 0.12],'Value',0,'Enable','off',...
    'FontSize',11,'Callback',@callbk_panel_font_legendbox_input,'BackgroundColor','white');
function callbk_panel_font_legendbox_input(source,eventdata)
    saveControls()
    redrawPreview()
end
% Font name
[~, plt10] = ismember('plt10',lang_id);
handles.panel_font_fontname_text = uicontrol('Parent',handles.panel_font,'Style','text','String',lang_var{plt10},...
    'units','norm','Position',[0.02 0.3 0.1 0.12],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
fontNameList = listfonts;
handles.panel_font_fontname_input = uicontrol('Parent',handles.panel_font,'Style','pop','String',fontNameList,...
    'units','norm','Position',[0.12 0.3 0.3 0.12],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_font_fontname_input,'BackgroundColor','white');
function callbk_panel_font_fontname_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% Font size
[~, plt11] = ismember('plt11',lang_id);
handles.panel_font_fontsize_text = uicontrol('Parent',handles.panel_font,'Style','text','String',lang_var{plt11},...
    'units','norm','Position',[0.5 0.3 0.1 0.12],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_font_fontsize_input = uicontrol('Parent',handles.panel_font,'Style','edit','String','12',...
    'units','norm','Position',[0.62 0.3 0.3 0.12],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_font_fontsize_input,'BackgroundColor','white');
function callbk_panel_font_fontsize_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% Font weight
[~, plt12] = ismember('plt12',lang_id);
handles.bg = uibuttongroup('Parent',handles.panel_font,'Position',[0.02 0.05 0.45 0.2],...
    'Title',lang_var{plt12},'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
[~, plt13] = ismember('plt13',lang_id);
[~, plt14] = ismember('plt14',lang_id);
[~, plt15] = ismember('plt15',lang_id);
[~, plt16] = ismember('plt16',lang_id);
handles.panel_font_fontwt_input1 = uicontrol('Parent',handles.bg,'Style','radiobutton','String',lang_var{plt14},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_font_fontwt_input1,'BackgroundColor','white');
function callbk_panel_font_fontwt_input1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_font_fontwt_input2 = uicontrol('Parent',handles.bg,'Style','radiobutton','String',lang_var{plt15},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_font_fontwt_input2,'BackgroundColor','white');
function callbk_panel_font_fontwt_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

% Font angle
handles.bg2 = uibuttongroup('Parent',handles.panel_font,'Position',[0.5 0.05 0.45 0.2],...
    'Title',lang_var{plt13},'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_font_fontangle_input1 = uicontrol('Parent',handles.bg2,'Style','radiobutton','String',lang_var{plt14},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_font_fontangle_input1,'BackgroundColor','white');
function callbk_panel_font_fontangle_input1(source,eventdata)
    saveControls()
    redrawPreview()
end

handles.panel_font_fontangle_input2 = uicontrol('Parent',handles.bg2,'Style','radiobutton','String',lang_var{plt16},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_font_fontangle_input2,'BackgroundColor','white');
function callbk_panel_font_fontangle_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

%% x&y label/axis
[~, plt17] = ismember('plt17',lang_id);
handles.panel_xyaxis = uipanel(h_PlotPro2DLineGUI,'Title',lang_var{plt17},'FontSize',12,...
    'Position',[0.05 0.05 0.6 0.42],'BackgroundColor','white','FontWeight','bold');
% x label
[~, plt18] = ismember('plt18',lang_id);
[~, main21] = ismember('main21',lang_id); % time
[~, main23] = ismember('main23',lang_id); % depth
[~, main24] = ismember('main24',lang_id); % value
[~, main34] = ismember('main34',lang_id); % unit
handles.panel_xyaxis_xlabel_text = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String',['X ',lang_var{plt18}],...
    'units','norm','Position',[0.02 0.8 0.1 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');

handles.panel_xyaxis_xlabel_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String',[lang_var{main23},' (',lang_var{main34},')'],...
    'units','norm','Position',[0.12 0.825 0.3 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xlabel_input,'BackgroundColor','white');
function callbk_panel_xyaxis_xlabel_input(source,eventdata)
    saveControls()
    redrawPreview()
end
% y label
handles.panel_xyaxis_ylabel_text = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String',['Y ',lang_var{plt18}],...
    'units','norm','Position',[0.5 0.8 0.1 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');

handles.panel_xyaxis_ylabel_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String',[lang_var{main24},' (',lang_var{main34},')'],...
    'units','norm','Position',[0.62 0.825 0.3 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_ylabel_input,'BackgroundColor','white');
function callbk_panel_xyaxis_ylabel_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% x lim
[~, plt19] = ismember('plt19',lang_id);  % limit
handles.panel_xyaxis_xlim_text = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String',['X ',lang_var{plt19}],...
    'units','norm','Position',[0.02 0.65 0.1 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_xyaxis_xlim_low_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String','',...
    'units','norm','Position',[0.12 0.675 0.13 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xlim_low_input,'BackgroundColor','white');
function callbk_panel_xyaxis_xlim_low_input(source,eventdata)
    saveManualLimits(source)
    redrawPreview()
end
handles.panel_xyaxis_xlim_text2 = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String','-',...
    'units','norm','Position',[0.25 0.65 0.04 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_xyaxis_xlim_high_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String','',...
    'units','norm','Position',[0.29 0.675 0.13 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xlim_high_input,'BackgroundColor','white');
function callbk_panel_xyaxis_xlim_high_input(source,eventdata)
    saveManualLimits(source)
    redrawPreview()
end
% y lim
handles.panel_xyaxis_ylim_text = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String',['Y ',lang_var{plt19}],...
    'units','norm','Position',[0.5 0.65 0.1 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_xyaxis_ylim_low_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String','',...
    'units','norm','Position',[0.62 0.675 0.13 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_ylim_low_input,'BackgroundColor','white');
function callbk_panel_xyaxis_ylim_low_input(source,eventdata)
    saveManualLimits(source)
    redrawPreview()
end
handles.panel_xyaxis_ylim_low_text2 = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String','-',...
    'units','norm','Position',[0.75 0.65 0.04 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_xyaxis_ylim_high_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String','',...
    'units','norm','Position',[0.79 0.675 0.13 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_ylim_high_input,'BackgroundColor','white');
function callbk_panel_xyaxis_ylim_high_input(source,eventdata)
    saveManualLimits(source)
    redrawPreview()
end
% x tick label
handles.panel_xyaxis_xticklabel_text = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String',['X ',lang_var{plt20}],...
    'units','norm','Position',[0.02 0.5 0.1 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_xyaxis_xticklabel_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String','',...
    'units','norm','Position',[0.12 0.525 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white','Enable','Off');
% y tick label
handles.panel_xyaxis_yticklabel_text = uicontrol('Parent',handles.panel_xyaxis,'Style','text','String',['Y ',lang_var{plt20}],...
    'units','norm','Position',[0.5 0.5 0.1 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_xyaxis_yticklabel_input = uicontrol('Parent',handles.panel_xyaxis,'Style','edit','String','',...
    'units','norm','Position',[0.62 0.525 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white','Enable','Off');

% x minor tick

handles.bg7 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.02 0.35 0.22 0.15],...
    'Title',['X ',lang_var{plt21}],'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_xminortick_input1 = uicontrol('Parent',handles.bg7,'Style','radiobutton','String',lang_var{plt22},...
    'units','norm','Position',[0.1 0.05 0.4 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xminortick_input1,'BackgroundColor','white');
function callbk_panel_xyaxis_xminortick_input1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_xyaxis_xminortick_input2 = uicontrol('Parent',handles.bg7,'Style','radiobutton','String',lang_var{plt23},...
    'units','norm','Position',[0.5 0.05 0.4 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xminortick_input2,'BackgroundColor','white');
function callbk_panel_xyaxis_xminortick_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

% y minor tick
handles.bg8 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.25 0.35 0.22 0.15],...
    'Title',['Y ',lang_var{plt21}],'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_yminortick_input1 = uicontrol('Parent',handles.bg8,'Style','radiobutton','String',lang_var{plt22},...
    'units','norm','Position',[0.1 0.05 0.4 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_yminortick_input1,'BackgroundColor','white');
function callbk_panel_xyaxis_yminortick_input1(source,eventdata)
    saveControls()
    redrawPreview()
end

handles.panel_xyaxis_yminortick_input2 = uicontrol('Parent',handles.bg8,'Style','radiobutton','String',lang_var{plt23},...
    'units','norm','Position',[0.5 0.05 0.4 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_yminortick_input2,'BackgroundColor','white');
function callbk_panel_xyaxis_yminortick_input2(source,eventdata)
    saveControls()
    redrawPreview()
end
% 
% Grid
handles.bg9 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.5 0.35 0.22 0.15],...
    'Title',lang_var{plt24},'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_grid1 = uicontrol('Parent',handles.bg9,'Style','radiobutton','String',lang_var{plt22},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_grid1,'BackgroundColor','white');
function callbk_panel_xyaxis_grid1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_xyaxis_grid2 = uicontrol('Parent',handles.bg9,'Style','radiobutton','String',lang_var{plt23},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_grid2,'BackgroundColor','white');
function callbk_panel_xyaxis_grid2(source,eventdata)
    saveControls()
    redrawPreview()
end

% 
% swap X-Y
handles.bg20 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.73 0.35 0.22 0.15],...
    'Title',[lang_var{plt25},' X-Y'],'FontSize',12,'units','norm','FontWeight','bold','ForegroundColor',textcolor,...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_swap1 = uicontrol('Parent',handles.bg20,'Style','radiobutton','String',lang_var{plt23},...
    'units','norm','Position',[0.1 0.05 0.4 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_swap1,'BackgroundColor','white');
function callbk_panel_xyaxis_swap1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_xyaxis_swap2 = uicontrol('Parent',handles.bg20,'Style','radiobutton','String',lang_var{plt22},...
    'units','norm','Position',[0.5 0.05 0.4 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_swap2,'BackgroundColor','white');
function callbk_panel_xyaxis_swap2(source,eventdata)
    saveControls()
    redrawPreview()
end

% x dir
handles.bg3 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.02 0.2 0.45 0.15],...
    'Title',['X ',lang_var{plt26}],'FontSize',12,'units','norm','FontWeight','bold','ForegroundColor',textcolor,...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_xdir_input1 = uicontrol('Parent',handles.bg3,'Style','radiobutton','String',lang_var{plt14},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xdir_input1,'BackgroundColor','white');
function callbk_panel_xyaxis_xdir_input1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_xyaxis_xdir_input2 = uicontrol('Parent',handles.bg3,'Style','radiobutton','String',lang_var{plt27},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xdir_input2,'BackgroundColor','white');
function callbk_panel_xyaxis_xdir_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

% y dir
handles.bg4 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.5 0.2 0.45 0.15],...
    'Title',['Y ',lang_var{plt26}],'FontSize',12,'units','norm','FontWeight','bold','ForegroundColor',textcolor,...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_ydir_input1 = uicontrol('Parent',handles.bg4,'Style','radiobutton','String',lang_var{plt14},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_ydir_input1,'BackgroundColor','white');
function callbk_panel_xyaxis_ydir_input1(source,eventdata)
    saveControls()
    redrawPreview()
end

handles.panel_xyaxis_ydir_input2 = uicontrol('Parent',handles.bg4,'Style','radiobutton','String',lang_var{plt27},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_ydir_input2,'BackgroundColor','white');
function callbk_panel_xyaxis_ydir_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

% x scale
[~, main03] = ismember('main03',lang_id);
[~, main04] = ismember('main04',lang_id);
handles.bg5 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.02 0.05 0.45 0.15],...
    'Title',['X ',lang_var{plt28}],'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_xscale_input1 = uicontrol('Parent',handles.bg5,'Style','radiobutton','String',lang_var{main03},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xscale_input1,'BackgroundColor','white');
function callbk_panel_xyaxis_xscale_input1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_xyaxis_xscale_input2 = uicontrol('Parent',handles.bg5,'Style','radiobutton','String',lang_var{main04},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_xscale_input2,'BackgroundColor','white');
function callbk_panel_xyaxis_xscale_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

% y scale
handles.bg6 = uibuttongroup('Parent',handles.panel_xyaxis,'Position',[0.5 0.05 0.45 0.15],...
    'Title',['Y ',lang_var{plt28}],'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_xyaxis_yscale_input1 = uicontrol('Parent',handles.bg6,'Style','radiobutton','String',lang_var{main03},...
    'units','norm','Position',[0.3 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_yscale_input1,'BackgroundColor','white');
function callbk_panel_xyaxis_yscale_input1(source,eventdata)
    saveControls()
    redrawPreview()
end
handles.panel_xyaxis_yscale_input2 = uicontrol('Parent',handles.bg6,'Style','radiobutton','String',lang_var{main04},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_xyaxis_yscale_input2,'BackgroundColor','white');
function callbk_panel_xyaxis_yscale_input2(source,eventdata)
    saveControls()
    redrawPreview()
end

%%  Line spec
handles.panel_lspec = uipanel(h_PlotPro2DLineGUI,'Title',lang_var{plt29},'FontSize',12,...
    'Position',[0.67 0.5 0.28 0.32],'BackgroundColor','white','FontWeight','bold');
% Line plot
handles.panel_lspec_lineplot_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt30},...
    'units','norm','Position',[0.1 0.7 0.3 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');

linePlotList = {'line';'stairs';'errorbar';'area'};
handles.panel_lspec_lineplot_input = uicontrol('Parent',handles.panel_lspec,'Style','pop','String',linePlotList,...
    'units','norm','Position',[0.5 0.725 0.4 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'Callback',@callbk_panel_lspec_lineplot_input,'BackgroundColor','white');
function callbk_panel_lspec_lineplot_input(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

% Line style
handles.panel_lspec_linestyle_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt31},...
    'units','norm','Position',[0.1 0.5 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
lineStyleList = {'-';'--';':';'-.';'none'};
handles.panel_lspec_linestyle_input = uicontrol('Parent',handles.panel_lspec,'Style','pop','String',lineStyleList,...
    'units','norm','Position',[0.5 0.525 0.4 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_lspec_linestyle_input,'BackgroundColor','white');
function callbk_panel_lspec_linestyle_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% Line width
handles.panel_lspec_linewidth_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt32},...
    'units','norm','Position',[0.1 0.3 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
lineWidthList = {'0.1';'0.2';'0.3';'0.4';'0.5';'0.7';'1';'1.5';'2';'3';'4';'5';'6';'7';'8';'9';'10';'12';'15';'20';'25';'30';'40';'50';'60';'70';'80';'100';'120'};
handles.panel_lspec_linewidth_input = uicontrol('Parent',handles.panel_lspec,'Style','pop','String',lineWidthList,...
    'units','norm','Position',[0.5 0.325 0.4 0.1],'Value',9,...
    'FontSize',11,'Callback',@callbk_panel_lspec_linewidth_input,'BackgroundColor','white');
function callbk_panel_lspec_linewidth_input(source,eventdata)
    saveControls()
    redrawPreview()
end

%% stairs
% pad edge
handles.panel_lspec_stairs_extend_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt35},...
    'units','norm','Position',[0.05 0.15 0.2 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'BackgroundColor','white');
handles.panel_lspec_stairs_input1 = uicontrol('Parent',handles.panel_lspec,'Style','edit','String','',...
    'units','norm','Position',[0.25 0.17 0.15 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_lspec_stairs_input1,'BackgroundColor','white');
function callbk_panel_lspec_stairs_input1(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

handles.panel_lspec_stairs_extend_text2 = uicontrol('Parent',handles.panel_lspec,'Style','text','String','-',...
    'units','norm','Position',[0.4 0.17 0.02 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'BackgroundColor','white');

handles.panel_lspec_stairs_input2 = uicontrol('Parent',handles.panel_lspec,'Style','edit','String','',...
    'units','norm','Position',[0.42 0.17 0.15 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_lspec_stairs_input2,'BackgroundColor','white');
function callbk_panel_lspec_stairs_input2(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

% stairs direction
handles.panel_lspec_stairsDir = uicontrol('Parent',handles.panel_lspec,'Style','pushbutton','String',[lang_var{plt26},'-->'],...
    'units','norm','Position',[0.6 0.17 0.3 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_lspec_stairsDir,'BackgroundColor','white');

% update stairs direction
function callbk_panel_lspec_stairsDir(source,eventdata)
    if strcmp(get(handles.panel_lspec_stairsDir,'String'), [lang_var{plt26},'-->'])
        set(handles.panel_lspec_stairsDir,'String',['<--',lang_var{plt26}])
    else
        set(handles.panel_lspec_stairsDir,'String',[lang_var{plt26},'-->'])
    end
    saveControls()
    redrawPreview()
end
%% errorbar capsize
handles.panel_lspec_capsize_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt36},...
    'units','norm','Position',[0.1 0.17 0.3 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'BackgroundColor','white');
handles.panel_lspec_capsize_input = uicontrol('Parent',handles.panel_lspec,'Style','edit','String','6',...
    'units','norm','Position',[0.5 0.17 0.4 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_lspec_capsize_input,'BackgroundColor','white');
function callbk_panel_lspec_capsize_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% Line color
handles.panel_lspec_linecolor_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt33},...
    'units','norm','Position',[0.1 0.1 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');

for i=1:7
    lineColorList{i,:}=mat2str(handles.c_map0(i,:));
end

handles.panel_lspec_linecolor_input = uicontrol('Parent',handles.panel_lspec,'Style','pushbutton',...
    'units','norm','Position',[0.5 0.125 0.4 0.1],'Value',1,'Visible','on','String',handles.selecttext,...
    'FontSize',11,'Callback',@callbk_panel_lspec_linecolor_input,'BackgroundColor',lineColorList{1,:});

%% area plot: face color
handles.panel_lspec_areaFaceColor_input = uicontrol('Parent',handles.panel_lspec,'Style','pushbutton','String',lang_var{plt38},...
    'units','norm','Position',[0.1 0.04 0.3 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_lspec_areaFaceColor_input,'BackgroundColor',lineColorList{1,:});

% base value for area plot
handles.panel_lspec_basevalue_text = uicontrol('Parent',handles.panel_lspec,'Style','text','String',lang_var{plt37},...
    'units','norm','Position',[0.1 0.17 0.3 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'BackgroundColor','white');
handles.panel_lspec_basevalu_input = uicontrol('Parent',handles.panel_lspec,'Style','edit','String','0',...
    'units','norm','Position',[0.5 0.17 0.4 0.1],'Value',1,'Visible','off',...
    'FontSize',11,'Callback',@callbk_panel_lspec_basevalu_input,'BackgroundColor','white');
function callbk_panel_lspec_basevalu_input(source,eventdata)
    saveControls()
    redrawPreview()
end

%% Marker spec
handles.panel_mspec = uipanel(h_PlotPro2DLineGUI,'Title',lang_var{plt40},'FontSize',12,...
    'Position',[0.67 0.05 0.28 0.42],'BackgroundColor','white','FontWeight','bold');
[~, main30] = ismember('main30',lang_id); % yes
[~, main31] = ismember('main31',lang_id); % no
% Marker show
handles.bg10 = uibuttongroup('Parent',handles.panel_mspec,'Position',[0.05 0.8 0.9 0.15],...
    'Title',lang_var{plt41},'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_mspec_markershow_input1 = uicontrol('Parent',handles.bg10,'Style','radiobutton','String',lang_var{main30},...
    'units','norm','Position',[0.2 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markershow_input1,'BackgroundColor','white');
function callbk_panel_mspec_markershow_input1(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
handles.panel_mspec_markershow_input2 = uicontrol('Parent',handles.bg10,'Style','radiobutton','String',lang_var{main31},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markershow_input2,'BackgroundColor','white');
function callbk_panel_mspec_markershow_input2(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

% Marker edge show
handles.bg11 = uibuttongroup('Parent',handles.panel_mspec,'Position',[0.05 0.65 0.9 0.15],...
    'Title',lang_var{plt42},'FontSize',12,'units','norm',...
    'HandleVisibility','off','BackgroundColor','white');
handles.panel_mspec_markeredgeshow_input1 = uicontrol('Parent',handles.bg11,'Style','radiobutton','String',lang_var{main30},...
    'units','norm','Position',[0.2 0.05 0.3 0.9],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markeredgeshow_input1,'BackgroundColor','white');
function callbk_panel_mspec_markeredgeshow_input1(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
handles.panel_mspec_markeredgeshow_input2 = uicontrol('Parent',handles.bg11,'Style','radiobutton','String',lang_var{main31},...
    'units','norm','Position',[0.6 0.05 0.3 0.9],'Value',0,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markeredgeshow_input2,'BackgroundColor','white');
function callbk_panel_mspec_markeredgeshow_input2(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end

% Marker style
handles.panel_mspec_markerstyle_text = uicontrol('Parent',handles.panel_mspec,'Style','text','String',lang_var{plt43},...
    'units','norm','Position',[0.1 0.5 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
markerStyleList = {'none';'o';'+';'*';'x';'-';'|';'square';'diamond';'^';'v';'>';'<';'pentagram';'hexagram'};
handles.panel_mspec_markerstyle_input = uicontrol('Parent',handles.panel_mspec,'Style','pop','String',markerStyleList,...
    'units','norm','Position',[0.5 0.5 0.4 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markerstyle_input,'BackgroundColor','white');
function callbk_panel_mspec_markerstyle_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% Marker size
handles.panel_mspec_markersize_text = uicontrol('Parent',handles.panel_mspec,'Style','text','String',lang_var{plt44},...
    'units','norm','Position',[0.1 0.35 0.3 0.1],'Value',1,...
    'FontSize',11,'BackgroundColor','white');
% markerSizeList = {'0.1';'0.2';'0.3';'0.4';'0.5';'0.7';'1';'1.5';'2';'3';'4';'5';'6';'7';'8';'9';'10';'12';'15';'20';'25';'30';'40';'50';'60';'70';'80';'100';'120'};
% handles.panel_mspec_markersize_input = uicontrol('Parent',handles.panel_mspec,'Style','pop','String',markerSizeList,...
handles.panel_mspec_markersize_input = uicontrol('Parent',handles.panel_mspec,'Style','edit','String','50',...
    'units','norm','Position',[0.5 0.375 0.4 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markersize_input,'BackgroundColor','white');
function callbk_panel_mspec_markersize_input(source,eventdata)
    saveControls()
    redrawPreview()
end

% alpha
handles.panel_mspec_markeralpha_text = uicontrol('Parent',handles.panel_mspec,'Style','text','String',[lang_var{plt45},' 50%'],...
    'units','norm','Position',[0.1 0.2 0.3 0.1],'Value',1,'FontWeight','bold','ForegroundColor',textcolor,...
    'FontSize',11,'BackgroundColor','white');
handles.panel_mspec_markeralpha_input = uicontrol('Parent',handles.panel_mspec,'Style','slider',...
    'units','norm','Position',[0.4 0.2 0.45 0.1],'Value',0.5,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markeralpha_input);
function callbk_panel_mspec_markeralpha_input(source,eventdata)
    saveControls()
    syncControls()
    redrawPreview()
end
% Marker face color
handles.panel_mspec_markerfacecolor_input = uicontrol('Parent',handles.panel_mspec,'Style','pushbutton','String',lang_var{plt38},...
    'units','norm','Position',[0.1 0.075 0.3 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markerfacecolor_input,'BackgroundColor',lineColorList{1,:});
% Marker edge color
handles.panel_mspec_markeredgeshow_input = uicontrol('Parent',handles.panel_mspec,'Style','pushbutton','String',lang_var{plt39},...
    'units','norm','Position',[0.6 0.075 0.3 0.1],'Value',1,...
    'FontSize',11,'Callback',@callbk_panel_mspec_markeredgeshow_input,'BackgroundColor',lineColorList{1,:});

%% Plot state and data selector
ctx = varargin{1};
paths = ctx.plot_s(1:ctx.nplot);
handles.plot_s = cellfun(@(p)strrep2(p,'<HTML><FONT color="blue">','</FONT></HTML>'), ...
    paths,'UniformOutput',false);
handles.plot_list_ext = cell(size(paths));
sources = cell(size(paths));
for n = 1:numel(paths)
    [~,stem,ext] = fileparts(handles.plot_s{n});
    handles.plot_list_ext{n} = [stem,ext];
    try
        val = load(handles.plot_s{n});
        if isnumeric(val) && ismatrix(val) && isreal(val) && ~isempty(val)
            sources{n} = val;
        else
            warning('Acycle:PlotProData','File has no real numeric data: %s',handles.plot_s{n});
        end
    catch problem
        warning('Acycle:PlotProData','Cannot read %s: %s',handles.plot_s{n},problem.message);
    end
end

[~, main57] = ismember('main57',lang_id);
handles.FigNameText = ['Acycle: ',lang_var{menu41},' ',lang_var{main57}];
if lang_choice == 0
    handles.FigNameText = 'Acycle: Plot Pro Preview';
end
handles.plotpro2dfig = [];
handles.plotpro2dFigTable = [];
tableDisplay = [];
set(handles.panel_datapanel_data_input,'String',handles.plot_list_ext,'Value',1);
set(handles.panel_datapanel_full_input,'TooltipString','Rows, columns. For example: 1,2 for two panels side by side.');
set(handles.panel_datapanel_x_input,'TooltipString','Enter a column number, or 0 for sample numbers.');
set(handles.panel_datapanel_y_input,'TooltipString','Enter columns such as 2,3. Clear to remove this file from the selected panel.');
for box = [handles.panel_xyaxis_xlim_low_input,handles.panel_xyaxis_xlim_high_input, ...
           handles.panel_xyaxis_ylim_low_input,handles.panel_xyaxis_ylim_high_input]
    set(box,'TooltipString','Enter a limit, or clear the field for automatic limits.');
end

seed = readtable('PlotAdvSettingSeed.xlsx');
for key = {'x_axis_file','y_axis_file','title','xlabel','ylabel','legend_text','fontname'}
    seed.(key{1}) = string(seed.(key{1}));
end
for key = {'line_color','marker_face_color','marker_edge_color','area_facecolor'}
    raw = seed.(key{1});
    if iscell(raw), raw = raw{1}; end
    if ~isnumeric(raw)
        raw = sscanf(regexprep(char(raw),'[\[\],]',' '),'%f').';
    end
    seed.(key{1}) = {reshape(raw,1,3)};
end
unitLabels = {'Unit','Depth','Time'};
unitLabel = unitLabels{min(3,max(1,ctx.unit_type+1))};
if lang_choice > 0 && ~handles.main_unit_selection
    unitKeys = {'main34','main23','main21'};
    [found,idx] = ismember(unitKeys{min(3,max(1,ctx.unit_type+1))},lang_id);
    if found, unitLabel = lang_var{idx}; end
end
seed.xlabel = string(sprintf('%s (%s)',unitLabel,ctx.unit));
panelFields = {'title','xlabel','ylabel','legend','legend_box','fontname', ...
    'fontsize','fontweight','fontangle','xminortick','yminortick','xdir','ydir', ...
    'xscale','yscale','grid','swap_xy'};
panelSeed = seed(:,panelFields);
panelSeed.title = "";
panelOptions = panelSeed;
plotShape = [1 1];
manualLimits = nan(1,4);   % NaN pair = the panel derives that axis from its data.
actualLimits = [0 1 0 1];
PlotAdvSetting = seed([],:);
nextID = 1;

if ~isempty(sources{1})
    addSeries(1,1,double(size(sources{1},2)>1),min(2,size(sources{1},2)));
end
updateDataChooser(true);
redrawPreview();
syncControls();

    function p = currentPanel()
        p = get(handles.panel_datapanel_set_input,'Value');
    end

    function s = currentSource()
        s = get(handles.panel_datapanel_data_input,'Value');
    end

    function match = sourceRows(p,s)
        key = string(handles.plot_list_ext{s});
        match = PlotAdvSetting.panel_i == p & ...
            PlotAdvSetting.x_axis_file == key & PlotAdvSetting.y_axis_file == key;
    end

    function id = activeID()
        box = handles.panel_datapanel_y_i_input;
        ids = get(box,'UserData');
        i = get(box,'Value');
        id = 0;
        if isscalar(i) && i >= 1 && i <= numel(ids)
            id = ids(i);
        end
    end

    function row = selectedRow()
        row = find(PlotAdvSetting.ID == activeID() & ...
            PlotAdvSetting.panel_i == currentPanel(),1);
    end

    function syncControls()
        p = currentPanel();
        ids = PlotAdvSetting.ID(PlotAdvSetting.panel_i == p);
        pick = find(ids == activeID(),1);
        if isempty(pick), pick = 1; end
        box = handles.panel_datapanel_y_i_input;
        if isempty(ids)
            set(box,'Value',1,'String',{' '},'UserData',[]);
        else
            panelRows = PlotAdvSetting.panel_i == p;
            labels = PlotAdvSetting.y_axis_file(panelRows) + ...
                " " + string(PlotAdvSetting.y_axis_col(panelRows));
            set(box,'Value',1,'String',cellstr(labels),'UserData',ids);
            set(box,'Value',pick);
        end
        row = selectedRow();
        UpdatePlotPro2DLineGUI(handles,PlotAdvSetting(row,:),panelOptions(p,:));
        updateLimitFields();
    end

    function updateLimitFields()
        p = currentPanel();
        fields = [handles.panel_xyaxis_xlim_low_input,handles.panel_xyaxis_xlim_high_input, ...
            handles.panel_xyaxis_ylim_low_input,handles.panel_xyaxis_ylim_high_input];
        for j = 1:numel(fields)
            set(fields(j),'String',num2str(actualLimits(p,j),'%.17g'));
        end
    end

    function saveControls()
        p = currentPanel();
        [PlotAdvSetting,panelOptions(p,:)] = UpdatePlotPro2DLineTable( ...
            handles,PlotAdvSetting,selectedRow(),panelOptions(p,:));
    end

    function saveManualLimits(source)
        p = currentPanel();
        manualLimits(p,:) = UpdatePlotPro2DLineTableXYLim( ...
            handles,source,manualLimits(p,:));
    end

    function redrawPreview()
        [handles.plotpro2dfig,PlotAdvSetting,actualLimits] = UpdatePlotPro2DLinePlot( ...
            handles,PlotAdvSetting,panelOptions,plotShape,manualLimits,sources);
        updateLimitFields();
        figure(h_PlotPro2DLineGUI);
    end

    function updateDataChooser(showTable)
        s = currentSource();
        rows = sourceRows(currentPanel(),s);
        if any(rows)
            idx = find(rows,1);
            xColumn = PlotAdvSetting.x_axis_col(idx);
            yColumns = strjoin(string(PlotAdvSetting.y_axis_col(rows)),',');
        else
            xColumn = double(size(sources{s},2)>1);
            yColumns = "";
        end
        set(handles.panel_datapanel_x_input,'String',num2str(xColumn));
        set(handles.panel_datapanel_y_input,'String',char(yColumns));
        if showTable
            if isempty(handles.plotpro2dFigTable) || ~isgraphics(handles.plotpro2dFigTable)
                handles.plotpro2dFigTable = uifigure('Units','normalized', ...
                    'Position',[0.62,0.75,0.35,0.2],'Color','white');
                tableDisplay = uitable(handles.plotpro2dFigTable,'Units','normalized', ...
                    'Position',[0.02,0.02,0.96,0.96]);
            end
            handles.plotpro2dFigTable.Name = handles.plot_list_ext{s};
            tableDisplay.Data = sources{s};
        end
    end

    function addSeries(panel,s,xColumn,yColumn)
        item = seed;
        item.ID = nextID;
        nextID = nextID + 1;
        item.panel_i = panel;
        item.panel_nrow = plotShape(1);
        item.panel_ncol = plotShape(2);
        item.x_axis_file = string(handles.plot_list_ext{s});
        item.y_axis_file = item.x_axis_file;
        item.x_axis_col = xColumn;
        item.y_axis_col = yColumn;
        item.legend_text = item.y_axis_file + " " + string(yColumn);
        usedColors = PlotAdvSetting.line_color(PlotAdvSetting.panel_i == panel);
        palette = handles.c_map0;
        color = palette(1,:);
        for idx = 1:size(palette,1)
            color = palette(idx,:);
            if ~any(cellfun(@(c)isequal(c,color),usedColors)), break; end
        end
        item.line_color = {color};
        item.marker_face_color = {color};
        item.marker_edge_color = {color};
        if strlength(panelOptions.title(panel)) == 0
            [~,stem] = fileparts(handles.plot_list_ext{s});
            panelOptions.title(panel) = string(stem);
        end
        PlotAdvSetting = [PlotAdvSetting;item];
    end

    function n = numbers(input)
        input = strtrim(input);
        if isempty(input)
            n = [];
        else
            n = str2double(regexp(input,'[,;\s]+','split'));
        end
    end

    function callbk_panel_datapanel_full_input(source,eventdata)
        dims = numbers(get(source,'String'));
        if numel(dims) ~= 2 || ~isreal(dims) || ...
                any(~isfinite(dims) | dims ~= fix(dims) | dims < 1)
            warndlg('Enter the number of rows and columns as two positive integers, for example 1,2.','Plot Pro layout');
            set(source,'String',sprintf('%d,%d',plotShape));
            return
        end
        plotShape = dims;
        count = prod(dims);
        if height(panelOptions) < count
            add = count-height(panelOptions);
            panelOptions = [panelOptions;panelSeed(ones(1,add),:)];
            manualLimits = [manualLimits;nan(add,4)];
        end
        p = min(currentPanel(),count);
        set(handles.panel_datapanel_set_input,'Value',1, ...
            'String',cellstr(string(1:count)));
        set(handles.panel_datapanel_set_input,'Value',p);
        updateDataChooser(false);
        redrawPreview();
        syncControls();
    end

    function callbk_panel_datapanel_set_input(source,eventdata)
        sameFile = sourceRows(currentPanel(),currentSource());
        if ~any(sameFile)
            first = find(PlotAdvSetting.panel_i == currentPanel(),1);
            if ~isempty(first)
                idx = find(strcmp(PlotAdvSetting.y_axis_file(first),handles.plot_list_ext),1);
                set(handles.panel_datapanel_data_input,'Value',idx);
            end
        end
        updateDataChooser(true);
        syncControls();
    end

    function callbk_panel_datapanel_data_input(source,eventdata)
        updateDataChooser(true);
        syncControls();
    end

    function callbk_panel_datapanel_x_input(source,eventdata)
        s = currentSource();
        value = str2double(get(source,'String'));
        if ~(isreal(value) && isfinite(value) && value == fix(value) && ...
                value >= 0 && value <= size(sources{s},2))
            warndlg('Enter a valid X column number, or 0 to use sample numbers.','Plot Pro columns');
            updateDataChooser(false);
            return
        end
        rows = sourceRows(currentPanel(),s);
        % X is shared by the file's Y columns within this panel. Changing
        % just X keeps their IDs and original styles intact.
        PlotAdvSetting.x_axis_col(rows) = value;
        redrawPreview();
        syncControls();
    end

    function callbk_panel_datapanel_y_input(source,eventdata)
        p = currentPanel();
        s = currentSource();
        request = numbers(get(source,'String'));
        xCol = str2double(get(handles.panel_datapanel_x_input,'String'));
        nCols = size(sources{s},2);
        if ~isreal(request) || any(~isfinite(request) | request ~= fix(request) | ...
                request < 1 | request > nCols) || ...
                ~(isreal(xCol) && isfinite(xCol) && xCol == fix(xCol) && xCol >= 0 && xCol <= nCols)
            warndlg('Enter valid Y column numbers (for example 2,3), or clear the field to remove this file from the panel.','Plot Pro columns');
            updateDataChooser(false);
            return
        end
        request = unique(request,'stable');
        sameFile = sourceRows(p,s);
        PlotAdvSetting(sameFile & ~ismember(PlotAdvSetting.y_axis_col,request),:) = [];
        sameFile = sourceRows(p,s);
        % Do not reassign a surviving row to another Y column or reset any
        % colors. Append genuinely new rows in the order the user entered.
        PlotAdvSetting.x_axis_col(sameFile) = xCol;
        present = PlotAdvSetting.y_axis_col(sameFile);
        for yCol = request
            if ~ismember(yCol,present)
                addSeries(p,s,xCol,yCol);
            end
        end
        updateDataChooser(false);
        redrawPreview();
        syncControls();
    end

    function callbk_panel_datapanel_y_i_input(source,eventdata)
        syncControls();
    end

    function callbk_panel_font_title_input(source,eventdata)
        saveControls();
        redrawPreview();
    end

    function callbk_panel_font_legend_input(source,eventdata)
        saveControls();
        syncControls();
        redrawPreview();
    end

    function selectColor(source)
        if isempty(selectedRow()), return; end
        value = uisetcolor(get(source,'BackgroundColor'),handles.selectcolortext);
        if isnumeric(value) && numel(value) == 3
            set(source,'BackgroundColor',value);
            saveControls();
            redrawPreview();
        end
    end

    function callbk_panel_lspec_linecolor_input(source,eventdata)
        selectColor(source);
    end

    function callbk_panel_lspec_areaFaceColor_input(source,eventdata)
        selectColor(source);
    end

    function callbk_panel_mspec_markerfacecolor_input(source,eventdata)
        selectColor(source);
    end

    function callbk_panel_mspec_markeredgeshow_input(source,eventdata)
        selectColor(source);
    end
end
