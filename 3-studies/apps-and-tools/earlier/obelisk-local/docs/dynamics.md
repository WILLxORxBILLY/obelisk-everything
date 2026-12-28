# Dynamics

Suppose a hidden process has three states. State 0 stays fixed and the other two swap. A sensor reads state 0 as left, state 1 as right, and state 2 as an even mixture. Prepare only states 0 and 1. Is there a single stochastic rule that turns the first observed distribution into the second for every preparation?

Run [the three-state example](../examples/dynamics.json). The first reading after a swap retains half the contrast. The next reading restores full contrast. The unique rule would have to send right to the column `[-1, 2]`. The negative probability proves that no stochastic divider exists for this pair of times.

## Provide your own process with `dynamics`

Use rows to write the matrices. **Each column is a probability distribution** over outputs for one input. All entries are integers or strings such as `"1/2"`. Decimals, executable formulas and file references are outside the input language.

| Input | Meaning |
|---|---|
| `transition` | Hidden Markov step \(P\), an \(n\times n\) matrix. |
| `read` | Observation \(R\), an \(m\times n\) matrix. |
| `lift` | Preparation \(J\), an \(n\times m\) matrix. The tool checks \(RJ=I_m\). |
| `s`, `t` | Integer times with \(0\leq s<t\leq64\). |
| `initial` | Optional probability vector of length \(n\). The tool evaluates \(RP^s u\) and \(RP^t u\) for this hidden preparation separately. |

Omit both `read` and `lift` for full observation. Specify them together for a reduced record. A divider is tested on all preparations reachable through the chosen lift. An arbitrary `initial` vector can also be observed, even if it lies outside that family.

The code evaluates \(G(k)=RP^kJ\) and asks for a nonnegative matrix \(X\) with unit column sums satisfying \(XG(s)=G(t)\). It uses integer propagation and exact fractions. A `divisible` result certifies the supplied pair. A single `indivisible` pair refutes divisibility for all pairs in this model.

* For invertible \(G(s)\), the only candidate is \(G(t)G(s)^{-1}\). The result includes its smallest entry and the row and column labels in `at`.
* For singular \(G(s)\), look for two preparations with identical earlier readings and different later readings. [The three-cycle example](../examples/dynamics_collision.json) returns this witness. Identity and closed evolution can also give explicit dividers.
* Remaining small cases use a bounded exact feasibility solver. A `dual_certificate` gives weights \(y\) with \(yA\leq 0\) and \(yb>0\) for the system \(A\,\mathrm{vec}(X)=b\), \(X\geq0\). The equations list the entries of \(XG(s)=G(t)\) in row order, then the column sums of \(X\). The tool checks both inequalities. A budget stop returns `undetermined`.

Two conclusions have broader time scope. First, `closed_on_readings` checks \(RP=(RPJ)R\), which implies that the same stochastic rule advances every hidden distribution's readings at every step. Second, `observability.ranks_by_step` measures the ranks of the stacked rows \(R, RP, \ldots, RP^k\), starting at zero steps. Once the row span stops growing it is invariant under right multiplication by \(P\). The remaining `blind_dimension` counts hidden directions invisible at all times. If positive, the tool splits a nonzero kernel vector into two normalized distributions with the same complete sequence of readings.

## Compare the native hosts with `dynamics_host`

[Run the v6 example](../examples/dynamics_host.json). It uses four bins, a pooled reading, a step of 1/8 and times 1 and 2. Cone3D has a negative entry of **−371/3084800** at row 3, column 0. FlatMeridian has minimum zero. Other hosts can have negative entries too, so the sign alone cannot identify the geometry.

The tool uses the v6 conductance law \(P=I+hL\) with mirror exchange \(g=0\). The generator moves mass between neighboring sites according to the difference of their densities. The positive rational `h` must keep all entries of the step nonnegative.

* `pooled` allocates half of each site's mass to each endpoint bin. Its lift uses diagonal sites in proportion to volume.
* `fold` observes an unordered pair and distributes its mass among its sites in proportion to volume.

Choose `Cone3D`, `Cone3DExactArea`, `FlatMeridian`, `MatchedCylinder`, `OrderedTableHalfDiagonal` or `WeightedTable`. The other five run automatically with identical settings unless you set `controls` to `false`. An incompatible step or work estimate for a control returns `inapplicable` for that control.

## Scope and limits

Custom maps accept up to 12 hidden states and 12 readings, six digits per numerator or denominator, and a common denominator up to 128 bits per matrix. Native grids accept 2–8 bins for pooled observations and 2–5 for folded observations. The tool checks a bound on rational growth before propagation. Very large fractions may require shorter times or smaller denominators. The feasibility solver handles at most four readings, 256-bit common denominators for the two observed tables and 128 pivots. The output lists large matrices or witnesses withheld for space under `omitted_for_size`.

The [host constructors](../src/obelisk_local/dynamics_hosts.py) come from Obelisk v6 revision `b52ee004`, files `engine/arena/hosts.py`, `engine/arena/evaluate.py` and `engine/dynamics/divider.py`. The [solver](../src/obelisk_local/dynamics.py) adapts the divider calculation and the row-space construction of `engine/arena/observe.py`. The singular feasibility solver extends the original invertible case. The [tests](../tests/test_dynamics.py) reproduce the minimum entry, location and verdict of all 80 published pairs in `engine/dynamics/certs/divider.json`. These are finite calculations. Modeling assumptions about a physical system need their own justification.

## Compare transport with mirror exchange using `dynamics_arena`

[The transport example](../examples/dynamics_arena.json) asks whether two preparations with equal initial endpoint totals eventually look different. It uses all eight v6 hosts, including OrderedTable and MonotoneNull. The model varies mirror exchange independently of ordinary transport. Hosts that lack mirror partners report `n/a` for positive exchange. Every host also runs at zero exchange.

Choose lattice size `n` of 4 or 8 and a nonnegative rational strength `g`. Optionally provide two preparations. Each places half its mass on each of two exterior blocks, written as `[depth, radius]` with \(0\leq\text{depth}\leq\text{radius}\leq3\). Within each block the host's seed weights split the mass. Defaults are the crossed pair of preparations in the example. The v6 scaling sets the generator strength to \(g/(n/4)^2\).

For the four-bin pooled sensor \(Q\), generator \(L\) and signed preparation difference \(d\), the tool finds the first nonzero derivative \(Q L^k d\) at time zero, given in generator units. An order of zero means that the supplied preparations differ immediately. If every order below the site count vanishes, Cayley–Hamilton implies that the readings agree at all times. The separate `ties_at_every_strength` flag reports whether the sufficient invariant-subspace certificate for all exchange strengths applied. A false flag leaves that stronger question open unless a run shows separation.

The fine sensor uses every lattice bin. Its `fine_observability` record gives exact rational ranks of the stacked derivative rows up to saturation and the invisible dimension for arbitrary initial differences. In the example, Cone3D sees every direction over time while FlatMeridian has 16 invisible directions. The `lumping` object checks the generator after projecting partner pairs and redistributing at equal density. Its `equal_density_is_preserved` field tests whether ordinary transport keeps that restriction. The `monotone_null` fields test the pointwise signs of the decreasing reference profile.

The [arena code](../src/obelisk_local/dynamics_arena.py) evaluates the exact part of the v6 transport experiment. The tests reconstruct the exact sections of both `engine/arena/certs/transport_n4.json` and `transport_n8.json` at strengths 0, 1/4, 1 and 4. They cover identical host geometries, derivative witnesses, all-strength certificates, projected generators and null signs. The original floating-point time-one estimates are outside these checks.
