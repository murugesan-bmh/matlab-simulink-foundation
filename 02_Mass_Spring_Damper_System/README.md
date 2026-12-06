# Project 2: Mass-Spring-Damper System

## 1. System Overview & Mathematical Model
Modeling a Mass-Spring-Damper System, with no external net force, customizable real-time updating parameters using interactive sliders through MATLAB Live-Script feature. The System is governed the second-order ODE: 

$$\ddot{x} = -\frac{1}{m}(c\dot{x} + kx)$$
### Parameters: 
Mass(m) = 0 to 30 $kg$  (Step Value = 0.5)\
Damping Coefficient(c) = 0 to 20 $Ntm^{-1}$ (Step Value = 0.5)\
Spring Stiffness (k) = 0 to 50 $Nm^{-1}$ (Step Value = 0.5)\
Initial Displacement ($x_0$)  = -5 to 5 $m$ (Step Value = 0.1)

### Damping Ratio $(\zeta)$
Measure how quickly a vibration or oscillation dies down after a disturbance

$$\zeta = \frac{c}{2\sqrt{mc}}$$
$0<\zeta<1$ - Under damped\
$\zeta=1$ - Critically damped\
$\zeta>1$ - Over damped\
$\zeta = 0$ - No Damping\
## 2. Simulink Signal-Flow Architecture
![Simulink Block Diagram](assets/block_diagram.png)

## 3. Simulation Results
### 1)Under damped 
![Underdamped-response|637](assets/underdamped_response.png)

### 2)Critically damped 
![Criticaldamped-response|688](assets/criticallydamped_response.png)

### 3)Over damped ![Overdamped response|688](assets/overdamped_response.png)

### 4)No damping 
![No damping](assets/Nodamping.png)
## 4. How to Run
1. Open MATLAB and navigate to `02_Mass_Spring_Damper_System/`.
2. Run `Main_Code` to execute `ODE_Model.slx` and generate the validation plot.
3. Move the sliders to regenerate plot of different states of the system.