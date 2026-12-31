# 01 · Pay for the experiment before choosing the test

## The contract

Fix a public interface and a nonempty legal continuation language. A row $i$ specifies an admissible reality, including the initial facts, the opponent's contingent choices at its own information sets, and the requested stopping experiment. Evaluate at **every** legal finite stop. A promise deletes rows. An observable refusal has its own output and any specified future behavior. An inverse that must actually be run uses the inverse operation. Its mathematical existence adds no request. Use the declared joint alternatives at shared ports before taking any marginal. Include an authenticity test among the hard constraints if a terminal label alone cannot discharge it.

A target row is a prescribed distribution $p_i$ on a finite report alphabet $Z$, often a point mass. For stochastic rows specify the kernel, including any correlation, as part of the experiment. No distribution on rows is presumed. A row includes enough of a contingent strategy to evaluate it against every design. It must not hand the observer the hidden part of that strategy.

Fix extra budgets $b$ such as external probes, installed switch tables, trusted channels and public schedules. A design in $\mathcal C_d(b)$ ends just before the terminal read. It includes the following data.

* An actual initial state from the allowed preparation interface. Any initialization depending on the row must be produced by paid inputs. Include acquisition, the entire selection policy, port binding, history loading and execution. A selector can use only accessible data. The graph is unrolled on actual histories, including required inverses, without merging on the basis of a proposed answer.
* One classical permutation or quantum unitary per physical letter during closed execution, shared at every use. There is no release or replacement during that part. The register has $d$ points or complex dimensions **in total**, including all private control, clocks, flags and stored receipts. Retained classical labels in a quantum implementation occupy orthogonal sectors. An externally supplied signal is a separate resource. A target program and a signal naming that program are different objects.
* Before the terminal read, subnormalized states $\sigma_{ih}$, with $\sum_h\operatorname{tr}\sigma_{ih}=1$. The finite index $h$ is restricted to actual public information at read time, such as a supplied question. Classical states are diagonal. Average over allowed private random preparations here. A shared draw affecting later operations must still be physically implemented. There is one common POVM per $h$ (stochastic read in the classical case). A sharp compulsory field must already have mutually orthogonal supports across different values for each $h$. Restrict to the resulting blocks and optimize the remaining report there. Reward-dependent labels may not be smuggled in as compulsory fields.

Use finite alphabets, finite or uniformly bounded acquisition with specified accessible controls, and compact admissible designs at each budget. For instance allow a finite list of fixed wirings and finitely many unconstrained unitary and state variables with closed constraints, continuous on each wiring for each finite row. Check actual terminations and hard legality first. Conditional estimates must be on the declared conditional rows with well-defined normalization. Unbounded postselection with vanishing success is outside this compact version. The price below concerns dimension at given $b$. Optimizing also over $b$ gives a region, with a scalar price only after specifying a tariff.

## Theorem 14.1 · A transport and decision test

For each design and a finitely supported lottery $\mu$ on row-event pairs $(i,E)$, $E\subseteq Z$, form
$$
 C_{hz}=\sum_{i,E:\ z\in E}\mu_{iE}\sigma_{ih},\qquad
 g(C,\mu)=\sum_{i,E}\mu_{iE}p_i(E)
     -\sum_h\min_{Y_h=Y_h^*,\ Y_h\succeq C_{hz}\ (\forall z)}
                         \operatorname{tr}Y_h .
$$
Here $C$ as a standalone argument denotes the installed design. In the classical term take the sum over points of the maximum diagonal entry over $z$. Then the exact least dimension for uniform simulation error at most $\epsilon$ in total variation is
$$
 \boxed{\quad \min\{d:\ \min_{C\in\mathcal C_d(b)}\ \sup_\mu g(C,\mu)\le\epsilon\}.\quad} \tag{1}
$$
Empty feasible sets fail. No receiver or test-indexed choice of loader remains in this criterion. For deterministic signs $X_i\in\{-1,1\}$ the inner value simplifies to
$$
 e(C)=\tfrac12\left(1-\inf_{\pi}\sum_h
       \left\|\sum_i\pi_i X_i \sigma_{ih}\right\|_1\right), \tag{2}
$$
with a single adversarial law on rows. A zero price in error for sharp answers is equivalent to orthogonality of all supports with different answers sharing the same read interface. These tests are simultaneous with the following transport conditions.

**Building the set in (1).** For freely specified closed gates use one column for each path and each factor of its actual initial state. For a mixed state factor $\rho=VV^*$, the same sequence acts on **all** columns of $V$. A common blank is literally shared. Demand one positive Hermitian Gram matrix of rank at most $d$ on all columns, with those initial Grams, equalities of shared paths and any endpoint support constraints. For each letter reverse the arrows of its demanded inverse uses and impose
$$
 G_{s,s'}=G_{t,t'}\qquad(s\to t,\ s'\to t'\text{ uses of that letter}).
$$
Include pairs from different worlds, times and columns. A required self-inverse letter includes both directions. Factor the matrix, and sum the endpoint outer products with their declared external weights to get the states above. For fixed-basis operations, classical controls inside the space or fixed known inputs in coordinates, use a common factor with those coordinate equations too. The classical test assigns a point to each possible deterministic path, including each seed atom. Equality of sources must be equivalent to equality of destinations at every letter. Respect the blank and mix only as permitted. More general acquisition instruments need their actual equations, as in the addressed interface in [Chapter 03](03-context.md). Gram transport alone represents the closed part.

**Proof.** Physical evolution supplies all these conditions. Conversely the equalities preserve the squared norm of every linear combination of the inputs of a letter. Its outputs therefore define a well-defined isometry on their span. Extend it by an orthonormal complement, once for the whole letter. If both directions were included, the span is invariant and the map squares to identity there. Partial injections extend by matching unused points in the classical case. This works on infinitely many paths in fixed finite dimension. Induction on words now produces exactly the required states, with no auxiliary system carried. Equivalently for (2), write the weighted endpoint columns as a matrix $V_h$ including square roots of the prior and branch weights. With the diagonal of signs $S$, the nonzero signed spectrum of $V_h S V_h^*$ is that of $G_h^{1/2}S G_h^{1/2}$ for $G_h=V_h^*V_h$, by polar decomposition.

For a fixed design, uniform error is the maximum (supremum for infinite rows) of $p_i(E)-\sum_{z\in E,h}\operatorname{tr}M_{hz}\sigma_{ih}$, minimized over one tuple of reads. For a finite list of tests the simplex minimax theorem interchanges this read and the lottery. For each $h$ maximize $\sum_z\operatorname{tr}M_{hz} C_{hz}$ under $\sum_z M_{hz}=I$. The Lagrange multiplier for the identity gives the stated dual, with strict feasibility by the uniform POVM and a large scalar identity on the dual side. For signs use the two complementary effects $(I\pm O_h)/2$. Maximizing over Hermitian contractions gives the trace norm by spectral decomposition. At zero error the effect for each sharp truth must act as identity on its supports and vanish on the others. The resulting subspaces give the converse measurement.

For arbitrarily many tests, any error level above the finite-list supremum gives closed subsets of the compact read space with the finite intersection property. Take the endpoint by compactness too. Rowwise continuity and compactness likewise attain the outer minimum. A strict failure at fixed $d$ already fails on some finite list of constraints on designs and reads. This supplies no uniform length cutoff across dimensions. For a finite language and finite algebraic controls the factor, gate and POVM tests are real polynomial feasibility problems. This makes no decision claim for the unrestricted recurrent or released-outcome problem.

## Which game is matched?

The designer commits to the pre-read architecture. The adversary can inspect that commitment, never the realized private seed. Against that design sample $(i,E)$ privately and pay one on the event $z\in E$. The ideal expected score minus the best common read's score is $g$. Equivalently commit even the read and let the adversary pick a worst test. The values agree. In (2) the reward is simply correct prediction. A prior justifies a converse against a fixed machine. **Moving it outside the design optimization can give a strictly smaller value**, even on the streams below.

For a family of ideal plans known as inputs to a compiler before installation, take the worst over those plans if compilation may choose a design for each input. A single installed processor receiving a program instead requires the joint rows and the actual program input in (1). If the supposed program is selected by an unknown law there is no such input without a channel. Against a convex compact set of accessible kernels the same minimax argument across the full set recovers [08 §01](../report-08/01-games.md). The conditional event probabilities give terminal scores in $[0,1]$. Subtract their ideal expectation separately in each row for the corresponding security game with row oscillation at most one. This recentering need not preserve a single global payoff box. At fixed paid dimension the pre-read set need not be convex.

If $s$ realities giving distinct sharp answers produce identical available states for every permitted policy, uniform error is at least $1-1/s$ by summing the probabilities of their answers. Uniform guessing attains this on the isolated cell. More generally for $s$ distinct targets with one terminal interface and a $d$-dimensional state, uniform success is at most $\min(1,d/s)$ because $\rho_i\preceq I$. At arbitrary preparation access this is sharp quantumly by normalized columns of $d$ rows of an $s$-point unitary Fourier matrix and the associated tight-frame POVM for $d\le s$. A preparation grant of this kind does not follow from a spelling count.

## A two-letter obstruction to pricing just the terminal reports

Use one fixed blank. Read $a$ or $b$, then $y$ or $z$, by reversible gates. Only then predict a sign. Require $(+,-)$ after $y$ on the two starts and $(+,+)$ after $z$. The terminal truth has two values. Exact execution costs **three** in either model. After $y$ the two inputs must have orthogonal supports, hence also after $z$. The positive sector needs two dimensions and the negative one needs a third. Permute two incoming points into the indicated slots to attain this.

With two classical points, the first-letter distributions are equal or interchanged, even from a mixed blank. Equality fails the $y$ test at any positive advantage. Otherwise both second-letter images are the same unordered pair of distributions, so one must answer both signs. Fair guessing is optimal. With a qubit the best worst bias is exactly $1/\sqrt2$. Let $s,t$ be half the lengths of difference and sum of the Bloch vectors just before the second letter. Then $s^2+t^2\le1$. For a read $cI+u\cdot\sigma$ the $y$ demands imply $\beta\le |u|s-|c|$ and the $z$ demands give $\beta\le |u|t+|c|$. Adding proves the bound. Take two perpendicular unit Bloch vectors, rotate their difference onto the read axis for $y$ and their sum onto it for $z$. This supplies a common sharp measurement. Even this small example defeats separate optimization after the last command.
