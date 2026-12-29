# The price of keeping the ability to distinguish

[Three-command proof](Crossing.md) · [Consistent menu](Menu.md) · [Lean](Budget.lean) · [Exact delay checks](Delay.py)

Recall Q(u) is the display after word u. Its full future Q_u is the function t ↦ Q(ut). Let K be the partition of words by equality of Q_u. We keep K when no two distinct classes merge, allowing further splits. Assume a common word domain throughout. Record illegality separately if using a totalized law. Claims about repeated execution require legal repetitions.

## 1. The finite boundary

If Q has only finitely many distinct **future states**, apply [Return.cyclic](../preserve/Return.lean) with answers Q_u. Keeping K by prefixing w gives a positive power of w that restores the original Q on every word. The same conclusion holds if repeated w from this point visits only finitely many states, even with infinitely many states elsewhere. Indeed a collision Q_(w^i) = Q_(w^j) with i < j can be cancelled i times by preservation. This also shows that a positive power must return whenever a state repeats along these powers.

Thus an irreversible preserving step implies that all its positive powers reach different states. In contrast, the mere existence of infinitely many states does not force progress. A word that returns exactly, such as a separate reversible turn on an independent finite component with invariant continuation partition, can still be available. See also the deletion of A in [Crossing](Crossing.md).

## 2. A loss and a gain at every finite resolution

Suppose w preserves K and no positive power restores Q. For any finite collection of further tests including the empty one, write r(u) for the tuple of their answers after u. Assume finitely many possible tuples. Then

* some pair distinguished by r becomes indistinguishable by r after w,
* another pair indistinguishable by r becomes distinguishable by r after w.

In particular this holds simultaneously for **every finite horizon**, using all further words up to that length for a finite alphabet and finite display. The pairs can depend on the horizon. Every lost pair can still be separated by a longer experiment in the horizon case, by the hypothesis on K.

**Proof.** If nothing were lost, the finite-answer theorem applied to r would give a returning power for r and hence Q. If nothing were gained, r(wu) would be a function of r(u). A function of m possible values has entered cycles after m iterations and each cycle length divides m factorial. Therefore r(w^m u) = r(w^(m+m!) u) for every u, including equality of the display. Cancel m copies at the level of Q states by preservation of K. This gives a returning power again. ∎

[Budget.incomparable](Budget.lean) allows any finite record whose complete futures suffice to distinguish the original states. This extends the earlier [majority antichain](../preserve/Antichain.md) argument to arbitrary such dynamics.

## 3. When the cost must grow without bound

For a fixed finite set T of post-tests, say a later prefix u can recover the old display within T if

    Q(s) ≠ Q(t)  implies  Q(usz) ≠ Q(utz) for some z in T.

The experiment may depend on the pair. Equivalently a decoder d maps the tuple of answers after us to the original Q(s) for every s. The decoder need not be an action. With m possible answers and k tests there are at most m^(m^k) total decoders, extending arbitrarily on unattained tuples.

**Decoder reuse.** Suppose two prefixes u and uv have the same decoder from T for the same original Q. Apply the earlier decoder to vt and the later one to t. The two inputs are identical, so Q(vt) = Q(t) for every t. The block v returns to the original state **when run from the original state**. If the states at u and uv differ, the empty word and v have therefore become newly distinguishable by the time u is reached. [Budget.recycle and gain](Budget.lean) verify this step.

Three consequences follow.

1. **Repeated command or block.** If no positive power of w returns, only finitely many powers can recover the original display within T. Otherwise two would use the same decoder. The converse holds since every multiple of a returning power can recover the display with just the empty test. Thus for finitely many commands and answers, in the absence of a returning power the worst cost of separating previously immediate differences tends to infinity, counting permanent failure as infinite cost.
2. **A path of changing commands.** Along a path of distinct states preserving K step by step, either infinitely many new pairs become distinguishable at different steps, or from some stage on K stays constant. In the second case, relative to *any* starting point in that final part, the worst cost tends to infinity for finite commands and answers. Two later prefixes using the same decoder would force a new pair by the lemma. In particular, the same bound m^(m^k) limits the number of later prefixes that can recover this baseline within T.
3. **A common budget for all earlier stages.** At one endpoint, a fixed T allows recovery of at most m^(m^k) distinct earlier response functions since each is determined by its decoder on the same tuples. This applies even if K keeps growing. No indefinitely progressing path can keep all past displays recoverable from all later points at one uniform finite horizon for a finite alphabet and display. This statement compares responses on the same continuation words, without using an external log.

Neither unbounded cost nor an infinite number of states, on its own, proves that an unrestricted undo word does not exist. No returning power is a weaker hypothesis than no undo of any kind.

## 4. Exact cost in the five-command expression

Use the four permitted appends from [Menu](Menu.md). Start at any phase and population. Consider any block of H appends. Let n_y count the products of type y in the block and put

    δ_y = H − 2 n_y.
    D = max_y |δ_y| = H − 2 min_y n_y.

The second equality holds because the largest and smallest counts together cannot exceed H.

**Theorem.** D is the least budget such that every pair of words separated immediately before the block can still be separated within that many further steps after the block. More generally the shortest distinguishing length of any pair with different full futures changes by at most D in either direction. This holds both on the four-command menu and on the original five-command menu.

**Upper bound.** Take a shortest old experiment distinguishing at probe y. Run the same experiment after the block, then undo the offset δ_y in just that margin by |δ_y| fixed votes of opposite sign. The block changes no phase. Both alternatives therefore have exactly their original sign at y after this adjustment. The reverse bound uses the opposite correction. This transports an experimental witness. It does not restore a population.

**Sharpness.** Choose a probe attaining D. For positive offset, use fixed appends to bring its margin to 0. Compare that word with the same word followed by one copy of each of the two other products. The latter adds 2 at y and zero elsewhere. These words differ on the display. After the block the two margins are D and D+2, so no common test shorter than D separates them. They agree everywhere else and have the same phase. For negative offset use margins −1 and 1 instead. After shifting they are −1−D and 1−D, which likewise take D positive votes to separate. All preparations and witnesses use fixed products. Zero offset everywhere is the trivial zero cost case. ∎

At H=1 exactly **one extra action** is both sufficient and sometimes necessary. Because X destroys distinctions even given unlimited time, the same four actions are selected by allowing at most one extra step for each previously distinguishable pair, relative to its previous shortest experiment. At zero allowance there is no permitted step. For H steps the best possible worst delay is H−2 floor(H/3), attained by cycling the three fixed products. The worst is H, attained whenever an entire product type is omitted. For 100 steps the optimum is 34. Delay itself need not rise monotonically. It falls from 2 to 1 on completing the first balanced triple.

[Delay.py](Delay.py) constructs sharp witnesses on every starting product multiset through length three and every nonempty intervening multiset through length nine. It checks the first distinguishing depth on 12,300 examples by counting population votes. On these equal-phase pairs all product multisets are realizable by fixed commands and crossings only spend extra steps. The formula and infinite consequences are written proofs. [Replay](replay.log).
