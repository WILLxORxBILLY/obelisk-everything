# Eight wires, two returns and the critical binary exponential

[Interactive experiment](index.html) · [Lean 4.36.0](Probe.lean) · [Axioms](Probe.txt) · [Native receipts](verify.txt) · [Replay](replay.sh) · [Hashes](SHA256SUMS)

**The minimum live width for any difference in the joint vacuum click rate is eight. The minimum number of sampled returns is two. The same circuit attains both.** The local phase can be concentrated on four of the 70 possible balanced offsets. The response of these offsets to the entire cut menu costs five XOR bits, compared with four bits of unrestricted coding. The critical binary alphabet has size 32.

These statements concern the [existing sampled-return model](../bare-returns/README.md). They do not infer an experimental gate set solely from group cohomology. A terminal event excluding a world is a stronger demand than a rate difference.

![Four exceptional offset patterns](charge.png)

## The alternating invariant

The live words have even length. Positions start at zero. Tag a has quaternion bits X,Y,Z with X least significant, in the order 1,i,j,k,−1,−i,−j,−k. The adjacent sites differ by the offset e. At position j the start site equals Y(a) XOR ((j mod 2)e). Cups and caps match identical tags and offsets. A cut rotates to an even start, acts on an even interval I, and moves an even prefix behind the remaining active positions. Active offset XOR is zero. Moved prefix XOR is Y(g). The hidden draw g translates the active tags on the left. Its twisted sign exponent is X(g) times the sum of e X(a) on I, modulo two.

Strips use matched cups, caps and reflections R = I−E/4 with E² = 8E. Temporary strands close within strips. Width counts the wires crossing a sampled return. We compare fixed hidden histories after vacuum closure, then pool squares. Different histories are never coherently added. The effects here are the joint successful vacuum cap and pooled failure.

For any window define the integer sums

    D = Σ (−1)^j e_j                 Q = Σ (−1)^j e_j X(a_j).

Planar cups and caps join opposite parities. Adjacent insertion or deletion shifts subsequent indices by two. Each term of a reflection preserves both sums. Every allowed permutation preserves parity. Therefore D of the full word stays zero. The full Q stays even, since a draw flips X on either no legs or an interval with even offset sum. Both sums start and end at zero.

For an accepted cut, D(I) is even and ΔQ = X(g)(D(I)−2Q(I)). Write p for the original sign exponent. Direct substitution yields

    p ≡ ΔQ/2 + X(g) D(I)/2   (mod 2).

The ΔQ terms telescope along every closed diagram term. Equivalently, conjugate the seam by the diagonal sign (−1)^(Q/2). The only remaining sign is

    (−1)^[X(g) D(I)/2].

This is a calculation, with no physical rephasing gate assumed. The proof operates before summing alternative smoothings. [Lean](Probe.lean#L322) proves the congruence, exceptional counts, matched cancellation and telescoping through arbitrary composition. The passage from wire matchings to its oriented counts is the diagram argument above. [Independent checks](gauge.log) exercise the identity on 274,432 eight-wire offset/X/geometry/flip cases as well as all smaller even widths.

### Sharp geometry

A surviving negative sign needs |D(I)| ≥ 2. Its complement has opposite imbalance. Each half needs at least two positions of one parity and therefore at least four positions. All histories agree exactly below eight wires, at every depth. At width eight the only active length that can contribute a sign is four. Thus **32 of 40 cut types**, used in any sequence avoiding the other eight, give identical closed amplitudes. This includes six-wire proper turns. The [older 28-cut result](../endpoint-depth/README.md) also covers unturned four-wire intervals, but its conclusion there concerns shared support. The two families overlap and cannot be combined by taking their union.

At width eight the active and parked halves have opposite alternating patterns. In the incoming coordinates, writing position zero on the left, the possibilities are

| Start | Offset or complement | Hex labels, low bit first |
|---|---|---|
| 0 or 4 | 01011010, 10100101 | 5A, A5 |
| 2 or 6 | 10010110, 01101001 | 69, 96 |

Only X(g)=1 can contribute. With no prefix moved the draw must be ±i. With two positions moved its Y bit must be one and the draw must be ±k. These are necessary local conditions. Later closures can still cancel the sign.

A further consequence for the old orbit bound follows from D=0. Of 128 even offset patterns only 70 survive. The count is C(8,4), obtained by complementing the four odd positions. Each balanced pattern is possible in some planar preparation. A nonconstant alternating binary string has nonzero D, so a balanced nonempty string must have an adjacent equal pair. Delete it and recurse. A consistent tag assignment is obtained by walking the sites.

The [earlier right-action quotient](../endpoint-depth/README.md) now has at most 2·8192 + 68·1024 = 86,016 coordinates. In this gauge flipping all offsets while preserving tags is another symmetry. The site walk changes on odd positions, preserving the tag rule. All tests use even-length intervals. D(I) reverses sign, with unchanged sign parity. Matched sums permute. This involution pairs offset orbits freely and normalizes the two right multipliers by interchanging them. The new bound is **43,008**. For a given four-wire start, the exceptional pair contributes at most 1,024 coordinates. Orbit multiplicities must be included in matrices. These are upper bounds on coordinates per world, not counts of minimal future states.

## Why every commuting history is blind

Suppose all draws commute. In Q₈ they lie in a cyclic subgroup. For the j-axis X vanishes. For the i- or k-axis choose its generator a and a representative for each left orbit of the axis acting on tags. Write u(aⁿb) = n mod 4 for that orbit. Then u(gx)−u(x) is the exponent n of g, whose parity equals X(g).

Trace the additional oriented sum Σ (−1)^j e_j u(tag_j) modulo four. It is unchanged by matched cups, caps and allowed reorderings. It increases by n D(I) at a draw. Closure forces Σ n D(I) ≡ 0 mod 4. Since every D(I) is even this forces even total surviving sign. [Channel.abelian](Probe.lean#L518) proves the arithmetic implication. [gaugecheck.py](gaugecheck.py) verifies the two cyclic coordinates and all 64 commutator tests. This derivation applies at arbitrary even width. One return is necessarily blind, even on wider words.

## Exact localization of the observed rate

Use the original nested vacuum (07)(16)(25)(34), R₀, R₂, cut (0,4,0), R₃, cut (2,4,2), R₁, nested cap. Independent [word replay](localize.py) resolves twisted sign contributions by return slot before closing. It reproduces [all 64 earlier integer amplitude pairs](../bare-returns/amplitudes.json). The only changed histories have first draw ±i and second draw ±j or ±k. In indices 8g+h these are 10,11,14,15,42,43,46,47.

| Contribution per changed row | Numerator |
|---|---:|
| Neither local sign active | 64 |
| First sign only | 16,384 |
| Second sign only | 0 |
| Both signs | 0 |
| Untwisted | 16,448 |
| C76 | −16,320 |

The zeros describe summed sectors. The locality assignment depends on the displayed gauge. The two probabilities do not. With denominator 8,388,608 per amplitude the total difference is

    8 × 4 × 64 × 16,384 / 8,388,608² = 1 / 2,097,152.

Thus the four-reflection circuit attains the two minima jointly. Both click rates are positive, respectively 49,521 and 49,265 over 536,870,912. [Channel.localizes](Probe.lean#L546) checks every supplied sector against BareContinuation.rawNum. [Interactive view](index.html) displays the two contributions, signs and squares separately.

## Critical binary exponential

The [Obelisk critical-cover definition](../../../Obelisk-critical-cover/minimum-recovery/critical-cover/README.md) asks for the first feasible width of an XOR-closed family on required distinctions. Here the input is the offset alone. The target is the complete single-return offset response, given a cut and g. It says whether the offset allows that draw and, if so, the local sign in our gauge. This target leaves out tags, subsequent states, amplitudes and the controller's access. It is a computational record for constructing the transfer operators.

Group the wires into m consecutive pairs. Let pᵢ be pair XOR, dᵢ = e₂ᵢ − e₂ᵢ₊₁ and qᵢ = e₂ᵢ. The full response determines p by the length-two tests. The signs of the nonzero dᵢ are determined up to simultaneous reversal. Indeed take an interval from one nonzero pair through the next, including both. The sum is even. With zero turn and X(g)=1, the residual sign is negative exactly when their orientations agree. These comparisons recover the orientations around the ordered support up to reversal. Conversely p fixes every parity and the orientations up to global reversal fix all local signs.

If there are 2r occupied pairs, exactly r point each way. All other pairs are invisible for this target. Consequently the exact number of answers is

    N(m) = 1 + ½ Σ_{r≥1} C(m,2r) C(2r,r) = (1 + [z⁰](1+z+z⁻¹)^m) / 2.

This gives an unrestricted binary cost of ceil(log₂ N(m)). The linear cost is different.

![Exact linear and arbitrary description widths](cost.png)

### General XOR minimum

For m ≥ 4, the critical exponent is **2m−3**, and the critical alphabet is **2^(2m−3)**.

**Upper bound.** Read the first m−1 pair parities, since their total XOR is zero. Also read q₀ XOR qᵢ for i=1 through m−2. For occupied pairs this gives their orientations up to reversal, except possibly the last. Balance uniquely supplies its orientation when occupied. This costs m−1 + m−2 bits.

**Lower bound.** Restrict the linear map to the even-weight difference space of dimension 2m−1. Every even difference occurs between balanced inputs. After complementing odd positions, the inputs are all weight-m strings. On the difference support put ones on precisely half its positions, filling to m outside. Hence any kernel vector must preserve all p and toggle both positions in a subset T of pairs. If both T and its complement contain at least two pairs, choose two occupied pairs in each, one pointing each way on each side. Toggling reverses exactly two of four orientations. Both inputs remain balanced, but the responses differ. Thus the kernel modulo the simultaneous flip can contain only zero and classes of singleton toggles. Two different singleton classes would sum to a forbidden two-pair toggle. The total kernel dimension is at most two. Subtract from 2m−1. For m=2,3 there is at most one occupied pair of each orientation and the p record alone suffices, with m−1 independent bits.

At m=4, the resulting data are 70 inputs, 10 response classes, 118 required nonzero differences and four optimal kernels on the even space. Each optimal kernel is generated by the global flip and one of the four whole-pair toggles. The displayed five-bit map uses 25 codes on inputs. **All 31 nonzero differences appear** on required distinctions. This last saturation is the critical exponential phenomenon. It does not mean that 32 distinct boundary outcomes were observed.

[Lean ExactCode](Probe.lean#L404) verifies the decoder on every balanced byte, ten distinct answers and a 32-element subspace all of whose nonzero differences have explicit colliding input witnesses for any map killing that difference. The latter gives a lower bound even for records with translation-invariant fibres. It instantiates the shared CriticalCover theorem at width five. The equivalence of the packed ten-class answer to the full response follows from the pair argument and the checked [70 by 40 table](offsets.json). The arbitrary-m argument is mathematical, with enumerations through 18 wires in [gauge.log](gauge.log). The Lean finite lower bound concerns eight wires.

**Obelisk replay.** The [native engines](native.json) start with p supplied. They find a three-answer collision at p=1111 and exactly two extra binary probes in the given menu. The [compiled .obl model](Offset.obl) refutes each single repair and proves the joint repair. The five-bit lower bound also ranges over recodings of p and all other linear observations. The four-bit unrestricted code may be nonlinear.

## Actual finite obstruction beyond the two-return reset

I tested the [previous all-depth criterion](../endpoint-depth/README.md) on six-wire networks with a matched pair refreshed between consecutive sampled returns. Begin and end with adjacent matched vacuum pairs. Allow arbitrary adjacent reflections and any of the 18 aligned six-wire cuts. Between every two sampled returns include at least one adjacent cup-cap E, possibly on a different bond each time. E contracts two wires and reinserts a fresh matched pair. Four other wires can stay coherent indefinitely. Initial and final reflection strips can be arbitrary. Extra E operations are allowed. This statement specifies a subfamily. It does not silently add a reset between every pair of returns in the original eight-wire problem.

The exact amplitude identity from the alternating charge already equates the two worlds for six wires. The stronger modular result here is that both worlds **always have a surviving row modulo 5** in the specified subfamily. Thus these blocks cannot supply a mod 5 zero to the earlier serial construction.

1. [six.py](six.py) and [tiny.py](tiny.py) build six-wire maps from actual tags and offsets. Quotient by the earlier right translations with common site bit. There are 2,944 coordinates prior to reachable-span compression. Use representatives as values of invariant functions and retain orbit sizes in the cap. For each g the compatible cut is a partial bijection. E sums the eight matched replacements. Reflections are I+E modulo 5.
2. Close the initial vector under the labelled branch maps. The span has dimension 122. [look.py](look.py) closes the cap under all dual maps on this span. Its dimension is 120. The remaining two directions are invisible to every labelled linear continuation. Both projections are checked by exact matrix identities for all generators. The 120 measures linear amplitude dimension over F₅. It does not count the observer's distinguishable terminal outcomes. [double.py](double.py) independently finds an intertwiner on this observable space.
3. In this quotient E₀ has rank nine. Factor it through nine coordinates. The [bond checks](check_neck.py) slide any adjacent refresh to bond zero by conjugating with reflections. Enumerate the two sides of a refresh under reflections and the permutation rotating by two. This permutation factors a change of cut start and is permitted here as an enlargement of the search. Each side yields 1,800 projective embeddings, 150 subspaces with 12 internal basis changes. [verify_orbit.py](verify_orbit.py) checks every factorization on each side and the internal group.
4. For each of six start-zero cut types contract all 150² pairs of side representatives. Reduce the resulting branch matrices as a space of operators, since the span of all their images on any input subspace is unchanged. There are 15,682 operator spaces after deduplication. The 22 no-cut operations already occur. Include all 12 internal changes explicitly, giving 15,694 labels. The two worlds give byte-identical reduced tables.
5. [reach.cpp](reach.cpp) finds a family of lower subspaces. Given an operation, the images of the hidden branches span a space containing a certified member. Each initial line contains a member and no member is annihilated by any of the three end caps. Monotonicity propagates this through every finite word. [Channel.unbounded](Probe.lean#L538) formalizes this induction. The actual matrix and family checks are external finite computations.

| Member dimension | 1 | 3 | 4 | 5 | 6 | Total |
|---|---:|---:|---:|---:|---:|---:|
| Retained lower spaces | 3 | 66 | 288 | 384 | 6 | 747 |

A first exploratory shortcut skipped orbit-related states. Checking every transition refuted that candidate. The retained computation removes the shortcut. [validate.cpp](validate.cpp) reads the final family, reduces it again and explicitly checks all **747 × 15,694 = 11,723,418** transitions, with no orbit skipping. The checker shares the finite-field primitives with the search. The count 747 certifies sufficiency, with no minimality claim. [Verification output](validate.log) · [Family](cert.bin) · [Operators](A0.bin)

## Verification and limits

[Probe.lean](Probe.lean) composes the earlier BareContinuation rates, Obelisk recovery, the critical-cover saturation source, new charge and coding results, and compiler-generated .obl proof bodies. Single-file Lean 4.36.0 with `-j1 -DwarningAsError=true` exited zero. All 42 axiom reports are standard. No Lake build or native decision proof. The Lean proofs concern the oriented count model, finite supplied response and sector tables, rate identities, and the abstract certificate implication. The physical translation into these objects, arbitrary-width code theorem, and the large modular search are supported by the written proofs and finite programs, not an end-to-end Lean enumeration.

Run `bash replay.sh` in this folder with the installed prebuilt caches, Obelisk engines, Python and NumPy/SciPy, clang++, Node and macOS Core Graphics. [Full input hashes](INPUTS.sha256) · [Native fixtures](fixtures.log) · [Canon routes](queries.txt) · [Verification](verify.txt) · [Manifest](SHA256SUMS). The browser logic was exercised with a DOM stub for 22,400 cases and all 64 history displays. To recheck just the small certificate use

```sh
source env.sh
clang++ -std=c++17 -O3 -fno-modules validate.cpp -o validate
./validate A0.bin cert.bin
```

## What the record forced

Eight live wires and two returns are jointly sharp for a rate difference. Any difference requires a four-against-four cut at width eight and a noncommuting hidden history. All closed histories on thinner cuts agree exactly. The modular family proves additional nonvanishing for an unbounded sequence with four persistent wires and one refreshed pair.

## What it did NOT force

The diagnostic five-bit code is a description of offset responses supplied to an analyst. The physical apparatus sees a terminal bit. A local exceptional word can cancel in a closure. The eight affected histories of the rate witness have nonzero numerators in both worlds. A perfect detector in the full eight-wire grammar remains open.

## Exact minimum repair

At eight wires the supplied pair parities leave a three-answer collision at 1111. Two extra XOR readings attain recovery. Allowing arbitrary recoding gives four bits overall. Allowing arbitrary XOR-linear recoding requires five. For general 2m the linear critical width is 2m−3 when m≥4.

## Next foundational reduction

For each history h, separate its signed strip numerator into Eₕ and Oₕ according to even or odd visits to the exceptional sign sector. Then A₀(h)=Eₕ+Oₕ and A₇₆(h)=Eₕ−Oₕ. A C76-only click requires Eₕ=−Oₕ for every h and some Oₕ≠0. Reverse the sign for a zero-only click. Histories confined to any cyclic quaternion axis must all die in either construction because their odd sector is empty. This provides a smaller common panel for the next mod 5 search. No control over those histories is assumed.
