# Thursday — Kirchhoff's Laws: Circuit Applications

**Week:** 03  
**Date:** 2026-12-17  
**Status:** Completed  
**Goal:** Apply KCL, KVL, and Ohm's Law together to analyze a circuit with two independent voltage sources connected to a common node.

## 1. Circuit A — Two sources feeding a common node

### Given

- Source V1 = 12 V
- Source V2 = 6 V
- R1 = 2 kΩ
- R2 = 1 kΩ
- R3 = 1 kΩ
- The negative terminals of both sources are connected to the common ground (GND).
- The positive terminal of each source connects to node X through its series resistor.
- R3 connects node X to GND.

The unknown node voltage is Vx, measured relative to GND.

### Choose current directions

For the initial analysis, define:
- I1 from the 12 V source through R1 toward node X.
- I2 from the 6 V source through R2 toward node X.
- I3 from node X through R3 toward GND.

These directions are consistent with the final positive current values.

### Express the branch currents using Ohm's Law

The voltage across R1 is the difference between the source voltage and the node voltage:

```text
VR1 = 12 - Vx
I1 = (12 - Vx) / 2 kΩ
```

For R2:

```text
VR2 = 6 - Vx
I2 = (6 - Vx) / 1 kΩ
```

For R3, the other terminal is at ground (0 V):

```text
VR3 = Vx - 0 = Vx
I3 = Vx / 1 kΩ
```

Because mA × kΩ = V, the resulting current values are in mA when voltage is in V and resistance is in kΩ.

### Apply KCL at node X

The currents entering node X equal the current leaving through R3:

```text
I1 + I2 = I3
```

Substitute the expressions:

```text
(12 - Vx) / 2 + (6 - Vx) / 1 = Vx / 1
```

Multiply both sides by 2:

```text
12 - Vx + 12 - 2Vx = 2Vx
24 - 3Vx = 2Vx
24 = 5Vx
Vx = 4.8 V
```

**Result:** The node voltage is Vx = 4.8 V relative to GND.

### Calculate the branch currents

```text
I1 = (12 - 4.8) / 2 = 7.2 / 2 = 3.6 mA
I2 = (6 - 4.8) / 1 = 1.2 mA
I3 = 4.8 / 1 = 4.8 mA
```

### Verify KCL

```text
I1 + I2 = I3
3.6 mA + 1.2 mA = 4.8 mA
4.8 mA = 4.8 mA
```

### Verify KVL in both loops

Left loop (12 V source, R1, and R3):

```text
12 V - 7.2 V - 4.8 V = 0
```

Middle loop (6 V source, R2, and R3):

```text
6 V - 1.2 V - 4.8 V = 0
```

Both loop equations satisfy KVL.

### Circuit A results

| Quantity | Result |
|---|---:|
| Node voltage Vx | 4.8 V |
| Voltage across R1 | 7.2 V |
| Voltage across R2 | 1.2 V |
| Voltage across R3 | 4.8 V |
| Current I1 | 3.6 mA |
| Current I2 | 1.2 mA |
| Current I3 | 4.8 mA |

Both sources deliver current toward node X in this operating condition. The current through R3 is the sum of the two source-branch currents.

## 2. Circuit B — Change one source and observe the whole network

The second source is changed from 6 V to 10 V. All resistors and the 12 V source remain unchanged.

### Re-write KCL

```text
(12 - Vx) / 2 + (10 - Vx) / 1 = Vx / 1
```

Multiply both sides by 2:

```text
12 - Vx + 20 - 2Vx = 2Vx
32 = 5Vx
Vx = 6.4 V
```

### Calculate the new currents

```text
I1 = (12 - 6.4) / 2 = 5.6 / 2 = 2.8 mA
I2 = (10 - 6.4) / 1 = 3.6 mA
I3 = 6.4 / 1 = 6.4 mA
```

### Verify KCL

```text
2.8 mA + 3.6 mA = 6.4 mA
```

### Verify KVL

```text
12 V - 5.6 V - 6.4 V = 0
10 V - 3.6 V - 6.4 V = 0
```

Both loops satisfy KVL.

### Compare the two operating conditions

| Quantity | V2 = 6 V | V2 = 10 V |
|---|---:|---:|
| Node voltage Vx | 4.8 V | 6.4 V |
| I1 | 3.6 mA | 2.8 mA |
| I2 | 1.2 mA | 3.6 mA |
| I3 | 4.8 mA | 6.4 mA |
| VR1 | 7.2 V | 5.6 V |
| VR2 | 1.2 V | 3.6 V |
| VR3 | 4.8 V | 6.4 V |

### Interpretation

Increasing V2 from 6 V to 10 V raises the common node voltage from 4.8 V to 6.4 V.

This changes the voltage across every connected resistor:
- The voltage across R2 increases, so I2 increases.
- The voltage across R3 increases, so I3 increases.
- The voltage across R1 decreases because node X moves closer to the 12 V source potential, so I1 decreases.

The branches are connected to the same node, so they are not independent. Changing one source can change the node voltage and therefore affect currents in other branches, even when their resistances and their own source remain unchanged.

## 3. Key concepts learned

- With multiple voltage sources, do not add source voltages automatically. First identify how the sources are connected and choose a reference node.
- A node voltage can be treated as an unknown and solved using KCL.
- Ohm's Law expresses each branch current in terms of the voltage difference across that branch and its resistance.
- KCL at a node and KVL around independent loops are complementary checks.
- The voltage across a resistor is the difference between the potentials at its two terminals.
- Changing one source can alter the shared node voltage and the currents in several branches.
- A chosen current direction is a reference. If a solved current is negative, its actual direction is opposite to the assumed direction.

## 4. Self-assessment

- [x] Draw a circuit with two voltage sources sharing a common ground.
- [x] Identify the common node and define current directions.
- [x] Express each branch current using Ohm's Law and the unknown node voltage.
- [x] Construct and solve the KCL equation for node X.
- [x] Verify the current balance at node X.
- [x] Verify KVL around both independent loops.
- [x] Predict and explain how changing one source affects the other branch currents.
- [x] Distinguish source voltage from the voltage drop across a resistor.

## 5. Reflection

- Why must the voltage difference across each resistor be written using the potentials at both of its terminals?
- Why does changing V2 affect I1 even though V1 and R1 do not change?
- What does a negative current result mean when a reference direction has already been selected?
- How do KCL, KVL, and Ohm's Law work together in node-voltage analysis?

**Safety:** These examples use ideal DC circuit models. Use simulation for further practice; do not work on mains-voltage circuits.

