# Project 3: DC Brushed Motor

## 1. System Overview & Mathematical Model
Modeling a Brushed DC motor in both Simulink and Simscape and comparing their results by plotting the graphs "Current vs Time" and "Angular Velocity vs Time". This System is governed by the below two ordinary differential equation: 

**Electrical Armature Loop (Kirchhoff's Voltage Law):** $$\frac{di}{dt} = \frac{1}{L}\left(V_{in}(t) - R\,i - K_e\,\omega\right)$$ **Mechanical Rotor Loop (Newton's 2nd Law for Rotation):** $$\frac{d\omega}{dt} = \frac{1}{J}\left(K_t\,i - b\,\omega - T_L\right)$$
## Parameters:
* Applied Voltage ($V_{in}$): $12\,\text{V}$ (step input at $t = 0$) *\
* Armature Resistance ($R$): $2\,\Omega$ * \
* Armature Inductance ($L$): $0.05\,\text{H}$ \
* Rotor Moment of Inertia ($J$): $0.01\,\text{kg}\cdot\text{m}^2$ *\
* Viscous Friction Coefficient ($b$): $0.05\,\text{N}\cdot\text{m}\cdot\text{s/rad}$ \
* Motor Constants ($K_t = K_e$): $0.1\,\text{N}\cdot\text{m/A}$ (or $\text{V}\cdot\text{s/rad}$) \
* **Load Torque ($T_L$):** $0\,\text{N}\cdot\text{m}$ (no-load baseline) \

## Assumptions:
### 1. Electrical 
* Constant R and L
* No Brush Voltage Drop and Commutation Arcing
* Ideal Voltage source
### 2. Magnetic 
* Constant Magnetic Flux
* No Armature Reaction 
* No Core losses
### 3.Mechanical
* Linear Viscous Friction Only
* Rigid Shaft with constant J


## 2. Simulink Signal-Flow Architecture
![Simulink Block Diagram](assets/Simulink_block_diagram.png)


## 4. Simscape Signal-Flow Architecture
![Simscape Block Diagram](assets/Simscape_block_diagram.png)
## 4. Simulation Results

### Current Vs Time
![Current VS Time plot|684](assets/CurrentVsTime.png)

### Angular Velocity Vs Time
![Angular Velocity Vs Time plot](assets/AngularVelocityVsTime.png)
## 4. How to Run
1. Open MATLAB and navigate to `03_DC_Brushed_Damper_Motor/`.
2. Run `Main_Code` to execute `ODE_Model.slx` and `Simscape_model.slx` and generate the validation plot.