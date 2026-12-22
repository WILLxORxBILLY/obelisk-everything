# What a boundary square can detect

[Interactive experiment](explorer.html) · [Main Lean proof](Kernel.lean) · [Axioms](kernel.txt) · [Finite results](verify.txt) · [Input audit](AUDIT.md)

**Class 2 still separates the dihedral and quaternion laws after every change of lift. The answer depends on measuring a kernel element.** If the only available observations are scalar comparison phases modulo arbitrary rephasings, these rivals give exactly the same record. The rephasing on classes 2, 3, 6 and 7 is multiplication by i.

![Square signs and the two rivals](signs.png)

## Records, targets and costs

The visible group V is F₂ⁿ. Its basis is marked until the last experiment. The carrier has two objects above each visible class. The unit is fixed. Products must be associative and cancellative and project to addition. All compatible group laws are admitted. Initial transport reads the visible class. We charge one bit per binary answer, allow adaptive choice, and give no free information through test availability. All prices below start after the visible classes and their addition have been determined.

| Target at n = 3 | Possibilities | Minimum | Attaining record | Evidence |
|---|---:|---:|---|---|
| Full marked table | 1,024 | 10 | Original ten marked products | Lean count and lower bound, exact finite coordinates |
| Table up to all lift changes | 64 | 6 | Three squares and three commutators, or six squares | Lean, finite, native |
| Scalar comparison class with unrestricted phases | 8 | 3 | Three commutators | Lean, finite, native |
| Kernel class given that scalar class | 8 per fibre | 3 extra | Three basis squares | Lean, finite, native |
| Dihedral versus quaternion given kernel access | 2 | 1 | Square of any lift of class 2 | Lean, finite, native |
| Dihedral versus quaternion given only scalar class | 2 inputs, 1 reading | Impossible | Explicit quarter-turn gauge | Lean, finite |
| Kernel law also modulo visible basis changes | 5 | 3 global bits | Two predicates on the square count and one on commutativity | Exact enumeration and native |

The last experiment prices global yes/no questions. The square count may require several local measurements. The two different three-bit results concern different targets. No record of lift-invariant signs can restore the original marked table.

## Derivation

Write an object as (x,i), where i ∈ K = F₂. The labels are a coordinate system for the calculation. The kernel has no nonidentity automorphism. Merely removing its printed names leaves a uniquely specified unit and a uniquely specified nontrivial sign character. We further allow independent exchanges of the two lifts over every nonzero visible x.

For fixed x,y, cancellation makes the hidden product a permutation of two elements in each input. Such a permutation is a translation. Hence every product is
`(x+y, i+j+a(x,y))`. The unit normalizes a, and associativity is precisely

    a(x,y) + a(x+y,z) = a(y,z) + a(x,y+z).

Conversely every such a gives a law. All visible-class-preserving bijections fixing the unit have the form (x,i) ↦ (x,i−s(x)) with s(0)=0. They shift a by δs(x,y)=s(x+y)−s(x)−s(y). These facts are proved by law_shape, law, all_renamings and naming. The proof works for n = 0 as well.

### Which original readings survive?

| Original ordered pairs | Under every section change |
|---|---|
| (1,1), (2,2), (4,4) | Invariant individually |
| (1,2) and (2,1) | Their XOR is invariant |
| (1,4) and (4,1) | Their XOR is invariant |
| (2,4) and (4,2) | Their XOR is invariant |
| (1,6) | Can flip alone, by changing the lift of 7 |

Here input 1 means the low basis bit, 2 the middle and 4 the high. The two-digit pair labels in the explorer denote ordered inputs. The raw_iff theorem covers every ordered pair. Individual invariance is equivalent to x = 0 or y = 0 or x = y. For the mixed case choose s supported on x+y. The exhaustive parity search checks all 1,024 masks on the original ten bits and finds exactly the span of the six invariants above.

Let q(x)=a(x,x) and b(x,y)=a(x,y)−a(y,x). We output (−1) to the indicated exponent. A lift squared has kernel element q(x) for either lift. The difference between the two orders of a product is b. Associativity gives

    q(x+y) = q(x) + q(y) + b(x,y).

The commutator b is bilinear and alternating. If two laws have the same q, their difference defines an abelian extension of exponent two. This is a vector space, so its projection has a linear right inverse. The second component of that inverse supplies the required s. This proves completeness, including the converse direction. See split, complete and coordinates.

**Exact minimum for any n.** Read q at the n basis vectors and b on the n(n−1)/2 distinct unordered basis pairs. Polarization allows q on the pair sums in place of b. Every output string occurs, witnessed by a triangular bilinear cocycle with those coefficients. This gives n(n+1)/2 necessary and sufficient bits. Adaptive transcripts of smaller worst-case length also collide after padding to fixed length. For n=3 use classes 1,2,4,3,5,6. The seventh nonzero square is their XOR. Enumeration verifies that every set of six works. Any two missing squares can be flipped together. Thus the minimal conflicts in the seven-test menu are all pairs. [Probe.lean](Probe.lean) uses the guarded continuation theorem to characterize identical success after every future addition of square tests.

For the full marked count, normalize s to vanish on the basis by subtracting a linear functional. Its remaining 2ⁿ−1−n values are free, and no two such normalized functions differ by a nonzero linear functional. The Lean bijection exact_count therefore supplies every law exactly once. At rank three the 128 sections have a stabilizer of size 8. Each of 64 classes contains 16 marked tables. all_laws gives 1,024 in the kernel. The finite test realizes all original ten-bit signatures.

### What scalar rephasing erases

![The explicit rephasing](phase.png)

Push K into an additive abelian phase group P by an injection ι and allow any normalized P-valued one-cochain. Suppose P contains a quarter turn t with 2t=ι(1). This includes phases in turns modulo one. The scalar theorem proves that **two pushed-forward cocycles are equivalent exactly when their b agree**. Necessity is cancellation of a symmetric coboundary. For sufficiency w=q₁−q₂ is additive. Subtracting w(x)w(y) from the cocycle difference kills its diagonal. The remaining cocycle splits as above, and the term w(x)w(y) is removed by the quarter turn on classes where w=1.

In the saved tables the dihedral exponent is (x₁+x₂)y₁ and the quaternion exponent adds x₂y₂, with coordinates numbered from 1. Thus w=x₂. The 16 flipped entries include (2,2). Both laws have b₁₂=1 and b₁₃=b₂₃=0. The quarter_witness theorem instantiates the result in Z/4. Testing all 4⁷ normalized quarter rephasings gives 1,024 sign-preserving choices, 128 distinct shifts, eight scalar classes. The general theorem covers larger phase groups as well.

The mixed record needs n(n−1)/2 bits. For each fixed mixed record all 2ⁿ basis-square strings occur independently. Theorems scalar_minimum and repair give the sharp prices. A second obstruction matters for implementation. By global_sign the nontrivial kernel character extends to a sign homomorphism on the whole object group exactly when q vanishes identically. Neither named rival satisfies this. A kernel-local measurement is an additional capability.

### Remove the visible basis too

![Basis orbits and a histogram collision](orbits.png)

The finite check builds every invertible 3 × 3 binary matrix from an ordered basis. For each of the 64 classes it compares its whole orbit under all 168 maps to the fibre of (weight of q, some pair fails to commute). The orbit sizes are 1, 21, 7, 28 and 7 in chart order. All 63 nonzero linear sign masks fail invariance. Three global bits suffice by asking whether the weight is at least four, whether it is two or six, and whether a noncommuting pair exists. Four binary transcripts would be too few for five orbits. This is a classification with the kernel distinguished. It makes no assertion about moving the kernel to another central subgroup.

### Removing the table before any of these choices

[Products.lean](Products.lean) proves a separate reconstruction theorem with a stronger sensor. It avoids assuming an inverse or multiplication oracle. Let X be a marked group of objects with known unit e, B a nonzero abelian charge group, and F a right action. The action and product are both unknown. A test reports whether a proposed chain has zero boundary. For a single cell the boundary is

    ∂[g,h;c] = edge(g,c) + edge(h,F_g c) − edge(gh,c).

Here edge(g,c) puts c at coordinate g and zero elsewhere. The input to the device is a list of cells. The decoder receives only a closure bit. No phase value or product endpoint needs to be returned.

* Testing [g,e;c]−[e,e;d] for closure recovers whether F_g c=d.
* For proposed products t,u test [g,h;c]+[t,k;c]−[g,u;c]−[h,k;F_g c]. This closes when t=gh and u=hk. If a second law gives the same flags but disagrees on gh, inspecting the t component forces every k into a set of at most four elements. The lemma cover exhibits the four possible preimages.
* Square chains [g,g;c]+[e,e;c] together with the previous flags force agreement on all involutions. At order at most four this determines the whole table. The theorem recover_both applies Obelisk recovery to the complete flag menu.

The original eight translations compose as permutations. They are not additive electric-line automorphisms. For a distinct concrete additive test the finite script uses 16 charges (u,v) and Fₓ(u,v)=(u,v+ux), with u binary. A nonzero fixed charge suffices. Three diagonal flags identify the basis squares. In the four-cell test set k=h, use the known u=h² and propose the zero lift of the visible product. Use (6,1) instead of (1,6) so every required h² is already known. The 1,024 actual flag traces are distinct. This is an exact ten-flag experiment on marked objects, separate from the six-sign quotient. No free closure flags are included in the scalar result. A device returning phases only on universally closed chains can give all +1 on the zero-phase branch for every compatible law.

## Reproduction and scope

Run `bash replay.sh` in this directory. Lean 4.36.0 checks the three standalone files one at a time with `lean -j1 -DwarningAsError=true` against the shared read-only cache. [Kernel](kernel.txt), [Products](lean.txt) and [Probe](probe.txt) print the axiom dependencies of all 57 new theorems. The script rejects nonstandard dependencies. [verify.py](verify.py) uses integer arithmetic and the standard library. It calls the pinned native launcher and local suite. Replaying the older enumeration requires the installed Python 3.12 for int.bit_count. The UI has no network dependencies. Node checks the interaction logic for all 1,024 marked settings and 8,192 combinations of class and revealed subset. The charts can be regenerated on macOS with `python3 -B chart.py`.

[Native run one](checked.json) checks minima 1,6,3,3,1. [Native run two](checked2.json) checks the scalar minimum and repair, then the collision. Both digests were supplied back to the launcher as expected values. [Local recovery](recovery.json) independently checks the six-square minimum. Native finite checks operate on the stated finite records. The underlying cochain classification is proved separately. [Replay transcript](replay.log) and [SHA-256 manifest](SHA256SUMS) accompany the files. The input audit records two changes in another workspace and the pinned snapshot. No build or source edit there was used.

## 1. What the record forced

Transport forces visible products. With a measurable nontrivial kernel character the entire lift-independent law is a quadratic function, fixed by its six indicated signs at rank three. Class 2 gives +1 for the dihedral law and −1 for the quaternion law. Exactly 12 and 4 objects respectively square to the unit.

## 2. What it did NOT force

All 16 marked tables in a section orbit agree on every kernel-invariant reading. The three basis squares alone miss the three mixed bits. For example the zero cocycle and x₁y₂ have identical basis squares but opposite commutator on 1 and 2. All scalar readings modulo arbitrary rephasing lose the rival distinction. Classes 1 and 12 in the explorer both have four negative squares and differ in commutativity. The model supplies a visible group, a unit, central binary fibres, and the indicated readout operations. It does not prove their availability in a microscopic boundary experiment or classify the full gauged fusion 2-category.

## 3. Exact minimum repair

For the two rivals measure the kernel character on the square above class 2. For all lift classes retain the three commutators and add the three basis squares. No scalar-only measurement invariant under the allowed rephasings can replace the missing squares. After erasing the visible basis, the weight plus a global commutation bit identifies the orbit. These repairs have different targets and prices.

## 4. Next foundational reduction

Remove the supplied kernel-local measurement. Exhibit a closed boundary operation that reads a square before scalar rephasing, or show that every allowed operation factors through the scalar class. The explicit quarter-turn gauge is a counterexample any proposed detector must overcome. A global sign homomorphism already fails on both rivals.
