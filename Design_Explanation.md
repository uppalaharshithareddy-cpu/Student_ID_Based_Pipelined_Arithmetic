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
