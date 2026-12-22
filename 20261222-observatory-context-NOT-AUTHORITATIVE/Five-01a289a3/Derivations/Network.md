# How many meetings recover every relative origin?

The [restoration construction](Cuts.md) realizes independent bits on the unordered pairs of $k$ missing roles. Put one possible restoration at each of $s\ge2$ copies of the same completed population. Each copy carries an unknown graph $X_v$ on the roles. O064 gives one residual common transformation per connected component if full comparisons can pass across each meeting. Here the contacts are restricted. A meeting between copies $u$ and $v$ permits **one** partition of the roles and reads the crossing entries of $X_u+X_v$. How much of the network's memory survives, and how many meetings remove all ambiguity except the common origin?

The comparison is noiseless, repeated meetings refer to fixed preparations, the sites have fixed names, and an experimenter may choose a different role partition for each meeting. A sweep means one use of every network edge. This counts meetings, with no assertion that a physical copy can participate on many edges simultaneously. Absolute anchors, if present, must be counted separately.

## 1. The exact fibre for arbitrary contacts

For each unordered role pair $e=\{i,j\}$, draw an edge between copies if they have compared that pair at least once. Denote the resulting graph, including isolated copies, by $G_e$, and its component count by $c_e$. Then
$$
 \boxed{
 \#\text{absolute assignments consistent with a reached transcript}
 =2^{\sum_e c_e}.
 }
$$
The supplementary bits required for all **relative** assignments are exactly
$$
 \boxed{\sum_e(c_e-1).}
$$

For one pair, every observed equation is $X_u(e)+X_v(e)=b_{uv}(e)$. Choose one value in each connected component. The rest are determined by following a spanning tree. Every remaining edge agrees because the transcript was actually reached. Equivalently the differences of two solutions are constants on each component. Coordinates for distinct role pairs are independent by the quadratic construction. Removing the common simultaneous flip for each pair leaves the second count. One representative value per additional component, compared to the first component, attains it.

These statements continue to hold along the realized transcript of an adaptive deterministic protocol. A different assignment producing the same listed comparisons induces the same next choice at every stage. An independent random seed can likewise be held fixed. With full comparisons every $G_e$ is the same network, recovering O064's group count in its elementary abelian case. With one fixed anchor at one copy, precisely one degree of freedom per pair disappears. If distinct components have anchors, remove one degree for each anchored component instead.

## 2. A sharp law on complete networks

For $k\ge2$ let $R$ be the minimum number of sweeps guaranteeing recovery of **all** relative origins. On the complete graph of $s$ copies,
$$
 \boxed{R=\left\lceil\frac{\log_2 k}{s-1}\right\rceil.}
$$

**Necessity.** At one copy list, for each role, all the side bits assigned to it in incident meetings. Two roles with identical lists have never been separated there. Their comparison graph has an isolated vertex, so their relative value at that copy can be changed without affecting the observations. The $k$ lists must be distinct and have length at most $(s-1)R$. This holds on every transcript, including those produced by feedback.

**Construction.** Give each role $i$ a distinct word of $(s-1)R$ bits. Split it into $R$ blocks, and pad each block with an extra zero at copy $s$. In a given sweep write that block as $z_i(1),\ldots,z_i(s)$. On the link $uv$ assign the role to side
$$
 \sigma_i(uv)=z_i(u)+z_i(v)\pmod2 .
$$
For two distinct roles choose a block where their padded words differ. The difference $z_i+z_j$ is nonzero and vanishes at copy $s$, so it takes both values. The network edges separating these roles in that sweep are exactly the complete bipartite graph between zeros and ones of their difference. It is connected. Every $G_e$ is therefore connected. This scheme is fixed before any answers are received.

The zero used in the code just chooses a representative for a binary partition. It supplies no anchor for the underlying unknown restoration. In fact every graph $Z$ can still be added to every $X_v$ with no change in any reply. Thus even the optimal protocol leaves exactly $2^{\binom k2}$ absolute assignments.

## 3. A sharp law on trees, and the intermediate problem

For any connected network let $\lambda$ be its minimum edge cut. On the links across that cut the $k$ side signatures must all differ, by the same argument as before. Consequently
$$
 \left\lceil\frac{\log_2 k}{\lambda}\right\rceil
 \le R\le\lceil\log_2 k\rceil .
$$
For the upper bound, choose one bit of a distinct binary code per sweep and use the same partition across every link. Any two roles differ on some sweep, on which their comparison graph contains the whole network. A tree has a bridge, so the upper bound is sharp. So does any connected network with a bridge. A complete network attains the lower bound. A general network requires a family of edge labelings in which the support of every pairwise difference, united over sweeps, connects the copies. No equality for every graph is assumed.

| Eleven missing roles | Complete network | Tree |
|---|---:|---:|
| Two copies | 4 sweeps | 4 sweeps |
| Three copies | 2 | 4 |
| Four copies | 2 | 4 |
| Five or more copies | 1 | 4 |

Five fully connected copies can therefore recover all $4\cdot55=220$ relative bits in one sweep of ten meetings. Fifty-five absolute bits remain unresolved. Even one further complete sweep cannot reduce that common ambiguity. A resource constraint on simultaneous use or on the total number of meetings would have to be priced separately.

## 4. Why the answer can change when names are removed

The construction uses the ability to address each role. A hidden permutation of probe names changes the orbit problem. If a group $K$ of old placements acts freely and transitively, and an anonymous reference panel has setwise stabilizer $L\le K$, then complete relative measurements on a graph with $c$ components leave $|L|^c$ choices under the O064 alignment assumptions. Equality of every relative product $g_u^{-1}g_v$ implies $g'_u g_u^{-1}=g'_v g_v^{-1}$ along every edge. A common multiplier per component is necessary, and exactly the panel-preserving ones are sufficient. A collection of distinct panels replaces $L$ in each component by the intersection of the allowed multiplier subgroups there, expressed in one frame.

The effect of the role-address assumption can therefore be isolated experimentally. Compare a labeled complete sweep with an anonymous record of the same columns, retaining all comparison answers. At six omissions in O064's eight-generator ladder, a reflection fixing the two survivors persists in every invariant anonymous panel. This obstruction can coexist with successful named recovery.

[Program](network.py) · [Results](network.log) · [Native quotient](receipts/network.json). The fixed construction is checked at ten values of $k$ for two through seven copies. For three copies, all one-sweep protocols modulo reversal of each partition were enumerated for three, four and five roles. At five roles even the best transcript leaves two relative bits. At three roles the 512 absolute assignments have 64 relative profiles, eight assignments apiece. The count is checked directly, then the encoded quotient is compiled with Obelisk.
