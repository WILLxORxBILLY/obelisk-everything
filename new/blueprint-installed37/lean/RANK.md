# Installed laws, exact deadlines and local gates in Lean

With Lean 4.36.0 and Std, run from the Blueprint 37 directory.

~~~sh
lean lean/Rank.lean | diff - lean/rank.log
lean lean/Gate.lean | diff - lean/Gate.log
~~~

The 16 inspections in [rank.log](rank.log) and 15 in [Gate.log](Gate.log) report only standard Lean dependencies drawn from `propext`, `Quot.sound` and `Classical.choice`. They contain no admitted proof. The statements assume the declared mathematical semantics. They do not verify the interpreter, the completeness of a particular installation or the physical delivery of a command.

## A criterion without fairness

[Rank.lean](Rank.lean) takes the actual two-world product at agreeing prefixes. Include the true registers, bindings, disabled actions, versions, control, pending obligations and any record that can restrict the future. The following fields specify its behavior.

* $E(u,v)$ holds exactly when a legal transition from $u$ can return indistinguishable evidence and continue at $v$. Labels may be existentially projected once their future effects are included in $v$.
* $D(u)$ holds exactly when at least one legal intervention at $u$ gives distinguishable evidence.
* $Z(u)$ permits stopping voluntarily at $u$, even if an action exists. An indefinitely unobservable wait, when allowed, must also be represented by an agreeing transition.

Unobservable deadlock is possible at $u$ if neither $D$ nor an outgoing $E$ edge exists. A finite nonseparating maximal execution reaches such a deadlock or a permitted stop by $E$ edges. An infinite nonseparating execution follows $E$ forever. If stopping is unconditionally permitted, an empty run is enough. Maximality alone does not justify eliminating an admissible stop. Conversely, a state with no agreeing successors but an exposing action and no permission to stop is a success in one more action.

Suppose a list of length $N$ covers the reachable agreeing states. The theorem `criterion` says that every maximal run from the launch separates exactly if both tests pass.

1. At every reachable agreeing state, stopping is forbidden and at least one legal move exists.
2. There is a positive integer $r(u)\le N$ at every reachable agreeing state with $r(v)<r(u)$ on **every** agreeing edge $u\to v$.

Dropping test 1 yields precisely the exclusion of infinite agreeing runs, shown in `noInfinite`. A merely available path to exposure is insufficient. This criterion puts no fairness or finite delay assumption into the path definition. Every reachable agreeing option matters, however rarely one might expect it to be chosen.

### Why the bound is sharp

Let $A_k$ be the states admitting at least $k$ further agreeing steps, with $A_0$ the full state set. Iteration deletes states by $A_{k+1}=\{u:\exists v\in A_k, E(u,v)\}$. Whenever the launch belongs to $A_k$ and every reachable member of $A_k$ survives to $A_{k+1}$, a fixed choice of one successor in $A_k$ from each such state yields infinite agreement. This is the proof of `stable`. It constructs a mathematical obstruction and assumes no native selector.

Hence, in the absence of such a run, each level still containing the launch loses at least one reachable state on the next step. The theorems `fall` and `bound` count these decreases against the supplied list. `firstMissing` and `tightFromBound` give the rank of each reachable state as the first missing span length, equivalently one plus its longest possible agreeing prefix. `tightRank` proves strict descent, and `least` proves pointwise minimality against arbitrary positive decreasing ranks. With test 1, an agreeing prefix of maximum length ends where an exposing transition must exist. The theorem `worst` proves that $r(u)$ is the actual maximum first-exposure time in calls, including the exposing call itself.

The family `sharp` starts at $n$ and decrements to zero. Exposure is available only at zero. It reaches the $n+1$ call bound for every $n\ge0$, meeting the list-size upper bound. The control `stopping` retains descent but allows early termination, so inevitability fails. A simple reverse topological pass on an explicit reachable graph computes the least ranks in linear vertex-plus-edge work. Keep one plus the maximum successor rank, with the empty maximum equal to zero. Check the stop and deadlock condition separately. A compact term may induce a much larger graph.

## When a return defeats the law

`returnDefeats` needs only one reachable agreeing edge with a legal agreeing return path. Its inverse may be several actions long. An algebraically invertible profile turn alone does not show the return has those properties. Conversely, if a legal undo can be invoked immediately and matched on its responses, it cannot be ignored when assessing the first exposure deadline.

The more general `pump` applies even with unbounded state. Let $R(i,j)$ mean that each possible agreeing step from $i$ can be matched by an agreeing step from $j$ whose destination again simulates the first destination. Assume $R$ is reflexive and transitive. If a reachable path contains a positive-length segment ending at a state that simulates its beginning, the system admits infinite agreement. The proof maintains a state simulating some state that can reach the last pre-edge position. At a return, transitivity allows the earlier representative again. This covers synchronized systems that never repeat their complete states because a passive record keeps growing. The simulation hypothesis must still be proved when that record affects legal continuations.

For compression, a map $p$ induces an edge between classes if any reachable representative makes that agreeing transition. The exact lifting condition `Lifts` requires every reachable representative of the same class to offer an agreeing move to that destination class. Then `reflect` and `quotientSpan` transfer infinite agreement and all finite span lengths in both directions. `classes` gives the same criterion and a tight rank depending only on the class, bounded by the number of reachable classes if listed without duplication. The concrete stop and deadlock test remains necessary. The control `falseLoop` merges a one-step chain into a single class. Its abstract self-loop has no infinite execution in the original system.

## Profile algebra

[Gate.lean](Gate.lean) assumes a commutative addition with zero and $x+x=0$, and an alternating symmetric binary pairing linear in its first argument. Addition is the grade action of `other`. The checked grade turn is $T_u(v)=v+B(u,v)u$. All conditional formulas in the proof describe values of existing operations. They introduce no native control words.

* `syndromeEq` proves $T_u(v)+v=B(u,v)u$. Iterating this identity on the incoming grade $z$ with the held guard list leaves $z$ precisely when every guard hits, otherwise zero. The equality-to-input converse in `survives` requires $z\ne0$.
* `deltaEq` applies the same identity to the reset $a$ and the resulting filtered value. The delta is $a$ if all guards hit and $B(a,z)=1$, and zero otherwise. The converse in `selected` requires $a\ne0$.
* `enabled`, `output`, `changes` and `spent` prove that the actor $z+\delta$ hits exactly under those simultaneous conditions, that a hit changes the recipient to $a$, and that the station is disabled there. With only a single test, `single` proves that the cheaper actor $z+a$ suffices.
* The two-profile `produce(s,t)` returns $s+t$ on a hit and zero otherwise, as in the pinned Rust interpreter's `DictWord::Produce` branch. Let $p=B(d,z)$ and $q=B(v,z)$. For $W=v+T_d(z)$, $H=\operatorname{produce}(z,W)$ and $U=d+H$, theorems `cross`, `reduce`, `fourCases` and `fourEnabled` prove $B(z,W)=p\mathbin{\mathrm{xor}}q$ and $B(U,z)=q$. The actor is $d$ on 00 and 11, $v$ on 10 and $d+v$ on 01. These profile identities hold in all dimensions even without a charge premise. For a physically typed charged actor, the charge of $d,v$ and $B(d,v)=1$ ensure that the three possible actors are charged by the quadratic identity.

Every result about these terms concerns profile values on the declared input. A functional expression consuming a profile is different from an automatically issued legal event at a named resident. A decoder must still establish which inputs are available at actual sites and which attempts, including silent attempts and undo, the installed relation admits.
