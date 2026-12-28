# How much identity survives successive encounters?

## The Shared Identity Theorem

Fix a family X of possible realizations. At stage t the internal report r_t(x) includes everything the observer may use, including references and accessible records. A candidate identity i is a common answer recoverable from each report separately. The equality criterion is that r_t(x)=r_t(y) implies i(x)=i(y) at every t. This permits stage-specific decoding. It is a test of internal reidentification across alternatives, with no claim that continuity of a physical carrier requires self-recognition. A named individual must additionally be separated from every rival that matters.

Join x and y whenever they have equal reports at any one stage. Take connected components using finite chains, even when X or the set of stages is infinite. An identity agrees across every edge and thus every chain. Conversely a report at any stage specifies a single component since all compatible realizations share an edge. So the component is itself recoverable and every other common answer factors through it. A proposed distinction survives exactly when its values agree inside every component. In particular two candidates can be distinguished by a persistent label exactly when they lie in different components.

This construction comes directly from the two-realization test. No distribution, dimensions, time orientation or invertibility enters. As elsewhere, logical recoverability does not promise that the physically available operations implement an arbitrary decoder. In a clockless experiment requiring the same decoder on all stages, include edges for equal reports even across different stages. In the example below the maximal three-stage answer already uses a single decoder.

## The Moving Parity Theorem

Let a,b,c,d be independently variable binary answers. One realization in the charge model uses a common internal reference q, with a=B(q,A) and similarly for B,C,D using the binary pairing. Choose a responsive reference and carriers allowing both answers. XOR of comparisons can be implemented at the level of charge labels by addition if the model permits those updates, including the neutral label. The rules below are possible reversible dynamics on answer registers. They do not follow from positivity alone. The observer sees the first three answers, while the fourth travels outside.

One step is

    (a,b,c,d) → (b,d,a XOR c XOR d,a).

It is a reversible three-cycle on the coordinates (a,b,d) holding p=a XOR b XOR c fixed, because c=p XOR a XOR b. Read the observer in those coordinates.

| Stage | Information equivalent to its report | Hidden coordinate | Common classes through this stage |
|---|---|---|---|
| 0 | p,a,b | d | 8 |
| 1 | p,b,d | a | 4 |
| 2 | p,d,a | b | 2 |
| 3 | p,a,b | d | 2 |

At fixed p, successively changing d, a and b connects every pair of worlds in that cube. No edge changes p. Thus p is the complete persistent answer up to relabeling. The same three-input XOR reads it at every stage. Every particular visible register can change. There is no separate installed identity register. Each neighboring pair shares two bits. No individual prior transient bit is required to survive the entire cycle. A two-valued identity only reidentifies two rival classes. It cannot uniquely label all sixteen underlying worlds.

## The Broken Continuity Theorem

After step three apply the single reversible coupling c ← c XOR d. A report now agrees for the two initial worlds 0000 and 0011, whose original parities differ. That one edge connects the two components. Every common answer is constant even though all eight reports are possible at each stage. Repeating the coupling restores every initial register. Endpoint recovery is strictly weaker than availability throughout the intervening history. In the linear binary model adding one observed stage with one hidden bit can reduce the common dimension by at most one, since its kernel adds at most one dimension to the sum of earlier kernels. Here that cost is attained.

## The Linear Identity Theorem

For a finite binary world V with linear reports R_t, components are cosets of K = sum_t ker R_t. An edge changes the world by one kernel element, and every finite sum gives a path by taking partial sums. The number of common classes is 2^(dim V − dim K). Every persistent Boolean reading, including nonlinear readings, factors through V/K. The linear ones form the intersection of the row spaces of the reports, since a functional annihilates a sum precisely when it annihilates each summand. This computes shared distinctions without tracking a preferred physical register.

## The Delayed Challenge Theorem

Suppose after the encounter a probe q can be chosen from Q and the current internal report must answer what the earlier state x would have reported against q. Form the old profile P(x) = (B(x,q)) indexed by Q. Correctness on all allowed probes requires that equal present reports imply equal earlier profiles. Conversely storing the profile suffices for this task. The sharp minimum number of abstract labels is the number of attained profiles. The probe must be available for either candidate with no side information about which occurred.

If earlier charges range over the full finite nondegenerate binary space V and the probes span dimension r, there are exactly 2^r profiles. Indeed the map of pairings with r basis probes has independent coordinate functionals by nondegeneracy and is onto. For a spanning probe family the earlier charge is recoverable in full. A challenge about the earlier charge only forces retention of that charge. To retain every earlier history the challenge family must separate histories too.

When the challenges separate the entire old report and a genuinely new distinction is recorded, the earlier ambiguity relation strictly contains the later one by the Internal Archive Theorem in ../observer-arrow/README.md. Nothing in reidentification alone guarantees such a challenge family.

## The Reversal Symmetry Theorem

Reordering the stages leaves the component graph unchanged. For a bijective dynamical step U and one report R, forward reports R U^j and backward reports R U^(-j), for j from 0 to n, yield isomorphic graphs on the full state space. The relabeling x → U^n x reverses the list. The decline in common information as more stages are included is symmetric under reversing the entire interval. It supplies no preferred physical direction.

## Verification

Run ./check.sh /path/to/built/obelisk-v6. Identity.lean checks constancy along chains, recoverability and maximality of the component, period three, parity and its uniqueness, the extra reversible coupling and loss of every shared answer, and the separating challenge implication. General linear dimension counts, reversal and physical interpretation are paper arguments. Open identity.html directly. The optional test.cjs uses Playwright with macOS Chrome to check all four displayed component counts, edge counts and viewport widths and generate the PNG. The visualization uses actual comparison coordinates. It does not depict physical space.
