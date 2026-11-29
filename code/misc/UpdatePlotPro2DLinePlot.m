function [fig,series,actualLimits] = UpdatePlotPro2DLinePlot(h,series,panels,shape,manual,sources)
% Draw each panel from its current rows. A redraw also clears empty panels.
fig = h.plotpro2dfig;
if isempty(fig) || ~isgraphics(fig)
    fig = figure('Name',h.FigNameText,'NumberTitle','off','Color','white', ...
        'Units','normalized','Position',[0.62,0.2,0.35,0.5]);
else
    clf(fig);
end
nPanels = prod(shape);
actualLimits = repmat([0 1 0 1],nPanels,1);
series.panel_nrow(:) = shape(1);
series.panel_ncol(:) = shape(2);

for p = 1:nPanels
    ax = subplot(shape(1),shape(2),p,'Parent',fig);
    opts = panels(p,:);
    rows = find(series.panel_i == p).';
    for name = panels.Properties.VariableNames
        series.(name{1})(rows,:) = repmat(opts.(name{1}),numel(rows),1);
    end
    primary = gobjects(0,1);
    hold(ax,'on');
    for row = rows
        xIndex = find(strcmp(h.plot_list_ext,series.x_axis_file(row)),1);
        yIndex = find(strcmp(h.plot_list_ext,series.y_axis_file(row)),1);
        if isempty(xIndex) || isempty(yIndex) || isempty(sources{yIndex})
            continue
        end
        ys = sources{yIndex};
        y = ys(:,series.y_axis_col(row));
        if series.x_axis_col(row) == 0
            x = (1:numel(y)).';
        else
            x = sources{xIndex}(:,series.x_axis_col(row));
        end
        color = series.line_color{row};
        alpha = series.marker_alpha(row);
        switch series.line_plot{row}
            case 'stairs'
                left = series.stairsEdge1(row);
                right = series.stairsEdge2(row);
                if isfinite(left) && left < min(x)
                    x = [left;x]; y = [y(1);y];
                end
                if isfinite(right) && right < 1e36 && right > max(x)
                    x = [x;right]; y = [y;y(end)];
                end
                if series.stairsDir(row) == 0
                    x = flipud(x); y = flipud(y);
                end
                g = stairs(ax,x,y,'Color',color);
            case 'area'
                g = area(ax,x,y,series.area_basevalue(row), ...
                    'FaceColor',series.area_facecolor{row},'EdgeColor',color,'FaceAlpha',alpha);
            case 'errorbar'
                cols = [series.erroryneg(row),series.errorypos(row), ...
                    series.errorxneg(row),series.errorxpos(row)];
                deltas = nan(numel(y),4);
                for j = 1:4
                    if cols(j) > 0 && cols(j) <= size(ys,2)
                        deltas(:,j) = ys(:,cols(j));
                    end
                end
                g = errorbar(ax,x,y,deltas(:,1),deltas(:,2),deltas(:,3),deltas(:,4), ...
                    'Color',color,'CapSize',series.errorcapsize(row));
                % Retain available MATLAB errorbar transparency without
                % making the graph depend on undocumented graphics handles.
                try
                    if g.CapSize > 0 && ~isempty(g.Cap)
                        c = g.Cap.EdgeColorData;
                        set(g.Cap,'EdgeColorType','truecoloralpha', ...
                            'EdgeColorData',[c(1:3);uint8(255*alpha)]);
                    end
                    c = g.Line.ColorData;
                    set([g.Bar,g.Line],'ColorType','truecoloralpha', ...
                        'ColorData',[c(1:3);uint8(255*alpha)]);
                catch
                end
            otherwise
                g = plot(ax,x,y,'Color',color);
        end
        set(g,'LineStyle',series.line_style{row},'LineWidth',series.line_width(row), ...
            'DisplayName',char(series.legend_text(row)),'UserData',series.ID(row));
        primary(end+1,1) = g; %#ok<AGROW>
        if series.marker_face_show(row) || series.marker_edge_show(row)
            face = 'none';
            edge = 'none';
            if series.marker_face_show(row), face = series.marker_face_color{row}; end
            if series.marker_edge_show(row), edge = series.marker_edge_color{row}; end
            scatter(ax,x,y,series.marker_size(row),'Marker',series.marker_style{row}, ...
                'MarkerFaceColor',face,'MarkerEdgeColor',edge,'MarkerFaceAlpha',alpha, ...
                'HandleVisibility','off');
        end
    end
    hold(ax,'off');
    if ~isempty(primary)
        axis(ax,'tight');
    end
    xlabel(ax,opts.xlabel); ylabel(ax,opts.ylabel); title(ax,opts.title);
    set(ax,'XMinorTick',word(opts.xminortick,'on','off'), ...
        'YMinorTick',word(opts.yminortick,'on','off'), ...
        'XGrid',word(opts.grid,'on','off'),'YGrid',word(opts.grid,'on','off'), ...
        'XDir',word(opts.xdir,'normal','reverse'),'YDir',word(opts.ydir,'normal','reverse'), ...
        'FontName',opts.fontname,'FontSize',opts.fontsize, ...
        'FontWeight',word(opts.fontweight,'bold','normal'), ...
        'FontAngle',word(opts.fontangle,'italic','normal'), ...
        'XScale',word(opts.xscale,'linear','log'),'YScale',word(opts.yscale,'linear','log'));
    if opts.swap_xy, view(ax,[90 -90]); end
    % Apply user limits last; neither redraw nor a style edit can widen them.
    if all(isfinite(manual(p,1:2))), xlim(ax,manual(p,1:2)); end
    if all(isfinite(manual(p,3:4))), ylim(ax,manual(p,3:4)); end
    if opts.legend && ~isempty(primary)
        labels = cellstr(series.legend_text(rows));
        if numel(labels) ~= numel(primary)
            labels = arrayfun(@(g)char(g.DisplayName),primary,'UniformOutput',false);
        end
        lg = legend(ax,primary,labels,'Interpreter','none','AutoUpdate','off');
        lg.Box = word(opts.legend_box,'on','off');
    end
    actualLimits(p,:) = [ax.XLim,ax.YLim];
    series.xlim_low(rows) = ax.XLim(1); series.xlim_high(rows) = ax.XLim(2);
    series.ylim_low(rows) = ax.YLim(1); series.ylim_high(rows) = ax.YLim(2);
end
assignin('base','tbl',series);
end

function value = word(flag,yes,no)
if flag, value = yes; else, value = no; end
end
