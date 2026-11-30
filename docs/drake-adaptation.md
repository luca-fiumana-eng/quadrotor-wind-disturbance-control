# Application of the Controller to Drake

The controller was first developed for a symmetric four-rotor quadcopter. For Drake, only the vehicle-specific parameters were adapted to the aircraft's characteristics (including mass, inertia tensor, geometry, and attitude/reference configuration). The controller architecture, equations, and control logic remained identical to the thesis design.

The first Drake prototype used four rotors. Drake can also be configured with eight coaxial counter-rotating rotors for particular requirements. The Simulink models in this repository are the symmetric four-rotor baseline; they do not implement or validate the optional eight-rotor configuration.

## Parameter mapping

| Quantity | Symmetric thesis baseline | Drake configuration |
|---|---:|---|
| Rotor count in this controller model | 4 | 4 for the first prototype |
| Mass | 1.307 kg | Drake-specific value not contained in the supplied Simulink archive |
| Arm length / rotor geometry | 0.335 m, 45° | Drake-specific geometry values not contained in the supplied archive |
| Inertia tensor | Diagonal thesis values | Drake-specific tensor substituted during application; numerical values not included in the supplied archive |
| Control logic | LQR with wind compensation and position-integral augmentation | Retained unchanged, according to the project history supplied by the author |

This note records the adaptation at the level supported by the current materials. To make the Drake model numerically reproducible, add the actual parameter set used for the adaptation and its source (measurement, CAD mass-properties calculation, or test configuration). Do not substitute Drake values into the thesis baseline table above.

