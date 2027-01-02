# Correspondences 29 · What has to survive a change of frame?

[Repository assessment](Audit.md) · [Charge proof](Orbit.md) · [One-bit repair](Repair.md) · [Resident rank law](Resident.md) · [Offline interactive atlas](Atlas.html) · [Replay ZIP](release/Obelisk-Correspondences-29.zip)

![Incidence and rank plate](Plate.svg)

## Result and handoff

The most direct transfer from constantterm/gln occurs before its number theory. Its ChargedBits fragment contains the classical Coxeter neighborhood geometry. This produces an explicit obstruction to treating pairings of flags as one globally consistent table of Euclidean dot products. The geometry and its barycentric obstruction were known by 2002. Our quantitative conclusions concern the stated local comparison problem. We do not assert worldwide priority.

* **Acquisition and learned geometry.** On three wires, preserve all local orthonormal triples and the norm of their common total. With one vector per label the largest worst overlap with the total is about 0.980373 instead of 1. To get exact local answers with a basis-dependent decoder requires one bit. Exactly **three exceptional bases and four changed incidences** suffice and are necessary. A three-change attempt fails. The decoder relaxes frame-independent identity. The weaker [gate dimension bound](Charges.md) applies if the uniform-sum rule is dropped.
* **Dynamics and physical closure.** Applying the same support audit to Papers 27–28 gives generic ranks 3, 9, 26, then 4 times 2 to the packet count, when the same hidden qubit continues across 010 packets. All allowed signs still occur. The known three-site rank defect is a useful rejection of naive multiplication. The stationary word attains the bound and admits no fixed additional three-packet row identity. Keep the earlier support decoder. Neither a shorter physical deadline nor an authenticated internal carrier follows.
* **Verification.** For each proposed translation publish the small target statement, the reduction, a replay and a falsifier. Here the two failed forgetful operations are deleting the basis tag and treating connected ports as separate. No claim about GL_n, arithmetical unification or the age of a proof supplies a physical interface.

## Obelisk dependencies

See [27 source ledger](../27/inputs.tsv), [dictionary](../27/Register.md), [27 theorem](../27/Theorem.md) and [28 cuts](../28/README.md). The register is pinned at d92abba4 and the algorithm at e5cac119. In the December 21 compression test a record must retain distinctions required by the continuation. Apply F15–F16 on the surviving fibre. [Repair.obl](Repair.obl) tests the two output bits using the actual reader. [Resident.obl](Resident.obl) tests the 2-vs-3 and open-vs-shared product-rank decision. The fixture uses other and change on records with known provenance inside the mathematical construction. It does not implement the matrix multiplications. gln's charge flags, the Obelisk signed register and the qubit apparatus remain different objects.

## Reproduce

Compare the [outer digest](release/SHA256SUMS), unzip in a clean directory and enter Obelisk-29. Use Python 3.12 with assertions enabled.

~~~sh
python -IB replay.py
python -IB pack.py
~~~

The portable pass checks the inner manifest, exact incidence and spectral polynomial, 407 deletion sets, 84 occurrences, generated native table, gate controls and modular chain witnesses, then regenerates both graphics byte for byte. The archive uses deterministic metadata. Identical compression bytes require a matching zlib environment.

Optional environment variables activate additional checks in replay.py.

* GLN_ROOT points at a Git clone of constantterm/gln containing both revisions in [Audit](Audit.md). This re-reads every source blob without running upstream code. The archive omits gln and the independent external proof export.
* LEAN points to Lean 4.24.0. Std-only local lemmas check the signed minors, scalar orientation, width inequalities and the 18-equation incidence certificate with trust zero and warnings fatal. The full mathematical proofs are in Markdown. This toolchain is separate from gln's 4.34.1.
* OBELISK points at the Rust reader built by the [27 procedure](../27/Replay.md). Six judgments per file, a deliberately false force claim and an erased tag are checked. No physical run is involved.

Run python -IB browser.py separately with Playwright and Chromium. Open Atlas.html directly with JavaScript enabled. It includes no external requests. The source, mathematical claims and artifacts are scoped to this isolated branch.
