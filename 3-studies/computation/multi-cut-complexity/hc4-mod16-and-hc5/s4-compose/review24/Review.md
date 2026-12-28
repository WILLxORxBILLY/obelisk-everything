# 24-hour Obelisk review

Window Dec 17 01:11:58 to Dec 18 01:11:58 Chicago, 2026, end exclusive. Local timestamps screened across 370 plain and 330 compressed rollouts including 30 archived. 188,446 events in the window, 64 active IDs, 62 with messages, zero additional message threads in thread_history. Whitespace deduplication across forks gave 688 user and 4,109 assistant texts. Screening used indexed text and selected substantive replies. A repeated result in inherited history is one lead. No independent OCR of historical images, remote-only history, deleted sessions or comprehensive theorem validation. Coverage.tsv maps the numbers below to IDs and counts. See coverage.json and scan.py.

## Decision

Keep the 31-AND question as a finite test of how much structure is forced by a tight gate budget. The linked Locate thread (23) reports 693 rank-12 survivors, 674 outside the common annihilator of five masks. They share one nonlinear control. The balanced exclusion in 37 uses degree 28 too. The new unequal-size argument below rules out an entire range and identifies the first case with no slack. Neither the incidence tests nor the number seven provides a general separator. A nondegenerate alternating H can be put in any other nondegenerate alternating form by congruence, by successively splitting off symplectic pairs. Free linear input changes preserve the minimum cubic contraction rank, but need not preserve dim ker(H+I). Consequently if the pair form of a high-rank rival is nonsingular, normalize it to the exact target before comparing. Coordinate cuts and kernel dimensions alone cannot be used to infer its gate topology.

## Unequal blocks

Use centered GF(2) sums over support. Mass is 1. Write H,T,U for moments of orders 2,3,4 including repeated indices. These are fixed by the highest five ANF layers since summing a monomial gives zero unless every variable occurs. Linear coordinate changes transport them as tensors. Free affine output corrections leave all these moments unchanged.

Assume an affine input change followed by A(a) B(b+g(a)), plus a free affine output. Source dimension d, destination n=32-d. A and B can use arbitrary internal DAGs. The translation is made from the first stage wires and inputs by free affine operations. Only translated inputs reach B. Each factor has odd support by bijection and counting. Each needs at least its dimension minus one ANDs by degree. Together with the final AND this exhausts 31. For d≥2 one source product can be eliminated using A=1 on support. Absorb affine input terms by a shear. Let r be the dimension of the translation components modulo affine source functions on support, so r≤d−2. For d=1 take r=0.

On centered support the point is (a,b+g(a)) with a,b independently ranging over centered odd supports and translation mean zero. Let K be the d source forms and D the n−r independent pure destination forms after shearing. Then T(K,D,V)=0 and U(D,K,K,K)=0 for the full space V. For T the last argument splits into a source function and a destination form. Each term has a centered factor of mean zero. The same factorization proves the U identity. Thus the stacked rank for K is ≤d+r and for D is ≤32−d.

### Exact census

all.cpp scans 184,287,232 masks using the saved second-half cover. spectrum.py verifies the cover, tensor symmetries and returned ranks. The complete nonzero counts through 21 are 28,16,140,800,2954 at ranks 12,14,16,18,20 respectively. For any subspace X with stacked rank ≤20 choose x in X with maximal individual rank m. Every nonzero y in X has rank ≤m and stacks with x to rank ≤20. bound.py counts such y including x, maximizing over symmetry representatives. Maxima in the above order are 3,1,3,3,7. Hence 2^dim(X)−1 ≤7 and dim(X)≤3.

* d=1 through 6 violate the minimum rank 12.
* d=7 through 11 give K of dimension at least 7 and stacked rank ≤20.
* d=12 through 15 give D of dimension at least 34−2d ≥4 and stacked rank ≤20.

These exclusions use only the highest four layers. For d=16 see ../transport/joint/REPORT.md for the 36 equality cases excluded by U using five layers.

### A single missing control

If d≥17 and r<n choose nonzero x in D. Then K lies in L=ker T(x), so rank T(x)≤15. For d>20 this is impossible. For 17≤d≤20 there are just 44 candidate directions before the dimension check. Put c=dim L−d. If U(x,K,K,K)=0 then every p in K gives a bilinear form U(x,p,−,−) on L of rank ≤2c, since its K by K block vanishes. fourth.py finds for each eligible (x,d) a (c+1)-space in L on which every nonzero p gives rank >2c. It must intersect K nontrivially. All 144 certificates pass. fourth.log records basis masks relative to nullspace(C(x)). The computation expands the original 16 witness covers and sums the faces of the surviving monomials of degree ≥28. The omitted constant changes no moment here.

**Therefore every remaining translated product needs d≥17 and full translation rank 32−d.** This restriction does not cover arbitrary interleaving.

### Next elimination, d=17

The 16 source gates span at most 15 dimensions modulo affine functions on A=1. Full translation rank forces equality and spans this quotient. The last source gate can be eliminated since the degree-17 output uses it. Thus the first gate uv, after absorbing constants and linear terms, is represented by a nonzero combination of translations modulo affine source forms. There must be independent u,v in K and a linear x outside K such that y=x+uv+h is a centered pure destination form on support, where h=H(u,v). Consequently

    M = T(x) + U(u,v,−,−) + hH
    K ⊆ ker M,   rank M ≤15
    T(u)(x+v+hu)=0,   T(v)(x+u+hv)=0.

Indeed M(p,q) sums ypq, which vanishes for p in K and q arbitrary. The two linear equations are M u=M v=0 by Boolean idempotence. For fixed u,v solve them for x before testing rank. Reject x in span(u,v) and require a 17-plane inside ker M containing u,v but avoiding x. These are necessary tests only. A second gate may use the first product, so its analogue requires retaining that dependence. The highest priority is to test simultaneous realizability, including gates that read raw source inputs late.

### Checks and limits

Replay here with c++ -O3 -std=c++17 all.cpp -o all and ./all <../second.txt >low21.txt then python3.12 bound.py and python3.12 fourth.py. replay.py rechecks the prior native circuit receipt and a two-example record collision. The pairs (1542,2313) and (1542,1632) both show individual ranks (16,16) but stack to 26 and 25. On those two admissible examples the target is the joint rank. Zero extra bits fail and one bit testing rank 25 decodes it exactly. The native finite engine checks the encoded two-row table. Probe.lean checks the fibre implication and numerical deductions only. The census and circuit arguments remain computational and written respectively.

## Other threads and decisions

The following are thread reports unless explicitly replayed. Numbers reference Coverage.tsv.

* 17. Eight-mode even Clifford entropy on 16 Majoranas. I replayed the isolated standalone verifier, including 7,720 boxes, 264 interior certificates and 24,831 spectral nodes. Send the analytic reductions and normalization for independent review before extending the result. External review and formalization remain open.
* 28 and 33. The strongest foundations leads are conditional reversibility and 16 reachable states from composable accumulated records under local comparison rules, and the joint unknown-transport minimum min over trees T of max over F of depth_T(F)+d(F). Test which individual comparison assumptions can be removed while retaining composability. For each deletion seek a smallest irreversible model. Keep the allowed future observations explicit.
* 2,6,7,10–12,14–16,20–22,24–26,47–49. Memory in the opposite field, lost phase, re-entry, comparison ports, context, first return, availability and predictive memory. Use the same-endpoint/different-future examples as controls for 28. Recovery of a past label and availability for future composition are distinct targets.
* 3–5. Boundary rigidity H(d)=2d+1, weighted trace cone, coupled correction. Track formalization, global modulus C_Q(3), and the eight-equation operator-to-parity step separately.
* 8,13,30–32,34–36. Calibrated qubit saturation, K11 projectors, odd Clifford sectors, 345-write audit, six-variable argument, G2 exponent, 48 models to 27 incidences to 24 lattices, and nine-case occupation limits. Keep the five-step common-kernel and unrestricted nine-case questions open.
* 9,18,38–46,50–58,61–63. Location cost 25–28 and radius-nine population upper bound 160 are separate problems. Radical collapse, signed lifts, anonymous observations, canonical transport and seven-edit multiplicity recur across forks. Check the ten-flip negative-mass branch before claiming optimality of 160.
* 19,27,59,60. Cardiac profiles, numerical gain and reassembly. The first-beat held-out comparison lost to both simpler controls. Missing timing on all 13 leaves the primary test inconclusive. Recover timing before further fitting. Exposure and survival require separate readouts.
* 29. Palomar reports four packages and 19 checks at ed45faa. Treat as packaging status pending separate replay.
* 0–1 had activity only. 23 and 37 are the circuit threads above.
