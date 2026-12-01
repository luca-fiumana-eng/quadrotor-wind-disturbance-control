# Quadrotor Wind Disturbance Control


Technical archive of the four-rotor controller developed for wind-disturbance compensation and its later application to the Italdron Drake platform. See the [Robotics & Mechatronics portfolio section](https://github.com/luca-fiumana-eng#02-robotics-mechatronics) and the related [Drake mechanical reconstruction](https://github.com/luca-fiumana-eng/drake-airframe-mechanical-design).


## Project history and scope


The academic baseline is a symmetric four-rotor quadcopter. The thesis develops a six-degree-of-freedom rigid-body model, linearizes it around hover and straight flight, and designs an LQR controller with position-error integral states and wind-disturbance compensation. Luca Fiumana authored the thesis under the supervision of Prof. Matteo Zanzi. The thesis was published in the University of Bologna's [AMS AlmaDL repository](https://amslaurea.unibo.it/id/eprint/7013/).


For Drake, only the vehicle-specific parameters were adapted to its characteristics (including mass, inertia tensor, geometry and attitude/reference configuration); the controller architecture, equations and control logic remained identical to those developed for the symmetric four-rotor quadcopter. The first Drake prototype used four rotors. The airframe also allows an optional coaxial eight-rotor arrangement for specific payload or mission requirements; that arrangement is outside the four-rotor controller model archived here.


The supplied Simulink package is the symmetric four-rotor baseline. It does not contain a separate numerical Drake parameter file. The Drake adaptation is recorded here as project history; the exact Drake parameter set can be added when its source values are available.


## Baseline model parameters


| Parameter | Value | Source |
|---|---:|---|
| Mass, `M` | 1.307 kg | `models/simulink/ini.m` |
| Arm length, `d` | 0.335 m | `models/simulink/ini.m` |
| `Ixx` | 0.0216316 kg·m² | `models/simulink/riccati_tot.m` |
| `Iyy` | 0.0243731 kg·m² | `models/simulink/riccati_tot.m` |
| `Izz` | 0.0397019 kg·m² | `models/simulink/riccati_tot.m` |
| Arm angle, `α` | 45° | `models/simulink/riccati_tot.m` |
| Air density, `ρ` | 1.225 kg/m³ | `models/simulink/ini.m` |
| Drag area product, `CdS` | 0.1 m² | `models/simulink/ini.m` |
| Rotor time constant, `τ` | 0.05 s | `models/simulink/ini.m` |
| Simulation step, `T0` | 0.01 s | `models/simulink/ini.m` |


The baseline assumes the body axes pass through the center of mass and align with the principal inertia axes, so the inertia matrix is diagonal. The rotor model uses APC 10×4.7 propeller thrust and torque data interpolated over 2,000–20,000 rpm.


## Control and plant


The plant uses the body rates `p, q, r`, Euler angles `φ, θ, ψ`, body-frame translational velocities `u, v, w`, and NED position `N, E, D`. The controller is based on state-space linearizations of the nonlinear rigid-body model. The LQR gain is computed from the Riccati solution; the extended model includes integrals of position error to remove steady-state position offset under constant disturbances. The model also includes aerodynamic wind loads and first-order rotor response.
