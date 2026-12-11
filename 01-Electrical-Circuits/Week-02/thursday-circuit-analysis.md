# Thursday — DC Circuit Analysis: Series, Parallel, and Mixed Circuits

**Week:** 02  
**Date:** 2026-12-10  
**Status:** Completed  
**Goal:** Apply Ohm's Law, equivalent-resistance methods, Kirchhoff's Current Law (KCL), and Kirchhoff's Voltage Law (KVL) to series, parallel, and mixed resistor networks.

## 1. Series circuit

### Given
- Supply voltage: V = 20 V
- R1 = 2 kΩ
- R2 = 3.5 kΩ
- R3 = 4.5 kΩ

The three resistors are connected in series, so the same current flows through all of them.

### Equivalent resistance

```text
R_eq = R1 + R2 + R3
R_eq = 2 kΩ + 3.5 kΩ + 4.5 kΩ
R_eq = 10 kΩ
```

### Total current

```text
I_total = V / R_eq
I_total = 20 V / 10 kΩ
I_total = 2 mA
```

### Voltage drops

Using Ohm's Law (V = I × R):

```text
V1 = 2 mA × 2 kΩ = 4 V
V2 = 2 mA × 3.5 kΩ = 7 V
V3 = 2 mA × 4.5 kΩ = 9 V
```

### KVL verification

The sum of the voltage drops around the loop equals the source voltage:

```text
V_source - V1 - V2 - V3 = 0
20 V - 4 V - 7 V - 9 V = 0
```

**Result:** R_eq = 10 kΩ, I_total = 2 mA, and the voltage drops are 4 V, 7 V, and 9 V.

## 2. Parallel circuit

### Given
- Supply voltage: V = 24 V
- R1 = 4 kΩ
- R2 = 12 kΩ

Both resistors are connected across the same two nodes, so the voltage across each branch is 24 V.

### Equivalent resistance

For two resistors in parallel:

```text
R_eq = (R1 × R2) / (R1 + R2)
R_eq = (4 kΩ × 12 kΩ) / (4 kΩ + 12 kΩ)
R_eq = 48 / 16
R_eq = 3 kΩ
```

### Total current

```text
I_total = V / R_eq
I_total = 24 V / 3 kΩ
I_total = 8 mA
```

### Branch currents

```text
I1 = V / R1 = 24 V / 4 kΩ = 6 mA
I2 = V / R2 = 24 V / 12 kΩ = 2 mA
```

### KCL verification

The current entering the node equals the sum of the branch currents:

```text
I_total = I1 + I2
8 mA = 6 mA + 2 mA
8 mA = 8 mA
```

**Result:** R_eq = 3 kΩ, I_total = 8 mA, I1 = 6 mA, and I2 = 2 mA.

## 3. Mixed series-parallel circuit

### Given
- Supply voltage: V = 18 V
- R1 = 2 kΩ, in series with the parallel section
- R2 = 6 kΩ
- R3 = 3 kΩ
- R2 and R3 are connected in parallel

### Step 1 — Equivalent resistance of the parallel section

```text
R_23 = (R2 × R3) / (R2 + R3)
R_23 = (6 kΩ × 3 kΩ) / (6 kΩ + 3 kΩ)
R_23 = 18 / 9
R_23 = 2 kΩ
```

### Step 2 — Total equivalent resistance

R1 is in series with the equivalent parallel section:

```text
R_eq = R1 + R_23
R_eq = 2 kΩ + 2 kΩ
R_eq = 4 kΩ
```

### Step 3 — Total current

```text
I_total = V / R_eq
I_total = 18 V / 4 kΩ
I_total = 4.5 mA
```

The current through R1 is the total current before it reaches the branch node.

### Step 4 — Voltage across each section

Voltage across R1:

```text
V1 = I_total × R1
V1 = 4.5 mA × 2 kΩ
V1 = 9 V
```

Voltage across the parallel section:

```text
V_23 = V_source - V1
V_23 = 18 V - 9 V
V_23 = 9 V
```

Since R2 and R3 are connected in parallel:

```text
V2 = V3 = V_23 = 9 V
```

### Step 5 — Branch currents

```text
I2 = V2 / R2 = 9 V / 6 kΩ = 1.5 mA
I3 = V3 / R3 = 9 V / 3 kΩ = 3 mA
```

### KCL verification

```text
I_total = I2 + I3
4.5 mA = 1.5 mA + 3 mA
4.5 mA = 4.5 mA
```

### KVL verification

There are two loops through the source:

```text
Loop through R1 and R2: 18 V - 9 V - 9 V = 0
Loop through R1 and R3: 18 V - 9 V - 9 V = 0
```

**Result:** R_eq = 4 kΩ, I_total = 4.5 mA, V1 = 9 V, V2 = V3 = 9 V, I2 = 1.5 mA, and I3 = 3 mA.

## 4. Follow-up analysis — changing a series resistance

The circuit above was reconsidered with R1 increased from 2 kΩ to 4 kΩ. The source voltage and parallel resistors remain unchanged.

The parallel equivalent resistance remains:

```text
R_23 = 2 kΩ
```

The new total resistance and current are:

```text
R_eq = 4 kΩ + 2 kΩ = 6 kΩ
I_total = 18 V / 6 kΩ = 3 mA
```

Voltage across R1:

```text
V1 = 3 mA × 4 kΩ = 12 V
```

Voltage across the parallel section:

```text
V_23 = 18 V - 12 V = 6 V
```

The parallel-section voltage decreases from 9 V to 6 V when R1 increases from 2 kΩ to 4 kΩ.

This is an example of voltage division. For a series combination of R1 and the equivalent parallel resistance R_23:

```text
V_23 = V_source × R_23 / (R1 + R_23)
```

The voltage across a section depends on its resistance relative to the total series resistance. Equal series-equivalent resistances divide the source voltage equally, but unequal resistances do not.

## 5. Key concepts demonstrated

- In a series path, the same current flows through every component.
- In a series loop, voltage drops add up to the source voltage (KVL).
- In parallel branches, the voltage across each branch is the same.
- At a node, incoming current equals the sum of outgoing branch currents (KCL).
- A mixed circuit can be simplified by reducing its parallel section first, then combining that equivalent resistance with the series resistance.
- Increasing a series resistance can reduce the voltage available across a downstream parallel section.
- When using kΩ and mA together, the product mA × kΩ gives volts.

## 6. Self-assessment

- [x] Calculate equivalent resistance in a series circuit.
- [x] Calculate voltage drops in a series circuit.
- [x] Verify a series circuit using KVL.
- [x] Calculate equivalent resistance in a two-branch parallel circuit.
- [x] Calculate total and branch currents in a parallel circuit.
- [x] Verify a parallel circuit using KCL.
- [x] Reduce a mixed series-parallel circuit step by step.
- [x] Calculate voltage and current in each section of a mixed circuit.
- [x] Explain how increasing a series resistance changes the voltage across a parallel section.

## 7. Reflection

- Why is current identical through components connected in one series path?
- Why does each branch in a parallel network have the same voltage?
- How do KCL and KVL provide independent checks on circuit calculations?
- Why does the parallel section receive less voltage when the series resistance is increased?
- Can I simplify a mixed network before calculating its total current?

## Related notes

- [Monday — Series and Parallel Circuits](monday-series-parallel-circuits.md)

**Safety:** These exercises use ideal resistor networks and calculations on paper. Use circuit simulation for further practice; do not work on mains-voltage circuits.
