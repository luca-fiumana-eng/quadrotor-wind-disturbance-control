# Nonlinear Plant and Symmetric Quadrotor Baseline

## Frames and state

The thesis uses a body frame `B` and a local NED frame `N` (North, East, Down). Let

```math
\eta = [\phi,\theta,\psi]^T,\quad
\omega = [p,q,r]^T,\quad
v_B = [u,v,w]^T,\quad
r_N = [N,E,D]^T.
```

The 12-state rigid-body vector is

```math
x = [\phi,\theta,\psi,p,q,r,u,v,w,N,E,D]^T.
```

For the baseline, the body origin is at the center of mass and the body axes are aligned with the principal inertia axes. This is the symmetric four-rotor approximation used by the thesis.

## Kinematics

With the Euler-angle convention used by the MATLAB model, the body angular rates map to Euler-angle rates as

```math
\dot\eta =
\begin{bmatrix}
1 & \sin\phi\tan\theta & \cos\phi\tan\theta\\
0 & \cos\phi & -\sin\phi\\
0 & \sin\phi/\cos\theta & \cos\phi/\cos\theta
\end{bmatrix}\omega.
```

Position kinematics are $\dot{\mathbf r}_N = R_{BN}\mathbf v_B$, where $R_{BN}$ maps body-frame vectors into NED. Its transpose, $R_{NB}=R_{BN}^{\mathsf T}$, maps NED vectors into body axes.

## Newton–Euler dynamics

The translational equations are written in body axes as

```math
m(\dot v_B + \omega\times v_B)
= R_{NB}m g_N + F_T^B + F_{wind}^B,
```

where `g_N=[0,0,g]^T` under the NED down-positive convention. The rotational equations are

```math
I\dot\omega + \omega\times(I\omega)
= \tau_{rotor} + \tau_{wind}.
```

For the symmetric baseline,

```math
I=\mathrm{diag}(I_{xx},I_{yy},I_{zz})
=\mathrm{diag}(0.0216316,\,0.0243731,\,0.0397019)\;\mathrm{kg\,m^2}.
```

The scalar rotational equations are

```math
\dot p=\frac{I_{yy}-I_{zz}}{I_{xx}}qr+\frac{\tau_x}{I_{xx}},\quad
\dot q=\frac{I_{zz}-I_{xx}}{I_{yy}}rp+\frac{\tau_y}{I_{yy}},\quad
\dot r=\frac{I_{xx}-I_{yy}}{I_{zz}}pq+\frac{\tau_z}{I_{zz}}.
```

## Rotor forces and mixer

The four rotors are arranged at `α=45°` and arm length `d=0.335 m`. At the operating point, thrust and reaction torque are approximated by

```math
T_i=K_T\omega_i^2,\qquad Q_i=K_Q\omega_i^2,
```

with coefficients obtained from the APC 10×4.7 propeller data in the MATLAB scripts. The model interpolates tabulated thrust and torque over 2,000–20,000 rpm. In the body convention used by the model,

```math
F_T^B = [0,0,-\textstyle\sum_i T_i]^T,
```

```math
\begin{aligned}
\tau_x &= d\sin\alpha\,(T_1-T_2-T_3+T_4),\\
\tau_y &= d\cos\alpha\,(T_1+T_2-T_3-T_4),\\
\tau_z &= -Q_1+Q_2-Q_3+Q_4.
\end{aligned}
```

At hover, the trim thrust is `T_0=Mg/4` per rotor. The scripts use the propeller table to find the corresponding trim speed rather than applying a single constant thrust coefficient over the full speed range.

## Wind and actuator model

### Rotor-speed input linearization

Near a symmetric hover trim, the tabulated thrust and reaction-torque curves are locally linearized with respect to rotor-speed perturbations:

```math
\delta T_i \simeq 2K_T\Omega_0\,\delta\Omega_i,
\qquad
\delta Q_i \simeq 2K_Q\Omega_0\,\delta\Omega_i.
```

For the rotor order and spin signs in the supplied MATLAB model, the control-effectiveness block acting on roll acceleration, pitch acceleration, yaw acceleration, and vertical acceleration is

```math
B_{\Omega}^{(p,q,r,w)}
=
\begin{bmatrix}
\frac{2K_T\Omega_0d\sin\alpha}{I_{xx}}&
-\frac{2K_T\Omega_0d\sin\alpha}{I_{xx}}&
-\frac{2K_T\Omega_0d\sin\alpha}{I_{xx}}&
\frac{2K_T\Omega_0d\sin\alpha}{I_{xx}}\\
\frac{2K_T\Omega_0d\cos\alpha}{I_{yy}}&
\frac{2K_T\Omega_0d\cos\alpha}{I_{yy}}&
-\frac{2K_T\Omega_0d\cos\alpha}{I_{yy}}&
-\frac{2K_T\Omega_0d\cos\alpha}{I_{yy}}\\
-\frac{2K_Q\Omega_0}{I_{zz}}&
\frac{2K_Q\Omega_0}{I_{zz}}&
-\frac{2K_Q\Omega_0}{I_{zz}}&
\frac{2K_Q\Omega_0}{I_{zz}}\\
-\frac{2K_T\Omega_0}{m}&
-\frac{2K_T\Omega_0}{m}&
-\frac{2K_T\Omega_0}{m}&
-\frac{2K_T\Omega_0}{m}
\end{bmatrix}.
```

The implemented arm angle is $\alpha=45^\circ$. This is the local Jacobian around $\Omega_0$, not a global linear thrust model; the nonlinear plant uses the propeller lookup tables.

### Aerodynamic drag estimate in gain scheduling

The gain-calculation script estimates an aerodynamic thrust equivalent per rotor channel from the body-axis speed components:

```math
\begin{aligned}
F_{a,u}^{(i)} &= \frac{1}{4}\left(\frac{1}{2}\rho C_dS\right)u^2,\\
F_{a,v}^{(i)} &= \frac{1}{4}\left(\frac{1}{2}\rho C_dS\right)v^2,\\
F_{a,w}^{(i)} &= \frac{1}{4}\left(\frac{1}{2}\rho C_dS\right)w^2.
\end{aligned}
```

The script maps these force magnitudes through the APC thrust table. Values below the minimum tabulated thrust are set to zero, and values above the table are clipped. This is the gain-calculation approximation in riccati_tot.m; it is not a blade-element aerodynamic model.

The parameter script sets `ρ=1.225 kg/m³` and `CdS=0.1 m²`. Wind loads are calculated from relative translational and angular motion and transformed between NED and body frames. The four rotor channels include a first-order response with `τ=0.05 s`; the nominal simulation step is `0.01 s`.

The initial-condition script defines a 10 m/s North-direction flight condition and a 5 m/s East-direction wind step beginning at 1 s. Other test conditions are documented in the thesis and presentation; see [results provenance](../results/README.md).

## Parameter provenance

The numerical values above are the symmetric four-rotor thesis baseline taken from `models/simulink/ini.m`, `riccati_tot.m`, and `riccati_tot_inerz.m`. They are not presented as Drake values. The later Drake parameter substitution is described separately in [the adaptation note](drake-adaptation.md).

