# Audit of the "what lasts" claims (2027-01-02)

Code: audit/check.py (own GF(2) rank, does not import lasts.py),
sample.py (random bigger tables), flip.py (native judgments turned over). Nothing under lasts/ was edited.

## Claim 1: lasting = kernel of A, n - rank(A) of them. NEEDS WORDING (the maths is CONFIRMED)
- Lean: Lasts.lean compiles, exit 0, no error, no sorry. All six theorems use only propext, Classical.choice, Quot.sound.
  lasting_iff states (for all u, u·A·v = 0) iff v in ker A. lasting_count states dim ker = n - rank. These are what the
  claim says. They hold for any A; symmetry is not needed. Lean has no "act" or "made thing". It quantifies over every
  meaning u. That is enough, because start things <= made things <= all meanings, and silent_all_iff closes the gap.
- Brute force: all 33,867 tables on 1 to 6 things, plus 1,500 random tables on 7 to 9 things. Silent to every made
  thing = kernel, with 2^(n-rank) elements, every time. The provided `lasts.py brute` also gives 33,867 of 33,867.
- Gap 1, the important one: no act ever makes a lasting thing. If u and v are other, u+v is not in the kernel.
  Proof: A(u+v) = 0 gives Av = Au, so u·A·v = u·A·u = 0, because the diagonal is 0. That contradicts "other".
  So the only lasting things that ever exist are start things silent to everything. Every other kernel element is a
  meaning that no history reaches. Example: in K5, J is never made; only sums of one or two things are made.
  Checked in all 33,867 + 1,500 tables. Fix: "a meaning v would be left alone by every act just when Av = 0. No act
  makes such a v, so the lasting things actually present are the start things silent to everything."
- Gap 2: lasting is relative to one start. A thing disclosed later can be other to it. Example: K5 plus a sixth thing
  other to thing 1 only gives J·A·e6 = 1, and that 6-thing start has 0 lasting. Fix: "left alone by every act among
  this start's things and what they make".
- A start thing silent to everything: it is in the kernel and counted in n - rank. No break.

## Claim 2: the numbers. CONFIRMED
Recomputed with my own code: 75 of 75 match. That covers K5 = 1, E6 = 0, row of k for k = 1..29, ring of k for
k = 3..29, places tori L = 3..10, links tori L = 3..10 and cube links = 6. The row and ring rules also hold by hand:
a ring forces v(i+2) = v(i), and a row of even length has an invertible table.
Square net of places, extended to L = 60: exactly 2L - 1 for odd L and 2L for even L, with no exceptions. The odd case
has a short proof: the ring values z^j + z^-j are equal only for k = ±j, which gives 1 + 2(L-1) = 2L - 1.

## Claim 3: links formula E - V + 1 + [V even]. CONFIRMED for connected graphs without loops, with wording fixes
- The by-hand argument is right: ker(BᵀB) = ker B plus (range B ∩ ker Bᵀ), and ker Bᵀ = {0, all-ones} when the graph
  is connected.
- 3,000 random connected graphs gave 3,000 of 3,000 matches: V from 2 to 11, 1,463 with even V, 2,595 with a multi-link.
  The Lean theorems ring_lasts and odd_everywhere_lasts state what the claim says they state.
- Disconnected graphs: the connected formula fails in 683 of 1,500. The general form E - V + c + (number of components
  with an even number of points) fits 1,500 of 1,500. Fine, since the claim says "connected".
- Loops: a link with both ends at one point is not covered. Links (0,0),(0,1) give 0 lasting, where the formula says 2.
  Fix: say "no loops". Also say that "table = BᵀB" is by hand too; Lean assumes it and does not prove it.
  Multi-links are fine: two parallel links share 2 ends, and 2 = 0.

## Claim 4: native files. CONFIRMED, with one note
Lasts5.obl and Ring4.obl each exit 0. I ran each of the 9 judgments alone, then turned over (prove <-> refute): every
turned-over judgment exits 2. Changing the answer of the force judgments also exits 2. I recomputed all 11 read
vectors, and they match.
Note: the reads are typed-in tables, and the model block (port [x, y], compare) plays no part. So the native files
check the tables, not where they came from. Say so.

## Claim 5: the reading. NEEDS WORDING
- "What lasts is what can never take part in any act": true. But add Gap 1: it also can never be made by an act. Apart
  from start things silent to everything, a lasting thing is never present in any world the acts reach.
- Links world: "one per ring" should be "one per independent ring, plus one when the number of points is even".
  On the L×L torus that is L² + 1 + [L even], which does grow with the area.
- Places: "about 2L" can be exact: 2L - 1 for odd L (proved), 2L for even L (checked up to L = 60).
