# Turok: exact count cap / slot frontier, 2026-12-27

## Result

For strictly less than 0.01 Euclidean error on the two ideal probability coordinates, signed integer columns with coordinate cap M and at most K columns have the following **minimum** feasible M (mixed outputs permitted).

| Slots K | Boundary targets | Full disk targets |
|---:|---:|---:|
| 1 | 50 | Impossible |
| 2 | 11 | 26 |
| 3 | 8 | 8 |
| 4 | 6 | 6 |
| 5 | 6 | 6 |
| 6 or more | 5 | 5 |

This closes the earlier two-slot full-disk range. One slot cannot approximate the disk center: its probability distance is 1/2. Boundary-only, boundary-output restriction: extra slots do not improve the one-slot cap.

## Definitions and exact evidence

Pinned source: https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/SizeInput.lean (Git blob 4e51329e79b5d25efd98d0a0e031829a3d0ab423). Included unchanged. The certificate is a separate, independent mathematical calculation, not a new Lean build.

For columns (a,b) with absolute entries at most M, define (A,B,D)=sum(a²,ab,b²), T=A+D>0, X=A−D, Y=2B. The probability pair is ((1+X/T)/2,(1+Y/T)/2). Doubled centered coordinates lie in the unit disk by positive semidefiniteness. Error in the probabilities is half Euclidean distance in doubled coordinates. Swapping rows and negating a row give coordinate reflections; a candidate can be reflected into the target's quadrant without increasing its distance.

The finite pool recurrence starts at zero and adds every distinct column triple K times. Negating both coordinates leaves a column unchanged, so it suffices to use a≥0 and b≥0 when a=0. Zero columns provide padding. The verifier uses exact collision-free encoding A+2048D+2048²B because each A,D is nonnegative and at most K M²<2048; B can be signed and is recovered by floor division.

### Lower bounds

For the boundary target parameter t=1/72, doubled coordinates are ((1−t²)/(1+t²),2t/(1+t²)). For t=n/q set U=q²+n², H=(q²−n²)T−XU, J=2qnT−YU. Error <0.01 iff (UT)²−2500(H²+J²)>0. Complete enumeration excludes (M,K)=(10,2),(7,3),(5,5). The exact maxima of the margins are all −24,965,775.

For full-disk K=2, target (p,q)=(0.51005,0.5), doubled coordinates (201/10000,0), excludes cap 25: all 205,253 eligible nonzero pools (815,694 distinct pools including zero) have margin at most −4,010,000. Smaller caps are subsets. This witness is *inside* the disk, not a boundary witness.

One slot has pure direction angle doubled. The maximum adjacent angle gap among original bounded integer slopes is arctan(1/M): gap at 0 to 1/M, and subdivisions k/M have differences at most that gap, with symmetry covering other sectors. A midpoint therefore gives exact worst distance E(M)=sin(arctan(1/M)/2). Comparison E(M)<0.01 is equivalent to M²100⁴>(M²+1)(100²−2)². It excludes 49 and accepts 50.

Even unlimited finite mixtures are in the convex hull of the pure count outputs, because each column contributes its squared norm as the weight. The pure directions bracketing the largest gap give polygon sagitta (1−M/sqrt(M²+1))/2 in probability units. At cap 4 this is >0.01; every smaller cap is a subset. This also establishes the lower bound on full-disk cap for every slot count. If outputs themselves must stay on the boundary, all nonzero columns are collinear (AD−B²=0), so the one-slot direction set is unchanged.

### Upper bounds, continuous targets rather than sampled targets

circle.json contains 186 exact interval rows across 4 configurations: 44,43,46,53 respectively. Each row [n,A,B,D] covers t from the preceding n/10⁹ (initially 0) to current n/10⁹. Membership and both endpoint margins are strictly verified. Distance to a fixed first-quadrant candidate on the circle increases with angular separation; the largest on an arc of this quadrant occurs at one endpoint. This therefore certifies every point of the quadrant, and reflections certify the full circle.

Four disk JSON files contain complete dyadic partitions of [0,1]^2 in doubled coordinates. A leaf [i,j,h,T,X,Y] is an accepted square with lower corner (i/R,j/R) and side h/R. The triple is in the exact pool. Strict corner margin is (RT)²−2500[(i'T−RX)²+(j'T−RY)²]>0 at each of four corners. Convexity of squared distance bounds the entire square. A discarded square [i,j,h] has i²+j²>R², so intersects no disk point. The verifier recursively consumes the leaves from the root and rejects duplicate, missing or unused leaves. No unresolved leaf remains. Reflections give a complete disk cover.

The cap-26, two-slot cover uses 3,294 accepted squares and 112 outside-disk squares. Cap 8/three slots, cap 6/four slots and cap 5/six slots have 3,284, 3,315 and 3,443 accepted squares respectively. All stored certificates use integer arithmetic for acceptance, including the independent verification. Floating-point search acceleration can skip possibilities but never certify a leaf. Exact results are in receipts.json. Monotonicity in K and M closes every table cell.

## Reproduce

Node.js 24 was used. Run `node --max-old-space-size=4096 verify.js` from the extracted directory to verify every certificate and lower bound. With `--generate`, regenerate the four disk certificates, then verify. Output should match receipts.json (stderr prints lower witness diagnostics). The proof is not a hardware measurement, shot budget, physical implementation, new native dialogue, or evidence closing any recorded-history boundary. It optimizes cap separately from slot count, not count mass or experimental cost.
