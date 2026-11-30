# Project 1: First-Order RC Low-Pass Filter & Thermal Analog

## 1. System Overview & Mathematical Model
Modeling a series resistor,capacitor network driven by a step voltage input $V_{in}(t)$, governed by the first-order linear ODE:

$$\frac{dV_c}{dt} = \frac{1}{RC}\left(V_{in}(t) - V_c(t)\right)$$

### Parameters: 
Resistance(R) = $1000 \Omega$\
Capacitance(C) = $0.001 \text{F}$\
Time Constant($\tau = RC$) = $1.0 \text{s}$\
Step Input($V_{step}$) = $5.0 \text{V}$

## 2. Simulink Signal-Flow Architecture
![Simulink Block Diagram](assets/block_diagram.png)

## 3. Simulation Results & Quantitative Verification
The numerical Simulink response was validated against the analytical solution:

| Metric | Theoretical Value | Simulink Result | Error |
| :--- | :---: | :---: | :---: |
| **Voltage at $1\tau$ ($t = 1.5\text{ s}$)** | $3.1606\text{ V}$ ($63.2\%$) | $3.1606\text{ V}$ | $< 0.01\%$ |
| **2% Settling Time ($4\tau$)** | $4.50\text{ s}$ ($4.908\text{ V}$) | $4.50\text{ s}$ | $< 0.01\%$ |

![Step Response Verification](assets/step_response.png)

## 4. How to Run
1. Open MATLAB and navigate to `01_rc_lowpass_filter/`.
2. Run `params` to load physical constants into the workspace.
3. Run `verify_results` to execute `rc_filter.slx` and regenerate the validation plot.
