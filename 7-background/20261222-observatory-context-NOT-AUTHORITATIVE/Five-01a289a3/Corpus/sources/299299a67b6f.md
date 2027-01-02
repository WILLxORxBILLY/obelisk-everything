# Lower-rank parity check

[CensusParity.py](CensusParity.py) enumerates every ordered frame with the standard alternating Gram matrix and the prescribed quadratic values on the columns. These conditions suffice since the Gram matrix forces independence and polarization extends the basis values. On the completion use Q(u,s,t)=q(u)+s+st+εt, where q sums adjacent coordinate products and ε is 0 for plus or 1 for minus.

| Base rank | Completed rank | Type | All frames | Generators | Left products checked |
|---:|---:|:---:|---:|---:|---:|
| 2 | 4 | + | 72 | 4 | 288 |
| 2 | 4 | − | 120 | 4 | 480 |
| 4 | 6 | + | 40,320 | 6 | 241,920 |
| 4 | 6 | − | 51,840 | 6 | 311,040 |

The script verifies that closure of the displayed generators in [CensusParity.json](CensusParity.json) equals the entire enumerated frame set. It checks rank parity addition for left multiplication by every generator on every frame. Induction on a generator word then gives parity addition for every pair. Thus the lower-rank cases tested retain parity even when uniqueness fails. The rank-two completion here is supplied separately from the smaller universal triangle space.

At base rank six the script enumerates all 135 totally isotropic three-spaces, checking both products on 256 completed vectors per space. The ordinary product is the radical shift, and the corrected product fixes every vector. Pairwise commutation follows from the zero pairings checked on the seven lifted axes and r.

Run `python3 -B CensusParity.py`. These exact finite computations are separate from the Lean proofs.
