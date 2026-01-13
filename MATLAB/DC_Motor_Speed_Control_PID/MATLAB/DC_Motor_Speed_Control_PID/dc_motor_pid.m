clc;
clear;

% DC motor parameters
J = 0.01;
b = 0.1;
K = 0.01;
R = 1;
L = 0.5;

% Transfer function
num = K;
den = [J*L (J*R + L*b) (b*R + K^2)];
motor = tf(num, den);

% PID Controller
Kp = 100;
Ki = 200;
Kd = 10;
controller = pid(Kp, Ki, Kd);

% Closed loop system
system = feedback(controller * motor, 1);

% Step response
step(system);
title('DC Motor Speed Control using PID');
grid on;
