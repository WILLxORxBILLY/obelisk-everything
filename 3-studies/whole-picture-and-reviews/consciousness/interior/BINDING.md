# Does a remembered error have to interact with its model?

[Lean](Binding.lean) · [Enumeration](binding.py) · [Replay](binding.log) · [Previous sensor](NOTICE.md)

## What the word “its” requires

Fix the question q, the model M, its binary answer p(M), and actual answer a. For any accessible reading R that preserves M, [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) gives

    R recovers (M,p(M)+a) iff R recovers (M,a).

Indeed on each fibre the known p(M) permutes the two possible answers. Apply Binding.associated at every time for which retention is claimed. Both records must be jointly accessible and interpretable as referring to this test. There is no requirement to execute the decoder or store a third object representing the association. If the test or model can change, its identity must be fixed by context or recoverable to the extent required by the target.

For example, two labelled tests with exactly one miss and an anonymous “one miss” log have two possible assignments. By Obelisk.recovery_iff_constant_on_fibres the same reading merges opposite answers to “did the first test fail?”. Exactly two auxiliary symbols suffice by recording the failing index. This is a written illustration of attribution, not a claim that every single-model task needs an extra bit.

## A changing error record without direct coupling

Use the completed alternating binary charge model. Fix m,q with B(m,q)=0 and take incoming y with B(m,y)=0. Keep m and q, acquire t₀=T_y(q), and discard direct access to y. Then use the local rule tₙ₊₁=T_q(tₙ). The circuit changes only t. In this prepared domain

    B(tₙ,q) = B(y,q) = B(m,q)+B(y,q)
    B(m,tₙ) = B(m,q) = 0.

The first identity at acquisition is the sensor proof. It persists since a turn about q cannot change the answer to q. The second follows by linearity. For either error value the record tells the truth. On a miss it alternates between q+y and y. On agreement it remains q. The dynamic rule is granted, not compelled. Leaving the record untouched also preserves the answer. The direct pairing between m and the memory carriers never becomes positive. An error may be active in the memory subsystem without changing or even consulting m after initialization.

## The whole error profile is a stronger demand

If the original actual source is y, the error on any probe r is B(m+y,r). Thus if probes separate charges, m+y is the unique charge representing the complete error profile. This representation need not be physically instantiated or active. Retaining one error is weaker than retaining that profile.

Assume B(y,q)=1 and unknown update count. With m,q fixed and raw terminal t readable, the two possible original sources are t and t+q. Indeed the two charges alternate, and either can be the original at a suitable count. They remain admissible under B(m,y)=0 whenever the initial source was. The two original profiles differ by B(q,r).

By Obelisk.recovery_iff_constant_on_fibres the error on r is recoverable exactly when B(q,r)=0 (Binding.boundary). In particular q itself survives. For B(q,r)=1 the two histories disagree. By the same theorem the exact minimum repair for all original errors at once is two symbols (Binding.phase_min). Store one bit for whether t=y+q or t=y. This is the parity of the update count with the initial offset. No per-question repair is needed. If the count is known already this bit is available. For finite spaces exactly half of probes survive, since translation by a positive partner of q toggles B(q,r).

Run bash check.sh here. Lean proves the general association equivalence, all-time invariants, period, uniqueness of the full discrepancy charge under separation, terminal criterion and sharp repair. The enumeration checks both phases of every positive terminal fibre and the isolated-model cases for nonzero m,q, admitting zero y as well. A positive moving error in the isolated model needs dimension at least four for m nonzero. These are capacity and dynamics results, with no claim about subjective experience.
