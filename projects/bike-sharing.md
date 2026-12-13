# Bike sharing as a constrained game

**EPFL · SYCAMORE Lab · Semester project, 2023–24**

*Learning in potential games with coupling constraints — Practical application*

A fleet can serve more trips overall while leaving a small station consistently underserved. My semester project studied how to account for both outcomes when repositioning bikes across the PubliBike network.

## From demand to decisions

I developed a turn-based simulation in which agents choose relocation actions. Their decisions interact because the same fleet serves multiple stations. The fairness constraint sets a minimum share of demand to satisfy at each station.

| Evaluation question | Measure |
| --- | --- |
| How well does the fleet serve riders overall? | Demand met across the network |
| Which stations fall below the intended service level? | Frequency and size of station-level constraint violations |
| Does learning change the outcome? | Comparison with agents choosing actions at random |

## Experiments

I first tested the learning procedure on a small game, then examined log-linear learning and the CCRPG algorithm. The bike-sharing application let me compare learned decisions with a random baseline while tracking service quality and fairness separately.

[Project report (PDF)](https://github.com/CesarCams/CesarCams/blob/main/reports/Bike-fleet-allocation.pdf)

The simulation code and rental datasets are kept private.

[Back to portfolio](../README.md)
