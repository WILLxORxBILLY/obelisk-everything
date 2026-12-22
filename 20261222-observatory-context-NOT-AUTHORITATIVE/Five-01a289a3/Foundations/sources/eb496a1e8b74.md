# Can a composite recognize its generator population?

**An anonymous composite cannot recover its radical bit from positive-third incidence.** Even the complete table of exact positive sums admits a symmetry exchanging each active point with its radical mate. A formal expression in the original generators does determine the bit. These inputs have different information.

[Interactive 3D model](Incidence.html) · [Vector plate](Incidence.svg) · [Lean source](Incidence.lean) · [Native receipts](IncNative/checked.tsv) · [Replay](IncData/replay.log)

![Two orientations of the same incidence structure](Incidence.png)

Open the interactive model, reveal the chosen generators, and apply the shear. The gold ring follows the selected point. The colours mark the requested target and can be switched off. Each short segment joins radical mates. It is a layout aid, not an additional positive edge. The three display coordinates encode three binary symplectic pairs. The seventh bit selects an endpoint. All 128 labels and 1,344 unordered triangles are available. Distances have no algebraic meaning.

## Record and verification

Work in the earlier full binary population model with d = 2m ≥ 6, U = r⊥, rad U = ⟨r⟩ and V = U/⟨r⟩. Denote the lifted generator by [x] for x ≠ 0. The requested population P contains exactly those lifts. The input is the entire uncoloured relation T(a,b,c) on U defined by Ω(a,b) = 1 and a+b = c, with a query point. No generator predicate, marked source inclusion, distinguished turn, coordinate convention or external probe is available. A structural yes/no answer must be invariant under simultaneous relabelings preserving T. The impossibility already holds for a subgroup of these symmetries. It also holds if the input gives only the comparison profile of the third.

Run from this directory using the existing Memory.olean and prior dependencies.

```sh
bash IncVerify.sh
source env.sh
python3 -B IncNative.py --saved
node IncData/viztest.cjs
shasum -a 256 -c Incidence.sha256
```

For live engine recomputation use python3 -B IncNative.py without the saved flag. [Native details](IncNative/README.md) describe the separate enumeration, control replays and the corrected comparison assertion. The two engines check supplied records, targets and probe tables. The exhaustive triangle and section checks are Python calculations. The visual model was tested in a Node DOM harness across every label and direction, and its exported preview inspected. Interactive browser controls were not independently exercised in a browser.

[Lean 4.36.0](IncData/version.log) checked one file with one thread and warnings fatal. All 35 new theorem declarations and the imported Obelisk bridge passed the [axiom audit](IncData/axioms.log). Kernel replay passed with the compiler-generated execution helper for IncWords.pairs excluded by the replay tool. No Lake builds. The protected parent checks and earlier Memory manifest passed.

## 1. What the record forced

**Incidence recognizes participation.** A point lies on a positive triangle exactly when it is outside {0,r}. This is Incidence.participates. Each nonzero charge supplies two active points with the same comparison row. Participation makes no choice between them.

**A supplied expression yields an exact parity formula.** For a multiset of original nonzero generators with positions indexed by i, write a = Σ[xᵢ]. Then

    Q(a) = (number of positions + number of positive unordered position pairs) mod 2.
    P(a) iff Q(a) = 1 and there exists y with Σ B(y,xᵢ) = 1.

IncWords.bitEval follows from Q([x]) = 1 and polarization. IncWords.recognition and decoder establish the criterion. The expression need not be ordered, but positions and multiplicities are supplied. The value computed is independent of how a is expressed. This does not give an anonymous point a generator expression.

**A restricted triangle table is a different input.** If the source triangles alone are already embedded as a distinguished subrelation on U, their support is exactly P (Incidence.support). Every source vertex has a partner. This retains the inclusion that the unmarked problem asks to recover.

## 2. What it did NOT force (exact collision witnesses + supplied choices)

For any w in V define the shear

    S_w(a) = a + Ω(a,j(w)) r.

Here j(w) is any lift. The formula is independent of the representative since a ∈ U. It is an involution fixing zero and r, preserves unrestricted addition and Ω on U, and therefore preserves the entire positive-third relation in both directions. But S_w([x]) = [x]+B(x,w)r. For every nonzero x there is a w with B(x,w)=1. Only one of these endpoints belongs to P. Incidence.noRecognition applies Obelisk.recovery_iff_constant_on_fibres to this exact collision. It is enough to require invariance under the shears, with no restriction on algorithmic complexity.

Equivalently, hold every label fixed and vary the unknown population to S_w(P). The complete labelled input stays unchanged. At rank six, masks 65 and 1 exchange under w = 2. The fixed point 65 belongs to the reference population and fails membership in the sheared population. All 1,344 unordered triples and all unrestricted sums coincide. The separate word collision uses silent independent x,y. The triple [x]+[y]+[x+y] equals r, so [x] and [x]+[x]+[y]+[x+y] have the same row and opposite membership.

For the pure triangle structure, zero and r are isolated and can also be interchanged independently (flipLaw). Hence all intrinsic singleton readouts agree on every pair a,a+r. Naming zero would break this latter symmetry while leaving the active-point shear obstruction intact. This distinction matters if future translations are later allowed.

## 3. Exact minimum repair

| Target | Exact cost | Evidence |
|---|---:|---|
| Choose the generator in one active pair | 1 bit | oneBit, repaired, native pair |
| Identify a population within the shear family | d bits | tableInjective, globalRepair, globalBits |
| Identify any spanning positive section over fixed base labels | d bits | classification below and native d = 6 |
| Identify a positive section without spanning | d+1 bits | classification below and native d = 6 |
| Predict any nonconstant intrinsic singleton readout under the earlier seed-and-turn contexts | d bits | blindAll, visibleCost, sharp |

The last row concerns the earlier predictive experiment with a reusable nonradical seed. It is separate from instantaneous recognition. Every permitted continuation commutes with the mate exchange a ↦ a+r. Structural readouts remain blind to the bit after every continuation. Participation is a nonconstant witness attaining the d-bit state bound. The seven-bit result of the previous experiment used a stronger readout.

**One possible repair uses a static binary relation.** Let M(a,b) hold when b = Lₓa for some nonzero x. Then P(c) iff there are a,b in U with T(a,b,c) and M(a,b). On a positive pair the moved endpoints sum to [x]. Every [x] occurs by choosing a partner. Incidence.recognition, moveFails and repaired show that M suffices and is not invariant under all incidence symmetries. In fact on positive pairs it encodes the missing choice directly. This does not derive actual motion or an observer. The one-bit minimum concerns the answer on one pair, not the size of the whole graph.

### Why spanning still leaves precisely d independent choices

Here is the general classification argument in prose. Lean checks the exact repair over the shear family. The extra step proving exhaustion below was independently enumerated at rank six.

Choose coordinates a = j(x)+t r only for the proof. Every section over nonzero x has a bit f(x) satisfying f(x+y)=f(x)+f(y) on positive pairs. For distinct nonzero silent x,y put δ(x,y)=f(x)+f(y)+f(x+y). For fixed x and silent neighbours y,z with B(y,z)=1, the two positive edges (y,z) and (x+y,x+z) have the same third y+z. Thus δ(x,y)=δ(x,z). The positive graph on x⊥ minus {0,x} is connected. In the nondegenerate quotient x⊥/⟨x⟩ two distinct nonzero vectors have a common positive partner by independence of their two functionals, and equal projections share every partner. Lift that partner back. Therefore δ is constant at x. Symmetry propagates the constant across all x since any positive pair has a common nonzero perpendicular neighbour in dimension at least four.

If δ=0, extending f by zero gives a linear functional and its graph has dimension d. Otherwise subtract the reference bit 1+Q(j(x)) on nonzero x, which has defect one on every silent distinct pair and zero on positive pairs. The difference is linear. Such a section spans U since a silent triple sums to r. Nondegeneracy identifies every linear functional with B(−,w), proving exhaustion. The two families have 2^d members apiece. Answers on a basis determine the spanning choice. One extra silent-sum comparison determines the family when needed. At d=6 the 336 unordered equations have rank 56 on 63 unknowns, leaving 128 sections of which 64 span.

## 4. Next foundational reduction

Can the primitive comparison law single out a lifted turn among the incidence-preserving alternatives? Any candidate must break the exhibited shear. Merely requiring that turns preserve positive thirds cannot work, since conjugating the whole candidate action by a shear preserves that condition. A useful next target is to classify the minimal additional relation on incident pairs that selects a coherent move graph, and determine whether it carries strictly less information than the generator section.
