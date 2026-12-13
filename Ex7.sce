clc;
clear;


function y = linear_conv_fft(x, h)
    L = length(x);
    M = length(h);
    N = L + M - 1;

    x_pad = [x zeros(1, N-L)];
    h_pad = [h zeros(1, N-M)];

    X = fft(x_pad);
    H = fft(h_pad);

    Y = X .* H;

    y = real(ifft(Y));
endfunction

x = [1 2 3 4];
h = [1 2 1];

y_fft = linear_conv_fft(x, h);
y_conv = conv(x, h);

disp(y_fft, "Result using FFT:");
disp(y_conv, "Result using conv:");
disp(max(abs(y_fft-y_conv)), "Maximum error:");
