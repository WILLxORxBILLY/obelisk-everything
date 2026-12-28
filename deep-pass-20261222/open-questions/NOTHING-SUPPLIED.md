# What "no adopted laws" forces, read literally (Dec 28)

Agent-written, 2026-12-28 (UTC). Billy: "force everything with math and logic there are no adopted laws", and then "keep going". Checks: `../tools/nothing_supplied_check.py`, `../tools/bare_law_check.py` and `../tools/enlistment_check.py` (logs beside them).

**In short.**
- **Reading N.** Read literally, "there are no adopted laws" means nothing may be supplied: no names, constants, orders, seeds, rosters or criteria. I call this reading N. It is my statement of Billy's words, made precise. It is not in the register.
- **Under reading N the dynamics is forced up to one bit.** Either nothing ever happens (the static model), or every positive pair of present items is acted on, together, in every round, each act adding a new item ("repeat rounds").
- **The frame does not decide which.** The register's D6 says execution is "not a consequence of static comparison alone". That bit is reading W.
- **If the bit is 1, the weights follow.** Every connected start up to 6 items with more than 3 meanings reaches equal weight (126 of 126). Three things are left open, and none of them changes that: whether a pair leaves one item or two, .obl's constant for silent pairs, and how the trace is written as a single sequence.

## 1. Reading N, precisely
A law, if there is one, may use only these:
- the register's closed grammar (D3: `input` and `other`; D7 adds `change`), whose D3 reading says "no names, literals, constants or binders";
- leaves anchored at the pair it judges (F3);
- no seed (D7 admits a random choice only "as an explicit seed in the record", which is supplied);
- no order on items or acts (a tie-break order is supplied);
- no roster, and no criterion that tells items or acts apart beyond what the grammar computes.

This is a reading. The register calls A1 a "model assumption" (D7). Reading N says that assumption may contain nothing supplied.

## 2. What reading N forces, step by step
**(a) The law: nothing, or every positive comparison.**
- Pair laws written in the closed grammar with leaves at the pair are only "nothing" and "every positive comparison" (`bare_law_check.py`; `SYMMETRY-PREMISE.md` l.48 and l.64; the collection's Permission Theorem, `3-studies/otherness/A-Theorem-01a267c5/A-Theorem.md` l.316).
- With .obl's built-in constant (`bit`, `SYMMETRY-PREMISE.md` l.58), "every silent" and "everything" also exist. Under `produce` a silent pair adds only the zero profile. So "everything" gives the same shares of nonzero meanings as "every positive comparison" (check (3): difference 0 over 12 rounds on three families).
- So under reading N, P1 (the law reads profiles; derivations are not leaves of the grammar) and P2 (leaves only at the pair) are not added premises. They are part of what reading N says.

**(b) The step: all admitted acts, or none, the same every time.**
- A deterministic anonymous step is a union of whole symmetry classes of admitted acts (Settlement l.111, which is about an "anonymous deterministic singleton").
- Taking some classes and not others needs a criterion. 160 of the 202 starts up to 6 items have more than one class of positive pairs (check (1)).
- With no criterion, the step is all admitted acts or none. A choice between them that depends on the state would be a criterion, so it is the same choice every time: one global bit.
- The whole block leaves nothing to break a tie over, so D7's tie-break requirement does not arise.

**(c) The act adds an item.**
- A block is acted out with no order. In-place turns (F18), each rewriting its target, give different outcomes in different orders in all 25 small starts tested, F2's minimal pair included (check (2); F19).
- Acts that add a new item give the same result in every order (0 of 25 depend on order).
- So under reading N the act adds an item. For a positive pair that item is u + v, by `produce` or by a turn kept as a new derivation.

**(d) Derived items act.**
- The law ranges over every present item. Leaving derived items out needs a roster, a criterion, the derivation (history), or a third anchor such as the original frame (the Palomar study's Law 2). Reading N excludes all of these.
- So derived items act. This is the Palomar internal admission theorem (`ENLISTMENT.md` §2) with its conditions supplied by reading N.

**(e) Repeats are included.** The law reads only profiles, so it cannot see which pairs were already performed: "each pair once" reads history (`ENLISTMENT.md` §4). Every positive pair is acted on in every round: repeat rounds.

**(f) Weights: counts per meaning.** A weight on meanings with no criterion is the share of present items that have each meaning. Ignoring how many items share a meaning would treat distinct items with equal behavior as one. Foundations invariant 13 says: "Equal behavior alone cannot merge distinct participants." This step is a reading.

**(g) The one remaining bit.** Is the law "nothing" or "every positive comparison"? The frame does not decide it. D6: "Neither is a consequence of static comparison alone." The Settlement (l.113): "Static comparison admits a model with a supplied menu and no occurrence." Setting the bit to 1 is reading W.

## 3. If the bit is 1
Repeat rounds, every connected start up to 6 items, up to isomorphism (checks (4) and `enlistment_check.py`):
- **More than 3 meanings:** every start reaches equal weight (126 of 126), at the spectral rate of `contraction_ratio_check.py`.
- **3 meanings, one item per pair:** 6 of 16 starts reach exactly 1/3 and 10 swing for ever between their shares and the reciprocals.
- **Two items per pair:** equal weight is unchanged (126 of 126). On 3 meanings, 2 reach exactly 1/3 and 14 swing.

## 4. What reading N leaves undecided, and the tensions
- **The bit itself.** It is Free (D6).
- **One item or two per pair.** `produce` on the unordered pair gives one item. A turn kept as a new item in each direction gives two. Both are words of the language, and reading N does not pick. It changes the 3-meaning split, not the equal-weight limit (section 3).
- **.obl's constant.** It adds a bit about silent pairs, with no effect on the shares of nonzero meanings.
- **The trace as a sequence.** F13 asks for a canonical linearization: "A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order." Under reading N there is no program text, so only the derivation's DAG is canonical. The state is well defined, because every order of a block gives the same items. A single trace sequence is not.
- **Reading N itself.** It is my statement of Billy's rule. A different precise statement could force less, or more.

## 5. What this changes
- Under Billy's rule made precise, the question "what happens?" reduces to one bit, plus a multiplicity that changes no limit.
- The session's machine, corrected to repeat rounds, is what the bit set to 1 gives. Its ingredients (act form, W, P1, P2, enlistment, block steps, rounds) are no longer separate choices: under reading N, all of them except W are consequences.
- The one bit is where Obelisk's open question now sits: whether anything happens at all. This is O22.1, and the Settlement's "intrinsic-origin question".

## Limits
- Checks (1) and (4) cover starts up to 6 items, up to isomorphism.
- Check (2) covers the 25 starts whose block has at most 8 acts.
- Check (3) covers three families over 12 rounds.
- Steps (b), (d) and (f) are arguments, not computations, and (f) is a reading.
