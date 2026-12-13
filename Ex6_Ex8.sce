clear; clc;
// Hàm 1: Tính tích chập vòng bằng DFT (FFT/IFFT)
function y = cconv_dft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    if length(x) <> length(h) then
        error("Hai chuỗi phải có cùng độ dài!");
    end
    X = fft(x);
    H = fft(h);
    Y = X .* H;
    y = clean(ifft(Y));
endfunction
// Hàm 2: Tính tích chập vòng trực tiếp theo định nghĩa (không dùng DFT)
function y = cconv_direct(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    N = length(x);
    if N <> length(h) then
        error("Hai chuỗi phải có cùng độ dài!");
    end
    y = zeros(1, N);
    for n = 1:N
        acc = 0;
        for m = 1:N
            idx = pmodulo(n - m, N) + 1;
            acc = acc + x(m) * h(idx);
        end
        y(n) = acc;
    end
endfunction
// Test 1: Dùng lại dữ liệu của Exercise 4
g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y1_dft = cconv_dft(g, h);
y1_dir = cconv_direct(g, h);

disp("Kết quả Test 1 (DFT):", y1_dft);
disp("Kết quả Test 1 (Trực tiếp):", y1_dir);
disp("Sai số tuyệt đối lớn nhất (Test 1):", max(abs(y1_dft - y1_dir)));
// Test 2: Hai chuỗi ngẫu nhiên độ dài N = 8
x_rand = rand(1, 8);
h_rand = rand(1, 8);

y2_dft = cconv_dft(x_rand, h_rand);
y2_dir = cconv_direct(x_rand, h_rand);

disp("Sai số tuyệt đối lớn nhất (Test 2):", max(abs(y2_dft - y2_dir)));


// Exercise 8
x = rand(1, 126);
g = rand(1, 126);

// Method 1 (Chuẩn)
y1 = conv(x, g);

// Method 2 (Sai - N = 246 < 251)
y2 = real(ifft(fft([x zeros(1, 120)]) .* fft([g zeros(1, 120)])));

// Method 3 (Đúng - N = 251)
y3 = real(ifft(fft([x zeros(1, 125)]) .* fft([g zeros(1, 125)])));

// Method 4 (Đúng & tối ưu nhất - N = 256 = 2^8)
y4 = real(ifft(fft([x zeros(1, 130)]) .* fft([g zeros(1, 130)])));

disp("Sai số Method 2 (246 mẫu đầu):", max(abs(y1(1:246) - y2)));
disp("Sai số Method 3:", max(abs(y1 - y3)));
disp("Sai số Method 4 (251 mẫu đầu):", max(abs(y1 - y4(1:251))));
