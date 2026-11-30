# Nonlinear Plant and Symmetric Quadrotor Baseline

## Frames and state

The thesis uses a body frame `B` and a local NED frame `N` (North, East, Down). Let

\[
\eta = [\phi,\theta,\psi]^T,\quad
\omega = [p,q,r]^T,\quad
v_B = [u,v,w]^T,\quad
r_N = [N,E,D]^T.
\]

The 12-state rigid-body vector is

\[
x = [\phi,\theta,\psi,p,q,r,u,v,w,N,E,D]^T.
\]

For the baseline, the body origin is at the center of mass and the body axes are aligned with the principal inertia axes. This is the symmetric four-rotor approximation used by the thesis.

## Kinematics

With the Euler-angle convention used by the MATLAB model, the body angular rates map to Euler-angle rates as

\[
\dot\eta =
\begin{bmatrix}
1 & \sin\phi\tan\theta & \cos\phi\tan\theta\\
0 & \cos\phi & -\sin\phi\\
0 & \sin\phi/\cos\theta & \cos\phi/\cos\theta
\end{bmatrix}\omega.
\]

Position kinematics are `\dot r_N = R_{BN} v_B`, where `R_{BN}` maps body-frame vectors into NED. `R_{NB}=R_{BN}^T` maps NED vectors into body axes.

## Newton–Euler dynamics

The translational equations are written in body axes as

\[
m(\dot v_B + \omega\times v_B)
= R_{NB}m g_N + F_T^B + F_{wind}^B,
\]

where `g_N=[0,0,g]^T` under the NED down-positive convention. The rotational equations are

\[
I\dot\omega + \omega\times(I\omega)
= \tau_{rotor} + \tau_{wind}.
\]

For the symmetric baseline,

\[
I=\operatorname{diag}(I_{xx},I_{yy},I_{zz})
=\operatorname{diag}(0.0216316,\,0.0243731,\,0.0397019)\;\mathrm{kg\,m^2}.
\]

The scalar rotational equations are

\[
\dot p=\frac{I_{yy}-I_{zz}}{I_{xx}}qr+\frac{\tau_x}{I_{xx}},\quad
\dot q=\frac{I_{zz}-I_{xx}}{I_{yy}}rp+\frac{\tau_y}{I_{yy}},\quad
\dot r=\frac{I_{xx}-I_{yy}}{I_{zz}}pq+\frac{\tau_z}{I_{zz}}.
\]

## Rotor forces and mixer

The four rotors are arranged at `α=45°` and arm length `d=0.335 m`. At the operating point, thrust and reaction torque are approximated by

\[
T_i=K_T\omega_i^2,\qquad Q_i=K_Q\omega_i^2,
\]

with coefficients obtained from the APC 10×4.7 propeller data in the MATLAB scripts. The model interpolates tabulated thrust and torque over 2,000–20,000 rpm. In the body convention used by the model,

\[
F_T^B = [0,0,-\textstyle\sum_i T_i]^T,
\]

\[
\begin{aligned}
\tau_x &= d\sin\alpha\,(T_1-T_2-T_3+T_4),\\
\tau_y &= d\cos\alpha\,(T_1+T_2-T_3-T_4),\\
\tau_z &= -Q_1+Q_2-Q_3+Q_4.
\end{aligned}
\]

At hover, the trim thrust is `T_0=Mg/4` per rotor. The scripts use the propeller table to find the corresponding trim speed rather than applying a single constant thrust coefficient over the full speed range.

## Wind and actuator model

The parameter script sets `ρ=1.225 kg/m³` and `CdS=0.1 m²`. Wind loads are calculated from relative translational and angular motion and transformed between NED and body frames. The four rotor channels include a first-order response with `τ=0.05 s`; the nominal simulation step is `0.01 s`.

The initial-condition script defines a 10 m/s North-direction flight condition and a 5 m/s East-direction wind step beginning at 1 s. Other test conditions are documented in the thesis and presentation; see [results provenance](../results/README.md).

## Parameter provenance

The numerical values above are the symmetric four-rotor thesis baseline taken from `models/simulink/ini.m`, `riccati_tot.m`, and `riccati_tot_inerz.m`. They are not presented as Drake values. The later Drake parameter substitution is described separately in [the adaptation note](drake-adaptation.md).

