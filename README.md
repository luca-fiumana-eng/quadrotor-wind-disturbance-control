# Quadrotor Wind Disturbance Control

Technical archive of the four-rotor controller developed for wind-disturbance compensation and its later application to the Italdron Drake platform.

<p align="center">
  <img src="https://raw.githubusercontent.com/luca-fiumana-eng/quadrotor-wind-disturbance-control/main/docs/images/4HSE.png" alt="Quadrotor Platform" width="35%" />
  <img src="https://raw.githubusercontent.com/luca-fiumana-eng/quadrotor-wind-disturbance-control/main/docs/images/modello.png" alt="Digital Control Loop" width="60%" />
</p>

## Project history and scope

The academic baseline is a symmetric four-rotor quadcopter. The thesis develops a six-degree-of-freedom rigid-body model, linearizes it around hover and straight flight, and designs an LQR controller with position-error integral states and wind-disturbance compensation. I wrote the thesis under the supervision of Prof. Matteo Zanzi. The thesis was published in the University of Bologna's [AMS AlmaDL repository](https://amslaurea.unibo.it/id/eprint/7013/).

For Drake, only the vehicle-specific parameters were adapted to its characteristics (including mass, inertia tensor, geometry and attitude/reference configuration); the controller architecture, equations and control logic remained identical to those developed for the symmetric four-rotor quadcopter. The first Drake prototype used four rotors. The airframe also allows an optional coaxial eight-rotor arrangement for specific payload or mission requirements; that arrangement is outside the four-rotor controller model archived here.

The Simulink package in this repository is the symmetric four-rotor baseline. It does not contain a separate numerical Drake parameter file: the Drake adaptation is recorded here as project history.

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

See [the model equations](docs/model.md), [the controller design](docs/controller.md), and [the Drake adaptation note](docs/drake-adaptation.md).

## Mathematical model

The state vector contains 12 rigid-body states:

```math
\mathbf{x}
=
\begin{bmatrix}
\phi & \theta & \psi & p & q & r & u & v & w & N & E & D
\end{bmatrix}^{\mathsf T}.
```

Here, $B$ is the body frame and NED is the North-East-Down navigation frame. Body rates map to Euler-angle rates as follows:

```math
\begin{aligned}
\dot{\phi} &= p + q\sin\phi\tan\theta + r\cos\phi\tan\theta,\\
\dot{\theta} &= q\cos\phi-r\sin\phi,\\
\dot{\psi} &= \frac{q\sin\phi+r\cos\phi}{\cos\theta}.
\end{aligned}
```

The position kinematics in the thesis are

```math
\begin{bmatrix}
\dot{N}\\
\dot{E}\\
\dot{D}
\end{bmatrix}
=
\begin{bmatrix}
\cos\theta\cos\psi &
\sin\theta\sin\phi\cos\psi-\cos\phi\sin\psi &
\sin\theta\cos\phi\cos\psi+\sin\phi\sin\psi\\
\cos\theta\sin\psi &
\sin\theta\sin\phi\sin\psi+\cos\phi\cos\psi &
\sin\theta\cos\phi\sin\psi-\sin\phi\cos\psi\\
-\sin\theta &
\cos\theta\sin\phi &
\cos\theta\cos\phi
\end{bmatrix}
\begin{bmatrix}
u\\v\\w
\end{bmatrix}.
```

With NED positive down and body axes aligned with the principal inertia axes, the translational equations are

```math
m
\begin{bmatrix}
\dot{u}\\\dot{v}\\\dot{w}
\end{bmatrix}
=
m
\begin{bmatrix}
rv-qw\\
pw-ru\\
qu-pv
\end{bmatrix}
+
m
\begin{bmatrix}
-g\sin\theta\\
g\sin\phi\cos\theta\\
g\cos\phi\cos\theta
\end{bmatrix}
+
\mathbf{F}_{B},
```

where $\mathbf{F}_B$ combines rotor thrust, aerodynamic force, and wind-disturbance force in body axes. The rotational equations are

```math
\begin{aligned}
\dot{p} &= \frac{I_{yy}-I_{zz}}{I_{xx}}qr+\frac{\tau_x}{I_{xx}},\\
\dot{q} &= \frac{I_{zz}-I_{xx}}{I_{yy}}rp+\frac{\tau_y}{I_{yy}},\\
\dot{r} &= \frac{I_{xx}-I_{yy}}{I_{zz}}pq+\frac{\tau_z}{I_{zz}}.
\end{aligned}
```

The body thrust convention is $\mathbf{F}_{T}^{B}=[0,0,-\sum_i T_i]^{\mathsf T}$. Full frame definitions and model assumptions are in [the plant model note](docs/model.md).

## Four-rotor thrust and moment allocation

The scripts interpolate APC 10×4.7 propeller data over 2,000–20,000 rpm. Near hover, the local approximation is $T_i\approx K_T\Omega_i^2$ and $Q_i\approx K_Q\Omega_i^2$. With arm length $d$ and rotor angle $\alpha$, the four-rotor force and moment mix is

```math
\begin{aligned}
\mathbf{F}_{T}^{B} &=
\begin{bmatrix}
0\\0\\-\sum_{i=1}^{4}T_i
\end{bmatrix},\\[4pt]
\tau_x &= d\sin\alpha\,(T_1-T_2-T_3+T_4),\\
\tau_y &= d\cos\alpha\,(T_1+T_2-T_3-T_4),\\
\tau_z &= -Q_1+Q_2-Q_3+Q_4.
\end{aligned}
```

At hover, each rotor supplies $T_0=mg/4$. MATLAB obtains the corresponding $\Omega_0$ by interpolating the propeller table, then computes the local input matrix from the derivatives of thrust and torque with respect to rotor speed.

In straight flight, the thesis calculates total trim thrust from the horizontal thrust demand as $F_{T,0}=\sqrt{F_{T,n}^{2}+(mg)^2}$, then distributes it across the four rotors. The [force-vector figure](docs/images/thrust_vector_geometry.png) isolates the aircraft and force diagram from the supplied thesis image.

## LQR synthesis and disturbance rejection

At each selected trim condition, the nonlinear model is linearized in perturbation variables:

```math
\delta\dot{\mathbf{x}}
=A\,\delta\mathbf{x}+B\,\delta\mathbf{u}+E\,\mathbf{d},
\qquad
\delta\mathbf{x}=\mathbf{x}-\mathbf{x}_0,\quad
\delta\mathbf{u}=\mathbf{u}-\mathbf{u}_0.
```

The continuous-time LQR minimizes

```math
J=\int_{0}^{\infty}
\left(
\delta\mathbf{x}^{\mathsf T}Q\delta\mathbf{x}
+
\delta\mathbf{u}^{\mathsf T}R\delta\mathbf{u}
\right)\,dt.
```

The gain follows from the stabilizing algebraic Riccati solution:

```math
\begin{aligned}
A^{\mathsf T}P+PA-PBR^{-1}B^{\mathsf T}P+Q &= 0,\\
K &= R^{-1}B^{\mathsf T}P,\\
\delta\mathbf{u} &= -K\,\delta\mathbf{x}.
\end{aligned}
```

For constant wind force and moment, the thesis uses disturbance channels with $\dot{\mathbf d}=0$. The position-integral augmentation is

```math
\dot{\mathbf{z}}_I
=
\mathbf{r}_{\mathrm{ref}}-
\begin{bmatrix}N&E&D\end{bmatrix}^{\mathsf T},
\qquad
\mathbf{x}_a=
\begin{bmatrix}\delta\mathbf{x}^{\mathsf T}&\mathbf{z}_I^{\mathsf T}\end{bmatrix}^{\mathsf T}.
```

The integral states remove steady-state position offset under constant disturbances. Full matrix construction is in [the controller design note](docs/controller.md).

## Simulink architecture

The source archive contains seven legacy .mdl models. The supplied inertial model shows the closed-loop plant, wind-force and moment inputs, feedback gain, and rotor-response channels:

![Original Simulink capture of the continuous quadrotor model with rotor response](docs/images/simulink_rotor_inertia_model.png)

The image links to [reale_tot_continuos_inerzia.mdl](models/simulink/reale_tot_continuos_inerzia.mdl). The [Simulink architecture page](docs/simulink-architecture.md) includes continuous, discrete, and thrust-trim diagrams mapped to their source files.

## Historical results

The thesis reports the following simulated cases and outcomes:

| Test case | Setup | Reported outcome |
|---|---|---|
| Constant wind before position-integral augmentation | 2 m/s North wind step at $t=1$ s | About 0.1 m North position offset; body velocity returns to zero about 4 s after the disturbance appears. |
| Constant wind with position-integral augmentation | Same 2 m/s North step | Zero steady-state position error in the reported simulation. |
| Combined wind and yaw disturbance | 2 m/s North and East wind, plus 0.1 rad/s yaw disturbance | Bounded position and attitude/rate responses; the supplied material gives no numeric peak-error table. |
| High-speed crosswind | 15 m/s North flight with 10 m/s East wind; then 20 m/s North with 5 m/s East wind | Stable responses reported. The first case has up to about 2 m altitude error when rotor-speed limits cause saturation. |
| Discrete controller | Hover with 15 m/s East wind; 10 m/s North flight with 10 m/s East wind | Stable responses reported despite the modeled sampling delays. |
| Rotor-response model | 5 m/s East wind step at $t=1$ s, in hover and then 10 m/s North flight | Historical Scope plots are included in the figure catalog. |

![Historical Scope plot from the slide 25 wind-step case, retaining the original axes](results/figures/thesis_slide_25_figure_01.png)

Selected Simulink Scope screenshots from the thesis presentation are indexed in [the historical figure catalog](results/figures/README.md). They are preserved as historical source figures; the repository does not claim new or independently reproduced simulation results. No raw `.mat` simulation logs were supplied.

## Repository contents

```text
models/simulink/       Original MATLAB scripts and Simulink .mdl models
docs/                  Plant, controller, Drake, reproduction, and Simulink architecture notes
docs/images/            Original Simulink block-diagram screenshots
results/               Historical plots and simulation provenance
references/patent/     Definitive patent text supplied for this project
```

The mechanical patent describes the airframe and motor-support architecture rather than the control law. It is included as related platform documentation, with its provenance noted in `references/patent/README.md`.

## Running the supplied model

The files are legacy Simulink `.mdl` models and MATLAB `.m` scripts. Start with the instructions in [the reproduction guide](docs/reproduction.md). The bundle includes model and controller source files, but no saved Simulink output logs. Results currently remain attributable to the thesis and its presentation; this repository does not claim new or independently reproduced simulation results.

## Sources

- Fiumana, Luca, *Progetto di una legge di controllo per la compensazione del vento in un quadricottero*, University of Bologna, thesis archive: [AMS AlmaDL](https://amslaurea.unibo.it/id/eprint/7013/).
- My thesis presentation, used as a guide to the historical test scenarios and plots; it is not redistributed in this repository.
- Italdron, [“Italdron protagonista di Multirotor World con Drake”](https://www.italdron.com/it/news/italdron-protagonista-di-multirotor-world-con-drake/), historical company article.

