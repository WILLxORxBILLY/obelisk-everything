# Exact comparison registers and the price of a command

[Lean](Bank.lean) · [Register compiler](compiler.py) · [Census](audit.py) · [Tables](data.json) · [Replay](verify.sh)

**The dimension of an invariant comparison span gives the optimum persistent width. A change in how the command arrives can leave this width unchanged while raising the exact nonlinear cost from zero to eight, or making the task impossible.** The proofs below separate target, persistent syndrome, per-call command, release and scratch.

## 1 · The quotient on the original profiles

Take the full finite binary profile space $V$ with separated alternating pairing $B$ after [F4](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md) and [F8](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). All $x\in V$ are possible initial targets, including zero. Initial queries span $U$. A fixed finite menu $A$ of nonzero named actors is available in every state. A request can be tested on any target. A successful hit $B(a,x)=1$ adds $a$. Compare the following contracts.

* **Total** gives the [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) turn $T_a x=x+B(a,x)a$. Only the required view after any finite word, including the empty one, is visible.
* **Guarded** also reveals whether the request hits. On refusal one can stop, or continue from the previous state. Either convention gives the same quotient on the live states. No extra persistent sink is counted. A demanded distinguishable persistent dead state would need its own code. Requests that are simply promised successful, without an observable guard, would be a different contract.

**Theorem 1.** For total turns, the coarsest reusable record is equality on the span $W$ generated from $U$ by adjoining each $a\in A$ hitting something in the current span. Equivalently adjoin the components of the hit graph on $A$ meeting the neighbors of $U$. For the guarded contract use $W=U+\operatorname{span}A$. These conclusions are exact even among nonlinear deterministic records with arbitrary encodings and common readout.

For a proof let $q_u(x)=B(x,u)$. The pullback identity is

$$q_u(T_a x)=q_u(x)+B(a,u)q_a(x).$$

If two states are indistinguishable by all future views and $q_u$ is determined, so is its pullback. At a hit the two readings recover $q_a$. Linearity means hitting a span requires hitting one generator. Iteration proves the component rule. In the guarded experiment every $q_a$ is already a required output. Conversely in both cases the identity computes all successor readings. Equality of these readings preserves the specified observations indefinitely by induction. Equality of guard and agreement on successful transitions are equivalent to agreement on the guard and the total turn because a refusal stays put. [Bank.exact_total, safe_iff and exact_guarded](Bank.lean) formalize both maximality arguments over arbitrary binary relations on targets. The proofs use the existing [Origin.Rows](../../realize/peers/origin/Origin.lean) axioms. Linear span and finite dimensions enter separately.

With $w=\dim W$ the syndrome against a basis $b_i$ has exactly $2^w$ values. Independent probes give independent linear forms by nondegeneracy, hence surjectivity onto the $w$ bits. A deterministic exact state needs $2^w$ values because each inequivalent pair has a distinguishing experiment. A stochastic exact state also needs at least that many points. Distinct required point-mass outputs on one common continuation preclude overlap of the initial distributions. Similarly a quantum implementation needs mutually orthogonal supports since that continuation and its readout perfectly distinguish the two preparations. For example, a binary effect taking expectations 0 and 1 has the supports in its zero and one eigenspaces. These lower bounds assume the retained state includes every resource available for distinguishing the two cases and that the future requests are the same. They are attained by the classical basis states and permutations below with a common deterministic measurement on those states. A supplied observer at a different site, extra copies, arbitrary quantum inputs, disturbance guarantees on superpositions and nonzero error have separate requirements.

If zero is excluded initially, all syndromes are still attained except when $W=V$, where the zero syndrome disappears. The nontrivial even-dimensional full-space bit width is unchanged. An arbitrary smaller promised domain can invalidate span minimality. The relation test survives on the correct successor-closed domain.

### Exact load and update

Let $s_i=q_{b_i}(x)$. For $a\in W$ write $c_a$ for its basis coordinates and $d_a=(B(a,b_i))_i$. The command reads and transforms just the register.

$$g=c_a^\mathsf{T}s,\qquad s'=s+d_a g,\qquad c_a^\mathsf{T}d_a=B(a,a)=0.$$

For a total command outside $W$ use identity because $d_a=0$. In the guarded case return $g$ and continue as specified. For every fixed command this uses free disagreement only at the [D5](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md) gate tariff. Every update preserves its own guard and is its own inverse. A common decoder reads the original queries by fixed linear combinations. The same program handles any legal history, and a retained sequence of commands allows actual reversal in reverse order. No anonymous history inverse follows. [Report 20](../../REPORT-20.md) prices that separate requirement.

For an in-place implementation of a nontrivial named update, change the register basis by elementary XOR operations so the first bit is $g$. In these coordinates the displacement has zero first entry. Toggle each needed output by that bit, then invert the basis change. No persistent scratch is needed. Any required output wire or transcript leaves the register and must be charged at that interface. [Chain.obl](Chain.obl) executes the rank-four closure from probe 1 by actors 2, 5, 8, in successive refinement sizes $2,4,8,16$. [compiler.py](compiler.py) emits the named update and inverse expressions on only the loaded bits. The final native checks compare the results against actual endogenous turns on every starting target. These are executable functional read expressions. Iteration and address dispatch require an executor.

A fixed panel $J$ of lawful simultaneous comparison reads suffices to load this width iff $W\subseteq\operatorname{span}J$. Sufficiency uses linear combinations. If containment fails, a translation along $J^\perp$ invisible on every available reading changes some required bit. Thus with restricted probes the minimum number of reads is the smallest such panel size. With every probe available it equals $w$. A restricted panel can require more. In the plane a single query 3 served by actor 3 has persistent width one, yet if only 1 and 2 can be read, both are necessary. Their disagreement loads the one-bit register. If only 1 can be read there is no sufficient initialization, regardless of carrier size. These are fixed-panel costs, with a supplied way to read and retain the inputs.

### The silent probe control

Use binary numeric names with partner bits $0\leftrightarrow1$ and $2\leftrightarrow3$. Probe 1 reads the second bit of $x$. Actor 8 tests the third bit. The total action leaves the first probe invariant. Targets 1 and 5 both give zero there, yet only 5 admits a hit. On the whole domain the guard takes both values in **each** original fibre. Thus a zero action defect on that record coexists with a free guard on both fibres. The guarded quotient has basis 1,8 and four classes. Its **entire two-bit register stays fixed** under this command. The extra bit pays for legality. There is no example with a nonzero single starting probe and one actor in a smaller nondegenerate binary space, since two distinct nonzero plane profiles always hit.

[Guard.obl](Guard.obl) computes the gate and checks legality explicitly. The pinned [native implementation](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L694-L760) marks both `turn` and `produce` enabled everywhere on these closed case domains. A `produce` miss maps to zero. [Native reuse](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L2465-L2506) uses the action list position as label. Neither supplies the proposed guarded interface. We call [compile](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L1182-L1261) on the joint view including the required guard and use the proved refusal-stays equivalence.

## 2 · What it costs to deliver a command

Assume one-way transmission from a party knowing only $a$ to a receiver already holding $s$, all pairs legal as requests, fixed-length error-free classical messages, no earlier actor-dependent resource at the receiver. Two commands may share a message iff their required outputs and successor syndromes agree at every syndrome. A difference can be exposed by a current guard test or a continuation from Theorem 1. A common dispatcher per class suffices.

In the guarded case all actors require distinct messages by nondegeneracy. For total turns, the actors with $d_a=0$ share one identity command if any exist. Every other command needs its own message. Indeed two equal nonzero rank-one matrices $d_a c_a^\mathsf{T}$ and $d_b c_b^\mathsf{T}$ over the binary field have identical column and row factors, so $a=b$. The exact width is the ceiling of the binary logarithm of the number of classes for a nonempty menu. A keyed interface must physically deliver these alternatives somewhere. For inverse use, the key must still be supplied or retained. Key transport has a separate cost even when each named update uses no paid products.

### A sharp obstruction to affine transport

Take the six names $A=\{1,2,3,4,8,12\}$ in rank four with visible guard. Their fifteen pair differences exhaust the nonzero space. Any three affine readings of the name miss a nonzero direction, so some command pair collides. Four comparison bits suffice. An arbitrary encoder needs only three bits.

For name bits $x,y,z,t$ the set is the union of the nonzero parts of the two coordinate planes. Transmit

$$u=x+z,\quad v=y+t,\quad w=x+y+xy.$$

This uses one paid product, the least possible. Decode $x=uw$, $y=vw$, $z=u+x$, $t=v+y$, using two products. **Two is optimal for recovering the name for every injective three-bit encoding.** The original coordinates plus the constant have function-space dimension five on the six points, since the set has full affine span. Three transmitted bits plus a constant span at most four dimensions. If one product sufficed, the enlarged space would equal that original five-space. Thus each transmitted bit would already be affine in the name, impossible. This is a decoder for the actor itself. A receiver directly evaluating one action without reproducing the name has a different circuit specification.

Six is the smallest alphabet producing this affine width gap. For five names the affine span has dimension at most four. In dimension four at most ten of fifteen differences occur, so project along a missing direction to three bits. Four names span at most three dimensions and have at most six differences, giving a projection to two bits. Up to three names fit within the information bound by affine span alone. These projections can be extended from the difference span to the ambient space. [Transport.obl](Transport.obl) tests each of the fifteen possible one-dimensional kernels and the displayed encoder and decoder. [audit.py](audit.py) finds 280 obstructed six-subsets among the 5,005 subsets of nonzero rank-four names and checks all 20,160 injections for the displayed example.

## 3 · A single circuit that accepts the actor as data

Use the straight-line `other` and `change` fragment with affine constants and reusable products, no free nonlinear comparisons of two variable inputs, no lookup table and no external branch choosing the circuit. The input state and command have the specified linear coordinates. Return both the guard and the live syndrome after the hit, retaining it on refusal. The cost is the number of shared binary products. The theorem assumes this format. An optimization over arbitrary nonlinear recodings would require a separate lower bound.

**Theorem 2.** Let $H\subseteq W$ be a command space of dimension $k$ containing every allowed name, with all its vectors supplied as possible command inputs. Zero is an explicit extra refusing command. Take $h$ to be the rank of $H\to W^*$ induced by $B$. For $k\ge2$ the joint circuit requires exactly

$$\boxed{k+h\text{ products}.}$$

The same holds when the zero name and zero target are omitted for $k\ge3$. For $H=W=V$ at rank four the optimum is eight products, with four bits of state and four command bits.

Choose the first $k$ probes of a basis of $W$ to span $H$. Write $a$ for the $k$ command coordinates, $s$ for the $w$ stored bits and $z$ for their first $k$ entries. For a matrix $M$ of rank $h$, the outputs are

$$g=a^\mathsf{T}z,\qquad s'=s+g M a.$$

Compute the dot product with $k$ gates and the displacement on a basis of $h$ independent rows with $h$ further products. Expand by free linear operations.

**Lower bound.** In any computation with $j$ products, the arguments of those gates are affine combinations of inputs and earlier products. At most $2j$ linear forms on the original inputs occur in the direct input parts of those arguments. On every translation annihilating these forms, all product values agree by induction. Any recovered output therefore has constant difference on every pair of admissible inputs related by that translation. The subspace of such translations has dimension at least $k+w-2j$.

Consider a nonzero formal affine combination of the guard and $h$ independent displacement outputs. It has form $f=\alpha(a)a^\mathsf{T}z$ for a nonzero affine form $\alpha$, including the constant one. On a shift $(u,v)$ the coefficient of $z$ in its difference is

$$\alpha(a)a+\alpha(a+u)(a+u).$$

The common admissible $s$ values span affinely, even if zero and its translate are excluded, since then $w\ge k\ge3$. Constant difference forces the displayed coefficient to vanish for every common admissible $a$. If $u\ne0$, then for every $a\ne0,u$ the two actor vectors are independent, forcing both scalars zero. At $k\ge3$ a nonzero affine form is one on at least four inputs, so this is impossible. At $k=2$ with the full domain also use $a=0$ to force $\alpha(u)=0$, again impossible. Therefore $u=0$.

Now $\alpha(a)a^\mathsf{T}v_{1:k}$ is constant. The constant must be zero by a zero row of $\alpha$ or by a nonzero actor orthogonal to $v_{1:k}$ when $\alpha=1$. The actors with $\alpha=1$ span at least $k-1$ dimensions, even with the zero name omitted. Thus all constant-difference directions lie in a subspace of dimension at most $w-k+1$. Consequently $k+w-2j\le w-k+1$ and $j\ge k$. This proves also that the $h+1$ target functions are independent modulo affine functions.

If the entire circuit uses $m$ products, remove the last $h$ product coordinates in the expressions for those $h+1$ outputs by taking a nonzero linear combination. The resulting function is computable from the first $m-h$ products. Its lower bound just proved gives $m\ge k+h$. [Dynamic.obl](Dynamic.obl) realizes the full rank-four circuit, checks all 256 inputs and runs the same update again to check inversion. [audit.py](audit.py) tests all 31 nonzero output combinations against every difference direction on both full and nonzero domains.

**Physical accounting.** One reversible implementation keeps the command wires and adds one initialized guard wire. Accumulate the $k$ dot-product terms by doubly controlled toggles. Choose target coordinates along the image of $M$ and command coordinates implementing its independent rows, by reversible linear rewiring. Apply $h$ toggles controlled by the guard and a command bit. Restore coordinates. The guard is unchanged by the turn. It may be read, and $k$ further toggles computed on the updated syndrome erase the guard if a clean scratch wire is required. The forward count $k+h$ with a retained guard is optimal in this linear-plus-doubly-controlled gate library by its translation to the circuit above. The clean-scratch count is an upper bound. This charges one guard wire, with inputs left available. If every answer must remain readable, storage for those releases must also be charged.

[The wire-level compiler](wires.py) emits in-place CNOT sequences by row reduction on each named syndrome update. It also emits the eight-toggle and twelve-toggle circuits at rank four with target wires 0–3, command wires 4–7 and guard wire 8. A gate in [wires.json](wires.json) is a target index followed by its list of controls. Each flips the target when all controls equal one. The audit checks exact inversion on all 512 input wire assignments, including both initial guard values, and demands the intended response on every clean initialization. These 512 wire assignments are unrelated to the historical phase data.

### Smallest active selector

Already on the rank-two plane, take $U=\langle 1\rangle$, and choose actor 1 or 2 by the incoming bit $c$. Each named action alone is affine on the optimal two-bit syndrome. Put $p=B(1,x)$, $q=B(2,x)$. One common circuit must implement

$$g=p+cp+cq,\quad p'=p+cq,\quad q'=q+p+cp.$$

Two products suffice. The independent nonlinear parts $cp,cq$ force two, including under arbitrary minimal recoding of the four states because every permutation of the binary plane is affine. Indeed there are $4\cdot6=24$ invertible affine maps. If the selector is hidden, the two requests at $x=1$ require different guards and common implementation is impossible. Rank two is the smallest positive nondegenerate alternating rank, and one actor requires no selector. [Selector.obl](Selector.obl) includes the native budget tests, hidden-input failure and one-bit loading example.

## Replay boundary

Run `bash verify.sh` with Lean 4.36 and the pinned interpreter in `B`. Six Lean dependency checks cover the abstract closure and turn identities. Ninety-two native judgments, each negated in isolation, cover the concrete circuits and controls. The dimension, tariff and communication arguments above are written proofs. The rank-four census tests exact invariant superspaces independently of graph closure on every one of $67\cdot32768$ probe-space and menu pairs for each law. It evaluates all menus in parallel as bit sets. A separate explicit future refinement checks the six example contracts in [data.json](data.json).

The integer crossing of [Origin 15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6333ecd0/new/relational-origin/REPORT-15.md) needs additional triangle and connectivity laws. The [moving-support count of 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6333ecd0/new/relational-origin/REPORT-16.md) distinguishes equal and distinct silent names. [17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6333ecd0/new/relational-origin/REPORT-17.md) asks for an orientation witness or the full past. None of these extra observations is in the present live register. Two identical successful turns restore it exactly. No orientation or history acquisition follows from perfect future reuse.
