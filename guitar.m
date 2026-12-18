function guitar(brickObj,positions)

    distanceSensor = brickObj.sensor4;
    touchSensor = brickObj.sensor1;

    freq = [220.00 261.63 293.66 329.63 ...
            392.00 440.00 523.25 587.33];

    names = {'A3','C4','D4','E4', ...
             'G4','A4','C5','D5'};

    if nargin < 2
        positions = calibrateGuitar(distanceSensor);
    end

    if numel(positions) ~= numel(freq) || ...
        any(~isfinite(positions)) || ...
        positions(1) == positions(end)
        error('Invalid calibration.');
    end

    lastPressed = touchSensor.value ~= 0;

    disp('Ready to play. Press Ctrl+C to stop.');

    motor = brickObj.motorA;
    zeroangle = double(motor.tachoCount);

    while true

        pressed = touchSensor.value ~= 0;

        if pressed && ~lastPressed

            d = distanceSensor.value;
            n = getNote(d,positions);
            disp([d,n]);

            if n ~= 0

                angle = double(motor.tachoCount)-zeroangle;
                bend = max(-4,min(4,angle/16));
                f = round(freq(n)*power(2,bend/12));

                playNote(f);

                % brickObj.playTone(30,f,1000);

                fprintf('Note: %s | Distance: %.1f cm\n|angle:%.1f|freq:%d Hz\n', ...
                    names{n},d,angle,f);

            end

        end

        lastPressed = pressed;
        pause(0.03);

    end

end
