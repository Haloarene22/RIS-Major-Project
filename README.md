# Design and Performance Analysis of Reconfigurable Intelligent Surfaces for Indoor Wireless Communication

## Project Overview

This project focuses on the design and simulation of a 5.8 GHz, 1-bit Reconfigurable Intelligent Surface (RIS) for improving indoor wireless communication. The unit cell consists of copper patches on a Rogers RO4350B substrate, with a PIN diode used to control the reflection characteristics.

Ansys HFSS is used for electromagnetic simulation, while MATLAB will be used for array-level modelling and performance analysis.

## Project Objectives

- Design a 5.8 GHz RIS unit cell.
- Achieve approximately 180° reflection phase separation between switching states.
- Maintain low reflection loss.
- Study the effect of different incident angles.
- Develop a 3 × 3 RIS array model using MATLAB.
- Compare conventional phase selection with angle-aware and loss-aware binary optimization.

## Software Requirements

- Ansys Electronics Desktop Student 2025 R2.4
- MATLAB
- Git or GitHub Desktop

## Current Project Status

The practical PIN diode ON and OFF models have been designed and simulated. Additional diagnostic models using an ideal copper bridge and an open gap have also been successfully simulated.

At 5.8 GHz, the diagnostic models achieved a phase difference of 3.4181° for Mode 1 and 62.155° for Mode 2.

Both diagnostic simulations have converged successfully. Further optimization is required to achieve the desired phase difference at the operating frequency.

## Next Steps

1. Export the Mode 2 reflection phase and magnitude data from both diagnostic models.
2. Calculate the circular phase difference across the 4–8 GHz frequency range.
3. Identify the frequency providing the best phase separation and reflection magnitude.
4. Optimize the unit-cell geometry for operation at 5.8 GHz.
5. Investigate and validate the practical PIN diode implementation.
6. Perform angular response simulations.
7. Develop the MATLAB-based 3 × 3 RIS array model.
8. Compare conventional, proposed and exhaustive-search optimization methods.
9. Document the final simulation results.

## Primary Reference

Design and SDR Validation of a 5.8 GHz 1-bit Reconfigurable Intelligent Surface With Optimized RF Choke.

DOI: 10.1109/ACCESS.2025.3624689

## Project Scope

The current project is simulation-based. Hardware fabrication and experimental validation are considered future work.
