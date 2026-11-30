# LQR Controller Design

## Linearized model

The nonlinear six-degree-of-freedom plant is linearized at hover and at selected straight-flight operating points. In perturbation variables around a trim state,

```math
\delta\dot x = A\,\delta x + B\,\delta u + E\,d,
```

where `d` represents wind disturbances and `δu` represents changes to the four rotor commands. The MATLAB functions recompute model matrices and LQR gains for the selected operating condition.

## Quadratic cost and Riccati equation

The controller minimizes

```math
J=\int_0^\infty (x^TQx+u^TRu)\,dt.
```

For a continuous-time linear model, the stabilizing solution `P` satisfies

```math
A^TP+PA-PBR^{-1}B^TP+Q=0,
```

and the feedback gain is

```math
K=R^{-1}B^TP,\qquad u=-Kx.
```

The source scripts use MATLAB `lqr` and `lyap` calls to solve the Riccati and associated Lyapunov equations. Their state and control weighting matrices are defined in the corresponding `riccati*.m` files and should be read together with the selected operating point.

### Weight matrices in the MATLAB implementation

In riccati_tot.m, the source variables q and r store inverse weights. MATLAB LQR receives

```math
Q=C^{\mathsf T}q^{-1}C,\qquad R=r^{-1}.
```

For the hover branch, the encoded weights therefore produce

```math
Q_{\mathrm{hover}}
=\mathrm{diag}(10^{-2}I_9,\;10^3I_6),
\qquad
R_{\mathrm{hover}}=10^{-3}I_4.
```

The straight-flight branch uses

```math
Q_{\mathrm{flight}}
=\mathrm{diag}(10^{-3}I_6,\;10^2I_3,\;10^3I_3),
\qquad
R_{\mathrm{flight}}=I_4.
```

These are the values encoded in the corresponding branch of riccati_tot.m. Other scripts and the rotor-response variant define their own weights.

## Integral position states

To remove steady-state position error under constant disturbances, the thesis augments the state with integrals of position error:

```math
\dot z_I = r_{ref}-r_N,\qquad x_a=[x^T,z_I^T]^T.
```

The extended state-space model is then used to calculate the feedback gain. The implementation also considers wind force and moment terms in the augmented model.

### Constant-disturbance augmentation

The thesis models a constant wind force/moment vector as a state with zero derivative:

```math
\dot{\mathbf{d}}_w=\mathbf{0},\qquad
\begin{bmatrix}
\delta\dot{\mathbf{x}}\\
\dot{\mathbf{d}}_w
\end{bmatrix}
=
\begin{bmatrix}
A&E_w\\
0&0
\end{bmatrix}
\begin{bmatrix}
\delta\mathbf{x}\\
\mathbf{d}_w
\end{bmatrix}
+
\begin{bmatrix}
B\\0
\end{bmatrix}\delta\mathbf{u}.
```

The disturbance vector has six channels: three body-axis force components and three body-axis moment components. The controller synthesis uses the partitioned Riccati/Lyapunov solution described in the thesis.

The position-integral state is

```math
\dot{\mathbf{z}}_I=\mathbf{r}_{\mathrm{ref}}-C_N\mathbf{x},
\qquad
\mathbf{x}_a=
\begin{bmatrix}
\mathbf{x}\\\mathbf{z}_I
\end{bmatrix},
```

where $C_N$ selects the NED position states. The corresponding augmented matrices are

```math
A_a=
\begin{bmatrix}
A&0\\
-C_N&0
\end{bmatrix},
\qquad
B_a=
\begin{bmatrix}
B\\0
\end{bmatrix}.
```

The disturbance and integral extensions are separate model augmentations in the thesis; not every supplied Simulink variant contains both.

## Rotor response

The first-order rotor transfer function in the inertial model is

```math
\tau\dot{\Omega}_i+\Omega_i=\Omega_{c,i},
\qquad
H_r(s)=\frac{\Omega_i(s)}{\Omega_{c,i}(s)}
=\frac{1}{\tau s+1},
\qquad \tau=0.05\ \mathrm{s}.
```

The model includes first-order rotor response with `τ=0.05 s`, so the commanded and actual rotor speeds are distinct states. This is an actuator/rotor response approximation; it is not a detailed motor-electrical model.

## Discrete-time realization

The legacy discrete models use zero-order holds between the continuous plant and sampled controller. For a zero-order-hold interval $T_s$,

```math
A_d=e^{AT_s},\qquad
B_d=\int_0^{T_s}e^{A\tau}B\,d\tau.
```

The initialization file sets a nominal plant step of $0.01$ s, a controller-vector interval of $0.02$ s, and GPS sampling of $0.2$ s. The thesis discusses the sample/hold delays and their effect in the discrete test cases.

## Source files

- `models/simulink/riccati.m`, `riccati_ext.m`, and `riccati_rett.m`: hover, extended-state, and straight-flight gain calculations.
- `models/simulink/riccati_tot.m`: complete nonlinear operating-point gain calculation.
- `models/simulink/riccati_tot_inerz.m`: gain calculation including first-order rotor response states.
- `models/simulink/reale_tot_continuos_inerzia.mdl`: continuous nonlinear Simulink model with rotor response.
- `models/simulink/reale_tot_discrete.mdl`: discrete model variant.

The files are preserved as supplied. No numerical comparison against a new MATLAB/Simulink run has been performed in this draft.

