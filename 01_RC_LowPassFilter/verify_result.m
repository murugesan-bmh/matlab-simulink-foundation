% Run Simulink
parameters;
simOut = sim('rc_filter');
t = simOut.tout;
Vc_sim = simOut.logsout.get('Vc').Values.Data;

% Analytical solution 
Vc_exact = zeros(size(t));
idx = t >= t_step;
Vc_exact(idx) = V_step * (1 - exp(-(t(idx) - t_step) / tau));

%Plotting
%figure('Color', 'w', 'Position', [100 100 800 450]);
plot(t, Vc_sim, '-b', LineWidth=2); 
hold on;
plot(t, Vc_exact, '--r', LineWidth=2);
hold off;

x1=xline(t_step + tau, '-w', '1\tau (63.2%)',LineWidth=1);
x2=xline(t_step + 4*tau, '-w', '4\tau (98.2%)',LineWidth=1);
x1.LabelVerticalAlignment = 'middle';
x1.LabelHorizontalAlignment = 'center';
x2.LabelVerticalAlignment = 'middle';
x2.LabelHorizontalAlignment = 'center';

grid on;
xlabel('Time [s]'); ylabel('Capacitor Voltage Vc [V]');
title('Simulink vs. Analytical Step Response');
legend('Simulink', 'Analytical Solution', Location='southeast');
exportgraphics(gcf, 'assets/step_response.png', 'Resolution', 300);