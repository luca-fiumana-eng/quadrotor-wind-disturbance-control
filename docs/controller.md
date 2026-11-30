# LQR Controller Design

## Linearized model

The nonlinear six-degree-of-freedom plant is linearized at hover and at selected straight-flight operating points. In perturbation variables around a trim state,

\[
\delta\dot x = A\,\delta x + B\,\delta u + E\,d,
\]

where `d` represents wind disturbances and `δu` represents changes to the four rotor commands. The MATLAB functions recompute model matrices and LQR gains for the selected operating condition.

## Quadratic cost and Riccati equation

The controller minimizes

\[
J=\int_0^\infty (x^TQx+u^TRu)\,dt.
\]

For a continuous-time linear model, the stabilizing solution `P` satisfies

\[
A^TP+PA-PBR^{-1}B^TP+Q=0,
\]

and the feedback gain is

\[
K=R^{-1}B^TP,\qquad u=-Kx.
\]

The source scripts use MATLAB `lqr` and `lyap` calls to solve the Riccati and associated Lyapunov equations. Their state and control weighting matrices are defined in the corresponding `riccati*.m` files and should be read together with the selected operating point.

## Integral position states

To remove steady-state position error under constant disturbances, the thesis augments the state with integrals of position error:

\[
\dot z_I = r_{ref}-r_N,\qquad x_a=[x^T,z_I^T]^T.
\]

The extended state-space model is then used to calculate the feedback gain. The implementation also considers wind force and moment terms in the augmented model.

## Rotor response

The model includes first-order rotor response with `τ=0.05 s`, so the commanded and actual rotor speeds are distinct states. This is an actuator/rotor response approximation; it is not a detailed motor-electrical model.

## Source files

- `models/simulink/riccati.m`, `riccati_ext.m`, and `riccati_rett.m`: hover, extended-state, and straight-flight gain calculations.
- `models/simulink/riccati_tot.m`: complete nonlinear operating-point gain calculation.
- `models/simulink/riccati_tot_inerz.m`: gain calculation including first-order rotor response states.
- `models/simulink/reale_tot_continuos_inerzia.mdl`: continuous nonlinear Simulink model with rotor response.
- `models/simulink/reale_tot_discrete.mdl`: discrete model variant.

The files are preserved as supplied. No numerical comparison against a new MATLAB/Simulink run has been performed in this draft.

