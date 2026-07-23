# Unified Anti-slip Cruise Control (Unified-AsCC) System for Electric Vehicles

## Project Overview
This project presents the modeling, control design, and simulation of a Unified Anti-slip Cruise Control (Unified-AsCC) system for electric vehicles (EVs). The target vehicle platform is modeled based on the Mitsubishi i-MiEV (rear-wheel drive with an internal permanent magnet synchronous motor - PMSM).

The primary goal of this research is to resolve control conflicts between traditional Cruise Control (CC/ACC) and Traction Control Systems (TCS) on low-friction road surfaces. By adjusting the reference velocity based on the acceleration deviation between the wheel and the vehicle body, the proposed strategy limits wheel slip and maintains stability during both acceleration and deceleration phases.

---

## Key Features and Technical Highlights
* Energetic Macroscopic Representation (EMR):
  * Systematic multiphysics modeling of the EV powertrain including battery, inverter, PMSM, transmission, wheel dynamics, and vehicle chassis.
  * Inversion-based control scheme using IP velocity controller and PI current controllers in the d-q reference frame.
* Unified Anti-slip Cruise Control (Unified-AsCC):
  * Outer-loop adaptation strategy that modifies the baseline cruise velocity (v_veh_cc) to generate a safe reference velocity (v_veh_ref).
  * Slip-mitigation mechanism operating without reliance on complex non-linear tire parameters.
  * Integrated relaxation factor (alpha) and relay logic to activate/deactivate the strategy and prevent integrator saturation on high-friction roads.
* Tire and Road Interaction:
  * Utilizes the Burckhardt tire friction model across various road conditions (dry asphalt, wet asphalt, snow, and ice).

---

## Key Simulation Results (MATLAB/Simulink)
* Baseline Validation (UDDS Cycle): High tracking accuracy of vehicle speed, torque, and d-q currents under normal driving conditions.
* Low-Friction Driving Cycles (ECE and WLTC Class 2):
  * System maintains the slip ratio (lambda) within a safe threshold (below 0.08) during acceleration and deceleration on icy/snowy surfaces.
  * Smooth transition between normal cruise mode and slip-mitigation mode without velocity overshoot or control chattering.
* Extended Low-Friction Test (50s continuous slip scenario): Demonstrates robust dynamic control and vehicle stability under prolonged adverse conditions.

---

## Tools and Environment
* Software: MATLAB / Simulink
* Modeling Methodology: Energetic Macroscopic Representation (EMR)
* Motor Type: Interior Permanent Magnet Synchronous Motor (IPMSM)

---

## Repository Structure
