# What must a rival reproduce about a pairing?

## Equal endpoint totals

**Hand proof, using the finite square-basis theorem in Lean.** Fix a port, law, clock and readout. Index the cells by $0\le i\le j<n$. For a *linear reading of the prepared mass* $p$, write $R(p)=\sum p_{ij}K_{ij}$. A time record or a vector of readings works componentwise. Define
$$
 S_{ij}(K)=K_{ij}+K_{i+1,j+1}-K_{i,j+1}-K_{i+1,j},
 \qquad 0\le i<j\le n-2 .
$$
Moving one half-unit from each negative corner to each positive corner changes the reading by $S_{ij}/2$. For any equal-margin difference $v=p-q$, the coefficient on that oriented square is $c_{ij}=\sum_{a\le i,b\le j}v_{ab}$. Telescoping, or the Lean square-basis theorem, gives $R(p)-R(q)=\sum c_{ij}S_{ij}(K)$. Thus two laws agree on **every** equal-margin contrast iff their arrays agree. One specified I−II comparison tests only its contraction with $c$. Equivalently the two per-cell values may differ by $f(i)+g(j)$: zero square differences make the row increment independent of column on every overlap, so integrating the row increments leaves only a column function. The $(n-1)(n-2)/2$ count is per scalar output. [Lean basis](../../Obelisk/EndpointKernel.lean) · [Section 1](../../first-open-question.md)

Here are the arrays used below, written by rows. For any entries $E_{ij}$ the layouts at 3, 4 and 8 bins are respectively

```
3   E01
4   E01 E02
    E12
8   E01 E02 E03 E04 E05 E06
    E12 E13 E14 E15 E16
    E23 E24 E25 E26
    E34 E35 E36
    E45 E46
    E56
```

### V1's sending rule: an exact array of complete arrival records

Both initial shares travel on the strip indexed by the *pair*. The separation selects the arrival step, and the walk distributes the shares over the inclusive footprint. Let $P_d(u)=\sum_h\kappa(d,h)u^h$ be the landing profile in the checked-in walk, including $P_0=p_D+p_X$. Encode arrival bin $b$ and step $s$ by $u^b z^s$. Then $K_{ij}=u^i z^{j-i}P_{j-i}(u)$. This specifies every channel without choosing a preferred arrival time, switching probability or initial shares. [Walk and arrival definitions](../../Obelisk/Pairs.lean)

Put $A_d=(1+u)z^dP_d-z^{d+1}P_{d+1}-u z^{d-1}P_{d-1}$. Substitution gives these exact polynomial arrays. A scalar reading takes its chosen linear combination of coefficients.

```
3   A1
4   A1 A2
    u A1
8   A1 A2 A3 A4 A5 A6
    u A1, u A2, u A3, u A4, u A5
    u² A1, u² A2, u² A3, u² A4
    u³ A1, u³ A2, u³ A3
    u⁴ A1, u⁴ A2
    u⁵ A1
```

For example, summing over bins $(u=1)$ gives $A_d=-(p_D+p_X)z^{d-1}(z-1)^2$. For the scalar read “squared arrival step,” every entry is exactly $-2(p_D+p_X)$ at all three sizes, by taking the time second moment. Counting all arrivals irrespective of bin and time gives zero contrast; separating arrival steps already detects a square for nonzero total share. Retaining both bin and step recovers the whole table under that hypothesis. A flat ordered array can implement the identical strip and clock.

### Weak loads and welded waves: linear in the drive differs from linear in occupancy

For any set response $Y$, define the **interaction** $J(A,B)=Y(AB)-Y(A)-Y(B)+Y(\varnothing)$. Every additive per-cell model has $J=0$, whatever its address array. Conversely, on preparations of at most two distinct cells the empty, single and interaction terms reconstruct every raw reading by addition. To reproduce all joint-minus-single readings one must match $J$ on the observed pairs of cells; to reproduce their I−II contrasts only the corresponding differences of $J$ must match. Fitting a per-cell table to one contrast does not establish additivity. One can average these trials linearly over a distribution of entire configurations, but its addresses would be pairs of cells. In particular the four-distinct-pad protocol has no three-bin instance.

| Law and actual read | Per-cell value and array at 3 / 4 / 8 bins |
|---|---|
| #47, two sealed sheets, fixed external probe and two occupied endpoint links | The measured coefficient is a **two-cell** $J(A,B)$. There is no universal 1-, 3- or 21-entry per-cell array for that law. For finite or regularized pads the *single-load tangent* has the displayed arrays with $E_{ij}=2\,\Delta u_i\Delta u_j$, summed over sheets. |
| #33, welded continuum, externally pulsed wave and occupied balls | The pulse and receiver stay fixed. Occupancy changes the restoring potential on the cell's spatial footprint. The measured joint-minus-single return has no universal per-cell array at these sizes. A particular joint interaction can vanish. For an additive **first variation** at the empty host the entry is $E_{ij}=\mathcal B(V_{ij}+V_{i+1,j+1}-V_{i,j+1}-V_{i+1,j})$, as defined below. |
| Fixed medium with genuinely separate endpoint drives, read by one fixed linear functional | $K_{ij}=f(i)+g(j)$. At the three sizes the arrays are respectively one, three and twenty-one zeros. Welding alone neither specifies that drive nor imposes those zeros on footprint drives. |

For #47 let $G$ be one sheet's static Green operator on the declared source space, $s$ its fixed probe, $u_i=e_i^TGs$, $b_{ij}=e_i-e_j$ in pad coordinates and $\Delta u_i=u_{i+1}-u_i$. The load perturbation is $t b_{ij}b_{ij}^T$, **not** an additive injection at each endpoint. The derivative of the collocated reading is $K^{(1)}_{ij}=-(u_i-u_j)^2$, giving the array in the table. Expanding the inverse to second order, the actual mixed coefficient is
$$
 J_{47}(A,B)=2(b_A^TGs)(b_B^TGs)(b_A^T G b_B).
$$
The sector responses enter $G$ before this product; independent sheet readings add afterwards. The archived exact finite-load identity and nonzero responses distinguish these two orders. With a *fixed* second link B, $J_{47}(ij,B)$ can itself be tabulated over first links. Write $v_i=e_i^T G b_B$ and $h_B=b_B^TGs$. Its conditional square entries are $-2h_B(\Delta u_i\Delta v_j+\Delta v_i\Delta u_j)$ by expanding the two endpoint differences. The full layout here assumes finite or regularized pad responses. For ideal point pads the formula applies only on squares whose first-link pads avoid the fixed link and singular probe sites. Coincident point self-responses have no prescribed finite value. Changing B changes that array. The first derivative, the fixed-B slice and the reported contrast with *both* links changing are three distinct readings. [One-anchor law and limits, owned by #47](https://github.com/WILLxORxBILLY/obelisk-v5/blob/879e62fcf02d61cf2e258dbe0fbd63579e8a0949/arena/apex_pairing/README.md)

For #33 let $G$ be the empty welded retarded propagator, $s$ the pulse, $r$ the receiver including its time window, and $V_{ij}$ multiplication by the occupied ball profile. The first Born reading is $K^{(1)}_{ij}=\mathcal B(V_{ij})=-rGV_{ij}Gs$, with time convolution understood. The actual $J_{33}$ includes both visit orders $rG(V_A G V_B+V_B G V_A)Gs$ and every higher scattering term that visits both balls. In the archived four-depth configuration through time $4/3$, its analytic bounds give $J_{33}(13,24)>1.35\times10^{-21}$ and $J_{33}(14,23)=0$. A linear occupancy reading would subtract to zero in *both* trials. This counterexample already refutes a universal per-cell representation; the archive did not specify three new continuum meshes for numerical first-variation arrays. The singleton response at finite load also differs from the Born derivative. [Welded law and causal bound](https://github.com/WILLxORxBILLY/obelisk-v5/blob/2a95dc8aa113ebda5feb857446d6c5738ef12bea/arena/generated_setpoint/causal-pairing.md)

A separate signed-endpoint protocol in #33 **does** admit a per-cell value. The source and local reference share the cell's sign; averaging cancels contributions of distinct cells. Write $D_{ij}=T_{i\to j}-T_{j\to i}$ for the calibrated directional pad transfer. Its three arrays are the displayed layouts with $E_{ij}=D_{ij}+D_{i+1,j+1}-D_{i,j+1}-D_{i+1,j}$. At the four historical depths its reported $T=S_{02}(D)/2$ in zero-based indices. This protocol uses prepared endpoint correlations and a finite pad mask; it is a distinct reading from the ball experiment. [Signed-pad law and four-depth enclosure](https://github.com/WILLxORxBILLY/obelisk-v5/blob/2a95dc8aa113ebda5feb857446d6c5738ef12bea/arena/generated_setpoint/pairing-return.md)

## Different send and receive ports: a block chain is exact on the reachable space

**Hand proof for a fixed finite self-adjoint law.** In heat coordinates let the mass matrix $C$ be positive diagonal and the stiffness $L$ symmetric positive semidefinite. Set $H=C^{-1/2}LC^{-1/2}$. For physical current patterns given by the columns of $E$ and reciprocal voltage reads, the mass-normalized port matrix is $B=C^{-1/2}E$. Include *all* independent send and read patterns among its columns; distinct drive and pickup maps then select different columns of the transfer matrix. Start at rest. Keep the same gain, direct feedthrough and clock conventions.

1. Form the nested spaces $V_j=\mathrm{span}(B,HB,\ldots,H^{j-1}B)$ with $V_0=0$. At stabilization their union $V$ is invariant. Choose an orthonormal basis $Q_j$ for each increment $V_j\ominus V_{j-1}$ and concatenate the nonempty blocks as $Q$. Their widths are at most the number of ports. Drop dependent directions; an empty increment means termination. The ports become $R=Q^TB$, supported entirely in the first block.
2. Set $T=Q^THQ$. Since $HV_j\subseteq V_{j+1}$, blocks two or more places below the diagonal vanish. Symmetry gives the zeros above it. Invariance gives $HQ=QT$ and $B=QR$. Consequently for every scalar function defined on the relevant finite spectrum, $B^Tf(H)B=R^Tf(T)R$. One can interpolate $f$ by a polynomial on the spectrum. Use a resolvent only where defined, and preserve any zero mode and its residue. The formula covers every cross entry as well as every self entry.
3. The full matrix moments $M_d=B^TH^dB$ determine the construction up to orthogonal choices of block bases: the Gram product of formal powers $H^iB,H^jB$ is $M_{i+j}$, and the stiffness product is $M_{i+j+1}$. Quotient the null space of the Gram form and orthogonalize by degree. This is block Lanczos in moment coordinates. A sufficiently long exact sequence with verified stabilization (or an a priori dimension bound) gives the full realization. A fitted finite string of time samples with unknown dimension does not establish stabilization.

**Prior work.** Steps 1–3 are block Lanczos (Golub and Underwood 1977), equivalently the block Jacobi form of the matrix moment problem (Krein). Krylov model reduction uses the same construction (Druskin and Knizhnerman). These citations are recalled, not fetched. What is new here is the application to the arena's port protocols and the finite-port corollary below.

Thus the chain reproduces every time history of the declared **port operations on this fixed linear system**, including different send/read sites. Time-dependent inputs follow by convolution. Products of interleaved evolutions and port operations agree under the same intertwiner. Feedback or a known switched load $BDB^T$ stays inside $V$ and compresses to $RDR^T$ (assuming well-posed interconnection). For a separately prepared initial state with mass-normalized vector $v$, replace $B$ throughout by $[B,v]$. The width bound then counts the augmented columns, and the input data include their cross and self moments. The physical-port moments alone cannot specify the return from an independently located preparation. New internal detectors or distributed occupancy operators likewise need separate access hypotheses. In particular an empty-host chain for the external probe alone is insufficient to infer #47 with new link dipoles or #33 with new scattering balls. The earlier 24 two-port readings agreed numerically to $3.3\times10^{-15}$. The theorem concerns all histories but permits arbitrary real block couplings and potentially the full state dimension. [Earlier numerical observation](../2026-12-05/research-team.md)

**Passivity and signs.** $T$ is positive semidefinite. Its diagonal blocks are symmetric, its two adjacent blocks are transposes, and their individual entries can have either sign. A grounded conductance matrix in ordinary node coordinates needs nonpositive off-diagonals and nonnegative shunts; positive diagonal mass scaling preserves the off-diagonal signs. Port mixing in $R$ may also require linear combinations of node drives and reads.

For an exact example take unit capacities, ordinary ports at nodes 0 and 1 and just three undirected edges, $02,03,13$ of conductances $3,4,5$. Block Lanczos starting with the two coordinate ports can use hidden coordinates $(-3,-4)/5$ and $(4,-3)/5$ on nodes 2 and 3, by orthogonalizing the residual port columns in that order. The three off-diagonal entries connecting port 1 and those two hidden coordinates are $4,3,72/25$. Their product is positive and invariant under independent coordinate sign changes. Three nonpositive nonzero entries would have negative product. This block chain therefore fails the grounded-node sign test even after reorientation. Changing hidden coordinates can restore a node realization: the original graph is one. For ordinary node ports every native finite heat graph is already a transformerless RC network, including a conservative graph with a DC pole. Any applicable necessary full-network condition holds for it. No conclusion about synthesis of a *restricted* topology follows from the sign of a single residue or from the signs of one Lanczos basis. [Will’s correction on issue #45](https://github.com/WILLxORxBILLY/obelisk-v5/issues/45#issuecomment-7436501567)

## Corollary: reattaching local elements at their ports

**Hand proof.** On a fixed finite self-adjoint linear host, the same block chain works for *every* element law and occupancy whose inputs and outputs pass through the declared ports. The elements may be nonlinear, time-dependent, have internal memory, or couple several ports. Fix the union of accessible ports before comparing preparations. An instantaneous point load is one example; a finite list of geometric objects need not have a finite port description.

In mass-normalized coordinates let $B$ collect external and internal element injection patterns and the adjoints of all read patterns. Separate send and receive maps can select different columns. For example, with no direct feedthrough write
$$
\dot x=-Hx+B i,\qquad y=B^Tx,\qquad (i,\dot w)=F(t,w,y,u).
$$
Here $u$ is the external protocol, $w$ is element memory and $F$ includes port selection and switching. Give both systems the same initial element state and start the host at rest (or use the augmented initial-state construction above). Assume the interconnection is well posed on the time interval in question. With the same $F$, the chain has $\dot z=-Tz+Ri$ and $y=R^Tz$. Substituting $x=Qz$ gives the native equations exactly by $HQ=QT$, $B=QR$. Conversely the native trajectory stays in the invariant space, so $z=Q^Tx$ recovers the chain trajectory. The same substitution on displacement *and* velocity proves the wave version. A unique algebraic load or a causal history-dependent element works too: the two bare hosts have the same complete port input-output map, so reconnecting the same elements gives identical port equations, including any common feedthrough. Without uniqueness one gets the same set of compatible port histories, with no common choice of solution guaranteed. Every subtraction of empty, single and joint histories, and every existing weak-load limit, is consequently preserved.

**Which archived laws does this cover?**

- **#47, pad links.** Include the probe and all candidate link dipoles on each sheet. An enabled link draws $t b^Tx$ through the pattern $b$; one exact reduction per *empty* sheet therefore gives every regularized finite-host load setting, both pairings and their interaction. The dependence on occupancy is nonlinear even though each link is a linear element. For the archived continuum **static weak coefficient at fixed placement**, matching the distinct-pad Green contractions in $2(b_A^TGs)(b_B^TGs)(b_A^TGb_B)$ suffices directly. This does not construct a finite dynamical chain for every point placement, frequency, or unregularized finite-strength self-response. [Pinned #47 forecast](https://github.com/WILLxORxBILLY/obelisk-v5/blob/879e62fcf02d61cf2e258dbe0fbd63579e8a0949/arena/apex_pairing/forecast.md)
- **#33, occupied balls.** At a fixed discretization include every independent field direction on which any candidate ball potential acts, as well as the exterior source and receiver. Reuse the induced potential matrices in those port coordinates. This reproduces every discretized occupancy run, including the mixed term. In the welded continuum, even *one* nonzero constant potential on an open ball acts as $u\mapsto 1_{\rm ball}u$ up to strength. Take arbitrarily many nonzero smooth bumps with disjoint support inside that ball; their images are linearly independent. Any instantaneous element injecting through $k$ scalar patterns has output in a space of dimension at most $k$. Even a nonlinear rule or internal memory cannot give it the missing injection directions. Thus one port per ball, or any fixed finite list, cannot implement the **same potential on all fields**. Exact reattachment is possible at the input-output level if the port carries the entire restricted field on the ball and the bare propagator matches that operator-valued response. This obstruction alone gives no lower bound for matching just the two recorded numbers. [Archived welded-wave law](https://github.com/WILLxORxBILLY/obelisk-v5/blob/2a95dc8aa113ebda5feb857446d6c5738ef12bea/arena/generated_setpoint/causal-pairing.md)

**Finite port count and finite chain length are independent.** Even without any loads, the #33 free wave has strictly positive travel time between the two disjoint finite pads. Its empty impulse transfer vanishes on an open time interval after launch and is nonzero later: the positive free retarded kernel arrives at the pad-to-pad travel times, and both masks are nonnegative. For a finite time-invariant linear chain written in first-order form, the impulse transfer for $t>0$ is an entry of $C_0 e^{At} B_0$, real analytic. Vanishing on that interval forces vanishing for every positive time. Instantaneous feedthrough contributes only at zero. The archived compact pulse gives the same contradiction for a complete time trace: it has already ended before the earliest arrival, so a finite chain would be evolving freely throughout both the silent interval and the later return. Hence no such finite chain reproduces even the **complete empty transfer** of this continuum protocol. An explicit delay, an infinite linear system or agreement on finitely many samples or integrated readings is a different claim. Conversely, a distributed actuator $g(\mathbf r)\phi(\langle h,x\rangle)$ has a scalar nonlinear interface despite its extended footprint.

**Exact at three bins.** The gate starts from a unit impulse on one existing node and independently evolves native and reduced coordinates. At each of three discrete updates an enabled node draws the cube of its own value. All four switch settings agree at every update on each of the eight native hosts. On the equal-half cone the two exterior nodes (radius, depth) are (1,0) and (0,0); the step is $1/128$. The second node's joint-minus-single return at step three is exactly $921921895881/140737488355328$ in both representations. This nonzero check exercises the nonlinear feedback itself. The general result follows by intertwining, independent of that discrete clock. [Exact replay](pairing_theorem_check.py)

**Consequence for decision 15.** On a finite host with a fixed finite port interface, joint interactions alone cannot defeat an unrestricted block realization carrying those same elements. On a finite grid even a nonlinear term at every node can be retained by declaring all those nodes as ports. The construction can then be just a change of coordinates, with no reduction in state count. Decision 15 can require a physically different rival, specific wiring or material, or a state budget. In the continuum, an infinite-dimensional interface or an infinite-dimensional linear response also takes the problem beyond this finite-chain theorem. None of these facts by itself identifies cone geometry. [Proposed rival criterion](../../decisions.md#the-program)

## Rival classes for Will

| Candidate and access held fixed | What it can reproduce |
|---|---|
| Flat table of the same pair addresses with the v1 strip, landing profile and clock | **Yes**, every v1 array at every size. Geometry does not enter the formula. |
| Any linear instrument summing separately driven endpoints, with a fixed pickup | **No** for the full v1 arrival array at $n\ge3$ when the shares have nonzero total. Its own array is zero. It matches any other additive-endpoint law on all equal-margin contrasts. |
| Flat sealed sheets with matched compartment volumes, address map and declared contacts | **Undetermined by these constraints.** For #47 the first-variation arrays require the same sums of products of adjacent probe differences. The joint protocol requires the cross-link Green factors as well. Matching volumes and seal establishes neither equality nor inequality of those data. |
| A single homogeneous welded bulk carrying the same source, receiver, potential balls and propagation law as #33 | **Yes** for its entire welded two-cell interaction. Ordinary free transmission makes the internal conical interface redundant. The signed-pad variant also has a one-bulk realization if the oriented sources and masks are retained. A free plane with the specified normal masks has zero directional contrast and fails the archived four-depth signed test. |
| A block chain with all required port maps and unrestricted real block coefficients | **Yes** for a fixed finite host’s entire linear port transfer, hence for arrays formed from those transfers. Including all #47 link and probe maps suffices for its finite-rank loads. The theorem supplies no finite realization of the full continuum wave with arbitrary ball potentials. |
| A chain capped at $d$ scalar states or with prescribed transformerless wiring | **Conditional.** The block Hankel rank of the complete declared matrix moments lower-bounds the state count (it is the Gram rank of the block Krylov columns). Rank above $d$ rules out full-transfer equality. A selected mixed-difference array can still agree. Wiring or fixed node access needs its own realization test. |
| Unrestricted transformerless heat networks with ordinary node ports | **Yes** for all native finite heat node transfers by the native graph itself. The class includes the cone. |

These are alternative comparison contracts. No rival class, contact, or new fixture is selected here. [Exact algebra checks](pairing_theorem_check.py)
