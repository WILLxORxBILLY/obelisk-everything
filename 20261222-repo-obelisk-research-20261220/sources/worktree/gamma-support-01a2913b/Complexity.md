# The 20 complexity entries and their scope

[Binary catalog](dict.json) · [Uniform machine definitions](../fundamental-9d56c052/lean/StandardComplexity.lean) · [F11 sharing](../../../ArkenOS/qntm-oblsk/obelisk/spec/F11/text.md)

These entries mix standard classes, reductions and resource measures. The anchors are metadata from the executable. They do not assert a kernel proof of every dictionary sentence.

## DTM 

One fixed transition table with finite control, input tape and work tapes. Time counts transitions until halting. Define which cells and auxiliary tapes are charged.

    ObeliskStandardComplexity.DTM / countable_DTM

## DTIME(t(n)) 

Languages decided by a deterministic machine within the stated time bound up to the stated constant convention.

    ObeliskStandardComplexity.DTIME / DTIME_subset_DSPACE

## NTIME(t(n)) 

Nondeterministic time bounds apply to branches. Acceptance requires an accepting branch.

    ObeliskStandardComplexity.NTIME

## DSPACE(s(n)) / NSPACE(s(n)) 

Deterministic or nondeterministic work space bounded as a function of input length. Keep input and witness conventions explicit.

    ObeliskStandardComplexity.DSPACE

## L / NL 

Deterministic and nondeterministic logarithmic work space.

    ObeliskStandardComplexity.ClassL

## P 

One deterministic polynomial-time decider working on all encoded inputs.

    ObeliskStandardComplexity.ClassP / derives_closed_ClassP / ClassP_eq_double_annihilator

## NP 

A polynomially bounded witness and a uniform deterministic polynomial-time verifier with existence of an accepting witness exactly on yes inputs.

    ObeliskStandardComplexity.ClassNP / ClassP_eq_ClassNP_iff_annihilators_eq

## coNP 

Languages whose complements belong to NP.

    ObeliskStandardComplexity.ClassCoNP / Inevitable.inevitable

## PSPACE 

Deterministic polynomial work space.

    ObeliskStandardComplexity.ClassPSPACE / ClassP_subset_ClassPSPACE

## EXP (EXPTIME) 

Deterministic time bounded by two to a polynomial in input length.

    ObeliskStandardComplexity.ClassEXP

## PH (Polynomial Hierarchy) 

Union over fixed levels of alternating polynomial quantifiers over polynomial-length strings and a polynomial-time predicate.

    ObeliskStandardComplexity (alternating bounded verifier hierarchy)

## FP, Karp (<=_m^p) & Cook (<=_T^p) 

FP computes functions uniformly in polynomial time. A many-one reduction computes one instance preserving yes/no. A Turing reduction may make adaptive oracle calls.

    ObeliskStandardComplexity.InFP / KarpReduces / karp_closed_ClassP

## NP-hard & NP-complete 

Every NP language reduces to an NP-hard problem under the specified reduction. NP-completeness additionally requires membership in NP.

    ObeliskStandardComplexity.NPComplete / np_complete_in_P_iff_P_eq_NP / ClassP_eq_ClassNP_iff_panel_entropy_zero

## BPP / RP / coRP / ZPP 

BPP has bounded two-sided error. RP and coRP have opposite one-sided errors. ZPP has zero error and expected polynomial time.

    ObeliskStandardComplexity.ClassBPP

## #P 

Counts polynomial-time verifiable witnesses or accepting branches with a fixed encoding.

    ObeliskStandardComplexity.SharpP

## BQP 

Uniform polynomial-size quantum circuits with bounded two-sided error for decision problems.

    ObeliskV6 (Clifford / Kraus / C76 quantum channel models)

## SIZE(s(n)), DEPTH(d(n)), NC, AC^0 & P/poly 

Circuit families bounded by size or depth. Specify fan-in and uniformity. NC uses polynomial size and polylogarithmic depth with bounded fan-in. AC⁰ uses constant depth and unbounded AND/OR fan-in. P/poly allows polynomial-size nonuniform circuits.

    ObeliskStandardComplexity.ClassPpoly / NonuniformZeroGate_subset_ClassPpoly / ClassPpoly_not_exhaustible

## MC / c_and(f) (Multiplicative Complexity) 

Minimum AND gates with affine combinations free. The inputs, simultaneous outputs, promise set and use of constants must be fixed.

    PanelCost.andCost / PanelCost.one

## D^->(f) & J_w(f) (Communication & Panel Formation) 

One-way deterministic communication prices transmitted messages. J_w prices forming up to w bits that suffice for a free decoder. They can differ.

    PanelCost.J / PanelCost.threshold

## Myhill-Nerode & Bennett Reversible State Complexity 

Future equivalence gives minimal deterministic state count for a fixed view and permitted words. Reversible simulation must preserve enough to invert its updates. State counts, stored history and auxiliary workspace are separate.

    ObeliskUnified.zero_record_reversible_iff / Cut.future_covers

## Resource ledger for this problem

On the nine profile pairs, two raw remote comparisons are necessary for the repeatability bit. With a precomputed remote parity, one transmitted bit suffices. Producing that parity needs zero change nodes. Both admission answers and the support indicators cost one shared change. Evaluating the context-dependent observation on three independent inputs needs two. A reversible, named query interface and a single-step decoder have different memory requirements. The underlying graph comparison and discovery of a suitable pair are outside that one-gate budget.

An explicit n-port matrix admits a direct polynomial-time guard test by summing rows and scanning common neighbors. A fixed pair needs six such tests for two start orders. For general reachability, a simple path visits at most 2^(n(n−1)/2) graphs. Storing the current graph and a step counter gives a nondeterministic polynomial-space upper bound. A deterministic recursive test guesses a midpoint by enumeration and tests two half-length walks. Recursion depth and storage per level are both O(n²), giving O(n⁴) bits with a direct representation. No matching general lower bound is claimed.

A finite switch test, bounded decide, or a finite perp_inf run is insufficient to establish a complexity-class separation. The unbounded quantifier in eventual agreement ranges over all sufficiently large indices for each specified query.
