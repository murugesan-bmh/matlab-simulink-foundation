%Project: RC Low-Pass Filter Parameters 

R = 1000; %Resistance (Ohm)
C = 0.001; %Capacitance (mF)
tau = R * C; %time_constant

V_step = 5; %Input step amplitude
t_step = 0.5; 
Vc = 0; %Initial Capacitor Voltage
T_sim = 6 * tau; %Simulate for 6 time constants 