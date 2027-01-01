# Formal scope of the cycle test

The [run](lean.log) checks 48 statements with Lean 4.36.0 and Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842. From this directory set MATHLIB to the prepared checkout, then run `bash replay.sh | diff -u lean.log -`. The [driver](replay.sh) compiles into a fresh directory, treats warnings as errors and prints every theorem's axioms. Only the standard logical dependencies occur.

## From local moves to the long run

[Walk](Walk.lean) allows parallel edges and charges in any additive commutative group. Each walk records its list of departures, endpoint and total. Take the vertex set to be the reachable states when there is a specified starting point. In `R44.potential_test`, zero charge on closed walks is equivalent to a potential on each strongly connected component. An edge costs the destination potential less the source potential. Edges between components may have arbitrary charges. The proof of `R44.erase` removes simple cycles without changing endpoints or total. On $n$ vertices testing closed walks of length at most $n$ suffices.

[Limit](Limit.lean) takes integer charges bounded in absolute value by $C$. If every cycle cancels, every walk has absolute total at most $(n-1)C$. For a root reaching all vertices this is equivalent to uniform cancellation per step. Specifically, for each positive integer $k$, every sufficiently long walk starting there has $k$ times its absolute total strictly below its length. A violating cycle can be reached once and repeated arbitrarily often. The argument requires no transition weights. For a single fibre, mask charges outside it. The same partial sum bound gives vanishing bias per visit if that fibre receives unboundedly many visits. The premise of infinitely many visits is separate.

[Turns](Turns.lean) gives the exact local test for symmetric move graphs. Charge each departure in the coordinate of its observed fibre. For nonzero integer signs a two-step return requires the same fibre and opposite signs at both ends. This local rule suffices. Every finite path has total zero or exactly the initial charge vector. The file checks a charged stationary edge, a two-state alternating example and failures obtained by retaining the state or assigning equal signs.

## What a repair has to retain

[Height](Height.lean) assumes a prescribed cyclic orbit with a height $h$ whose differences are its step charges. Equal controller states on that orbit force equal heights when all admitted cycles cancel. For just the witnessed edges this is also sufficient. Preserving a record $r$ costs at least the number of attained pairs $(r,h)$. Keeping that pair attains the bound. Given the old record, new record and increment as a transition label, the operation on these pairs is a partial injection. With only height the increment suffices. This construction does not produce the labels or a physical source for them.

[Lift](Lift.lean) allows auxiliary state and variable implementation lengths. A cancelling controller that executes $K$ copies of a block of fixed nonzero integer charge must visit at least $K+1$ distinct states at block boundaries. In `R44.lift_obstruction`, every base move must admit some implementation from every related state with the same aggregate charge and a related successor. Under this contract a finite controller with zero cycles implies that every reachable base cycle already cancels. No bound on internal charges or duration is needed. Allowing refusal, suppressing a credit or altering the required net charge changes this contract.

These are general proofs. The particular native data, numerical enumerations, historical geometry and rendering checks have separate replays.
