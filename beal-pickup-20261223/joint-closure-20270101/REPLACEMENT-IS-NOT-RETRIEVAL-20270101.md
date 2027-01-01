# Replacement is not retrieval: fixed images, retained phase and the actual reference

Lane `claude/charming-lamport-jwhw0a`, 1 January 2027 (UTC). Joint primitive-closure wave.

## 0. Assignment and source checkpoint

Handoff read in full: `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at
`20f037ea12ac5a8a34aeb5f2e763295319472c98`. This lane's entry ("claude/charming-lamport-jwhw0a, Latest
1f9b9bff0824a50e6c7a4d751985c8fb60608f9f"):

> Continue Beal independent witness and fixed-image reasoning only where it composes with verified
> contextual equivalence/retained phase. Separate constructing a replacement witness from retrieving the
> actual history and actual physical reference. Audit conditions and return exact theorem or counterexample.

Source checkpoint: this branch at `1f9b9bff0824a50e6c7a4d751985c8fb60608f9f` (the B16 work of the Beal-session
pick-up, `beal-pickup-20261223/NEW-RESULTS.md` sections 1 to 42). The two coherent-contact proofs, read in full
at `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c`: `COHERENT-CONTACT-COVER-20261231.md` and
`MIXED-CONTACT-CONCURRENCY-20261231.md`, with the handoff's cross-comparison discriminator. Peer heads at the time
of writing: `claude/obelisk-algorithm-walkthrough` `a0887be1d`, `claude/modest-ramanujan-xt1cwm` `e4e5eb7b8`,
`research/joint-acquisition-frontier-20261231` `20f037ea1`; the other heads are as the handoff lists them.

**How the assignment is read here (my reading, tested below).** In the Beal session's B16 problem a list A has a
*fixed image*, its power means 1..p−1, and the record-only decoder of section 1 answers a query from that image
alone. A B16 partner B is an *independent witness*: a different list with the same image. The coherent-contact
proofs give two further images of a history of contacts: its full signed action (what every ordinary signed readout
sees; the quotient G) and its literal operator (what an anchored coherent comparator sees, given a supplied reference;
the double cover L). The assignment asks where reasoning from a fixed image composes with those two, and to separate
*constructing* a witness with the same image from *retrieving* the actual history or the actual reference.

## 1. One frame for all three levels

A *history* is a finite word of enacted contacts (for B16: a list, where order plays no role). A *record* is a map
from histories to what some admitted readout can see. Three records, from coarse to fine:
- R (commutative): B16 power means, or any record of a union or word that adds up over the letters;
- G: the full signed action (conjugation) of the word's literal product;
- L: the literal product itself, up to the positive normalization.
A *replacement witness* for a history h under a record is another history h' with the same record. *Retrieving* a
query f means computing f(h) from the record. The trivial dichotomy (derived): either f is constant on every fibre of
the record (then it is retrieved, and every replacement witness gives the same answer), or some replacement witness
gives a different answer (then every procedure that reads only the record is wrong on one of the two, and retrieving
f needs at least log2 of the number of f-values in a fibre of extra retained data, by pigeonhole). The content is in
which case holds for which record and query. Four theorems.

## 2. Theorem A (verified): the order of two contacts, over all sixteen cross matrices

Setting of the handoff's discriminator: independent grades, x,y anticommuting, z,w anticommuting, the 2×2 matrix M of
cross comparisons, U = (a x + b y)/√2, V = (c z + d w)/√2, signs ±1. On each of the four cross grades the coefficient
of UV is (−1)^M_ij times that of VU. Hence, for the two orders of the same two contacts:
- **M all zero (silent sides):** UV = VU. The order is neither retrievable nor needed; every replacement is exact.
- **M all one (disjoint supports in one anticommuting chart):** UV = −VU. Same signed action; the order is exactly one
  sign, invisible to every ordinary signed readout and to every commutative record.
- **the 14 mixed M:** UV and VU are not scalar multiples, and (with a scalar centre) their signed actions differ: an
  ordinary signed readout already reads the order. No same-image replacement of the other order exists.

So *retrieving which order occurred needs a coherent reference exactly when M is all one.* This is the handoff's
criterion read as a statement about chronology. Status: the coefficient law, the two constant cases and the
support are **kernel-checked** for all 16 M and all 16 sign choices (`lean/ReplacementRetrieval.lean`, `cross_law`,
`all_one_opposite`, `all_zero_equal`; standard axioms only). The conjugation statement is **exact replay** in a
nondegenerate extension (eight generators, form [[Ω, I],[I, 0]], rank 8, so the centre is the scalars), for all 256
(M, signs) cases (`replay.py`).

## 3. Theorem B (derived; sharp countermodel): the anchored comparator reads a relation to the actual reference

Let Φ(h, r) = s when L(h) = s·L(r), s = ±1, for G(h) = G(r); this is what the two-sector recombination of
COHERENT-CONTACT-COVER section 5 reads, if its common control and initialization are supplied. Then:
- for every reference r that has a replacement r' with G(r') = G(r) and L(r') = −L(r), Φ(h, r') = −Φ(h, r) for every h;
- so Φ(h, ·) is not a function of the reference's signed action, and a protocol that accepts any reference with the right
  signed action ("a reference identified by its image") leaves the answer undetermined: both signs occur.

Such r' exists in each of these cases: whenever the admitted alphabet contains both sign conventions of some lift
(negate both coefficients: same conjugation, opposite literal operator), and, with one fixed literal lift per edge,
exactly when the literal-to-signed kernel is {±1} (MIXED-CONTACT-CONCURRENCY: two disjoint edges, or two incident edges
with equal coefficient at the shared vertex). Exact instances (`replay.py`, controls):
- all-one chart: Φ(UV, UV) = +1; reversed judgment Φ(VU, UV) = −1; substituted reference VU, with the same signed action
  as UV, gives Φ(UV, VU) = −1;
- silent chart: the orders agree (Φ(VU, UV) = +1), but the opposite signed word (−U)V, same conjugation, still flips: −1;
- no-action world Φ(∅, ∅) = +1; inserting U U (a positive scalar) never changes Φ.
**Consequence for the joint program:** the retained relative sign is a relation between two actual enacted objects. It is
fixed by the reference's literal class and by no image-level receipt of the reference. This separates the handoff's
obligation "source identity/attachment" from "lawful signed reference": no receipt that records only images, however
complete, discharges the first. This is the negative control "indistinguishable substituted source" made exact.

## 4. Theorem C (derived, exact counts): no readout retrieves the actual history

Every letter squares to a positive scalar, so h and h·u·u have the same literal operator: no readout that factors through
L, anchored or not, retrieves the actual word. On the all-one chart with alphabet {U, V}, the largest fibre of L among
words of length ℓ has 1, 1, 2, 3, 6, 10, 20, 36, 72, 136, 272 words for ℓ = 0..10 (4 literal classes from ℓ = 3 on), so
retrieving a word of length ℓ from its literal image needs exactly ℓ − 1 further bits for 2 ≤ ℓ ≤ 10 (exact
enumeration, `replay.py`). Retrieving the history is a different task from retrieving its phase, and costs linearly
more. A replayed word that reproduces the literal image authenticates the image, not an occurrence.

## 5. Theorem D (derived, with Lean-checked witnesses): where the Beal fixed-image reasoning composes

- **Forced side.** At p = 7 the record of power means 1..6 forces the length class for every length m < 21 not divisible
  by 7 (NEW-RESULTS section 1, the moments-only decoder, proved; 0 errors in the randomized replay). There, retrieval
  from the fixed image is exact.
- **Replacement side.** Every known partner is a replacement witness for that record with a different length: lengths
  31, 38, 40, 41 (two), 45, 47, 52, 54 from `b16_highs_found.json` and section 42. In every case the decoder gets identical
  input from A and from B and answers "length 7" to both, so it is wrong on B (`replay.py`). The partners are
  kernel-checked (`lean/B16SevenFinal.lean`, `lean/B16SevenHunt.lean`).
- **Composition.** The record is commutative: the record of a union is the count-weighted sum, so replacement witnesses
  compose (the join lemma `extend` in those Lean files). But a commutative record gives the same value to UV and VU for
  all sixteen M (derived; `replay.py`). So it is blind to chronology in the 14 mixed cases, where the ordinary signed
  readout G reads the order, and in the all-one case, where only L against the actual reference reads it.
  **Fixed-image reasoning of the Beal type composes with contextual equivalence only at the commutative quotient, never
  with retained phase.** Exact countermodel to "a commutative fixed image decides contextual equivalence": any mixed M.

## 6. Status ledger (derived / supplied / countermodel / open)

| item | status |
|---|---|
| coefficient law (−1)^M_ij and support, all 16 M × 16 signs | derived; kernel-checked |
| orders literally equal iff M all zero, opposite iff all one; not proportional otherwise | derived; kernel-checked (from the law) |
| conjugation of the two orders equal iff M constant (scalar centre) | derived; exact replay |
| Φ flips under a same-image substituted reference (Theorem B) | derived; exact replay; sharp countermodel |
| the two-sector control that realizes Φ | **supplied** (COHERENT-CONTACT-COVER section 5); not derived here |
| history not retrievable from L; ℓ − 1 bits for ℓ ≤ 10 | derived; exact enumeration |
| B16 forced range m < 21 (p = 7) | derived (section 1) |
| B16 partners as replacement witnesses; decoder wrong on each | derived; partners kernel-checked |
| commutative records blind to chronology (all 16 M) | derived |
| that native contact physically supplies the anchored reference | **open**, not claimed |
| native .obl replay, rank-eight 7→39→103→71→7, PairFold, 512-phase, four-mark embedding | **open** in this lane (not run) |

No physical reference, occurrence scheduler, probability, Euclidean or Hilbert structure is used. The charge algebra is a
finite twisted group algebra over the integers; √2 is a positive normalization that changes no relation tested.

## 7. Replay bundle

- `replay.py` → `replay.json` (integers and fractions only; about 1 minute). Run from this folder: `python3 replay.py`.
- `../lean/ReplacementRetrieval.lean` (Lean 4, `lean -j1`, about 1.5 minutes; axioms: propext, Classical.choice, Quot.sound).
- `view.html` (interactive, self-contained) and `PLATE.svg` (static plate).
- `LEDGER-ENTRY.json`: the claims above in a form a shared ledger can index, with file hashes.

## 8. Cross-references

Shared proof ledger: at the time of writing none exists on any branch; the algorithm-walkthrough lane, which the handoff
assigns to create one, had not published it at `a0887be1d`. `LEDGER-ENTRY.json` is written to be indexed by it. This lane
does not take over that assignment. Related lanes whose assignments this touches without duplicating: Observer
(same-resident theorem; Theorem B gives its substitution control), obl research (native comparator; Theorem A is the
chronology side of its sixteen-pattern test), Papers (independent referee of the cross criterion; Theorem A's kernel check
is a second, independent verification of the coefficient law).
