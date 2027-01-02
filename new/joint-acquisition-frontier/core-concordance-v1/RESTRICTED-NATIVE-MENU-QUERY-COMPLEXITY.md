# Core concordance XXXIII — the installed native basis itself imposes fourteen coherent calls

2027-01-02. This is the query-menu counterpart of [XXXII](PHASE-REFERENCE-AND-COHERENT-CENTER-ORACLE.md). XXIX gives actual independent 119-bit residuals in E/U. XXXI gives eight exact coherent shared-input calls when **arbitrary grade vectors** can be coherently queried. The existing actual 16 charged axis types form a basis, not the set of all grade vectors. We now determine the exact optimal query complexity with that installed basis and even a perfect phase reference.

## 1. Exact support graph reduction

Let s_1,...,s_16 be the installed XXV charged grade basis, in common original coordinates. Restrict the shared input x of the reversible vector oracle to one of these 16 grades; it can be chosen in superposition, and the dual responses still have arbitrary coherent y_E,y_U. Only the permitted direct input menu is restricted; unknown state and chart action are those of XXIX.

In the basis s_i, represent a character of the joint norm-zero residual pair by alternating bivector matrices (A,B), modulo the independent contraction bivectors J_E,J_U (expressed in this basis). For one representative pair construct the ordinary graph on vertices 1..16 with edge ij precisely when A_ij or B_ij is nonzero. A sequence of t phase queries at basis inputs produces a sum of bivectors s_i wedge y in both charts. It represents that pair iff the distinct queried basis indices form a vertex cover of the union graph. Necessity: every edge of the sum has an endpoint in the queried set. Sufficiency: assign each nonzero edge to one queried endpoint, adding its two chart coefficients to that endpoint's dual response. Repeated same input terms combine. Thus the exact frequency query cost of a character is the minimum vertex-cover number over its **four** possible representative pairs

    (A+e J_E, B+u J_U),  e,u in F2.

This is a reduction of the actual restricted quantum-query frequency problem to a standard combinatorial optimization. The Fourier-span lower bound and superposition upper bound of XXXI apply verbatim with this restricted menu. The maximum optimal cover size over all character classes is the exact quantum query complexity.

## 2. All characters have a fourteen-setting cover

The two actual contraction bivectors have 43 common nonzero upper-triangular positions. Take any one such edge ij. Given arbitrary (A,B), choose e,u so both coefficients vanish on this edge. Then the other fourteen basis indices cover every nonzero union edge. This suffices for arbitrary dual characters using fourteen shared basis queries. It is also attained by the known classical fourteen-setting panel, so no extra quantum resource is needed for the upper bound.

## 3. Sharp lower bound: the complete graph cannot be cut to a thirteen-setting cover

Construct a pair of bivectors as follows, exploiting the four possible gauge shifts. If a given edge has (J_E, J_U)=(0,0), set (A,B)=(1,0); if (1,0), set (0,1); if (0,1), set (1,0). Such an edge is nonzero in all four representatives.

For an edge where both contraction coefficients equal one, number the sixteen vertices by four-bit strings. Color that edge by the position of the first differing bit (four colors 0,1,2,3). Set (A,B) to the two-bit encoding of its color. That edge is zero in exactly one of the four representatives, namely the matching shift. The first-differing-bit coloring has no monochromatic triangle: in a triangle whose three edges supposedly first differ at the same binary bit, two of the three endpoints share that bit and hence that edge cannot first differ there.

Therefore in each of the four representatives the zero-edge graph is triangle-free. The support union graph has no independent triple. Every vertex cover contains at least thirteen-plus-one = fourteen vertices. At least one representative has a missing edge (indeed forty-three such edges distributed among them), so the minimum frequency cost is exactly fourteen. The Fourier-span lower bound excludes thirteen coherent calls even with arbitrary adaptation, perfect phase and arbitrary ancillary processing.

This gives a sharp distinction:

    14 classical / 14 quantum: direct installed basis inputs only.
    14 classical / 8 quantum: unrestricted common coherent grade inputs with clean phase.
    14 classical / 14 forward coherent: unrestricted inputs but arbitrary stable unknown phase.

All under the same fixed-grade center read model. Achieving the putative eight-call gain requires *both* an expanded coherent grade-input menu and genuine phase cleanliness. Synthesizing new input settings by actual native words or remotely preparing their coherent superpositions must be accounted for; no free expansion is supplied by claiming the abstract grade group is full. This is not a lower bound on every dynamically synthesized control architecture.

## 4. Actual finite witness and combinatorial scaling

Lexicographic pairs of the installed basis, bit zero first. Exact hex masks:

    J_E = 58840861ad80735ccb2f5b673e93fe
    J_U = 588409f3ad99797bcb03d8c70a038b
    A   = a7fff79e527f8ca374d0a4d8cb6c09
    B   = 5800086000000204c02c0320349076

The 43 common positions distributed among four zero-edge graphs:
| shift | zero edges | zero triangles |
|---:|---:|---:|
|0|28|0|
|1|6|0|
|2|8|0|
|3|1|0|

Check all 560 triples in each graph; no triangle. The actual dual basis and chart inverse forms come from the original comparison rows and XXV catalogue, not a generic surrogate. The result therefore identifies an explicit **attainable character** that cannot be probed with ≤13 of the existing axis types. Since the underlying unknown group is all 238 bits, this excludes exact coherent recovery on the entire library in fewer calls.

There is a necessary catalogue-size bound for intermediate finite menus as well. For a menu of m vectors in dimension16 and t≤14 direct calls, every frequency pair lies in a t-input span. A rank-t span U permits only bivectors in U wedge V, of dimension D(t)=120−binom(16−t,2) on one chart; quotienting cannot increase the dimension. At most binom(m,t) choices of t-element subsets cover every ≤t subset when m≥t. The number of attainable character pairs is therefore at most binom(m,t) 2^(2D(t)). Covering all 2^238 classes requires binom(m,t)≥2^(238−2D(t)). Exact integer thresholds:

| desired exact calls t | D(t) | required subset count log2 lower bound | minimum m by counting only |
|---:|---:|---:|---:|
|8|92|54|409|
|9|99|40|95|
|10|105|28|37|
|11|110|18|21|
|12|114|10|16|
|13|117|4|15|
|14|119|0|14|

In particular an eight-query exact architecture needs at least **409** available direct coherent input types under this query menu, regardless of its clever decoding, unless the input synthesizer itself provides more choices than the installed menu. The count is a necessary condition only; 409 vectors are not proved sufficient. The actual 18,304 shared charged candidate labels of XXV exceed that bound but may have structured coverage deficits which must be tested. Exact weighted costs of expanding or synthesizing this menu, never merely calling it free, are the next tractable optimization question.

## 5. Why this is a real integration point

This matches the standard complexity requirement: distinguish information-theoretic query complexity, restricted synthesis complexity and physical cost. The abstract eight-query Fourier theorem is not a front-running real device result by itself. The actual native basis's fourteen-query obstruction identifies why a naively installed library fails to show that gain. The algebraically generated common grade group, the physical charged rotation costs (XXV), the conditional comparator supply (Papers 24), the exact optimal adaptive acquisition library (reducibility), and the phase/reference return law (XXXII) are now all necessary for the same target.

Original .obl force logic here corresponds to the precise equal-record obstruction, with a selected character whose support cannot be covered by the permitted input bank. The rank/tariff objective is not a borrowed Shannon/Hilbert axiom; the conditional coherent oracle model is explicit and imports quantum distinguishability only where used. This report does not claim native or physical execution, legal source identity, or a general complexity class separation. Main is now coordinated by the separate repo integration owner (the actual latest canonical entrance includes XXIX); preserve that workflow and publish this proof additively.

Replay: core33-menu.py validates the actual basis, inverse comparison and 4×560 triangle census and exact catalogue thresholds by finite GF2/integer calculations. 
