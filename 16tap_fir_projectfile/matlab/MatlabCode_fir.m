clc;
clear;
close all;

Fs = 8000; %sampling frequency in Hz
Fc = 1000; %Cutoff frequency in Hz
N = 15 ; % Filter order 16

h = fir1(N,(Fc/(Fs/2)),'low',hamming(N+1));

disp("Coefficients of the filter");
disp(h);

%Impusle response
figure;
stem((0:N),h);
title("16 Tap Filter coefficients");
xlabel("N");
ylabel("coefficients");
grid on;

%Frequency reponse
figure;
freqz(h,1,1024,Fs);
title("Frequency response");

h_fixed = round(h*2^15);

fid = fopen('coeff.mem.txt','w');

for i = 1:length(h_fixed)
    fprintf(fid,'%04X\n', typecast(int16(h_fixed(i)),'uint16'));
end

fclose(fid);

x = [100 200 300 400 500 600 700 800 900 1000 1100 1200 1300 1400 1500 1600 zeros(1,16)];

y = filter(h,1,x);

disp(round(y));