function n = getNote(d,positions)

    n = 0;

    if ~isfinite(d) || d < 4.7 || d >= 255
        return;

    end

    step = abs(positions(2)-positions(1));

    if d < min(positions)-step/2 ...
        || d > max(positions)+step/2
        return;
    end

    [~,n] = min(abs(positions-d));

end
