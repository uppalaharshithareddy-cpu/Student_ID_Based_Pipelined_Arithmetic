# Assignment 2 – Questions and Answers

## Q1. What is your original Student ID?

25EG504F11

## Q2. How did you select your five-digit Student ID?

First, I removed all alphabets from my college ID.

Original ID: 25EG504F11

After removing alphabets: 2550411

I selected the last five digits from the remaining numbers.

Selected five-digit ID: 50411

## Q3. How are the arithmetic operands calculated?

- A = First two digits = 50
- B = Middle digit = 4
- C = Last two digits = 11
- D = Sum of all digits = 5+0+4+1+1 = 11

## Q4. Which arithmetic operation is assigned?

The last digit is 1. Therefore, the assigned operation is:

Y = (A+B) × C

## Q5. What is the expected output?

Y = (50+4) × 11

Y = 54 × 11

Y = 594

## Q6. What is the required pipeline depth?

The second-last digit is 1. Therefore, the required pipeline depth is two stages.

## Q7. What is the valid-control condition?

The first digit is 5. Therefore, input data is accepted on alternate cycles.

Valid pattern: 1, 0, 1, 0, 1, 0...

## Q8. Explain the two pipeline stages.

Stage 1: Addition of A and B.

50 + 4 = 54

Stage 2: Multiplication of the intermediate result by C.

54 × 11 = 594

## Q9. What is TL-Verilog?

TL-Verilog is a transaction-level hardware description language used to describe pipelined digital circuits.

## Q10. What is the conclusion?

The student-ID-based pipelined arithmetic circuit was implemented using TL-Verilog in Makerchip. The design uses two pipeline stages and alternate-cycle valid control to perform the assigned arithmetic operation.
