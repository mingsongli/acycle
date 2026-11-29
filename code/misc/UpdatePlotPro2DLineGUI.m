function UpdatePlotPro2DLineGUI(h,row,panel)
% Sync panel settings once and style controls from the stable selected row.
set(h.panel_font_title_input,'String',char(panel.title));
set(h.panel_xyaxis_xlabel_input,'String',char(panel.xlabel));
set(h.panel_xyaxis_ylabel_input,'String',char(panel.ylabel));
set(h.panel_font_legend_input,'Value',panel.legend);
set(h.panel_font_legendbox_input,'Value',panel.legend_box,'Enable',onOff(panel.legend));
choose(h.panel_font_fontname_input,panel.fontname);
set(h.panel_font_fontsize_input,'String',num2str(panel.fontsize));
selectRadio(h.panel_font_fontwt_input1,h.panel_font_fontwt_input2,~panel.fontweight);
selectRadio(h.panel_font_fontangle_input1,h.panel_font_fontangle_input2,~panel.fontangle);
selectRadio(h.panel_xyaxis_xminortick_input1,h.panel_xyaxis_xminortick_input2,panel.xminortick);
selectRadio(h.panel_xyaxis_yminortick_input1,h.panel_xyaxis_yminortick_input2,panel.yminortick);
selectRadio(h.panel_xyaxis_grid1,h.panel_xyaxis_grid2,panel.grid);
selectRadio(h.panel_xyaxis_xdir_input1,h.panel_xyaxis_xdir_input2,panel.xdir);
selectRadio(h.panel_xyaxis_ydir_input1,h.panel_xyaxis_ydir_input2,panel.ydir);
selectRadio(h.panel_xyaxis_xscale_input1,h.panel_xyaxis_xscale_input2,panel.xscale);
selectRadio(h.panel_xyaxis_yscale_input1,h.panel_xyaxis_yscale_input2,panel.yscale);
selectRadio(h.panel_xyaxis_swap1,h.panel_xyaxis_swap2,~panel.swap_xy);

exists = ~isempty(row);
isError = exists && strcmp(row.line_plot{1},'errorbar');
isArea = exists && strcmp(row.line_plot{1},'area');
isStairs = exists && strcmp(row.line_plot{1},'stairs');
mark = exists && (row.marker_face_show || row.marker_edge_show);
set(h.panel_font_legend_text,'Enable',onOff(exists && panel.legend));
set([h.panel_lspec_lineplot_input,h.panel_lspec_linestyle_input, ...
     h.panel_lspec_linewidth_input,h.panel_lspec_linecolor_input, ...
     h.panel_mspec_markershow_input1,h.panel_mspec_markershow_input2, ...
     h.panel_mspec_markeredgeshow_input1,h.panel_mspec_markeredgeshow_input2], ...
    'Enable',onOff(exists));
set([h.panel_mspec_markerstyle_input,h.panel_mspec_markersize_input, ...
     h.panel_mspec_markerfacecolor_input,h.panel_mspec_markeredgeshow_input], ...
    'Enable',onOff(mark));
set(h.panel_mspec_markeralpha_input,'Enable',onOff(mark || isArea || isError));
set([h.panel_lspec_capsize_text,h.panel_lspec_capsize_input],'Visible',onOff(isError));
set([h.panel_lspec_basevalue_text,h.panel_lspec_basevalu_input, ...
     h.panel_lspec_areaFaceColor_input],'Visible',onOff(isArea));
set([h.panel_lspec_stairs_extend_text,h.panel_lspec_stairs_extend_text2, ...
     h.panel_lspec_stairs_input1,h.panel_lspec_stairs_input2,h.panel_lspec_stairsDir], ...
    'Visible',onOff(isStairs));
set(h.panel_lspec_linecolor_text,'Visible',onOff(~isArea));
if isArea
    set(h.panel_lspec_linecolor_input,'Position',[0.6 0.04 0.3 0.1], ...
        'String',h.edgetext);
elseif isError || isStairs
    set(h.panel_lspec_linecolor_text,'Position',[0.1 0.01 0.3 0.08]);
    set(h.panel_lspec_linecolor_input,'Position',[0.5 0.01 0.4 0.1], ...
        'String',h.selecttext);
else
    set(h.panel_lspec_linecolor_text,'Position',[0.1 0.1 0.3 0.1]);
    set(h.panel_lspec_linecolor_input,'Position',[0.5 0.125 0.4 0.1], ...
        'String',h.selecttext);
end
if isError
    set(h.panel_datapanel_x_text,'String','x','Position',[0.02 0.12 0.05 0.3]);
    set(h.panel_datapanel_x_input,'Position',[0.07 0.2 0.05 0.3]);
    set(h.panel_datapanel_y_text,'String','y','Position',[0.32 0.12 0.05 0.3]);
    set(h.panel_datapanel_y_input,'Position',[0.37 0.2 0.05 0.3]);
    set(h.panel_datapanel_y_i_text,'Position',[0.62 0.12 0.1 0.3]);
    set(h.panel_datapanel_y_i_input,'Position',[0.72 0.12 0.24 0.3]);
else
    set(h.panel_datapanel_x_text,'String','x','Position',[0.02 0.12 0.1 0.3]);
    set(h.panel_datapanel_x_input,'Position',[0.12 0.2 0.1 0.3]);
    set(h.panel_datapanel_y_text,'String','y','Position',[0.25 0.12 0.1 0.3]);
    set(h.panel_datapanel_y_input,'Position',[0.35 0.2 0.1 0.3]);
    set(h.panel_datapanel_y_i_text,'Position',[0.46 0.12 0.1 0.3]);
    set(h.panel_datapanel_y_i_input,'Position',[0.56 0.12 0.4 0.3]);
end

names = {'xneg','xpos','yneg','ypos'};
fields = {'errorxneg','errorxpos','erroryneg','errorypos'};
for j = 1:numel(fields)
    box = h.(['panel_datapanel_',names{j},'_chk']);
    edit = h.(['panel_datapanel_',names{j},'_input']);
    col = 0;
    if exists, col = row.(fields{j}); end
    set(box,'Visible',onOff(isError),'Value',col ~= 0);
    set(edit,'Visible',onOff(isError),'Enable',onOff(col ~= 0),'String','');
    if col > 0, set(edit,'String',num2str(col)); end
end
if ~exists
    set(h.panel_font_legend_text,'String','');
    return
end

set(h.panel_font_legend_text,'String',char(row.legend_text));
choose(h.panel_lspec_lineplot_input,row.line_plot{1});
choose(h.panel_lspec_linestyle_input,row.line_style{1});
choose(h.panel_lspec_linewidth_input,num2str(row.line_width));
set(h.panel_lspec_linecolor_input,'BackgroundColor',row.line_color{1});
set(h.panel_lspec_areaFaceColor_input,'BackgroundColor',row.area_facecolor{1});
set(h.panel_lspec_basevalu_input,'String',num2str(row.area_basevalue,'%.17g'));
set(h.panel_lspec_capsize_input,'String',num2str(row.errorcapsize));
set(h.panel_lspec_stairs_input1,'String',edgeText(row.stairsEdge1));
set(h.panel_lspec_stairs_input2,'String',edgeText(row.stairsEdge2));
idx = find(strcmp('plt26',h.lang_id),1);
direction = h.lang_var{idx};
if row.stairsDir
    set(h.panel_lspec_stairsDir,'String',[direction,'-->']);
else
    set(h.panel_lspec_stairsDir,'String',['<--',direction]);
end
selectRadio(h.panel_mspec_markershow_input1,h.panel_mspec_markershow_input2,row.marker_face_show);
selectRadio(h.panel_mspec_markeredgeshow_input1,h.panel_mspec_markeredgeshow_input2,row.marker_edge_show);
choose(h.panel_mspec_markerstyle_input,row.marker_style{1});
set(h.panel_mspec_markersize_input,'String',num2str(row.marker_size));
set(h.panel_mspec_markeralpha_input,'Value',row.marker_alpha);
set(h.panel_mspec_markeralpha_text,'String',[h.alphatext,' ',num2str(100*row.marker_alpha,'%.0f'),'%']);
set(h.panel_mspec_markerfacecolor_input,'BackgroundColor',row.marker_face_color{1});
set(h.panel_mspec_markeredgeshow_input,'BackgroundColor',row.marker_edge_color{1});
end

function choose(control,value)
idx = find(strcmp(get(control,'String'),value),1);
if ~isempty(idx), set(control,'Value',idx); end
end

function selectRadio(first,second,selectFirst)
if selectFirst
    set(first.Parent,'SelectedObject',first);
else
    set(first.Parent,'SelectedObject',second);
end
end

function value = onOff(flag)
if flag, value = 'on'; else, value = 'off'; end
end

function s = edgeText(x)
if isfinite(x) && abs(x) < 1e36, s = num2str(x,'%.17g'); else, s = ''; end
end
