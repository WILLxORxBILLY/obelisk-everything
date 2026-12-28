# Pack J-extra-031

## What this pack is

Two unlike kinds of text, both from the `obelisk-research-20261220` repo.

1. **Outside paper abstracts** (`obelisk-alpha-trajectory-20261220/sources/`: q8, q9, radius, reversible, tensor, wyner). These are published work by other people, on quantum finite automata, quantum reverse Shannon theorems, tensor norms, common information and a few other topics. Nearby logs show arXiv fetches dated 2026-12-21. They say nothing about Obelisk. I labelled their speaker "unclear" because they are neither Billy nor an AI in this project.
2. **Rows from an audit of Obelisk documents** (`obelisk-audit522/Archive.csv` and `ArchiveSource.csv`). The first holds prior-art comparison notes. The second holds cut-off excerpts from the audited documents. All of it is AI text. No Billy-typed words appear.

Dates seen in the passages or in their source paths: Dec 4, Dec 9–16, Dec 11, Dec 14. Many rows have no date.

## What it says about the algorithm

The pack states no full algorithm. It has two partial descriptions.

- **Symbiotic classical interface** (row 42): the same footprints predict observations and return the errors to a shared interior. A slower second loop chooses among explicit interpretations by how well they predict later observations (001, 002). It names the original cone, fixed exterior cells, reciprocal feedback, exact pairing and graded densities (003). The implementation is classical, and physical time is optional (004). The excerpt breaks off just after "Three loops have distinct", so the loop details are missing.
- **What geometry does not supply** (rows 42, 43): the 45-degree cone does not fix density, sensing meaning, loss or controls (005). A fixed stage does not say how the system moves (006). Five pieces had been hand-picked: the motion generator, observation likelihoods, gain budget, phase velocity input and exterior-expression motion (007). The cell Gram matrix could not tell a cone from a cylinder (008).

A related audit caution: being able to query a group is not the same as producing that query from a permitted one-moment observation (027).

## Corrections and limits

- **Rho-gated setpoint swap** (row 85): cell pairings map to products of endpoint singlets (009). The swap that obeys the rho rule is not well defined on those endpoint states (010). There are 10 admissible pairings but rank 9, so the states have a linear relation that the gated swap breaks (011). The writer says its own code confirms this, and that it compiled a Lean bridge. I did not check either. The source is a Claude session in `obelisk-v5`, date unknown, so it may be old.
- **P vs NP** (row 40): a synthesis reports that one team run passed its own gates with 319 of 320 summaries truncated (012). On Dec 14 a "P ≠ NP chain" was assembled after Billy reportedly said he had a proof. Its one missing step is an open conjecture at least as strong as the goal (013). Restricted circuit modules and a preprint followed (014). "You said" is the AI's account, not Billy's words.
- **Prior art**: the audit flags earlier work for the Round Trip line (023), the Petersen argument (024), conditional Sibson chain rules (025) and a qubit channel criterion (026).

## Results claimed

None was checked here.

- Four-Corner Theorem (015).
- OBEL-6 cone reductions: at most two retained normals plus the reference cone certify redundancy. The source calls these paper derivations, not kernel-checked, with review pending (016, 017).
- Eight labels through a three-level carrier with a matching register (018). That write-up says independent review is awaited.
- Signed-query storage criterion (020).
- A v6 diamond-norm matching bound (021).
- The Planck-scale note says the answer depends on what is held fixed (019).
- The latent-interaction pass calls its numbers evidence, not proofs (022).

## Possibly relevant outside literature

The outside abstracts include claims about four-letter automata with quadratic-plus-one simulation cost (028, 029) and about symmetry reducing behaviour to an operator algebra (030). If Obelisk memory results claim novelty on these points, compare them with these papers. I did not make that comparison.

## Contradictions

No direct contradiction inside the pack. The interface report and the fixed-cone report agree that the geometry alone does not determine the dynamics.

## Pointers to files named here

The audit rows point to PDFs and notes under `/Users/will/`, including `obelisk_symbiotic_interface.pdf`, `Self-Organizing Fixed-Cone Field Dynamics.pdf`, `Obelisk-week-of-2026-12-09-to-16.pdf`, `SYNTHESIS_72H_2026-1214.md` and a v5 session log. The first two and the v5 session matter most for the algorithm. I did not check whether copies are elsewhere in the collection.

## What I did not read or could not settle

- I read the whole pack. The many abstracts and the URL lists (rows 14, 68, 71) were skimmed for relevance, not studied.
- Several CSV excerpts stop mid-sentence in the source.
- I used other columns of the two CSVs only to identify rows and confirm row numbers. I did not read those files in full.
