# Model predictive control in simulation

**EPFL · Model Predictive Control · MATLAB, YALMIP and Gurobi**

The rocket simulation project on my CV was an exercise in constrained optimization. The coursework covered reference tracking, feasibility and the distinction between a mathematical model and a simulated system.

## What I worked on

- Formulating finite-horizon optimization problems in MATLAB using YALMIP and Gurobi.
- Separating steady-state target selection from the transient tracking problem.
- Examining the role of terminal sets in feasibility.

## A question I took away

**Can the optimizer still find a feasible solution at the next time step?** A low cost over the current prediction window alone cannot answer that question. This project connected the optimization problems I studied in class with the practical need to make repeated decisions under constraints.

[Browse the MATLAB source code](mpc/README.md) for the regulation and tracking experiments. Running the simulations requires the original EPFL course framework.

[Back to portfolio](../README.md)
