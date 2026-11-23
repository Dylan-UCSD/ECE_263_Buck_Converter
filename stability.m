s = tf('s');
L = 5.05e-9;
C = 52e-9;
RL = 0.8;
RS = 0.1;
D = 0.55;
A0 = 10^(63.5/20)/1.6;
f0 = 1000;
w0 = f0*2*pi;
Vin = 1.8;

LPF = RL/(RS+RL)*1/(1+s*(L+C*RS*RL)/(RS+RL) + s^2*L*C*RL/(RS+RL));
T = A0/(1+s/w0)*LPF*Vin;
Gvg = D*LPF/(1+T);
Zout = (RL*RS)/(RL+RS)*(1+s*L/RS)/(1+s*(L+C*RS*RL)/(RS+RL) + s^2*L*C*RL/(RS+RL))/(1+T);


dVin = 0.2;
tVin = 1e-6;
dIout = 0.5;
tIout = 0.5e-6;

stepV = 1/(2*pi)*dVin/tVin* (exp(-s*tVin)-1)/s^2;
stepI = 1/(2*pi)*dIout/tIout* (exp(-s*tIout)-1)/s^2;

opts = bodeoptions;
opts.FreqUnits = 'Hz';
figure(1)
bodeplot(Gvg, opts);
title("Bode Plot of Closed Loop Vout/Vin Transfer Function")
figure(2)
bodeplot(Zout, opts);
title("Bode Plot of Closed Loop Vout/Iout Transfer Function")
figure(3)
bodeplot(stepV, opts)
figure(4)
bodeplot(stepI, opts)


t = 0:1e-9:10e-6;


Vin_step = dVin * min(t/tVin, 1);
Iout_step = dIout * min(t/tIout, 1);

y_vin = lsim(Gvg, Vin_step, t);
y_iout = lsim(Zout, Iout_step, t);


% Plot
figure(5);
plot(t, y_vin);
grid on;
xlabel('Time (s)');
ylabel('Output voltage deviation (V)');
title('Buck Converter Transient Response to 0.2V Step in 1us');

figure(6);
plot(t, y_iout);
grid on;
xlabel('Time (s)');
ylabel('Output voltage deviation (V)');
title('Buck Converter Transient Response to 0.5A Step in 0.5us');