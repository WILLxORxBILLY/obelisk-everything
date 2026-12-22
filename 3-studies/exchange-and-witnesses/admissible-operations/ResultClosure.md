# What the exchange result can witness

Use the [same serial population](Serial.md) of nonzero binary charges, dimension even and at least four. One positive encounter a on b has left c=a+b doubled and b missing. Safety means the old plane P is recoverable in current row coordinates from the anonymous graph at every prefix. Here a two-participant trial only updates these two positions. No third position responds actively.

## The charge is generated. Its occupancy is a different question.

For x positive to y, the result z=x+y is distinct from both and positive to both. Every pair of distinct elements of {x,y,z} produces the remaining element. Hence all positive exchange words within this pair stay in that plane. The three charges form a symmetric triangle. Its intrinsic comparisons give no preferred vertex.

Even granting complete aligned endpoint rows, a hypothetical result row on the old population is their XOR. After an actual x on y the target's own entry is reset to zero, its comparison with x stays positive, and each outside column (u,v) becomes (u,u XOR v). The opposite orientation gives (u XOR v,v). These maps generate the six ordered bases of the same binary plane. Two matched inputs stay matched using **one fixed matching of outside ports**. Induction covers adaptive tests since equal transcripts lead to the same next choice. Saving a transcript computed from the current pair cannot add information. A record from before this contact can.

Directly by [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), appending any determined transcript f(read) leaves exactly the same recoverable targets. The [13-view obstruction](Joint.md) therefore survives even a complete two-position simulation. Real exploratory exchanges have the additional requirement that no intermediate state lose P. Without outside rows even the first step has just one intrinsic positive-pair type, including the inverse a on c which restores uniformity. The uniform graph admits symmetries moving P, so the same recovery theorem rules out that unrestricted choice.

## A matched example and the exact missing bit

Use paired coordinates a=1, b=2, c=3. Compare 3 on 5 and 7 on 5. Both have degree/overlap offsets (−1,0,−1), so all their outside columns match. The first produces 6, already present. It enters the [serial invariant](Serial.md). The second produces the missing 2, leaving 5 missing and 3 doubled. The turn about 11 fixes 5 and 3 but moves 2 to 9. Transform the history and match final carriers. The same graph then represents different historical planes, violating the fibre condition of Obelisk.recovery_iff_constant_on_fibres.

For the target “was the result already carried?” directly by Obelisk.recovery_iff_constant_on_fibres, the matched inputs force different repair symbols. Appending that Boolean makes the target constant on fibres, so exactly two symbols suffice. This is the minimum for that question alone. No method of generating the bit internally follows. Even an oracle for that bit alone with the intrinsic triangle fails safety. Absent includes 1 on 3, present includes 3 on 6.

## A stronger concession and a sharp exception

Suppose an oracle reveals the multiplicities of x,y,x+y before the contact, with no other outside observations. This exceeds the requested access. The seven possible triples at the seed are exhausted below. In each failing row the last column gives images of the basis 1,2,4,8 for a symmetry preserving final multiplicities and moving P.

| Multiplicities | Contact | Basis images |
|---|---|---|
| 1,2,0 | 1 on 3 | 1,6,4,9 |
| 1,1,0 | 7 on 5 | 10,9,15,7 |
| 1,1,1 | 4 on 8 | 4,8,1,2 |
| 1,1,2 | 5 on 6 | 5,6,4,11 |
| 1,2,1 | 6 on 3 | 11,2,14,6 |
| 2,1,1 | 3 on 6 | 7,2,4,10 |
| 2,1,0 | 3 on 1 | Preserves P |

Only c is doubled, only b absent, and the three labels are distinct. Extend each map by identity on the remaining paired coordinates. In each failing case transform the history and match final carriers. The support still spans, so moving P changes its row span. Directly by Obelisk.recovery_iff_constant_on_fibres, admitting any of these six triples prevents guaranteed recovery. This classification is for the multiplicity triple alone, not combined with the full two-row interface.

The surviving triple forces x=c and x+y=b, hence y=a. Acting replaces a by b. Now a is absent, c remains doubled and the same rule reverses the step. The plane is the span of the doubled and missing profiles, which the graph determines by row equality and completing the binary row span. Directly by Obelisk.recovery_iff_constant_on_fibres this recovers P at every prefix. The turn about c identifies the two anonymous graphs.

## If the first encounter remains connected

Keep the two original positions together. Outside them a and b are absent and c occurs once. The pair must contain c for the graph to distinguish P. Losing c restores uniformity. From {c,a} or {c,b}, acting **by c** preserves c and acting on c loses it. Thus the unique safe direction within this held pair is to keep the seed result as actor forever. It uses no counting, scan or third participant. It requires retaining which position is the seed result and keeping the contact active. Repeatedly promoting the newest result instead loses c on the next turn. A freely selected fresh pair cannot reconstruct that binding from its intrinsic comparisons. No change of anonymous graph is possible in this held-pair regime.

[Lean](ResultClosure.lean) checks the fibre implications, the finite occupancy certificates and local identities. The general arguments above are written proofs. [Checker](result_closure.py) verifies all six matched pair states, the seven occupancy cases and the symmetries at both sizes. [Enumeration](result-closure.log) · [Lean version](result-lean.log).
