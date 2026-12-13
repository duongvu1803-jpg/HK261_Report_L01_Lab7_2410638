clc;
clear;
clf;

N = 20;
n = 0:N-1;
x = sin(2*%pi*2*n/N);

plot2d3(n, x);
xlabel("n");
ylabel("x(n)");
title("Discrete-time signal x(n)");
xgrid();
