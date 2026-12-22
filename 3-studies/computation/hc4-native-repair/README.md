# HC₄ | Exact price of sharing six Walsh readings

[Figure](costs.svg) · [Native choice](joint.out.json) · [63 optimized-set decisions](best.out.json) · [63 individually chosen pairs](direct.out.json)

Use the affine ambiguity from the [previous study](../hc4-residual-audit/README.md). The unknown function is H(x) XOR ⟨s,x⟩, where s is the XOR of a subset of the six masks 516,144,9,2304,66,1056. Write u for the six subset bits in that order. These 64 functions have the same whole Walsh spectrum modulo 64. This experiment assumes the residual belongs to this family.

A reading at frequency t is the additional bit

    p_t(u) = ((W_H(t XOR s) − W_H(t))/64) mod 2.

Here W is the unnormalized sign transform. The reference H is known. A decision at input x requires the parity of u against the six-bit mask of dot products of x with the six generators. H(x) is a known offset. Every mask occurs because the generators are independent. We count distinct, nonadaptive, selected readings with arbitrary decoding free. This is an observation cost, separate from AND count.

## Three sharp statements

1. **Each nonconstant decision costs two.** The 4096 frequencies induce 952 distinct columns, all of Boolean degree two on u. A one-bit decoder can only be constant, identity or complement, so no single reading suffices. The column at frequency zero plus each of the 63 linear parities occurs in the catalog. Use frequency zero and the corresponding [partner](summary.json) and XOR them.
2. **Joint recovery costs six.** The 64 possible labels require six bits. The native finite operation selects frequencies 19,26,37,44,81,103 from a 12-probe pool, the unique minimum inside that pool. These six distinguish all possibilities. Within the restricted family of the frequency-zero column plus linear forms, seven are necessary and sufficient. Every such reading has weight 28 or 36, whereas a six-bit bijection requires six balanced columns. The zero frequency and six basis partners attain seven.
3. **Among joint sets of six, at most ten decisions retain cost two.** Any successful six readings give a bijection, so their bits are jointly uniform under uniform u. Each nonconstant linear target is balanced. Every balanced Boolean function of two uniform bits is a projection, its complement, XOR or its complement. Projections are excluded by degree, and complements by the value at u=0. Therefore each two-reading decision comes from two columns with identical quadratic part. Distinct pairs give distinct targets by joint independence.

Among 952 columns there are 268 balanced ones. Grouping them by quadratic part gives 16 groups of size 16 and three of size four. Each group has binary span dimension at most five, verified exhaustively in [optimal.py](optimal.py). Hence six independent readings cannot be in one group. The largest possible sum of within-group pair counts is achieved at 5+1, yielding ten. Frequencies **23,30,85,135,1079,308** realize this split. Every nonempty XOR is balanced, certifying a bijection. The kernel minimized the readings for every scalar parity separately, checked again by direct subset enumeration.

| Fixed joint set | Cost 2 | Cost 3 | Cost 4 | Cost 5 | Cost 6 |
|---|---:|---:|---:|---:|---:|
| First | 6 | 0 | 9 | 0 | 48 |
| Maximum two-reading coverage | 10 | 0 | 9 | 24 | 20 |

Ten is optimal for two-reading coverage. No claim of optimal mean or worst-case cost is made. This separation does not imply a gate lower bound for HC₄ or resolve P versus NP.

## Replay

Run python3.12 -B native_repair.py then python3.12 -B optimal.py here. Python constructs the full frequency catalog, searches for candidates and verifies the global bound. The pinned Obelisk binary directly solves finite observation and target repair requests and returns the selected probes and decoders. Each request is replayed against its receipt. The 12-probe kernel limit applies per request. The 4096-frequency catalog is checked outside the kernel. The files joint, direct, fixed and best each have a request .json and response .out.json. The chart uses the returned minima.
