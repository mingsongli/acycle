function ranges = UpdatePlotPro2DLineTableXYLim(h,source,ranges)
% Store the selected panel's manual limits without touching series styles.
xFields = [h.panel_xyaxis_xlim_low_input,h.panel_xyaxis_xlim_high_input];
yFields = [h.panel_xyaxis_ylim_low_input,h.panel_xyaxis_ylim_high_input];
if any(source == xFields)
    fields = xFields;
    idx = 1:2;
else
    fields = yFields;
    idx = 3:4;
end
lo = strtrim(get(fields(1),'String'));
hi = strtrim(get(fields(2),'String'));
if isempty(lo) || isempty(hi)
    ranges(idx) = NaN;  % Either field can return this axis to auto.
    return
end
pair = str2double({lo,hi});
if isreal(pair) && all(isfinite(pair)) && pair(1) < pair(2)
    ranges(idx) = pair;
else
    warning('Acycle:PlotProLimits','Enter two finite, increasing axis limits.');
end
end
