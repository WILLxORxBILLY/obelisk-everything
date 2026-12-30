# 02 · When the initial seed budget can be removed

[Journal](JOURNAL.md) · [First experiment](REPORT-01.md) · [Finite controls](delays.py) · [Results](evidence/delays.json)

The last question in [Hidden Return 04 §11](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b98/new/hidden-return/04/REPORT-04.md) asks whether the target supplies a computable preparation cutoff. Here is a positive result **for a recurrent deterministic prelude followed by a finite experiment**, including unbounded deterministic continuations. Infinitely many distinct histories may launch a stochastic test. Neither the number of initial seeds nor the size of the device is fixed in advance.

The move is to average over all legal returns to the root. This produces a distribution at each public vertex that transports **exactly** on every enabled edge. Its different weight levels can be split into compatible sets of public vertices. Those sets carry simultaneous response plans. The resulting finite test is linear, even though a command may release a random observation correlated with later answers.

## A · Contract

Use the finite classical permutation device of [Appendix A](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b98/new/hidden-return/04/COMPLETION.md). One initial distribution, deterministic pre-action symbol and a permutation per letter, no fresh randomness, no device access to the transcript. A named stop tag is a deterministic read at a stopping point. The experimenter selects legal commands externally. Missing commands are unconstrained. Optional inverse pairs and self-inverse commands are allowed. There are no other prescribed physical equations. All alphabets, menus and graphs below are finite.

1. A strongly connected directed **prelude** has a root $q_0$. Each legal edge $q→r$ has a command $a$, a prescribed deterministic emitted symbol (possibly silent), and the destination is fixed by $q,a$. A vertex may require stop tags. No input word limit.
2. At each vertex there is a finite menu of finite test trees. A tree may branch by chosen command and emitted symbol. Every test at the same vertex has the same requirements after **every** incoming prelude history. Equivalently each specified action and output cylinder in that tree has a prescribed probability. Include all prefixes, also the zero outcomes of a requested action. A missing command differs from a required zero outcome. Conditional inputs can be converted to cylinders by multiplication. An explicit delimiter can be an ordinary command. A menu switch gives the device no hidden control line.
3. Leaves may additionally impose deterministic specifications from a finite graph of partial commands, emitted symbols, stop tags and successors. This allows an unbounded deterministic tail. Branch obligations only apply on actual outcomes. Random choices arbitrarily far apart in an unrestricted graph are outside this result.

Treat different root preparations separately when disjoint devices are permitted. Feasibility below concerns one root. The runner can select a later command on the basis of an actual outcome. No independence across tests is assumed.

## B · Finite construction

Create a type $L$ with the following finite data.

* A subset $S_L$ of prelude vertices, possibly empty. At a point of type $L$ all their immediate deterministic requirements hold.
* A full assignment of one emitted symbol per command and one value per tag. Assignments outside the obligations can be arbitrary.
* For every test root required by $S_L$, a deterministic plan. A plan specifies the assigned outcome for **each** offered command and a continuation plan for that outcome, recursively down the finite tree. Include a place for a plan at every internal node of every tree, even when the node is not a root. Use the empty marker where there is no obligation. Reject any conflict with the local assignment or stop requirements. For a forbidden outcome either exclude it or include its zero-probability equation. Distinct syntactic nodes can have different plans, but must agree on every common present output.
* A set of deterministic tail obligations. Require local output and tag agreement. Include every required leaf obligation at the location where that leaf is reached. Terminal test nodes can be represented by plans of depth zero with these checks.

For an arrow $L\xrightarrow{a}M$ require all of the following.

1. For **each** prelude edge $q\xrightarrow a r$, require $q∈S_L$ **iff** $r∈S_M$.
2. Every plan present in $L$ that offers $a$ must have its specified child plan at the corresponding node in $M$ for the emitted outcome. Include its leaf requirements there. The same test node at a physical point needs only one plan, because the device is deterministic from that point.
3. Propagate every enabled deterministic tail obligation forward. Only condition 1 uses an equivalence.

For inverse letters require the opposite condition on the reversed pair as well. For each letter find nonnegative $x^a_{LM}$ on allowed pairs with both margins $c$, a nonnegative vector indexed by types. A paired inverse uses the transpose, a self-inverse uses a symmetric transport. Impose

$$
 \sum_{L:q_0∈S_L}c_L=1,\qquad
 \sum_{L:q∈S_L,\,L\text{ follows }h}c_L=p_{q,h}.
$$

The second equation applies to each requested test cylinder $h$ launched at $q$, including its empty cylinder. “Follows” examines the root plan along the supplied commands. The plans already exist when the unknown weights are chosen, so these are linear constraints with fixed integer coefficients.

**Theorem.** This program is feasible iff some finite closed device satisfies the contract. If $p$ is the number of scalar unknowns *before* the normalization and test rows, $p^2p!$ bounds both sufficient states and sufficient initial support whenever a solution exists. The bound is deliberately coarse and independent of denominators. Rational or real-algebraic targets give a decision procedure. No polynomial size or optimality of this bound is claimed.

## C · Why the averaging is legitimate

Suppose a device exists with initial law $μ$. The permutations realized by directed loops at $q_0$ form a finite group $H$. Concatenation gives multiplication and taking positive powers supplies the inverse of each loop permutation. Include the empty loop. Average $μ$ over $H$. Every loop is a legal deterministic prelude, so the averaged law $ν$ still satisfies all targets after every continuation. This use of linearity requires cylinder probabilities, not conditional probabilities taken in isolation.

Push $ν$ to $q$ along any directed path from the root. Two such paths can be followed by the **same** path back to the root. Both resulting measures equal $ν$ by invariance, and the return permutation is injective on measures. Therefore the pushed law $ν_q$ is path independent. For every prelude edge, $ν_r(ax)=ν_q(x)$, where $ax$ denotes the destination of $x$ under letter $a$.

Here a single stationary measure on the whole apparatus would lose information. Sort all distinct positive values of all the $ν_q(x)$ as $0=t_0<t_1<\cdots<t_m$. On a full copy of the device for level $j$ put

$$ S(x,j)=\{q:ν_q(x)≥t_j\},\qquad \text{mass per point}=t_j-t_{j-1}. $$

The prelude equivalence now holds exactly, in both directions. Label the copies by their actual deterministic test plans wherever required and propagate all their descendants and deterministic tails. A forbidden cylinder has zero total mass, so no positive atom at its launch can follow it. Every plan reached at a node from multiple histories agrees by determinism. Keep empty copies too. Count masses and permutation edges by type. Telescoping the increments gives $ν_q(x)$ and all the desired rows. This proves necessity without a bound on seed count.

## D · Why real weights give a finite machine

Remove the normalization and test equations temporarily. The remaining cone is $Az=0$, $z≥0$ with integer entries of magnitude at most one, including margin and symmetry equations. It has a finite generating family of nonnegative integer rays. To see this directly, a nonzero vector of minimal support has nullity one on that support. Otherwise perturb in another kernel direction to an endpoint with smaller support. A one-dimensional kernel on $k$ columns has a generator given by the signed minors of $k-1$ independent rows, hence entries at most $(k-1)!$ by expanding the determinant. This includes $k=1$. Subtract as much of such a ray inside the current support as possible. At least one coordinate disappears at every step. Thus a chosen solution is a nonnegative combination of at most $p$ rays, *before* the test equations are reimposed.

On each ray build $c_L$ copies of type $L$. Match copies per letter according to its integer transport. For a self-inverse pair off-diagonal populations are paired and diagonal copies can be fixed. A distinct inverse uses the reverse matching. Take the disjoint union over rays. Give each copy whose type contains $q_0$ its ray coefficient as initial probability, all other copies zero. Normalization holds because the original solution has been recovered exactly. At most $p$ rays each have at most $p$ type counts bounded by $p!$.

After any prelude ending at $q$, precisely the points containing $q$ in each positive ray have its coefficient as weight. This follows by the **iff** and bijectivity. Following a plan realizes its entire response tree by induction, including any deterministic obligations beyond its leaves. The test equations therefore give the required probabilities. Arbitrary real coefficients live only in the initial preparation. Clearing denominators of the target probabilities would have lost this last fact. No unbounded sequence of preparations is needed.

## E · Discriminating controls

**A clock with a sharp price.** One prelude vertex permits arbitrary powers of a silent tick $W$. Read $P$, perform its declared inverse, wait $j$ ticks, read $P$ again, for $1≤j<m$. Ask for the joint probabilities $(1-2/m,1/m,1/m,0)$ in order 00,01,10,11. There are infinitely many first dates. On the initial atoms the $m$ events of reading one at dates $0$ through $m-1$ are pairwise disjoint, each of mass $1/m$. Thus both seed count and state count are at least $m$. A uniform $m$-cycle with a single marked site and an identity reading attains both. The same lower bound persists even though each run releases at most two bits. [Finite checks](evidence/delays.json) enumerate all sign words of these lengths through 12.

**Why one threshold is insufficient.** Two prelude vertices connected by a swapping letter can demand different sharp tags. A common physical marginal at both vertices would contradict those tags. Two points with opposite assignments and a swap work. Type membership and physical mass play distinct roles.

**Why recurrence matters.** From $p$ a silent $x$ enters $q$, where silent $y$ loops. Impose no prelude tags. From $p$ allow a separate test beginning with a delimiter and its declared inverse. Then ask for tag 0 after $x$ or tag 1 after $xy$. Two points, start 0, identity delimiter and $x$, toggle $y$, tag equal to point, satisfy every demand. A path-independent law at $q$ would force equal tag distributions after $x$ and $xy$. The program's reverse inclusion would reject this feasible transient case. Strong connectivity is a real hypothesis of the proof.

**Next gap.** A random branch followed by another unbounded waiting region can carry correlations selected by the earlier outcome. Averaging that region independently can change those correlations. The finite test in this report stops before that step. [Report 01](REPORT-01.md) solves a different infinite-delay case by the symmetry of the actual questions. Neither proof is a decision theorem for all regular guarded languages.

## F · What the new impossibility result rules out

After this proof was posted, [Hidden Return 05, Theorem 05.1 and A2–A6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9df17c3159e7f4423a43d79fbc540c621979e38b/new/hidden-return/05/BARRIER.md) supplied a negative answer in general, even for short stochastic probes. That is the other session's result. Its legal silent words have the form $W^iQ^j$. The initial position has a special constraint, later time positions need not return to that public position, and the auxiliary region cannot request a time step back. A finite device's physical permutation can return even where its public guard cannot. Averaging over such a physical return would move the initial constraint to a place where it was never requested.

The sharp distinction for this proof is the existence of a **common legal return path** after any two prefixes at the same public vertex. One cannot infer it from the individual reversibility of all commands. Local finite probe depth, a bounded number of emitted answers and rational rows all occur on the negative side. Conversely an arbitrary recurrent prelude allows many input letters here. The remaining useful question is which restricted passages between recurrent regions still admit the finite construction.
