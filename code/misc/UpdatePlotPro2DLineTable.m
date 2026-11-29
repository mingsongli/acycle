function [series,panel] = UpdatePlotPro2DLineTable(h,series,row,panel)
% Commit panel controls and only the series selected by its stable ID.
panel.title = string(get(h.panel_font_title_input,'String'));
panel.xlabel = string(get(h.panel_xyaxis_xlabel_input,'String'));
panel.ylabel = string(get(h.panel_xyaxis_ylabel_input,'String'));
panel.legend = get(h.panel_font_legend_input,'Value');
panel.legend_box = get(h.panel_font_legendbox_input,'Value');
panel.fontname = string(choice(h.panel_font_fontname_input));
newSize = str2double(get(h.panel_font_fontsize_input,'String'));
if isreal(newSize) && isfinite(newSize) && newSize > 0
    panel.fontsize = newSize;
else
    set(h.panel_font_fontsize_input,'String',num2str(panel.fontsize));
end
panel.fontweight = get(h.panel_font_fontwt_input2,'Value');
panel.fontangle = get(h.panel_font_fontangle_input2,'Value');
panel.xminortick = get(h.panel_xyaxis_xminortick_input1,'Value');
panel.yminortick = get(h.panel_xyaxis_yminortick_input1,'Value');
panel.grid = get(h.panel_xyaxis_grid1,'Value');
panel.xdir = get(h.panel_xyaxis_xdir_input1,'Value');
panel.ydir = get(h.panel_xyaxis_ydir_input1,'Value');
panel.xscale = get(h.panel_xyaxis_xscale_input1,'Value');
panel.yscale = get(h.panel_xyaxis_yscale_input1,'Value');
panel.swap_xy = get(h.panel_xyaxis_swap2,'Value');
if isempty(row)
    return
end

series.legend_text(row) = string(get(h.panel_font_legend_text,'String'));
series.line_plot{row} = choice(h.panel_lspec_lineplot_input);
series.line_style{row} = choice(h.panel_lspec_linestyle_input);
series.line_width(row) = str2double(choice(h.panel_lspec_linewidth_input));
series.line_color{row} = get(h.panel_lspec_linecolor_input,'BackgroundColor');
series.area_facecolor{row} = get(h.panel_lspec_areaFaceColor_input,'BackgroundColor');
series.marker_style{row} = choice(h.panel_mspec_markerstyle_input);
series.marker_face_show(row) = get(h.panel_mspec_markershow_input1,'Value');
series.marker_edge_show(row) = get(h.panel_mspec_markeredgeshow_input1,'Value');
series.marker_face_color{row} = get(h.panel_mspec_markerfacecolor_input,'BackgroundColor');
series.marker_edge_color{row} = get(h.panel_mspec_markeredgeshow_input,'BackgroundColor');
series.marker_alpha(row) = get(h.panel_mspec_markeralpha_input,'Value');
newSize = str2double(get(h.panel_mspec_markersize_input,'String'));
if isreal(newSize) && isfinite(newSize) && newSize > 0
    series.marker_size(row) = newSize;
else
    set(h.panel_mspec_markersize_input,'String',num2str(series.marker_size(row)));
end

switch series.line_plot{row}
    case 'stairs'
        series.stairsEdge1(row) = readScalar(h.panel_lspec_stairs_input1,NaN);
        series.stairsEdge2(row) = readScalar(h.panel_lspec_stairs_input2,NaN);
        series.stairsDir(row) = endsWith(get(h.panel_lspec_stairsDir,'String'),'-->');
    case 'area'
        series.area_basevalue(row) = readScalar(h.panel_lspec_basevalu_input, ...
            series.area_basevalue(row));
    case 'errorbar'
        series.errorcapsize(row) = max(0,readScalar(h.panel_lspec_capsize_input,6));
        names = {'xneg','xpos','yneg','ypos'};
        fields = {'errorxneg','errorxpos','erroryneg','errorypos'};
        for j = 1:numel(fields)
            checkbox = h.(['panel_datapanel_',names{j},'_chk']);
            if get(checkbox,'Value')
                col = readScalar(h.(['panel_datapanel_',names{j},'_input']),-1);
                % -1 means the box is checked, but no column was entered.
                if col < 1 || col ~= fix(col), col = -1; end
            else
                col = 0;
            end
            series.(fields{j})(row) = col;
        end
end
end

function value = choice(control)
items = get(control,'String');
value = char(string(items(get(control,'Value'))));
end

function value = readScalar(control,fallback)
value = str2double(get(control,'String'));
if ~isreal(value) || ~isfinite(value), value = fallback; end
end
