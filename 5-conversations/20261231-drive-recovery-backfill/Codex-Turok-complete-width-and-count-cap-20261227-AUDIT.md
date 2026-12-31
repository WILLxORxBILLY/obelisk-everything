# Turok: complete slot ladder and exact rank-one count cap

## Provenance and scope
Source: [SizeInput.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/SizeInput.lean), Git blob 4e51329e79b5d25efd98d0a0e031829a3d0ab423. This strengthens the preceding independent mathematical audit, Codex-Ellis-Turok-exact-acquisition-and-size-20261227.zip (SHA256 c2752cf288efa07a8c1e648464a8bd3ee1c3fd6e0e80be93b7143237545cc842). Its worst-case five-slot bound is correct, and its explicit open distinction between three and four can now be resolved. No new native transcript, physical experiment, or fresh Lean kernel replay. All 13 checked Git refs are unchanged; no redundant copy of the original sources.

## 1. Exact minimal number of slots

Take a nonzero rational positive-semidefinite Gram ray (A,B,D), clear denominators to integers, with A,D≥0 and Δ=AD−B²≥0. A realization consists of two signed integer rows a,b with a positive rational common Gram scale λ:
$$ (a\cdot a,a\cdot b,b\cdot b)=\lambda(A,B,D). $$
A slot is a coordinate shared by the two rows; there is no magnitude limitation here. The zero ray is excluded. If A=0, B=0 and one slot suffices.

For A>0, the minimum width is exactly:

| Determinant condition | Width |
|---|---:|
| Δ=0 | 1 |
| Δ is a positive square | 2 |
| Δ is a sum of three integer squares but not an integer square | 3 |
| Δ=4^a(8b+7), a,b nonnegative integers | 5 |

**Four is never the minimum.** The classification is invariant under the choice of integer representative of the rational ray. The determinant is multiplied by the square of a positive rational multiplier; integer-square and three-integer-square representability transfer under this scaling by the integer and rational square criteria.

Proof of the prior bounds: rank-one needs at least one slot and rows (A),(B) realize its ray. Positive determinant needs at least two. Two coordinates force Gram determinant to be the square of the 2×2 row determinant, so itself is a rational square after division by λ². An integer that is a rational square is an integer square. Conversely if Δ=u², rows (A,0),(B,u) realize the ray. For at most four coordinates, pad by zeros and use quaternion multiplication: scalar part of conjugate(a)b is a·b and its squared norm is (a·a)(b·b). The three imaginary components then have squared norm λ²Δ. It follows that Δ is a sum of three rational squares, equivalent for an integer Δ to a sum of three integer squares by Legendre's theorem (forbidden exactly when positive Δ=4^a(8b+7), invariant under integral square scaling). The general five-slot construction follows from Lagrange's four-squares theorem using (A,0,0,0,0),(B,u1,u2,u3,u4). This proves necessity for the four-slot obstruction and sufficiency for five.

**New construction for three slots.** Suppose Δ is a sum of three integer squares. Choose u∈Z³ with u·u=Δ and any nonzero x∈Z³ with u·x=0. If u≠0, take x as a nonzero cross product of u with a coordinate axis, which always exists; if u=0 any nonzero x suffices. Set
$$a=Ax,\qquad b=Bx+u\times x.$$
Then x·(u×x)=0 and ||u×x||²=||u||²||x||²=Δ||x||². Hence
$$a\cdot a=A^2\|x\|^2,\qquad a\cdot b=AB\|x\|^2,\qquad b\cdot b=(B^2+\Delta)\|x\|^2=AD\|x\|^2.$$
The ray factor is A||x||², strictly positive. Thus every determinant admitted by the four-slot condition is already realizable in three coordinates. The chosen scale and both rows may change compared to the source's single-column layout. Combined with the lower bounds, this gives the exact ladder.

The four diagonal rays (1,0,0), (1,0,1), (1,0,3), (1,0,7) attain widths 1,2,3,5. For the three-slot ray use (1,-1,0),(1,1,-2), with Gram triple (2,0,6). For the five-slot ray use (1,0,0,0,0),(0,2,1,1,1), with Gram triple exactly (1,0,7). This does not classify unscaled Gram triples, unsigned counts, or minimal count magnitude.

Independent exact check: all 101,192 admissible triples with 1≤A≤48, 0≤D≤48, |B|≤48; 76,148 direct cross-product constructions checked, widths 280/2,732/73,136/0/25,044. The proof, not the enumeration, establishes the global result.

## 2. Count magnitude is a different resource: a sharp one-slot approximation bound

A rank-one signed integer pair (a,b)≠(0,0) has ideal circle coordinates
$$z=\frac{a^2-b^2}{a^2+b^2},\qquad x=\frac{2ab}{a^2+b^2},\qquad (p,q)=\left(\frac{1+z}{2},\frac{1+x}{2}\right).$$
The image lies on the circle with center (1/2,1/2) and radius 1/2. Permit |a|,|b|≤M, integer M≥1. The exact worst-case Euclidean distance of any real boundary target to the nearest feasible pair is
$$E(M)=\sin\left(\tfrac12\arctan(1/M)\right)=\sqrt{\frac{1-M/\sqrt{M^2+1}}{2}}.$$

Proof: in the sector 0≤b≤a the count angle is arctan(b/a), while the probability circle angle is twice that. The gap from zero to the least positive count angle arctan(1/M) is exact. For all other angular gaps, the subset of allowed slopes k/M, k=0,..,M, already bounds them above by the first gap, since arctan is concave on the nonnegative half-axis. Sign changes and swapping coordinates cover the remaining sectors by isometries. The midpoint of the maximal doubled gap is at a chord distance of sin(half the maximal count angle) from either endpoint, and no other target is farther from its nearest point. This proves the minimax formula, including attainment. The cap grows asymptotically as 1/(2E), distinct from the slot-width ladder.

For strict tolerance 1/k, k≥2, squaring positive sides gives the exact integer comparison
$$E(M)<1/k\iff M^2 k^4>(M^2+1)(k^2-2)^2.$$
In particular M=50 is the first cap below .01 and M=500 is the first below .001. At M=49 the error is .0102024883; at 50, .0099985004. At 499 it is .0010020025; at 500, .0009999985.

Independent tests: 708,400 sector pairs across M=1..160; compare every one of 708,240 adjacent angular differences by integer tangent numerators and denominators. For sorted (a,b),(c,d), exact bound M(ad−bc)≤ac+bd, with equality attained for every M. The two error thresholds were independently checked using the above integer comparison. This is a one-slot, rank-one, coordinatewise count bound with Euclidean loss on ideal probabilities. It is not a bound on interior targets, unrestricted multi-slot realizations, sampling accuracy, shot budgets, or implementation cost.

## 3. Archival status

The prior source snapshot and all prior archives remain intact. The five-member ZIP contains this audit, exact checks, JSON results, and the full 13-ref comparison receipt. No new original dialogue, artifacts, or boundary closures. 121 recorded-screen continuity boundaries and 44 historical index-only refs remain. iCloud inventory unchanged, Drive still at sign-in chooser at this check; this supplement is preserved and queued for authenticated Drive delivery.
