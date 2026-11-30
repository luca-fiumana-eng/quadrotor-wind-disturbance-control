# Model Reproduction Guide

## Files supplied

`models/simulink/` contains the MATLAB functions and seven legacy Simulink `.mdl` models from `Simulink.zip`. The main model variants include linearized, continuous, discrete, extended-state, and rotor-response models. The scripts and models are kept together because the model files refer to workspace variables and helper functions.

## MATLAB and Simulink

The source uses MATLAB functions such as `lqr`, `lyap`, and `interp1`, and requires Simulink to open and run the `.mdl` files. The exact MATLAB release used for the original work is not recorded in the supplied archive, so compatibility with current releases has not been established here.

Suggested starting sequence:

1. Set MATLAB's current folder to `models/simulink/`.
2. Run `ini.m` to define the baseline parameters and initial conditions in the workspace.
3. Open `reale_tot_continuos_inerzia.mdl` for the continuous model with rotor response, or select another model variant for its corresponding assumptions.
4. Save simulation output logs separately before generating plots; the supplied ZIP contains model and source files but no `.mat` result logs.

These steps describe the expected workflow from the files. They have not been executed in this draft.

## Interpretation

- The included numeric set is the symmetric four-rotor thesis baseline.
- The Drake application retained the controller logic and changed vehicle parameters, as described in `drake-adaptation.md`.
- The current archive does not include the numeric Drake parameter set or an eight-rotor controller model.
- The Python reconstruction and its CSV files are not mixed into this repository because they are a separate implementation and are not direct Simulink output.

