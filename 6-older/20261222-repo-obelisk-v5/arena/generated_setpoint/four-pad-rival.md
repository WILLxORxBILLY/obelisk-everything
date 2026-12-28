# Identical isolated cell sweeps can conceal a different joint return

Two passive four-pad devices agree on every isolated two-pad sweep for the candidate cells $13,24,14,23$. Under the same pad-3 drive and unit conductance on both occupied links, their pad-1 current contrasts between pairings are $-1/3$ and $-2/5$. Thus even complete isolated sweeps on the candidate cells do not determine the joint return. [Exact rational replay](four_pad_rival.py)

In both devices the open response to a jump drive $d$ is $Ad$ with $A=I_4$. Write the open response to applied flux $j$ as $Gj$. Take $G_0=I_4$ and $G_1=I_4+(e_1e_2^\top+e_2e_1^\top)/2$. These are symmetric positive definite. The latter is the inverse of a grounded conductance matrix with a $2/3$ resistor conductance between pads 1 and 2 and $2/3$ from each of those pads to ground. Pads 3 and 4 each have unit conductance to ground. For $G_0$ each pad has unit conductance to ground. Referencing the network voltages to the common controlled incident potentials $Ad$ implements the same jump-drive convention in both devices.

**Isolated access.** Select any candidate cell $S$ and activate only its link. Drive either endpoint with a jump or applied flux and read either endpoint voltage or outward link current. Both principal restrictions $A_{SS}$ and $G_{SS}$ are the identity in both devices. Write $b=(1,-1)^\top$ in the two endpoint coordinates. For every link strength $t\geq0$ the two endpoint voltages obey
$$
(I_2+tbb^\top)v_S=d_S+j_S,
\qquad i_S=tbb^\top v_S.
$$
This identifies the same full local maps for arbitrary simultaneous drives on the selected pair, including self and cross readings, open and loaded voltages, and both endpoint currents. Taking all strengths does not reveal $G_{12}$ of the transfer impedance because pads 1 and 2 never form one candidate cell.

**Joint access.** For pairing I use links $13,24$ and for pairing II use $14,23$. If $B$ has columns $e_i-e_j$ for these links in their listed order, the unit-conductance link currents in those orientations satisfy
$$
q=(I_2+B^\top G B)^{-1}B^\top A e_3,
\qquad i=Bq.
$$
In each pairing the first link has its positive end at pad 1. Under $G_0$ the matrix being inverted is $3I_2$. Under $G_1$ its diagonal is $3$ and its off-diagonal is $1/2$ in both pairings. The drive on the right is $(-1,0)^\top$ for I and $(0,-1)^\top$ for II.

| Open flux response | Pad-1 current in I | Pad-1 current in II | I minus II |
|---|---:|---:|---:|
| $G_0$ | $-1/3$ | $0$ | $-1/3$ |
| $G_1$ | $-12/35$ | $2/35$ | $-2/5$ |

The unmeasured entry couples **different links** in both preparations. Allowing an open flux drive at pad 2 with a voltage read at pad 1 distinguishes the devices immediately. Measuring the full four-pad $G$ together with $A$ and specifying the loads determines the joint return through the displayed equation. The example tests the sufficiency of two-pad access in this static linear model.

    python3 -B arena/generated_setpoint/four_pad_rival.py
