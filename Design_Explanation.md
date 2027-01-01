# Design Explanation – Student ID Based Pipelined Arithmetic

## 1. Arithmetic Operation

The assigned arithmetic operation is:

Y = (A + B) × C

A = 50, B = 4, C = 11

Expected output:

Y = (50 + 4) × 11 = 594

## 2. Pipeline Architecture

The design uses two pipeline stages.

**Stage 1 – Addition (@1)**

The first stage calculates the sum of A and B.

Sum = 50 + 4 = 54

**Stage 2 – Multiplication (@2)**

The second stage multiplies the intermediate sum by C.

Output = 54 × 11 = 594

## 3. Valid Signal Propagation

The input valid signal accepts data on alternate cycles.

The valid signal is passed through Stage 1 and Stage 2.

- valid_in indicates accepted input data.
- valid_s1 indicates valid data after Stage 1.
- valid_out indicates valid output after Stage 2.

The output must be considered meaningful only when valid_out = 1.

## 4. Cycle-by-Cycle Operation

The input data is accepted on alternate cycles.

For every accepted input:

1. Input values A, B and C enter the pipeline.
2. Stage 1 calculates A + B.
3. Stage 2 calculates the intermediate sum multiplied by C.
4. The valid signal propagates along with the data.
5. The output is meaningful when valid_out = 1.

## 5. Waveform Explanation

The Makerchip waveform displays the input signals, intermediate sum, final output and valid signals.

The values are:

- A = 50 (Hexadecimal: 32)
- B = 4
- C = 11 (Hexadecimal: B)
- Sum = 54 (Hexadecimal: 36)
- Output = 594 (Hexadecimal: 252)

The waveform demonstrates the arithmetic operations and valid-signal propagation through the two pipeline stages.

## 6. Pipeline Partitioning Justification

The arithmetic operation is divided into two stages to separate addition and multiplication.

This allows the intermediate result to be registered between stages and makes the data flow easier to understand and verify.

## 7. Conclusion

The student-ID-based arithmetic circuit was implemented using TL-Verilog in Makerchip. The design uses two pipeline stages and alternate-cycle valid control to perform the assigned arithmetic operation. The expected arithmetic result is 594.
## 8. Cycle-by-Cycle Pipeline Propagation

The arithmetic operation is performed through two pipeline stages.

| Pipeline Stage | Operation | Result |
|---|---|---|
| @0 | Input values are provided | A = 50, B = 4, C = 11 |
| @1 | Addition | Sum = 50 + 4 = 54 |
| @2 | Multiplication | Output = 54 × 11 = 594 |

### Valid Signal Propagation

1. At @0, valid_in indicates whether the input data is accepted.
2. At @1, valid_s1 carries the validity information from the first stage.
3. At @2, valid_out carries the validity information to the output stage.

The output is considered valid when valid_out is HIGH.

### Final Observation

The two-stage pipeline separates addition and multiplication. The valid signal travels along with the corresponding data, ensuring correct output identification.
## 9. Justification of Pipeline Partitioning

The arithmetic operation (A + B) × C is divided into two pipeline stages.

**Stage 1 – Addition:**
The first stage calculates the sum of A and B.

**Stage 2 – Multiplication:**
The second stage multiplies the intermediate sum by C.

**Reasons for using two stages:**

1. Separates addition and multiplication operations.
2. Reduces the amount of combinational work in each stage.
3. Makes the design easier to understand and verify.
4. Allows intermediate results to be stored between stages.
5. Supports efficient data flow through the pipeline.

Thus, a two-stage pipeline is selected according to the assigned student ID.
