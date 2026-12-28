# F-outside-035: outside problems and papers

## What this pack is, and its dates
Files from the `obelisk-research` repo copy of 2026-12-20:
- Math manuscripts on Clifford (fermion) log-Sobolev inequalities, hidden-pair acquisition, and GHZ order studies. December 2026 footers where shown.
- Three AI referee audits dated Dec 18.
- A short v8 README.
- Older theory text (interior drafts Oct 12; three-layer "edition 2.0", content up to Oct 1). This predates Thanksgiving, so take it with a large grain of salt.

The claims file has 57 claims (ids F-outside-035-001 to -057).

## Outside problems: claim, status, correction, algorithm use
"Status" is what the text says. I rechecked nothing. "None stated" means the file names no method use; it does not show there was none. All ids start F-outside-035-.

| Problem | Claimed result | Status and later change | Algorithm use in the text |
|---|---|---|---|
| Recover a hidden pairing from unlabeled detector data | One pooled empty/nonempty detector suffices under a Poisson pair model (011) | Hand proofs, no independent review (013). No new law (012) | None stated |
| Entropy inequality, 8 modes, even part | Proved with a rational certificate (014) | An earlier draft left it open (017). Later text credits the quartic bound to Hastings and O'Donnell (015, 016) | None stated |
| Linear plus cubic words, any size | Sharp bound; even degrees up to 4 (018) | Quintics not covered (019) | None stated |
| 7 modes, no quadratic part | Proved with surplus 1/8 (020) | Stands in the text | None stated |
| 7 modes, degrees 2, 4, 6 | Small and large shifts, middle open (021); an "as-reviewed" draft claimed all shifts (022) | **Dec 17 correction**: a constant was wrong (023) and the certificate has gaps on [0.2, 1.55]; a separate proof is said to cover all shifts (024) | None stated |
| 7 modes, whole even part | Computer-assisted proof (025) | Odd part and general size not treated (026) | None stated |
| 6 modes | Proved, with a pure-state corollary (027) | Stands in the text | None stated |
| Odd-block overlap cutoff | **Disproved** on 5 modes; a 5-mode upper bound survives (028) | Found by a search that rewarded overlap (029) | An overlap search, not named as Obelisk |
| GHZ order (Maudlin) | A joint record can separate the two orders (030); an added optimization picks a circular order (031) | Written deductions, no priority claim (032) | Yes: recovery question, finite decoder, collision and minimum repair (001-003) |
| 9 modes | Audit says proved, no Lean (033) | A section 4 bug was fixed (034) | None stated |

## What it says the algorithm is and how it works
No full loop or step list for the Obelisk algorithm appears here. What appears:
- **As used on an outside problem:** pose states, a reading and a target. Find a collision. Find the smallest extra probe that repairs it (001, 002, 003).
- **As built in v8:** four finite engines and no general parser (004). The otherness engine returns a collision or none, and the minimum extra labels (005). Only some results are kernel-proved (006).
- **In the older theory:** the aim is a map of real systems over time (052). Corpus-first sampling asks one bounded question per expression (053). L1 and L2 are defined, with V = L2 x L3 (046, 047). The placement instruments are unbuilt (055).

## What it adds, changes or corrects
Latest first (December, mostly from the Dec 18 audits):
- Exactness is equivalent to Doubles, Return and Live (008). Static charge and otherness alone give neither Doubles nor Return (007). Agreement cannot be forced from static primitives (009). Blocking capacity equals own charge under stated conditions (010).
- Audit corrections: two overstated headlines (035, 036), an unsaved 28-gate elimination (037), a failed Lean tail (040), and a conditional quadric count (041). Horizon sharpness was missing on the first pass (038) and reported closed overnight (039).

Older theory (before Thanksgiving):
- L3 may stay zero (048). The primitive axes were renamed (049). Height is inverse falsifiability (050). Contradictory essays stay in the scaffold (054). An old compiled certificate is admitted vacuous (056). The proofs are only conditional (057).

## Contradictions
- "No need to model the interior" (Billy, quoted, 045) against Oct 12 drafts that put an interior residual into the theory (042-044). The Oct 12 text is later by date. It is marked ruled, not ratified, and unsent.
- The as-reviewed seven-mode paper states a theorem (022) whose certificate the correction says has gaps (024).

## What I did not read, or could not settle
- I read all 4,085 lines of the pack.
- Not in the pack: the certificates, scripts, Lean files, `arbitrary-n.tex`, and the companion proofs.
- The audits read saved logs; they ran no Lean.
- I did not establish whether Obelisk produced the Clifford results. Page headers say "OBELISK", which names the project, not a method.
