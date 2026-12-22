# F-outside-045: outside open problems and papers

## What this pack is

The pack holds 13 study write-ups on outside open problems, from the Dec 20 research portfolio. It also holds a 24-cell contextuality dossier (LaTeX dated Dec 21, zip archived Dec 22), a three-paper daily digest and a folder README. All of it is AI-written. I ran no code and no Lean. Every "proved" or "verified" below is the source's own claim. Claim ids drop the prefix "F-outside-045-".

## The algorithm and how it was used

Only the 24-cell dossier names it. There the "Obelisk Algorithm" is a loop (001, 002):

1. State a sharp structural conjecture.
2. Probe it with exact rational or algebraic arithmetic, with no floating point.
3. Collide any failure or odd witness against algebraic invariants.
4. Extract an irreducible theorem.
5. Certify it in Lean with no sorry.

It was run as 15 successive programs on two problems posed by Hance, then generalised to all dimensions. The LaTeX version tells the same story of conjectures hitting witnesses, without that heading (003). Receipts are claimed: 15 obelisk-core hashes, replayed in two passes (004, 005). The text states no stop rule and ends with four open conjectures.

The other 13 write-ups do not name the algorithm. One (Kramers-Wannier) mentions a "core recovery panel" and a "compiled decoder" without explanation (035). The dossier says a public copy was checked to carry no internal identifiers (006). That may explain the silence, but the pack does not say so for these files.

## Problems, results, status, corrections

| Problem | Claimed result | Status and later correction |
|---|---|---|
| 24-cell (Hance) | Threshold 1/2; measurement-noncontextual at full purity (007, 008) | Claimed solved; inner guesses falsified (009-011); d=5 open at 31 or 32 (012) |
| Sibson variational form | No finite norm works; repair at infinity (018) | Source paper's inequality sign fixed in its v3 (019) |
| Resolvability vs quantum capacity, Conj. 33 | False, by partial trace (020, 021) | One multi-letter question open (022) |
| Zested G-crossed equivalence | Yes, with under-crossing (023) | Source v2 had already given a non-constructive argument (024) |
| Phantom codes | Unique [[15,3,4]] pair (025) | Lengths already published (026); uniqueness not in Lean (027) |
| Sporadic SICs | Partial classification (028) | Several cases open (030) |
| Fermionic multi-entropy | Does not vanish (031) | General sharp bound open (032) |
| Kramers-Wannier gauging | Partial obstructions only (033) | Full gauging neither built nor excluded (034) |
| Sandwiched Renyi bound | Already proved by others (036) | Verification only (037) |
| Bicycle codes | All three readings refuted (038) | Source Table 1 row diagnosed (039); repair exact only for m=4,5,6 (041) |
| Quadratic easy coefficients | True, affine version (042) | Cusick proved the homogeneous case first (043); appendix erratum (044) |
| qLDPC non-Clifford gates | 13 trade-off theorems (046) | Existence question open (047) |
| Hadamard on phantom codes | No-go for k>2 (048) | Later wave halves an earlier bound (049) |

The digest lists two Zhengwei Liu papers and one on the 4x4 permanent. It records no result of ours and no use of the algorithm (050).

## Contradictions and weak points

These are my readings of the text, not checked against code.

- **24-cell, savings formula.** A theorem says savings equal 2(d-1) while leaving the d=5 minimum at 31 or 32 (013). Equality at d=5 would force 32, which the dossier lists as open (012).
- **24-cell, qubit weight.** The piercing weight is (4+√3)/24 in one place and (3-√3)/6 in another (015, 016). The printed 8-state table uses weights near 0.128 and 0.122, so it pierces nothing.
- **24-cell, conditionality.** Theorem text states closure for whole residue classes. The open list says it rests on the Hadamard Conjecture above d=664 (014).
- **24-cell, Lean names.** Several declaration names cited in the LaTeX theorems differ from the catalogue names. No claim id.
- **Bicycle codes, reading II.** It is called refuted because a code at m=5 beats the formula. But the same section shows codes attaining the formula at m=5 (040). A better code does not refute an existence statement. Reading III's refutation at m=6 is a separate argument.
- **SICs, counts.** The header's Lean line, axiom and suite counts are older than the later sections' (029).

## Missing

- Only 2 of the 11 24-cell Lean modules are bundled (017).
- `GENERAL_ECC_PROOF.md` and the studies' Lean and Python files are not in this pack (045).
- The README says 226 portfolio sources were not copied and `open-probs` is on the Mac mini (051).

## What I did not read or could not settle

I read the whole pack, lines 1 to 2979. Long proofs and tables were read but not re-derived. The figures are not in the pack. Speaker is "ai" for every claim.
