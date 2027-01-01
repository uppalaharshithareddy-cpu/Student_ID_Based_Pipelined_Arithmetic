# Student ID Based Pipelined Arithmetic Using TL-Verilog

## Student Details

- **College ID:** 25EG504F11
- **Selected Five-Digit ID:** 50411
- **Platform:** Makerchip
- **Language:** TL-Verilog

## 1. Student ID Selection

Original College ID: 25EG504F11

After removing alphabets: 2550411

Selected last five digits: 50411

## 2. Arithmetic Operand Calculation

| Parameter | Calculation | Value |
|---|---|---|
| A | First two digits | 50 |
| B | Middle digit | 4 |
| C | Last two digits | 11 |
| D | Sum of all digits | 11 |

## 3. Assigned Arithmetic Operation

Y = (A+B) × C

Y = (50+4) × 11

**Expected Output: Y = 594**

## 4. Pipeline Configuration

- Pipeline depth: 2 stages
- Stage 1: Addition (A+B)
- Stage 2: Multiplication by C

## 5. Valid Control Condition

Input data is accepted on alternate cycles.

Valid pattern: 1, 0, 1, 0, 1, 0, ...

## 6. Implementation

The arithmetic circuit will be designed and simulated using TL-Verilog in Makerchip.

## 7. Simulation Results

Simulation results, waveform outputs, and design screenshots are included in the `Screenshots` folder.

## 8. Conclusion

The design implements student-ID-based pipelined arithmetic using two pipeline stages and alternate-cycle valid control.
