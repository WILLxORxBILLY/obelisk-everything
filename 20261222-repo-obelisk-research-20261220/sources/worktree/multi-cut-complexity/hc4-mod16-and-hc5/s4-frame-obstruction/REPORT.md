# S₄ orthonormal-frame obstruction audit

This study audits the proof in the supplied screenshot. It does not prove the requested result for arbitrary 31-AND circuits.

The exact S₄ data from `../s4-top-four/target.json` has a symmetric 32-by-32 omission-pair matrix H, whose 32 rows all have Hamming weight 27 and satisfy H²=I. The degree-29 omission-triple incidence vector is 1³², since every coordinate occurs 141 times. The basis calculations here use these finite data; `audit.py` verifies H² and all row weights directly.

## Universal weight flip

For any binary vector u, H u is the XOR of the rows selected by u. Distinct rows have even overlap, because H is symmetric and H²=I. The identity wt(a+b)=wt(a)+wt(b)−2|supp(a)∩supp(b)| therefore gives

    wt(Hu) ≡ 27 wt(u) ≡ 3 wt(u)  (mod 4).

This is a written proof for every u, not a random check. If wt(u) is odd, the residues of wt(u) and wt(Hu) are {1,3}. In an orthonormal frame of sixteen pairs (uᵢ,vᵢ) with vᵢ=Huᵢ, every frame vector has odd weight, so exactly one of each pair has weight 3 mod 4.

## Conditional obstruction and finite checks

The screenshot claims that for the orthonormal product family the cubic omission tensor equals the sum over pairs of the six mixed u/v tensor terms. It also gives the incidence identity

    I = Σᵢ ([wt(vᵢ)=3 mod 4] uᵢ + [wt(uᵢ)=3 mod 4] vᵢ).

If that identity holds for every allowed frame, exactly one vector from each pair appears in I. Because the 32 vectors form a basis and 1³² is their full sum, I cannot equal 1³². Thus that identity plus the target data excludes every orthonormal frame in the stated product family. `Probe.lean` kernel-checks the general basis fact that a proper subset of basis vectors cannot have the same sum as all basis vectors. It does not establish the incidence identity, the target data, or the reduction of all affine pair-product circuits to this family.

`audit.py` independently compared the claimed six-term formula with the exact syndrome dynamic program on all 4,960 triples for each of the 19 saved orthonormal frames, totaling 94,240 comparisons. It also checked the incidence identity for each complete frame. `local_lemma.py` checks the single-pair incidence identity for all 8,192 pairs of odd-weight orthogonal vectors in F₂⁸. These finite checks support the identity but are not a proof at dimension 32 for all frames.

Correction to the preceding study: its statement that the cubic formula failed on a four-variable control was too broad. That control used a non-orthonormal coordinate change. It therefore did not test the screenshot's stated orthonormal-frame hypotheses. The mismatch is a valid warning against applying the formula to that broader coordinate family, not a refutation of the orthonormal formula.

## Recovery and exact limits

On the two-object population of S₄ and the best previously sampled rival, all earlier omission layers agree. Their triple-incidence parity at coordinate 0 is respectively 1 and 0. Core finite and local recovery return a one-bit minimum repair for this supplied population. Local orthogonal_panel also verifies the distinguishing test. `native.json` records the input, output and expected core digest.

The screenshot's further step claiming a reduction of every affine pair-product realization to an orthonormal frame is not verified here. Nor is the claimed top-layer obstruction proved for arbitrary feedback DAGs. The 94,240 tests do not replace either universal proof. No matching unrestricted 31-AND DAG has been constructed, and no universal exclusion of such DAGs has been proved. The kernel-checked basis lemma is one component only. The full native Obelisk algorithm was not run in this study.

Run `TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 python3.12 -B audit.py`, `local_lemma.py` and `native.py`. Compile `Probe.lean` with the read-only Lean 4.36.0 cache as in `check.sh`. `lean.log` lists the axioms. There are no Lake builds or native decisions.
