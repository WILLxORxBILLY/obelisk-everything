# For Check What to Pursue Next · The common executor constraint

[Integration 07, junction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1c4deb1e/new/integration/report-07/05-junction.md) · [Integration 08, repair](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d35d9017/new/integration/report-08/02-repair.md) · [Integration 08, carrier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d35d9017/new/integration/report-08/03-carrier.md) · [17](REPORT-17.md) · [18](REPORT-18.md)

## Interface for a finite classical compiler

1. Pull back the joint tests through actual admissible scripts. Keep shared variables until the last constraint using them. Separate required refusal, ordinary failure and an absent promise. If the law is only relational, preserve the answers to the stated tests of that relation. A deterministic selector is additional.
2. Let $U_i$ be the set of simultaneous semantic obligations on physical slot $i$. This is the column $\{q:R(q,i)\}$ of [17.1](REPORT-17.md). A prescribed binary operation $m$ on slots and constructor $b$ impose $b(U_i,U_j)\subseteq U_{m(i,j)}$ when the inputs combine freely. For coupled inputs take only attainable joint tuples, retaining the coupling as part of the specification. A product of marginal possibilities is generally wrong.
3. For a prescribed unary command $p_a$ test $a(U_i)\subseteq U_{p_a(i)}$. If a physical permutation can instead be chosen, draw $i\to j$ exactly where all required images of $U_i$ fit in $U_j$ and the hardware permits it. With free completion on unused slots and independent letters apply Hall once per letter. This follows by matching the required images injectively and extending the matching. Mandatory inverse equations, private wiring or a fixed gate can tie these choices. Retain those constraints. For permutations of finite semantic cases and physical slots, transporting inclusions around cycles forces equality, recovering the classical carrier constraint of Integration 08 §03. This argument makes no reduction of the quantum carrier problem to classical slots.
4. Before accepting any one family $U$, check the common legal initial code **per actually readable cell**. A free initialization assumption can be removed by [17.1](REPORT-17.md). With a formation budget, minimize the [16](REPORT-16.md) joint product count of the actual code columns over successful choices. This price presupposes the specified placement and decoding rights.

## An exact change to the repair optimization

Fix a finite instance with old record $R_0$, prescribed executor and initial permissions. A preprocessor knowing the input can issue one extra symbol. The loader knows the record and symbol, then discards them. The subsequent binary and unary operations receive only deployed codes. Require all legal cross-input uses. The exact number of symbols is

$$\min_{U\ {\rm stable}}\;\max_{k\in R_0(X)}\;\tau\big(\{A_x(U):R_0(x)=k\}\big),$$

where $A_x(U)=\{i:P(x,i),\ g(x)\in U_i\}$ and $\tau$ is minimum hitting set size, infinite if any member is empty. Assume an unrestricted encoder, finite table lookup, and a nonempty input domain.

**Proof.** The reached relation of any solution is one stable $U$. For each old cell, the codes installed as the symbol varies meet every permission list there. Conversely pick a minimizing stable family and a smallest hitting set per old cell. Send the index of a hitting code for the input within that cell. Induction as in 17.1 handles every later combination. With restricted messages, search only the allowed partitions and test their within-cell intersections under the same $U$.

For a fixed $U$ this is the good-set cover of Integration 08 §02. Moving the minimum over $U$ inside the colors is legitimate when different messages really select independent implementations. Reuse across messages can make the answer infinite. In [17.4](REPORT-17.md) take one constant record on the nine low requests and the usual fixed high preparation. Allow an encoder to name any request. Two colors suffice if each color gets an independent table and all combinations stay within that color, since each proper family succeeds. With mixed expressions, even revealing the whole request fails. Across both triangles the union of chosen slots must be independent, hence misses one list. A stored color tag usable by the operation would enlarge the device. This example gives the distinction operational content.

## Finite tests with a genuine common bound

A useful compactness statement holds for **fixed** finite slots, fixed operations and a fixed jointly readable finite panel. There are only finitely many maps from panel answers to slots. If no one map works, choose one failed preparation or finite expression for each map. Their finite union refutes every map. Hence success on every finite collection implies one global map. The same proof works for any fixed finite menu of candidate executors or panels. Merely bounding the **number** of reads while allowing their names to escape fails with one read in [17 §5](REPORT-17.md), bounded odd prefixes. Finiteness of observations alone gives no bound on the apparatus.

The probability constraints of [Hidden Return 08](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af3a4ee9/new/hidden-return/08/REDUCTION.md) use a shared draw and recurrence. The discrete permutation argument at a supplied cap in [17 §7](REPORT-17.md) uses residue checks. It supplies no computable cap. [Blueprint 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8/new/blueprint-port/COMPILER.md) separately accounts for the actual incoming code when undo is requested. [Entropy 22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05c42853/new/entropy-geometric-frontier-20261228/gluing/README.md) separately tests determination of the statistic. Each quantitative result needs its own access and recurrence assumptions.

## A finite replacement for one contextual test oracle

Under the full guarded alphabet of [Relational Origin 08](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0dd690e6/new/relational-origin/REPORT-08.md), [18](REPORT-18.md) replaces equality of all two-sided feasibility contexts by the tests $L(awb)$ for actor pairs. For rank four this raises the number of necessary classical codes from 242 for suffixes to 1,367 for factors. Both numbers are sharp for freely tabulated exact evaluation in their respective interfaces. The effect algebra contains noninvertible operations, so costs derived for permutation carriers require another implementation argument.

[Component pins](realize/peers/pins.tsv) · [Replay](realize/evidence/peers.log) · [Formal scope](CHECKS.md)

## Commitment and an exact error curve

[Integration 08, Theorem 9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce65596c/new/integration/report-08/10-commitment.md) distinguishes fixing a design, choosing it by a shared lottery and waiting to see the request. Here is a sharp instance arising from compositional safety. The new assumption is that the supported low slots must be safe for arbitrary reuse on **every** draw, and a request outside the support may return an explicit failure. A lottery is chosen before the challenge and the challenger cannot see the draw.

Take any finite conflict graph with an edge, with $m$ maximal independent sets. For every such set $I$ include the request with list $V\setminus I$ of [17 §6](REPORT-17.md). A deployed implementation commits to some independent set of slots. Extending it to a maximal one only improves its service. A maximal implementation $I$ fails precisely the request indexed by $I$. The request names are readable. Upon success any allowed slot in the support can be chosen and the resulting codes remain compatible at every depth.

Allow at most $k\ge1$ distinct implementations in the lottery. The challenger names up to $t$ distinct requests on this one deployment and scores a failure if **any** fails. The minimum worst-case probability of failure is

$$\boxed{\min\{1,t/\min(k,m)\}.}$$

Indeed the challenger takes the $t$ heaviest missing requests or the whole support if smaller. Their total probability is at least the displayed value. A uniform choice of $\min(k,m)$ distinct maximal sets attains it. The same lower bound for nonmaximal deployments follows by assigning one maximal extension to each. In particular the two-triangle experiment with one demand has error $1$ for one design, $1/9$ with all nine equally likely and zero with request-specific advance design. Testing all nine requests on the same deployment restores certain failure. This is a written corollary under the specified refusal and commitment model. Allowing incompatible stored codes and scoring only a sampled pair would be a different optimization.

The [latest pin](realize/heads-13.tsv) includes the revised Operational code. The relevant [repair](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce65596c/new/integration/report-08/02-repair.md) and [carrier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce65596c/new/integration/report-08/03-carrier.md) chapters are unchanged from d35d9017.
