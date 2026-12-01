A= [-8.5905 2.0389 -14.5793 0 0; 0.3801 -2.2406 17.5075 0 0; 0.0692 -0.7468 -0.3510 0.2442 0; 1 0.0694 0 0 0; 0 1 0 0 0];
B= [19.6050 -0.6821; -0.8672 3.4921; 0 0; 0 0; 0 0];
C= [0 0 0 1 0; 0 0 0 0 1];
D= [0];
Heading_ss= ss(A,B,C,D)

S=tf('s');
Heading_tf= tf(Heading_ss)

% Find the CL bandwidth frequency
BW1 = bandwidth(Heading_tf(1,2));
BW2 = bandwidth(Heading_tf(2,2));
fprintf('Bandwidth of φ (from δₐ): %.4f rad/s\n', BW1);
fprintf('Bandwidth of ψ (from δᵣ): %.4f rad/s\n', BW2);

bode(Heading_ss);

% Bode plot (due to a step function at 0.2 heading input)
t= [0:0.01:10];
step(0.2*Heading_ss,t);
axis([0 10 0 0.8]); % X, Y
ylabel('Pitch Angle (rad)');
title('Open-loop Step Response');

bode(Heading_ss);

