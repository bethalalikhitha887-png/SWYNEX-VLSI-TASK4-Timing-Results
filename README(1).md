# SWYNEX VLSI Internship — Task 4
## Digital Controller: Timing and Simulation Results

### 1. Overview
This task documents timing assumptions and validation results for a simple synchronous digital controller implemented in Verilog HDL. The controller has a synchronous, active-high reset and updates `output_y` on the rising edge of `clk`.

### 2. RTL Function
The controller behavior is:

`output_y = 0` when `reset = 1`

Otherwise:

`output_y = enable & input_a & input_b`

### 3. Input Data
`Task4_Practice_Data_Working.csv` contains 16 binary input combinations (T01–T16) with the expected output for each case. The dataset is practice data for documentation and validation.

### 4. Timing Assumptions
- Clock period: **10 ns** (clock toggles every 5 ns in the testbench).
- Output is sampled after the rising clock edge.
- Reset is synchronous and active-high.
- Timing waveform illustration uses 10 ns vector intervals.
- This task documents simulation timing only; it is **not physical timing signoff**.

### 5. Validation Results
`SWYNEX_Task4_Validation_Results_Professional.xlsx` records the scenario, input condition, expected output, observed output, status, evidence, and notes.

- **V01 — Normal valid input:** PASS (expected 1, observed 1).
- **V02 — Unknown input edge case:** NOT RUN in the supplied 19-check HDL testbench; documented as a synthetic scenario.
- **V03 — Reset asserted:** PASS (expected 0, observed 0).
- **V04 — Constraint violation edge case:** NOT RUN; documented as a synthetic scenario requiring a separate validation layer/test.

`NOT RUN` means no corresponding simulator evidence is claimed.

### 6. Evidence
- `Task4_Waveform_Simulation.png` — actual waveform screenshot captured from the HDL simulator (include if uploaded).
- `Task4_Console_Simulation_Log.png` — actual console/log screenshot (include if uploaded).
- `Task4_Illustrative_Timing_Waveform.png` — explanatory illustration only; it is not a simulator screenshot.
- `SWYNEX_Task4_Simulation_Report_With_Evidence.pdf` — report containing the task documentation and available simulation evidence (include if uploaded).

### 7. Files in this repository
- `Task4_Practice_Data_Working.csv` — 16-case practice dataset.
- `SWYNEX_Task4_Validation_Results_Professional.xlsx` — formatted validation record.
- `SWYNEX_Task4_Validation_Results_Professional.pdf` — printable validation results document.
- `Task4_Illustrative_Timing_Waveform.png` — timing illustration.
- `SWYNEX_Task4_Simulation_Report_With_Evidence.pdf` — final report with evidence.
- `README.md` — task overview, assumptions, validation status, and file guide.

### 8. Reproduction Steps
1. Open the existing `digital_controller.v` RTL and `digital_controller_tb.v` testbench from the preceding task.
2. Run the testbench in the HDL simulator (for example, Vivado Simulator).
3. Inspect `clk`, `reset`, `enable`, `input_a`, `input_b`, and `output_y` in the waveform.
4. Confirm the testbench reports **FINAL RESULT: PASS** and **Total checks: 19**.
5. Save genuine waveform and console screenshots as evidence.
6. Review the validation spreadsheet and report.

### 9. Limitations
- Results apply to the supplied RTL and simulation testbench only.
- Synthetic unknown-input and out-of-domain scenarios are documented but marked **NOT RUN** unless separate simulator evidence is added.
- No synthesis, static timing analysis, FPGA hardware measurement, or physical timing signoff is claimed.

---
**SWYNEX VLSI Internship | Task 4 — Digital Controller Timing and Results**
