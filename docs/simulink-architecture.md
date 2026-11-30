# Simulink architecture

The supplied Simulink archive contains seven legacy models for the nonlinear plant, linearized plant, disturbance-aware controller, discrete implementation, and rotor-response variants. The images below are original screenshots from the thesis presentation or supplied model capture. Each is paired with the corresponding source model where the mapping is identifiable.

## Closed-loop signal flow

This compact diagram summarizes the signal flow represented across the Simulink variants. It is an explanatory overview; open the linked model files for the original block-level implementation.

```mermaid
flowchart LR
    ref["NED reference and trim"] --> int["Position-error integrators"]
    x["12-state plant feedback"] --> dev["Trim-state deviations"]
    x --> int
    dev --> K["LQR feedback gain"]
    int --> K
    dw["Wind force and moment channels"] --> K
    K --> cmd["Four rotor-speed commands"]
    cmd --> lag["Rotor response: 1 / (tau s + 1)"]
    lag --> mix["APC propeller lookup and rotor mixing"]
    mix --> plant["Nonlinear six-DOF rigid-body plant"]
    dw --> plant
    plant --> x
```

## Continuous nonlinear model

The supplied presentation capture shows the main continuous plant, wind force and moment blocks, state feedback, and output signals:

<p align="center">
  <img src="images/thrust_vector_geometry.png"
       alt="Drone e vettori delle forze"
       width="800">
</p>

Source model: [reale_tot_continuos.mdl](../models/simulink/reale_tot_continuos.mdl). The capture is from slide 15 of the supplied presentation; labels and block layout are preserved from the source image.

## Discrete implementation

This screenshot shows the discrete model variant, including the sample and hold blocks around the plant/controller path:

![Original Simulink discrete model screenshot from the thesis presentation](images/simulink_discrete_model.png)

Source model: [reale_tot_discrete_prova.mdl](../models/simulink/reale_tot_discrete_prova.mdl). The thesis describes a 0.01 s nominal plant step, a 0.02 s controller vector interval, and 0.2 s GPS sampling in the supplied initialization and implementation notes.

## Rotor-response model

The author-supplied capture shows the inertial/rotor-response model:

![Original Simulink model screenshot with rotor response](images/simulink_rotor_inertia_model.png)

Source model: [reale_tot_continuos_inerzia.mdl](../models/simulink/reale_tot_continuos_inerzia.mdl). Four transfer-function blocks use the first-order form

```math
H_r(s)=\frac{\Omega_i(s)}{\Omega_{c,i}(s)}
=\frac{1}{\tau s+1},
\qquad \tau=0.05\ \mathrm{s}.
```

This is a rotor response approximation. It does not model motor electrical dynamics or rotor blade structural modes.

## Thrust trim geometry and Simulink subsystem

This crop isolates the aircraft and force vectors from the supplied thesis figure; the surrounding Word interface, page text, and caption are removed.

<p align="center">
  <img src="images/thrust_vector_geometry.png"
       alt="Drone e vettori delle forze"
       width="800">
</p>

The thesis combines the horizontal thrust demand for the selected flight condition with the weight component:

```math
F_{T,0}=\sqrt{F_{T,n}^{\,2}+(mg)^2}.
```

The per-rotor trim thrust is then $T_0=F_{T,0}/4$. The corresponding rotor speed is obtained by interpolation in the APC 10×4.7 propeller table in the MATLAB scripts.

The original block-level Simulink subsystem is retained below for comparison with the force diagram:

![Original Simulink thrust trim subsystem from the thesis presentation](images/simulink_thrust_trim_subsystem.png)

## Source model inventory

| Model file | Role |
|---|---|
| [reale.mdl](../models/simulink/reale.mdl) | Nonlinear real-plant model |
| [reale_tot_continuos.mdl](../models/simulink/reale_tot_continuos.mdl) | Continuous model with full state feedback |
| [reale_tot_continuos_inerzia.mdl](../models/simulink/reale_tot_continuos_inerzia.mdl) | Continuous model with rotor-response states |
| [reale_tot_discrete.mdl](../models/simulink/reale_tot_discrete.mdl) | Discrete model variant |
| [reale_tot_discrete_prova.mdl](../models/simulink/reale_tot_discrete_prova.mdl) | Discrete model shown in the thesis capture |
| [linearizzato.mdl](../models/simulink/linearizzato.mdl) | Linearized plant |
| [linearizzato_ext.mdl](../models/simulink/linearizzato_ext.mdl) | Extended-state linearized variant |

For the equations and state definitions, see [the nonlinear model](model.md) and [controller design](controller.md).
