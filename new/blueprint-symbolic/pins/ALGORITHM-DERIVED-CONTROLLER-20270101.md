# Algorithm-derived forward and unlabelled inverse controller — Jan 1, 2027

This is a constructive deletion test answering the [algorithm-first assignment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7806911036a613d3f0495875a2465653dcf9993d/new/joint-acquisition-frontier/ALGORITHM-FIRST-NEXT-WAVE-20270101.md), not a claim of a native interpreter rerun. The original input is [Blueprint 24 §2–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1f933a5861ad81c6aa9864153a18506f087e9bc/new/blueprint-transfer/REPORT-24.md), blob 5c2f0ef299597ec5c4ce4bf7e1accd6d15201b32. We generated the case bank from the Gram rule and supplied grammar **before** comparing with [controller.tsv](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1f933a5861ad81c6aa9864153a18506f087e9bc/new/blueprint-transfer/controller.tsv), blob fb5fc52125190f2ff83e2afe7b13f0db9d93a930.

## 1. Source experiment

Gram rows B=(22,41,73,134,97,146,148,104), initial grade 128, actors A,B,C,D=(36,96,67,99), E=100. Four active actors each hit twice on positive comparison, at exactly four hits E must be issued on a zero comparison (stationary); finish at grade 128. The paired signed products have the reported square-sign sum zero and pairwise anticommutation, so inversion parity of the paid letters is the final sign. Supplied: grammar, resident basis, initial state, legal actors, signed chart and event issuance. None is derived from bare otherness here.

Let c=(c_A,c_B,c_C,c_D)∈{0,1,2}⁴, e∈{0,1} the E-issued bit, p inversion parity. Call s=(c,e,p), g(c)=128 XOR the grades with odd c_j. On hit j, c_j increases by one and p XORs with the parity of all counts alphabetically after j; on E only e changes. A count profile is admissible with e=0 until four hits and e=1 from four hits onward. At four hits and e=0 no active hit is allowed. The E step requires zero comparison; all active hits require positive comparison and quota c_j<2. The root has c=e=p=0.

## 2. Force/collision and least forward repair

Generate all 44 legal completions (28 positive, 16 negative) and their 231 prefixes. Each prefix supplies the partial future map R from remaining suffixes to final sign. Set x=(A₂,B₂,C₂,D₂,e,p), where j₂ means c_j=2; bit i is 2^i in this order. Equal-grade prefixes with unequal future maps forbid their XOR difference in the kernel of any sufficient linear record. The exact attained forbidden masks are:

```json
[1,2,3,4,5,6,7,8,9,10,12,13,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,38,40,41,42,44,48,49,50,51,52,54,56,57,58,59,60,62,63]
```

There are exactly two two-dimensional kernels avoiding all 52 forbidden differences, enumerating all unordered pairs of independent nonzero vectors and deduplicating the three-element nonzero subspace: ["11,37,46","14,37,43"]. One gives the sparse four-bit panel

    y = (e, B₂ XOR D₂, C₂ XOR p, A₂ XOR B₂ XOR C₂).

The four active grades are independent and their count parities already follow from grade. Parity probes of grades 73,130,79,89 respectively pair to one with A,B,C,D only; XOR their comparison with the current grade against the initial-grade value. The four-bit repair is optimal even without linearity: grade 128 has 15 different future maps. It induces exactly the 85 classes of (g,R). All 231 controller path grades and class identities matched the committed table.

For accepted active j, let o_j=c_j mod2, t_j=XOR of o_i for i>j. XOR the four panel bits by

    (0, o_j if j∈{B,D} else 0,
     t_j XOR (o_j if j=C else 0),
     o_j if j∈{A,B,C} else 0).

An accepted E toggles only e. This is a direct update law, not a successor table. 116 distinct admitted class-letter edges verified. The forward-only record cannot undo unlabelled: AACB and CBAA have identical grade 163, identical counts and parity, panel (0,0,1,1), same sole positive future EBDDC, but the previous actors are respectively B and A.

## 3. Further reduction: admission without a supplied domain table

The retained linear quotient is sufficient on the attained bank, not arbitrary formal completions. Example prefix AA (grade 128, panel (0,0,0,1), x=1): compatible formal x=10 and x=36 are not attained viable profiles, yet give spurious suffixes EAACC and ABEBDDA respectively. Treating all compatible profiles as possible corrupts admission.

Invert y by enumerating its four six-bit preimages; count parity is uniquely determined by grade. A preimage yields c_j=o_j+2j₂ only if o_j·j₂=0. Filter candidates by **both** reachability from root and co-reachability to the completed gate using the recurrences below. Exhaustive result: precisely one surviving profile on each of the 85 attained (grade,panel) states. The profile then determines legal next calls, by local comparison/quota/E rule and co-reachability after the step. All 425 class-letter decisions matched; no lookup of domainBit or successor is necessary. These are finite dynamic calculations, not a newly supplied table. In general a different fixture may retain more than one viable profile and require a joint future-map test rather than uniqueness.

## 4. Exact count recurrence generates the unlabelled inverse too

Write Next(s,j) for the local step defined in §1. The predecessor Pred(s,j) is unique when it exists: for E it is the same counts and p with e=0 at exactly four hits, provided E is legal. For active j replace c_j by c_j-1, keep e, and XOR p by parity of the higher-index counts; require Next(Pred(s,j),j)=s. Comparison to j is unchanged by its own addition because B(j,j)=0.

Define on the acyclic rank |c|+e:

    N(s) = 1_{s=root} + sum over legal predecessor labels j of N(Pred(s,j)).
    L(s) = completed(s) OR any legal next j with L(Next(s,j)).

Set N=0 for invalid profiles; set L=false for invalid/dead ends. Induction on rank proves N counts exactly all legal prefixes at s. Reverse induction proves L says whether at least one completed suffix exists. Every prefix to a given s has the same suffix possibilities: hence retain s iff N(s)>0 and L(s). There are 85 such profiles, with total multiplicity 231. The recurrences depend only on the declared grammar and native bit arithmetic, not the archived controller. Memoizing may use additional temporary storage; recursively recomputing without memoization trades time for memory. Neither is free. The profile grid has at most 4·3⁴=324 candidates, and these recurrences require at most five predecessor/successor terms per candidate.

**Index construction.** Order viable profiles by (c_A,c_B,c_C,c_D,e,p) lexicographically. At each current grade put a block of size N(s) for each viable profile s of that grade, in that order. Within a block group prefixes by their last letter in A,B,C,D,E order; the block for j has exactly N(Pred(s,j)) elements. The rest of the order is recursively the same predecessor rank. The root has singleton rank. Induction proves a bijection between valid actual prefixes at each grade and these contiguous indices.

- **Forward:** decode current grade and rank to (s,r), check Next(s,j) exists and L holds. The next within-profile rank is r plus the sum of N(Pred(Next(s,j),k)) for k<j; add the new grade's profile-block offset.
- **Unlabelled pop:** decode (s,r); unless root, recover j by its predecessor interval, subtract that interval's offset, and encode Pred(s,j) with the recovered within-profile rank. No previously supplied actor, clock, historical path or direction label is needed *to compute the previous label after pop is requested*.
- This is not a claim of continuous physical history, independently authorized action, autonomous issuance, fault-tolerant storage, or free computation. A new grade-index numbering is deliberately chosen; don't treat the numbers as identical to the old controller's addresses. The separately established fault-protected 103-alternative bound is not re-proved here.

### All attained fibre sizes

- grade 128: 59
- grade 132: 8
- grade 135: 8
- grade 160: 19
- grade 163: 19
- grade 164: 36
- grade 195: 36
- grade 196: 19
- grade 199: 19
- grade 228: 8

Peak 59, meeting the information lower bound for exact unlabelled rollback; six bits. Group additionally by stable sign p, and peak 43; also six bits. For each grade any two distinct prefixes need different unwind sequences, so no fewer than its count of indices can suffice independent of the numbering. The algorithm above attains that bound directly from grammar.

### Independent exact arithmetic receipts

```json
{
  "liveStates": 85,
  "totalPaths": 231,
  "gradeCounts": [
    [
      128,
      59
    ],
    [
      132,
      8
    ],
    [
      135,
      8
    ],
    [
      160,
      19
    ],
    [
      163,
      19
    ],
    [
      164,
      36
    ],
    [
      195,
      36
    ],
    [
      196,
      19
    ],
    [
      199,
      19
    ],
    [
      228,
      8
    ]
  ],
  "signedCounts": [
    [
      "128:0",
      43
    ],
    [
      "195:0",
      26
    ],
    [
      "160:0",
      13
    ],
    [
      "163:1",
      13
    ],
    [
      "164:0",
      26
    ],
    [
      "199:0",
      13
    ],
    [
      "132:0",
      4
    ],
    [
      "132:1",
      4
    ],
    [
      "199:1",
      6
    ],
    [
      "164:1",
      10
    ],
    [
      "196:0",
      13
    ],
    [
      "135:0",
      4
    ],
    [
      "135:1",
      4
    ],
    [
      "228:0",
      4
    ],
    [
      "228:1",
      4
    ],
    [
      "196:1",
      6
    ],
    [
      "160:1",
      6
    ],
    [
      "195:1",
      10
    ],
    [
      "163:0",
      6
    ],
    [
      "128:1",
      16
    ]
  ],
  "peak": 59,
  "signedPeak": 43,
  "allTransitions": 1155,
  "denials": 925,
  "errors": [],
  "Nstates": 200,
  "Lstates": 91,
  "rankExamples": [
    [
      "163:5",
      "AACB"
    ],
    [
      "128:49",
      "ABCDEBCDA"
    ],
    [
      "128:45",
      "ADCBEDCBA"
    ],
    [
      "163:4",
      "CBAA"
    ]
  ]
}
```

All 231 prefix codes distinct within their grade and all full unlabelled reverse paths reproduced; all 1,155 prefix-letter cases match the generated case bank, including 925 denials. At grade 163 AACB and CBAA now have different new codes 5 and 4. The two full histories ABCDEBCDA and ADCBEDCBA have new codes 49 and 45 at grade 128. The 44 completed words, 231 prefix bank, 85 forward classes, 52 forbidden differences and explicit sparse panel were independently reproduced from native Boolean algebra. Initial insight from background research; the reachability-filtered admission and recurrence generated inverse are further deductions here. No fresh unchanged-interpreter or Lean execution; no claim of novel general rank/unrank technique.

## 5. Blueprint action

Use this note as the first concrete implementation target in the already-delivered assignment. Regenerate N/L directly from the native admitted rules, compare the resulting prefix bijection and native `force`/`covers`/`reuse`/inverse judgments with the original controller, and count temporary arithmetic, read and storage costs. First replace the semantic successor table, then domain table, then predecessor intervals by calculated quantities (not by supplying the same table under a different name). Preserve the previous runtime and exact tests. Verify every positive and negative case before promoting the replacement. No claim that an instruction to pop, physical availability or an external measure is generated by the procedure.
