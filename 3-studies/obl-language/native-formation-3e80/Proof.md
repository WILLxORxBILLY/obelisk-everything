# Formation and reversible replay in .obl

[Root.obl](Root.obl) · [Replay.obl](Replay.obl) · [Lower bound](Lower.lean) · [Matching construction](Upper.lean) · [Earlier interactive atlas](../formation-3e80/index.html)

## The Unique Generator Theorem

Read the four inputs z,a,b,c in that order. Their labels are x+2y where x=compare(b,input), y=compare(a,input). Root.obl computes every update from turn and other. The label tables are

|input|z|a|b|c|
|---|---:|---:|---:|---:|
|A|0|1|3|2|
|B|3|3|2|1|
|C|2|2|1|3|

The native expression own = x XOR y XOR (x AND y) detects a nonzero profile. A preserves own. B and C always output nonzero. Therefore no nonzero input ever reaches z. The native columns reached = [z,back,cz,bz] coincide with the four input labels. They witness ε, BB, C and B from z. This proves uniqueness of the generator of the full plane. The compile judgment uses the single A continuation to distinguish the four states by x. The [induction on arbitrary words](Upper.lean#L50) reads the compiled columns directly.

Requiring the state set to consist of all generated histories is significant. If the three-state recurrent triangle alone is the domain, this proof does not compel its enlargement. The [general binary-cardinality theorem](../formation-3e80/Formation.lean#L80) uses the crossing, silence and endpoint laws to exclude larger generated binary carriers as well.

## The Symmetric Silence Theorem

A fixes z and a, swaps b and c, and conjugates B into C and conversely. For any deterministic state policy respecting that symmetry the selected actor at z must itself be fixed. The only legal fixed actor is a. The native fixedLegal fibre forces active=0. Merely being a legal actor leaves activity free. The [compiled symmetry proof](Upper.lean#L78) establishes silence for every finite iteration. An active B or C would merge z and a, and the two native refutations of covers show why the output cannot recover own. The preceding [recovery proof](../formation-3e80/Formation.lean#L130) explicitly applies Obelisk.recovery_iff_constant_on_fibres. Existence of an active transition does not compel execution.

## The 85 Witness Theorem

Use a fixed reversible update per actor with no fresh environment, exact visible labels after every word of length at most 56 and only z supplied initially. Consider

    ε, B¹, B², …, B⁵⁶, C¹, C³, …, C⁵⁵.

There are 57 + 28 = 85 words. Positive powers of B alternate c,a. Positive powers of C alternate b,a. Distinct B powers are distinguishable even when their current labels coincide. Cancel the shorter common suffix, leaving ε versus a positive power. For unitaries the same argument preserves orthogonality by applying the common suffix to two vectors in different visible sectors. The odd C powers obey the same argument and have label b, absent from the entire B list.

[Witness.eightyFive](Lower.lean#L55) proves all these pairs apart using the generated Root columns. [Witness.minimum](Lower.lean#L73) gives an injection from Fin 85 for any irreflexive separation preserved by each action. For classical permutations use inequality. For closed quantum replay use orthogonality of normalized states and exact sector readout. The conversion from 85 orthogonal nonzero vectors to Hilbert dimension at least 85 is ordinary linear algebra. No assumption of independent random histories enters.

## The Matching Permutation Theorem

The native Replay table has z and 28 copies each of a,b,c. Actor A exchanges corresponding b,c copies. Actor B cycles through z,c₀,a₀,…,c₂₇,a₂₇ and fixes the b copies. C exchanges the roles of b and c. Every step column covers the site index, so each is injective and hence a permutation. The failed cramped test is a negative control for a particular 84-label packing. The universal lower bound comes from the 85 words above.

The wrap at a₂₇ matters only after depth 56. Assign each aᵢ depth 2i+2 and bᵢ,cᵢ depth 2i+1. No update increases depth by more than one. [Upper.replay](Upper.lean#L42) proves the compiled permutations match the Root outputs on every word through depth 56, including mixed words. Thus 85 total dimensions suffice. A separate visible four-label register needs 28 auxiliary levels since 28 mutually orthogonal witnesses share label c. Permutation matrices give the coherent implementation. This preserves visible histories. Exact crossing on hidden states is a stronger, incompatible requirement under full hidden silence.

## Verification

The .obl sources pass 29 judgments. Root.cert.json is the native certificate. The automatic Replay certificate check hit Lean's recursion limit. ReplayChecked.lean contains exactly the generated Replay.lean plus two resource-limit options. Its ten theorems passed direct Lean 4.36.0 checking. Lower and Upper import the generated definitions to prove the quantified statements beyond the finite .obl judgments. All 60 printed axiom checks passed with only standard axioms. No native_decide or lake build.

Run bash check.sh to recompute native results and verify hashes. Add --lean to regenerate and kernel-check the certificates and bridge proofs. [Verification script](verify.py) · [Manifest](SHA256SUMS)
