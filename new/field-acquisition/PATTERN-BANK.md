# Historical bank under delayed placement

[Policy builder](tailgame.py) · [Online execution](live_pattern.py) · [Independent audit](pattern-check.json) · [Native words](pattern-native)

The sensor is fixed. The controller is given the **XOR relationships** of the ten masks 1,2,4,8,16,32,27,45,14,48 and the sensor. The physical masks are any simultaneous invertible linear re-encoding of these rows fixing the sensor. They are announced one at a time just before the corresponding read. Earlier inference from the relationships is allowed. All ten answers must be delivered in order, on the full cube, with exact return. The controller never branches on s.

|One fixed sensor|Known physical order in advance|Only relationships in advance, minimax|Observations|
|---|---:|---:|---:|
|b=2, Q=313, rational|22 turns|**24 turns**|10|
|b=63, Q=2, quadratic base|22 turns|**22 turns**|10|

This is a difference between the two placements of the sensor relative to this public pattern. It does not show a general field-extension advantage. The previous [known-order result](ORDER.md) still applies if the literal masks are announced up front. [observed.json](observed.json) records applying the new causal policies to the literal original rows, one allowed realization. The additional turn pair on that particular rational trace is a choice of this policy. The impossibility of guaranteeing 22 is a worst-case statement.

## Lower bounds

Both routes require eleven changes. In both cases the six differences from the sixth change through final return form a basis. Thus in an eleven-pair word the first five physical directions uniquely determine the other six by closure. Indeed the difference kernel has dimension five and its first five coordinate evaluations are independent. After five rational observations the disclosed rows including b=2 have rank five. The sixth row is still independent. The [timing obstruction](PATTERN-GAME.md) applies at that very next change, ruling out both 22 and 23 turns. More concretely the entering physical frame F and next direction v are fixed. Choose the sixth row outside the known span and annihilating F⁻¹v. This is possible because F⁻¹v hits the previous row. The prescribed next frame would be singular.

For b=63 the first five announcements together with b already span six dimensions. The sixth singleton is the XOR of the sensor and those five. The lower bound is 22. Tightness requires an online construction, which follows.

## Normalize the hidden embedding causally

Use the announcement-order basis of the abstract pattern, beginning with the sensor. Keep a biorthogonal list of covectors Rᵢ and prepared vectors Pᵢ, initially b and any P₀ hit by b. On arrival of a new independent a at dimension j, form the j low bits tᵢ=a·Pᵢ and append

    Rⱼ = a + Σ tᵢ Rᵢ,
    Pⱼ satisfying Rᵢ·Pⱼ = [i=j] for i≤j.

Rⱼ is nonzero and annihilates all previous Pᵢ. Old labels and actors need no knowledge of the new axes. The new generator has normalized coordinates 2ʲ+Σ tᵢ2ⁱ. Dependent rows use the known linear combinations. Transvections in normalized coordinates translate to physical actors by using R for the dual part and P for the prepared part. All changes before full disclosure use only already constructed coordinates. Every partial pair of bases can be completed without changing prior vectors, so this also proves the full-space action of the prefix.

There are 1+2+3+4+5=15 free bits and 32,768 normalized leaves per sensor. Each fixed digit at dimension j allows 2^(6−j)−1 physical rows, since Rⱼ may be any nonzero member of the common annihilator of the Pᵢ. Each leaf thus represents 9,765 physical placements. Equivalently each bank admits 62·60·56·48·32 = **319,979,520** placements. The audit enumerates the normalized leaves. The larger count is a mathematical consequence of normalization.

## Independent final differences reduce the repair search

Let M be the frame after five changes and d₀,…,d₅ the remaining difference rows including the return. Write uniquely

    M−I = Σ vᵢ dᵢᵀ,      Gⱼ = I + Σ(i≥j) vᵢ dᵢᵀ.

The no-extra path must visit Gⱼ. Its row obligations hold because b·vᵢ=1 from the sensor difference to return and independence of the dᵢ. Test these matrices for invertibility.

For at most one extra rank unit, choose a slot t and one vector w killed by b. An extra term w fᵀ at t has f=Σ λᵢdᵢ. Closure forces the ordinary directions to become vᵢ+λᵢw. Therefore the frame at boundary j becomes

    Gⱼ + w (Σ(i<j) λᵢdᵢ + [j>t] f)ᵀ.

All full-rank tests are **linear equations in λ** for fixed w,t. This follows from det(G+w lᵀ)=det G+lᵀ adj(G)w, valid even at singular G by determinant multilinearity. A defect of two dimensions cannot be fixed by one term. [tailgame.py](tailgame.py) uses binary row cofactors, tests the 31 nonzero invisible w and six slots as needed, and solves at most six-bit systems. The rank-one decomposition in the general theorem proves completeness for this suffix with this budget. In a variable-width square suffix the search over w still costs up to 2^(n−1)−1 candidates. The six-bit search is fully charged.

## A finite, reproducible strategy certificate

The builder walks all possible announced low-bit digits. For the first five changes it tries rank-one physical directions in the disclosed coordinates, keeping the first direction that succeeds on every next announcement. Once all masks are inferable and five changes have occurred it applies the suffix test. This restricted search supplies an upper certificate, with the independent lower proof above. It is not used to declare impossibility.

|Sensor|Suffix tests during synthesis|Certified leaves using 22 turns|Certified leaves using 24 turns|
|---|---:|---:|---:|
|2|35,056|1,380|31,388|
|63|160,166|32,768|0|

The rejected trials are included in [pattern-prices.json](pattern-prices.json). These counts describe one policy, with no probability law. Per bank the lookup table uses **262,144 bytes**. Each eight-byte record contains five direction bytes, w, t and the packed λ. Nondisclosed digits are filled with zero for early lookup. [check_pattern.py](check_pattern.py) checks equality of every early direction across *all* possible completions of its disclosed prefix. The auditor solves by direct subset enumeration independently of the builder's cofactor equations and verifies all intermediate ranks and sensor rows on six basis inputs. Linearity extends this to the entire cube. It also runs 400 seeded physical embeddings. The runtime translates each change to literal actors via [the frame metric](ORDER.md).

For a concrete online use, construct `Live(2)` or `Live(63)`, call `step(a)` on each newly announced mask, then `step(b)` for return. Each emitted (u,v) means (u,0) followed by (u,v). The return has no observation. A dependent announcement contradicting the public pattern raises an error. The program assumes lawful signals, reliable storage and no concurrent fault.

## Arithmetic and matched costs

Use the earlier exact [norm calibration](SYNTHESIS.md) on 3,5,11,13,19,29. The largest possible product is 1,181,895 (21 bits). Q=313 has fold parameter 1/157. Q=2 uses 2/3 over ℚ(√1181897). Nothing about delayed placement adds a prime, a field generator or a precision requirement. [pattern_native.py](pattern_native.py) separately evaluates every literal historical answer from integer products by square membership mod 313 or residue mod 8. Native words test the supplied charge algebra. They have no primitive norm instruction.

Charge policy storage and construction, eight-bit table fields, normalization dot products, exact binary solves, actor construction, all turns and ten sensor uses. In the online program, for each transition of rank c the direct factorizer takes O(c n³) schoolbook bit operations plus mask indexing. Each emitted turn takes O(n) Boolean work and O(log(n+1)) fan-in-two depth. Given s directly, ten ordinary parity evaluations use O(10n) operations without table synthesis. This is a minimax result within the named access model. No general speed advantage or physical realization is inferred.
