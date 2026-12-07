# Monday — Series and Parallel Circuits

**Week:** 02  
**Date:** 2026-12-07  
**Status:** Completed  
**Goal:** Understand how resistors behave in series and parallel, calculate equivalent resistance, and apply Ohm's Law to find circuit current.

## 1. Resistors in series

Resistors are connected in series when they are connected along a single path, so the same current flows through every resistor.

### Main properties
- The current is the same through all components in the series path.
- The source voltage is divided across the resistors.
- The equivalent resistance is the sum of all individual resistances.

**Formula:**

```text
R_eq = R1 + R2 + ... + Rn
```

### Worked example — Series circuit

Given:
- R1 = 3 Ω
- R2 = 5 Ω
- Supply voltage V = 16 V

Calculate the equivalent resistance:

```text
R_eq = R1 + R2
R_eq = 3 Ω + 5 Ω
R_eq = 8 Ω
```

Calculate the total current using Ohm's Law:

```text
I = V / R_eq
I = 16 V / 8 Ω
I = 2 A
```

**Answer:** The equivalent resistance is 8 Ω and the circuit current is 2 A. The same 2 A flows through both resistors.

## 2. Resistors in parallel

Resistors are connected in parallel when both ends of each resistor are connected to the same two nodes. Each resistor forms a separate branch.

### Main properties
- The voltage across every parallel branch is the same.
- The total current is the sum of the branch currents.
- Adding another resistive branch provides an additional path for current. With the supply voltage unchanged, the total current increases and the equivalent resistance decreases.
- The equivalent resistance is lower than the smallest individual resistance (for two or more positive, finite resistances).

### General formula

```text
1 / R_eq = 1 / R1 + 1 / R2 + ... + 1 / Rn
```

For two resistors, this can be rearranged to:

```text
R_eq = (R1 * R2) / (R1 + R2)
```

### Derivation for two resistors

Start with:

```text
1 / R_eq = 1 / R1 + 1 / R2
```

Use a common denominator:

```text
1 / R_eq = R2 / (R1 * R2) + R1 / (R1 * R2)
1 / R_eq = (R1 + R2) / (R1 * R2)
```

Taking the reciprocal of both sides gives:

```text
R_eq = (R1 * R2) / (R1 + R2)
```

This simplified formula applies to two resistors in parallel.

### Worked example — Parallel circuit

Given:
- R1 = 6 Ω
- R2 = 3 Ω
- Supply voltage V = 12 V

Calculate the equivalent resistance:

```text
R_eq = (R1 * R2) / (R1 + R2)
R_eq = (6 Ω * 3 Ω) / (6 Ω + 3 Ω)
R_eq = 18 / 9
R_eq = 2 Ω
```

Calculate the total current:

```text
I_total = V / R_eq
I_total = 12 V / 2 Ω
I_total = 6 A
```

**Answer:** The equivalent resistance is 2 Ω and the total current is 6 A.

### Branch-current check

The voltage across each parallel resistor is 12 V.

For R1:

```text
I1 = V / R1
I1 = 12 V / 6 Ω
I1 = 2 A
```

For R2:

```text
I2 = V / R2
I2 = 12 V / 3 Ω
I2 = 4 A
```

The total current is the sum of the branch currents:

```text
I_total = I1 + I2
I_total = 2 A + 4 A
I_total = 6 A
```

This is consistent with Kirchhoff's Current Law (KCL): the total current entering a node equals the total current leaving it.

## 3. Series vs. parallel — comparison

| Property | Series connection | Parallel connection |
|---|---|---|
| Current | Same through every resistor | Divides among branches |
| Voltage | Divided across resistors | Same across every branch |
| Equivalent resistance | Sum of resistances | Reciprocal sum |
| Effect of adding a resistor | Equivalent resistance increases | Equivalent resistance decreases |

## 4. Key formulas reviewed

| Quantity | Formula |
|---|---|
| Series equivalent resistance | R_eq = R1 + R2 + ... + Rn |
| Parallel equivalent resistance | 1/R_eq = 1/R1 + 1/R2 + ... + 1/Rn |
| Two resistors in parallel | R_eq = (R1 * R2) / (R1 + R2) |
| Ohm's Law | I = V / R |
| Total current in parallel branches | I_total = I1 + I2 + ... + In |

## 5. Simulation practice

Use the [Falstad Circuit Simulator](https://falstad.com/circuit/) to build and inspect the two example circuits.

Suggested checks:
1. Build the 16 V series circuit with 3 Ω and 5 Ω resistors. Verify that the current is 2 A through both resistors.
2. Build the 12 V parallel circuit with 6 Ω and 3 Ω resistors. Verify that the branch currents are 2 A and 4 A, and that the total current is 6 A.
3. Compare the source current and the voltage across each resistor in both circuits.

The simulator is a learning aid. Compare its results with the hand calculations.

## 6. Self-assessment

- [x] Calculate equivalent resistance for resistors in series.
- [x] Calculate total current in a series circuit using Ohm's Law.
- [x] Calculate equivalent resistance for two resistors in parallel.
- [x] Calculate total current in a parallel circuit.
- [x] Explain why adding a parallel branch decreases equivalent resistance.
- [x] Derive the two-resistor parallel formula using a common denominator.
- [x] Build and verify both example circuits in Falstad.

## 7. Reflection

- Why is the current the same through all resistors in a series path?
- Why is the voltage the same across parallel branches?
- What changes in a parallel circuit when another branch is added while the supply voltage remains constant?
- Can I derive the two-resistor parallel formula without looking at the notes?

## References

- [Falstad Circuit Simulator](https://falstad.com/circuit/)
- [All About Circuits — Simple Series Circuits](https://www.allaboutcircuits.com/textbook/direct-current/chpt-5/simple-series-circuits/))
- [All About Circuits - Simple Parallel Circuits](https://www.allaboutcircuits.com/textbook/direct-current/chpt-5/simple-parallel-circuits/)

**Safety:** Use simulation for these exercises. Do not work on mains-voltage circuits.
