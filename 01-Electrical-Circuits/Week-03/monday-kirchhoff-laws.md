# Monday — Kirchhoff's Laws: KCL and KVL

**Week:** 03  
**Date:** 2026-12-14  
**Status:** Completed  
**Goal:** Understand the physical meaning of Kirchhoff's Current Law (KCL) and Kirchhoff's Voltage Law (KVL), apply them to nodes and closed loops, and recognize what additional information is needed to solve unknown circuit quantities.

## 1. Kirchhoff's Current Law (KCL)

KCL is based on conservation of electric charge.

At a circuit node, charge does not continuously accumulate in the ideal lumped-circuit model. Therefore, the algebraic sum of currents at a node is zero.

A convenient form is:

```text
Sum of currents entering = Sum of currents leaving
```

Using a sign convention, currents entering a node may be assigned a positive sign and currents leaving a negative sign (or vice versa), provided the convention is used consistently.

### Example 1 — One unknown outgoing current

Given:
- Incoming current: 8 mA
- Outgoing currents: 3 mA, 2 mA, and X

```text
8 = 3 + 2 + X
X = 8 - 3 - 2
X = 3 mA
```

### Example 2 — Two incoming currents

Given:
- Incoming currents: I1 = 5 mA and I2 = 2 mA
- Outgoing currents: I3 = 4 mA and X

```text
I1 + I2 = I3 + X
5 + 2 = 4 + X
X = 3 mA
```

**Important:** KCL applies at every node, not only at nodes where current visibly splits into multiple branches. In a simple series connection, it expresses the fact that the current entering a connection equals the current leaving it.

## 2. Kirchhoff's Voltage Law (KVL)

KVL is based on conservation of energy.

For any closed loop in a lumped circuit, the algebraic sum of all voltage changes around the loop is zero.

```text
Sum of voltage rises and drops around a closed loop = 0
```

Equivalently, for a single source and a set of voltage drops:

```text
Source voltage = Sum of voltage drops
```

The signs depend on the direction chosen to traverse the loop and the polarity of each element.

### Example — One unknown voltage drop

Given:
- Source voltage: 12 V
- Voltage drops: 4 V, 3 V, and X

```text
12 = 4 + 3 + X
X = 12 - 7
X = 5 V
```

## 3. KCL and KVL — What each law describes

| Law | Physical principle | Applied to | Main quantities |
|---|---|---|---|
| KCL | Conservation of electric charge | A node | Currents |
| KVL | Conservation of energy | A closed loop | Voltages |

KCL and KVL are complementary. They are not competing methods; circuit analysis often uses both.

## 4. Combined application — KCL and KVL in one circuit

Given:
- Source voltage: 12 V
- A series element with a voltage drop of 4 V
- Current reaching a node: 6 mA
- Two outgoing parallel branch currents: 2 mA and X

### Apply KCL at the branch node

```text
6 = 2 + X
X = 4 mA
```

### Apply KVL around the source loop

The voltage remaining across the parallel section is:

```text
12 = 4 + V_parallel
V_parallel = 8 V
```

Because both branches are connected across the same two nodes, each branch has the same voltage:

```text
V_branch1 = V_branch2 = 8 V
```

**Result:** The second branch current is 4 mA and the voltage across the parallel section is 8 V.

## 5. What can and cannot be determined from KVL alone?

Consider three resistors in series. The source voltage and the total current are known, but the individual resistor values are unknown.

KVL gives one relationship:

```text
V1 + V2 + V3 = V_source
```

The total resistance can also be found from Ohm's Law:

```text
R_total = V_source / I_total
```

However, neither equation alone tells us how the total resistance is distributed among the three resistors. Therefore, the individual voltage drops cannot generally be determined from the source voltage and total current alone.

Additional information is needed, such as:
- The individual resistor values; or
- Enough independent relationships between the resistor values, such as their ratio.

### Special case — Three equal resistors

If all three series resistors are equal, the same current flows through each and their voltage drops are equal. The source voltage is divided equally between them.

For a 12 V source:

```text
V1 = V2 = V3 = 12 V / 3 = 4 V
```

This equal division is valid because the resistances are equal. It must not be assumed for unequal or unknown resistors.

## 6. Key ideas

- KCL describes conservation of charge at a node.
- KVL describes conservation of energy around a closed loop.
- KCL applies at every node, including simple series connections.
- KVL gives a loop equation; one equation may not be enough to find several independent unknowns.
- Ohm's Law connects voltage, current, and resistance for a resistor.
- KCL, KVL, and Ohm's Law are commonly used together.

## 7. Self-assessment

- [x] Apply KCL when one current enters and multiple currents leave a node.
- [x] Apply KCL when multiple currents enter and multiple currents leave a node.
- [x] Apply KVL to determine an unknown voltage drop in a closed loop.
- [x] Explain why KCL is based on charge conservation.
- [x] Explain why KVL is based on energy conservation.
- [x] Combine KCL and KVL in a mixed series-parallel example.
- [x] Explain why KVL alone does not generally determine each individual voltage drop when several resistor values are unknown.
- [x] Identify the additional information needed to solve the individual voltage drops.

## 8. Reflection

- Why does KCL apply even when a node does not split current into multiple branches?
- Why must the direction of traversal and element polarity be considered when writing a KVL equation?
- What additional independent information is required when a circuit has multiple unknown resistor values?
- How do Ohm's Law, KCL, and KVL complement each other?

**Safety:** These examples use ideal circuit models and calculations. Use simulation for further practice; do not work on mains-voltage circuits.
