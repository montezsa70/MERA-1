
# MERA v0.4 — RRAM Model Reference

## Selected reference model

Name: Unified Memristor Model (UMEM)
Version: 1.0.0
Author: Chien-Ting Tung
Device technology: RRAM
Model format: Verilog-A / OSDI
License: MIT

Official repository:
https://github.com/chientingtung/umem

Version documentation:
https://github.com/chientingtung/umem/tree/main/1.0.0

## Purpose

Use UMEM as an external research reference
for the electrical behaviour of the proposed
MERA 1T1R resistive memory cell.

## Engineering sequence

1. Obtain and inspect the UMEM source.
2. Identify the RRAM model interface and parameters.
3. Establish compatible Verilog-A / OSDI tooling.
4. Reproduce the published reference testbench.
5. Verify SET and RESET behaviour.
6. Integrate the model into a 1T1R test circuit.
7. Record simulation results and assumptions.

## Restrictions

UMEM is not a MERA-developed device model.

Do not claim physical validation, density,
retention, endurance, or power performance
without appropriate evidence.

Do not invent device parameters.

## Research citation

C.-T. Tung, "A Unified Memristor Compact
Model for RRAM, FERAM/FTJ, and MRAM,"
IEEE Transactions on Electron Devices.
DOI: 10.1109/TED.2025.3633652
