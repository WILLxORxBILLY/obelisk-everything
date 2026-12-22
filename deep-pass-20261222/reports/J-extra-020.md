# Report J-extra-020

## What this pack is

Eight math papers, all from `2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/`. Each is an "anonymous preprint" PDF. No archive date is given (`n/a`). Their reference lists cite items dated 2026. I could not check that those references exist. Every claim here is labelled `ai`, because these are AI-written papers and not Billy's words.

The papers:

1. binary-lcs-dimension-gap: constraint systems, Pauli versus unrestricted dimension.
2. c76-borromean-gauging: quaternion-group cocycles and a Borromean trace.
3. even-clifford-harper: Schatten contractions and entropy decay on even Clifford algebras.
4. hc4-walsh-complexity: AND-gate lower bounds for cycle polynomials.
5. holonomy-cut: only pages 13 and 20 to 22 are in the pack.
6. hyperbolic-quadric-supersaturation: counting hyperbolic lines near a quadric.
7. monitored-quantum-memory: pages 2 to 3, 5, 8, 10 to 11 only.
8. stabilizer-pair-shell-ceiling: stabilizer ceiling and operator versus vector value.

Several papers have pages missing. The pack kept only passages that appear nowhere else.

## What it says the Obelisk algorithm is

Nothing. These papers never define the algorithm, the cone, otherness, charge, force logic, the 32 words, memory or the language. They contain no procedure, loop, start condition or finish condition. Nothing here runs as an Obelisk process. I found no passage on v1 to v8, Core, Frozen, `.obl` or CANON.

## What it adds

The only Obelisk links are names.

- Lean module names: `ObeliskV6.Analysis.Information.*`, `ObeliskV6.Bridges.QuaternionFourClass`, `Obelisk.Substrate.Exterior` and `Obelisk.Substrate.OperationalFusionIndex` (claims 013, 018). The Lean source is not in this pack.
- A "standalone comparator package" at commit 2849d26 (claim 035). It is named by two papers (even-clifford-harper and monitored-quantum-memory). It is not in this pack.
- All eight papers say they use Lean 4.36.0 with Mathlib and a helper program such as `checks.py`. The programs are not in this pack.

So these look like finished side papers shipped with the v7 folder. They depend on a Lean library called Obelisk. They do not say what Obelisk is.

## Claimed results, and the papers' own hedges

The papers separate Lean-checked, hand-written and computer-checked results. This is the useful part for judging reliability.

- The exponential-gap theorem (claims 001, 002) is said to be Lean-checked with no `sorry`. Sections 2 and 3 of the same paper are not formalized (003).
- Theorem 2.27 (a lower bound of 12 variables) is downgraded by its own paper to "supported by strong evidence" only (005).
- The four-mode entropy proof is labelled a sketch that "does not establish the proposition" and is not used (016). The rate-4 claim to 8 modes rests on a certificate file that is not part of the article (014).
- The Harper inequality is not claimed for ranks 9 up to d/8 (019).
- The four-vertex complexity value is open: 9 to 15 (020, 021). The five-vertex bound 16 is by hand plus exhaustive computation, not formalized (024, 025).
- The Borromean trace of +8 and -8 is certified by a program only, and only under listed rephasings (009, 012).
- The monitored-memory paper says its replay is evidence, not proof (034), and says what is "not a theorem of this article" (032).
- The stabilizer paper's ceiling (0.168) is beaten by an explicit instrument (0.238) (039). Its operator versus vector separation (036 to 038) is written, with parts in Lean.

I did not recheck any of these results. They are reported as the papers state them.

## Latest statement

There is no dating inside the pack. I cannot say which paper is newest.

## Contradictions

None between papers. The only internal tension is wording: a few papers use "kernel-checked" next to results they list as program-only (the C76 paper, claim 009).

## What I did not read or could not settle

- I read all 8791 lines in order, but only skimmed the dense proofs.
- Long proof pages, tables of numbers, certificate lists and reference lists were read quickly. I did not check the mathematics. This covers most of the long proof sections in the hc4, binary-lcs and stabilizer papers (Sections 3, 4.6, 5 and 6). Say so in not_read.
- Missing from the pack: the beginnings and many pages of holonomy-cut, monitored-quantum-memory and hyperbolic-quadric-supersaturation. Also missing: the Lean files, `seed.json` (claim 007) and the check programs.
- I cannot say which of these papers Billy wrote, endorses or has retracted. The brief says the study folders hold claims by many AI sessions that are not rechecked.
