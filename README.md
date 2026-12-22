# Digital Controller (Simulated) — Task 01: Specify Logic

## 1. Purpose
Specify the logic of the fictional practice digital controller from the supplied synthetic dataset.
The required task output is a truth table, supported by assumptions and validation evidence.

## 2. Derived logic
The supplied 16-row practice dataset has output HIGH only for reset=0, enable=1,
input_a=1 and input_b=1. The derived Boolean expression is:

    output_y = NOT(reset) AND enable AND input_a AND input_b

The Verilog implementation is in `rtl/digital_controller.v`.

## 3. Truth table
See `output/truth-table.csv`. It contains all 16 combinations of the four binary inputs.
The output is 1 only for (reset, enable, input_a, input_b) = (0,1,1,1);
all other combinations produce 0.

## 4. Assumptions and decisions
- `reset`, `enable`, `input_a`, and `input_b` are single-bit binary inputs.
- Reset is active HIGH and has priority: when reset=1, output_y=0.
- Enable is active HIGH. When enable=0, output_y=0.
- Both data inputs must be HIGH for output_y to become HIGH.
- Missing input values are not present in the supplied 16 rows. For the additional
  synthetic missing-input test only, a missing value is treated as 0 (fail-closed).
- Values outside {0,1} violate the documented binary-input constraint and are rejected
  by the validation script; they are not silently converted.
- The specified logic is combinational, so it has no clock input or stored state.
  If integrated into a sequential controller, a possible interface assumption is a
  positive-edge-triggered clock with synchronous active-HIGH reset. That is an integration
  option, not behavior demonstrated by the supplied dataset.

## 5. Validation
See `output/validation-results.csv` and `evidence/validation-log.txt`.
Tests include a normal case, missing-input case, constraint violation, and reset case.
All 16 supplied practice records are also compared in `output/practice-results.csv`.

## 6. Reproduction
Requirements: Python 3 and pandas.
Run from this directory:

    python validate.py

The script regenerates the practice results, truth table, validation results, and log.
The Verilog file can be opened in a text editor or an HDL tool such as Vivado.
No FPGA synthesis or hardware measurement is claimed.

## 7. Limitations
- The task brief asks for logic specification and a truth table, not a complete RTL testbench
  or physical implementation.
- The dataset provides no clock timing, latency, setup/hold, or reset-release requirements.
- The missing-input policy and invalid-value rejection are explicit synthetic validation
  assumptions, not rules supplied by the original dataset.
- Results are simulated/software-checked; no physical hardware validation was performed.

## 8. Input provenance
Original supplied files are preserved in `input/`. The source dataset is fictional practice
data as described in the supplied learning guide. Additional test cases are clearly labeled
synthetic.
