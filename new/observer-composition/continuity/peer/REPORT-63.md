# 63 · When can a local change force the selected act?

[Four marks](REPORT-62.md) · [Earlier recurrence theorem](REPORT-60.md) · [Proof kernel](enable/Local.lean) · [Exact computations](enable/closure.py) · [Native witness](enable/Cut.obl)

**No nonempty condition on the pending cut suffices. There is a weakest condition on locally observed progress.** For the square under a protected single-act update it reduces to a change of one already available comparison. There is no unconditional reason for even that change to happen. This is distinct from Report 60's SCC test for promises about infinitely recurring sets of boundaries. Here one actual finite causal change can be sufficient, and the order and content of what was seen can matter.

## 1. The smallest obstruction

Consider an outstanding authorized demand immediately after an actual positive production. Retain both parents, the produced profile, their genuine source, every shared incidence, every available action and the entire past. A demand is a test of what would pay it. If its definition asserts eventual satisfaction, that assertion must be counted as a separate rule. F18 specifies a conditional map, F20 admits the empty continuation, F21 asks about a continuation and F22 identifies futures. The fixed dictionary evaluates submitted expressions. None rules out the realization consisting of just this past. More abstractly, if every possible pending cut admits a stopped realization with that cut, any current predicate sufficient for **future** service is false on every possible pending cut. [LocalCut.stop](enable/Local.lean) proves this with no finiteness condition. This also applies to all generated proposals and successful proofs of unbounded capability.

One pending cut with an optional unique effective transition is enough. On the minimal positive plane use two positive ends $a,x$ and retain $y=x+a$ after the first turn. Ask for the allowed inverse with actor $a$. There is a stopped continuation and one returning to $x$. No smaller alternating rank has a positive pair. For the stronger task excluding immediate return use the actual four-space of 62, whose dimension is minimal with that witness. The native control keeps `witness(ad,xa,at)` true and `compose(xa,at)` defined across all alternatives. The three algebraic lines are mounted test data. The shared integer port of that discriminant and a binary hit have different definitions. Even letting them refer to the very same installed role does not decide whether the next change occurs.

## 2. Exact local progress theorem

Fix a realization class, a protected demand and the full set of compatible starts. A **payment** is the first actual effective update of that target by the selected authorized source under the required coupling. A diverted act, loss of permission or a forged report does not count. Include each concrete possibility, even if invisible. Track local information at the same causal boundary. Use changes of available facts or actual independently justified handoffs. There is no idle tick, deadline or certificate of quiescence. A terminal observer without access to intermediate changes gets only its terminal observation. Independent components need no common order. The path version below applies on a single causally ordered boundary or to a proven faithful serialization. For finite partially ordered observations the same fibre argument works directly.

Let $L_0$ be the language of possible finite observations **while still unpaid**, including the empty observation. Use the actual retained initial facts to restrict starts. Close under earlier observed prefixes. On the feasible observations, define

$$D_*=\{w\mid w\notin L_0\}.$$

**Theorem.** In the language of promises that some finite locally recognizable evidence will occur, the weakest sufficient promise is that a prefix in $D_*$ is realized. It is effective on a finite installation, is nonvacuous iff some feasible observation escapes $L_0$, and never entails its own fulfillment. With only one terminal read use the same complement of the unpaid image for that read. A prospective condition using just the starting state is the degenerate case of section 1.

*Proof.* No unpaid prefix can have such an observation. Any candidate evidence admitting a word of $L_0$ admits the stopped realization of that very prefix. Thus every sufficient evidence set is contained in $D_*$. Since $L_0$ is prefix closed, escaping it is permanent as a fact about the same growing observation. Erasing the observations can erase this fact from a device. A logically weaker promise permits more realizations, giving the stated direction of inclusion. If the available devices cannot implement the complement, it remains the semantic bound. Within a restricted language a greatest implementable sound sublanguage need not exist.

*Construction without a clock.* From the compatible set of unpaid starts, absorb any finite invisible unpaid path. At each actual new local observation $o$, take all possible unpaid successors giving $o$ and again absorb invisible unpaid changes. Induction gives precisely the possible unpaid endpoints, as checked by [residual and weakest](evidence/en-Local.txt) for the resulting relation. Emptiness is the test. If observations are successive values, include the last value in the state and erase adjacent repetitions. No execution amount can be inferred from silence. A finite plant with $n$ unpaid states after this preparation needs at most $2^n$ subsets. The exact deterministic state cost for recognizing the language on all words is the number of distinct residual languages $u^{-1}L_0$ for reachable observation prefixes including failure if reachable. Two unequal residuals have a distinguishing suffix. Equal ones have identical next residuals. This price presumes the specified observation alphabet is delivered. It supplies neither a history tape nor a means of capturing changes.

For a finite plant admitting all its paths, an infinite sequence of visible changes whose every finite prefix lies in $L_0$ also has a fully unpaid realization. The finitely branching tree of successive compatible states after each visible change has an infinite branch by repeatedly keeping a child with unbounded continuation depth. Realize its edges by finite invisible segments and the specified changes. For a finite visible sequence the stopped twin suffices. Thus even a promise about an entire stream cannot separate more successful streams in this setting. Fairness restrictions or an unbounded hidden state would invalidate this last argument. For example an unbounded but finite initial allowance of unpaid visible changes permits every finite length and no infinite unpaid changing run.

**Strict transfer.** It is possible for a progress premise to be weaker than requiring the first neighboring change to pay. Suppose one independent empty place can also be filled while the demand waits. Seeing it filled once is ambiguous. A second genuine fill needs a clearance that only this shared commit can supply. If fills are independently observable, the second suffices even if the paying act itself had no visible output. A refill by an unbound route spoils the proof. This transfer relies on conservation of an actual resource and ongoing work. On the square with no independent work the one-change premise can instead be extensionally equivalent to service. Renaming that premise would derive nothing.

## 3. The strongest reusable additive evidence already in a cut

There is a separate exact test for dispensing with the subset memory. Collapse concrete cuts to their genuinely accessible local values. For every possible transition keep a directed edge on these values with integer charge $c$, one for a payment, zero for an unpaid step. For this question renew the demand after payment. One can instead bill signed forward minus inverse steps. Include parallel edges, loops and silent alternatives. A local read $f$ modulo $m$ must satisfy

$$ f(j)-f(i)=c(i\to j)\pmod m.$$

Construct a spanning forest ignoring direction. Put $h=0$ on each root and accumulate signed charges along each tree path. Define

$$d=\gcd_{e:i\to j}|h(j)-h(i)-c(e)|,\quad \gcd\varnothing=0.$$

**Universal law.** Such a read exists exactly for $m\mid d$. More generally a group-valued potential advancing by one fixed element $g$ per payment in an abelian group exists iff $dg=0$. Thus the universal charge group is $\mathbb Z/d\mathbb Z$, interpreted as $\mathbb Z$ for $d=0$. Only differences are canonical. On each connected component the zero is arbitrary.

*Proof.* Telescope any solution along a tree path, using negated charges on formal reversals. Its difference on the endpoints must be the tree difference times $g$. Every edge discrepancy must therefore kill $g$. Bézout gives the condition. Conversely $h(i)g$ works on every edge. Subtract two solutions to see that they differ only by component constants. Formal reversals in this proof grant no operational inverse. [Lean telescope and exactLaw](enable/Local.lean) verify the integer divisibility equivalence given tree walks. [Direct enumeration](evidence/en-closure.txt) compares 59,817 tests against all assignments on small graphs.

A stronger read made out of arbitrary symbols that stays fixed on unpaid edges and **changes on every payment** exists iff contracting all undirected unpaid connections leaves no paid loop. The least alphabet is the chromatic number of the remaining undirected paid graph. Necessity follows by constancy, sufficiency by coloring. A binary read is exactly the $m=2$ case. The stronger additive condition requires every transition of charge one to have the same increment. These statements use no elapsed-time input. The additive read of a completed interval reveals its net charge residue. It cannot decide whether any payment ever occurred on a closed paid walk.

### Sharp square result

Let the current registers be $X,Y$, the next value $Z$, and retain either secondary end $t$. Compute one binary comparison

$$b=B(t,X+Y),\qquad b_{\rm after}+b_{\rm before}=B(t,X+Z)=1.$$

The final equality is the actual gate of 59. Reversing the secondary pair leaves $b$ unchanged because $a$ misses both possible differences. The two versions and witness are already held. One disagreement and one comparison suffice. The [toggle proof](enable/Local.lean) is algebraic. No bit is issued as a timestamp or used to drive the guard.

| Local observation or changed transition contract | $d$ | What survives |
|---|---:|---|
| Whole ordered edge on the protected forward square | 4 | Net advances modulo four |
| Just $B(t,Y)$ | 1 | A genuine step can have equal endpoints in this observation |
| $B(t,X+Y)$ | 2 | Exact toggle on every permitted payment |
| The unordered star of 62 | 1 | Identical even after one act |
| Whole edge, also bill each inverse as one | 2 | A two-step return costs two |
| Whole edge with one unpaid parallel copy | 1 | No nontrivial unit increment |

The full forward square gives the sharp four residue classes through its four different cuts. The only binary toggles on that cycle are $b$ and its complement. The comparison realizes one without calibration. With stable permissions and no other writes to this cut, any actual change in $b$ certifies a payment. The first local change is then equivalent to the first payment when all changes are available. With only two endpoint reads, odd parity suffices, equal bits remain ambiguous. An interval of at most three unseen forward commits can be counted exactly from the ordered endpoints. At four the empty interval collides. With one unpaid copy the additive law fails everywhere in that component, although later observations can still certify some payment by section 2. With a matching unpaid copy at every edge even the complete local sequence may have an unpaid realization.

## 4. Independence at a fixed eligible cut

Freeze the dual preparations, the favorable incidence, the unique proposal and the correct chart. Denote by $E$ any actual forward target advance during the service window, by $P$ its designated payment at least once, by $R$ a usable coherent reference preserved through the window, and by $U$ an authenticated comparison delivered for this payment with that reference. Reference preservation is a hypothetical independent capability. A usable reference on an idle path can simply be retained. By definition $P\Rightarrow E$, $U\Rightarrow P\land R$. The following seven models exhaust the ideals of these requirements.

| E | P | R | U | Realization |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | Stop with the actual parents alone |
| 0 | 0 | 1 | 0 | Stop with a stored hypothetical common reference |
| 1 | 0 | 0 | 0 | Substitute an equal-profile actuator |
| 1 | 0 | 1 | 0 | Same substitution with independent preserved reference |
| 1 | 1 | 0 | 0 | Genuine grade update only |
| 1 | 1 | 1 | 0 | Real update and retained reference, no joint comparison |
| 1 | 1 | 1 | 1 | Conditional literal coupling and compared delivery |

Every absent implication among these predicates has a row falsifying it. Each distinct row is necessary to exhibit that particular joint valuation. The last four rows involving $R$ use possible **extensions**, not a finding of physical availability. The same roster may support a change of the proposal rule, so equating a proposal with an occurrence would add an independent rule even before this lattice is considered. Removing a qualifying demand permits a positive pair with no such selection, while removing retention permits an act with no reusable parents. [Observer 42](https://github.com/WILLxORxBILLY/obelisk-everything/blob/270b4326dda250fc033ce445262355b032202381/new/observer-composition/REPORT-42.md) gives the stronger actual split-wire example with all terminal returns intact.

The test population marks the five histories **externally** for Force. On each roster the final held pairs for stop, genuine, substitute, lap and rollback are $(7,39),(39,103),(39,103),(7,39),(7,39)$. Genuine, lap and rollback contain payment. Either value of the change test gives `free` for this question. The `sealed` column is a restriction on worlds supplied to the verifier, never an observation made by the gate. A version comparison, the shared-port test, four marks and even a successful inverse therefore still leave the progress and binding questions open in the original formulation.
