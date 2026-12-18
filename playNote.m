function playNote(f)

    fs = 44100;
    t = (0:round(0.8*fs)-1)/fs;

    y = (sin(2*pi*f*t) ...
        + 0.5*sin(4*pi*f*t) ...
        + 0.25*sin(6*pi*f*t)) .* exp(-6*t);

    attack = min(t/0.005,1);
    release = min((t(end)-t)/0.03,1);

    y = 0.9*y.*attack.*release;

    drive = 5;
    y = tanh(drive*y);

    delay = round(0.45*fs);

    y = ([y zeros(1,delay)] ...
        + 0.8*[zeros(1,delay) y])/1.8;

    tr = 0:1/fs:0.8;

    ir = randn(size(tr)).*exp(-7*tr);
    ir = ir/sqrt(sum(ir.^2));

    N = length(y)+length(ir)-1;

    wet = real(ifft(fft(y,N).*fft(ir,N)));

    y = [y zeros(1,length(ir)-1)] + 0.3*wet;

    y = 0.9*y/max(abs(y));

    sound(y,fs);

end
