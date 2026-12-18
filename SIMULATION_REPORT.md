# Simulation Report: Gated AND Controller Timing & Verification

## 1. Original-to-Output Workflow
1. **Input Parsing:** Loaded 16 truth-table vectors (`T01`–`T16`) from `practice-data.csv` (`reset`, `enable`, `input_a`, `input_b`, `expected_output`).
2. **RTL Modeling:** Implemented combinational module `gated_and_controller` in `design.v`.
3. **Stimulus & Waveform Generation:** Applied vectors sequentially at `10 ns` intervals (`timescale 1ns/1ps`) via `testbench.v` and dumped `dump.vcd`.
4. **Verification:** Compared simulated `out_y` against `expected_output` and recorded edge-case behavior in `validation-template.csv`.

## 2. Timing & Waveform Assumptions
* **Time Resolution:** `1ns / 1ps` with `10 ns` stimulus hold per vector (`0 ns` to `170 ns` total window).
* **Active Pulse Window:** Output `out_y` transitions high (`1`) exclusively during `T08` (`70 ns – 80 ns`) when `reset=0`, `enable=1`, `input_a=1`, `input_b=1`.
* **Reset Priority:** Asserting `reset=1` (`80 ns – 160 ns`, cases `T09`–`T16`) immediately gates `out_y` to `0`.
* **Limitations (No Physical Signoff):** Results reflect ideal behavioral RTL simulation without post-synthesis gate delays, parasitic routing capacitance, or physical STA (Static Timing Analysis) signoff.

## 3. Summary of Validation Results
* **Total Vectors Tested:** 16 truth-table cases + 1 synthetic missing-input (`1'bx`) case.
* **Pass Rate:** 17 / 17 (100% match).
