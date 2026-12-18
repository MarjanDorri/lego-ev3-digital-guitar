function positions = calibrateGuitar(sensor)

    input('Slider at A3, then press Enter: ','s');
    first = readPosition(sensor);

    input('Slider at D5, then press Enter: ','s');
    last = readPosition(sensor);

    if abs(last-first) < 1
        error('The two slider positions are too close.');
    end

    positions = linspace(first,last,8);

    if abs(last-first) < 14
        warning('Short slider range: notes may be difficult to separate.');
    end

    disp('Calibrated positions [cm]:');
    disp(positions);

end


function d = readPosition(sensor)

    values = zeros(1,5);

    for k = 1:5
        values(k) = sensor.value;
        pause(0.05);
    end

    valid = values(isfinite(values) ...
        & values >= 4.7 & values < 255);

    if numel(valid) < 3
        error('No reliable distance reading.');
    end

    d = median(valid);

end
