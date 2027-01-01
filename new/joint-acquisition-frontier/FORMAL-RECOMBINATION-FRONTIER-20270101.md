# Exact finite formal recombination setting frontier — Jan 1, 2027

## Scope

This is a mathematical benchmark for the next theorem in [Joint execution wave](JOINT-EXECUTION-WAVE-20270101.md), not an added native operation. The 44 history labels of Observer 44 are formal coordinate vectors. The Euclidean coordinate operator norm used here is **a supplied norm for the test**, not an axiomatization or derivation of physical Hilbert space. No probabilities, actual split or phase sensor, or autonomous invocation are inferred. Ordinary deterministic reversal of stored labels is distinct from observing a coherent combination of them.

## Source and graph

Read the exact [Observer 44 gate.json](https://github.com/WILLxORxBILLY/obelisk-everything/blob/90be1e5e215b86b429dc78b605c6153ee832e901/new/observer-composition/contact/gate.json), Git blob 5dc7a617a4ba267483503f9b74aad010c0a21466. The 946 pairs include 22 negative comparisons at Gamma=0, 24 at Gamma=1, 20 at both, 6 differing, hence 26 potentially opposite pairs. Their union graph contains two K_{3,3}, one K_4, two isolated edges and 24 isolated vertices. These counts were independently recomputed from the pinned JSON. A common setting library must cover the union; calibration is still required to know which of the six variable pairs is negative.

## Unit exchange theorem

A self-adjoint contraction with a unit absolute matrix entry at a pair of distinct labels has no other nonzero entry in either corresponding column, by the squared column norm bound. Thus each setting's unit entries form a matching. Conversely a direct sum of signed swaps on a matching, with zero (or identity) elsewhere, has norm one and is self-adjoint. Its two-label plus/minus combinations are algebraically distinct eigenspaces. Hence the minimum setting number for arbitrary symmetric unit-strength exchanges is the edge-chromatic number, and **exactly three** here. The degree-three lower bound and explicit three matchings below prove this, even when the same library must serve both Gamma values.

For an external retained register immutable under the readout, the permitted operator is block diagonal by that register. Edges between different external values have zero matrix entry; edges with common values survive. Not reading an immutable distinguishing copy is not the same as having access to it. This is a statement about this declared operator interface. The software inverse continues to distinguish actual traces; no assertion of a simultaneous classical trace and relative-phase measurement is made.

## Stronger exact variable-strength theorem (nonnegative real symmetric settings)

For 0 < τ ≤ 1, require a common library of real symmetric entrywise nonnegative contractions with at least one setting having entry ≥ τ on each union edge. The exact minimum on this actual graph is

    1,  0 < τ ≤ 1/3;
    2,  1/3 < τ ≤ 1/(2 cos(π/7));
    3,  1/(2 cos(π/7)) < τ ≤ 1.

The middle breakpoint is about 0.5549581321. This is a restricted weaker-strength menu; arbitrary signed weaker-entry operators may do better, and that problem is not solved here.

**Proof.** Entrywise nonnegative symmetric matrices have monotone spectral norm under entrywise domination: choose a nonnegative maximizing Rayleigh vector for the smaller nonnegative matrix, since replacing a vector by its coordinatewise absolute value cannot lower its quadratic form. Its largest eigenvalue equals its norm by the same argument. One setting therefore needs norm at least 3τ on a K_{3,3} component and τ times the union adjacency attains it. For two settings, assign each of the nine edges of one K_{3,3} to a setting covering it; one covers at least five. A five-edge subgraph of K_{3,3} has bipartite incidence matrix B of shape 3 by 3 with five ones. Its adjacency norm is the square root of the largest eigenvalue of BB^T. The exhaustive 126 five-edge masks have only these four characteristic polynomials:

| Characteristic polynomial of BB^T | Number of masks | Largest eigenvalue |
|---|---:|---|
| x³−5x²+2x | 36 | (5+√17)/2 |
| x³−5x²+4x | 18 | 4 |
| x³−5x²+5x−1 | 36 | 2+√3 |
| x³−5x²+6x−1 | 36 | 4 cos²(π/7) |

All but the last have largest eigenvalue at least 2+√3, while the last is the squared norm of the six-vertex path, 4 cos²(π/7). Its norm follows directly from the sine eigenvector of the path; the other three polynomials factor as above. Thus every two-setting solution requires τ ≤ 1/(2 cos(π/7)). For attainment, in each K_{3,3}, take a Hamilton path of five edges in one setting and the complementary four edges in the other (a disjoint P4 and P2). Split K4 into P4 and its complement P4 and put the two single edges in the first setting. Both setting adjacencies have maximum norm 2 cos(π/7), so scale by τ. Three matching swaps give the final region. QED.

This also establishes the complete finite price curve for uniform-strength nonnegative components, not a statement about a hardware bill or readout success probabilities.

## Reproducible exact allocations
Three matchings at unit strength (10,8,8 edges):
```json
[[["ABBDECADC","CBBDEACDA"],["ABCAEBDDC","CBACEBDDA"],["ABCDEBADC","CBADEBCDA"],["ABCDEBCDA","ADCBEDCBA"],["ABCDEDABC","CDDBEACBA"],["ADCAEDBBC","CDACEDBBA"],["ADCBEBADC","CDABEBCDA"],["ADCBEDABC","CDABEDCBA"],["ADDBECABC","CBADEDCBA"],["CBADEBADC","CDABEDABC"]],[["ABBDECADC","CDABEBCDA"],["ABCAEBDDC","CBADEDCBA"],["ABCDEBCDA","CBADEBADC"],["ABCDEDABC","CBACEBDDA"],["ADCAEDBBC","CBBDEACDA"],["ADCBEBADC","CDACEDBBA"],["ADCBEDCBA","CDABEDABC"],["ADDBECABC","CDDBEACBA"]],[["ABBDECADC","CDACEDBBA"],["ABCAEBDDC","CDDBEACBA"],["ABCDEBCDA","CDABEDABC"],["ABCDEDABC","CBADEDCBA"],["ADCAEDBBC","CDABEBCDA"],["ADCBEBADC","CBBDEACDA"],["ADCBEDCBA","CBADEBADC"],["ADDBECABC","CBACEBDDA"]]]
```
Two settings (15,11 edges), both scaled by τ:
```json
[[["ABBDECADC","CBBDEACDA"],["ADCAEDBBC","CBBDEACDA"],["ADCAEDBBC","CDABEBCDA"],["ADCBEBADC","CDABEBCDA"],["ADCBEBADC","CDACEDBBA"],["ABCAEBDDC","CBACEBDDA"],["ABCDEDABC","CBACEBDDA"],["ABCDEDABC","CBADEDCBA"],["ADDBECABC","CBADEDCBA"],["ADDBECABC","CDDBEACBA"],["ABCDEBADC","CBADEBCDA"],["ABCDEBCDA","CDABEDABC"],["CDABEDABC","CBADEBADC"],["CBADEBADC","ADCBEDCBA"],["ADCBEDABC","CDABEDCBA"]],[["ABBDECADC","CDABEBCDA"],["ABBDECADC","CDACEDBBA"],["ADCAEDBBC","CDACEDBBA"],["ADCBEBADC","CBBDEACDA"],["ABCAEBDDC","CBADEDCBA"],["ABCAEBDDC","CDDBEACBA"],["ABCDEDABC","CDDBEACBA"],["ADDBECABC","CBACEBDDA"],["ABCDEBCDA","CBADEBADC"],["ABCDEBCDA","ADCBEDCBA"],["CDABEDABC","ADCBEDCBA"]]]
```

The graph counts and the exhaustive polynomial census can be recreated with this pure arithmetic JS, after importing the exact pinned gate.json into g. No external code or solver is necessary:
```js
const edges=g.comps.filter(x=>x[2]===-1||x[3]===-1);
if(edges.length!==26)throw Error("unexpected union");
const p0=g.comps.filter(x=>x[2]===-1).length,p1=g.comps.filter(x=>x[3]===-1).length;
let hist={};
function pop(x){let n=0;for(;x;x&=x-1)n++;return n}
for(let m=0;m<512;m++){
 if(pop(m)!==5)continue;
 let a=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>(m>>(3*i+j))&1));
 let q=a.map(x=>a.map(y=>x.reduce((s,v,j)=>s+v*y[j],0)));
 let t=q[0][0]+q[1][1]+q[2][2],s=q[0][0]*q[1][1]-q[0][1]**2+q[0][0]*q[2][2]-q[0][2]**2+q[1][1]*q[2][2]-q[1][2]**2;
 let d=q[0][0]*(q[1][1]*q[2][2]-q[1][2]**2)-q[0][1]*(q[0][1]*q[2][2]-q[0][2]*q[1][2])+q[0][2]*(q[0][1]*q[1][2]-q[0][2]*q[1][1]);
 hist[[t,s,d].join(",")]=(hist[[t,s,d].join(",")]||0)+1;
}
console.log(p0,p1,hist); // 22,24; 36/18/36/36 polynomial counts.
```

## Concrete cross-frontier test

Use Observer and Blueprint 24's actual always-opposite ABCDEBCDA and ADCBEDCBA (rollback rows 58 and 89). The two formal code states have separately recoverable traces. Compare formal exchange readouts with a shared record equal on both, then an immutable external copy whose values differ. For Gamma-dependent control use CBADEBADC (row 136). Maintain separate accounting of any supplied equivalence, calibrated sign, formal linear combination and actual legal operation. This benchmark alone cannot establish physical recombination. To claim a native quantum substrate would require a genuinely specified joint operation and observable rather than a computation of its intended numerical result.

Preliminary three-setting insight and benchmark were generated by background research and independently confirmed here. The variable-strength nonnegative frontier and exact polynomial enumeration are a further independent mathematical reduction. No novelty or physical realization claim is made.
