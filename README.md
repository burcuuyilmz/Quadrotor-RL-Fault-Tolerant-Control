# Reinforcement Learning Based Fault-Tolerant Control of a Quadrotor

[![MathWorks Global Student Challenge 2026](https://img.shields.io/badge/MathWorks-Global%20Student%20Challenge%202026-0076A8?logo=mathworks)](https://www.mathworks.com/academia/students/competitions/student-challenge/global-student-challenge.html)
[![Project ID](https://img.shields.io/badge/Challenge%20Hub-Project%20235-blue)](https://github.com/mathworks/MATLAB-Simulink-Challenge-Project-Hub)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## Overview

This project develops a **Reinforcement Learning (RL) based Fault-Tolerant Flight Controller (FTC)** for a 6-DoF quadrotor UAV in **MATLAB® and Simulink®**, built for the **MathWorks Global Student Challenge 2026** (*Project 235*).

The goal is to maintain flight stability and safe mission recovery under severe in-flight actuator failures — such as partial motor Loss-of-Effectiveness (LoE) and wind disturbances — where conventional fixed-gain controllers (e.g., cascaded PID) fail.

## Key Objectives

- **6-DoF Quadrotor Plant Modeling:** Nonlinear rigid-body flight dynamics with realistic motor saturation, actuator dynamics, and atmospheric wind disturbances in Simulink.
- **Baseline Autopilot:** Classical cascaded PID controller for nominal hover and waypoint tracking as a benchmark.
- **Fault Injection & Mode Management:** Configurable motor LoE fault injection paired with **Stateflow®** supervisory logic (`Normal Flight` -> `Fault Detected` -> `RL Recovery` -> `Safe Landing`).
- **RL Fault-Tolerant Controller:** Continuous-action RL agent (TD3 / SAC / Residual RL) trained with domain randomization across fault timings, motor indices, and severity levels.
- **Verification & Validation (V&V):** Monte Carlo robustness benchmarking comparing Classical PID vs. RL-FTC, enhanced with a Generative AI workflow for automated edge-case scenario generation and post-flight diagnostic reporting.

## Repository Structure

```text
Quadrotor-RL-Fault-Tolerant-Control/
├── models/          # Simulink (.slx) plant, baseline PID, Stateflow & RL models
├── scripts/         # MATLAB initialization, training, and evaluation scripts
├── agents/          # Saved RL agent checkpoints (.mat)
├── tests/           # Monte Carlo fault-injection & verification test suites
├── results/         # Simulation plots, metrics, and 3D flight animations
├── docs/            # Architecture diagrams and technical notes
├── .gitignore       # MATLAB/Simulink ignore rules
├── LICENSE          # MIT License
└── README.md
```

## Requirements

- MATLAB & Simulink (R2024a or later recommended)
- Control System Toolbox™
- Reinforcement Learning Toolbox™
- Deep Learning Toolbox™
- Stateflow®
- Aerospace Blockset™ / UAV Toolbox™

## Quick Start

1. Clone this repository and open MATLAB in the project root folder.
2. Initialize quadrotor physical and simulation parameters:
   ```matlab
   run('scripts/init_quadrotor_params.m');
   ```
3. *(Coming soon)* Run the baseline simulation, fault-injection benchmark, and RL training pipeline from `scripts/`.

## Progress Roadmap

- [x] Repository setup & quadrotor parameter initialization
- [ ] Phase 1: 6-DoF Simulink plant & classical cascaded PID baseline
- [ ] Phase 2: Motor fault injection (LoE) & Stateflow supervisory logic
- [ ] Phase 3: RL agent design, reward shaping & domain-randomized training
- [ ] Phase 4: Monte Carlo V&V benchmarking & Gen AI diagnostic workflow
- [ ] Phase 5: 3D side-by-side demo video & final challenge submission

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
