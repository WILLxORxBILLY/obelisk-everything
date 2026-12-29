# The old questions already suffice for the entire completion

[Lean identity](Square.lean) · [Native program](Program.obl) · [Checks](Profile.py) · [Minimum extension](../sparse/Completion.md)

The impossibility of self-enactment leaves a substantial positive result. **All the required operations, including ones outside the original linear span, can be constructed as programs on the original response tables.** Even after using them in arbitrary combinations, no new question coordinates are needed to distinguish the resulting states. This is exact for the minimum extension, not a claim that the actions of that extension already occur.

Assume the finite [history model](README.md). Fix any finite family of mandatory multiplicative bits bᵢ from the [boundary theorem](../sparse/Boundary.md), after its two structural checks pass. We distinguish access to a whole response profile from access to one current display.

## When is a native turn exactly a continuation?

Work on the binary span A of word rows, with unit 1 and perfect pairing B(a,x)=λ(ax) by reciprocity. A nonidentity [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) T_c commutes with every left multiplication by a word **iff** its bit b(x)=B(c,x) is multiplicative. In that case

    xc=b(x)c,      T_c(x)=x+b(x)c=x(1+c).

Indeed commuting with left multiplications forces T_c(x)=x T_c(1) on words. If B(c,1)=0 this would be the identity on a spanning set, impossible. Hence T_c(1)=1+c, giving the first identity. Associativity then forces multiplicativity. Conversely test xc against any t. The answer λ(txc)=b(t)b(x) forces xc=b(x)c. Right multiplication commutes with left multiplication. This proves both directions. Actual realization by appending a word requires the row 1+c to be present.

Every required bit in the old row span has exactly such an axis c, namely its table. [F4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md) constructs it as an XOR of old queries. F18 then supplies a single profile transformation. A bit outside the span cannot be implemented by any composition of old linear turns and linear shifts, since the required result on 1 is outside A.

## A square can be recovered even after erasing all multiplicative bits

On a response table r keep just these differences, for every pair of old suffixes p,t.

    D(r) = ( r(pt)+r(tpt),  r(tp)+r(tpt) ) over p,t.

Every multiplicative bit has zero record, since its values are binary. So do sums of such bits. Nevertheless

    D(Qₓ)=D(Qᵧ)   implies   Qₓₓ=Qᵧᵧ.

**Proof.** Put d=Qₓ+Qᵧ. For any t, cyclicity cancels the two mixed terms in

    λ(xxt)+λ(yyt) = d(xt)+d(ty).

The zero record of d turns the right side into d(txt)+d(tyt). On expansion λ(xtxt) and λ(ytyt) vanish by self-silence. The two other terms agree by cyclicity. This proves the identity. [Square.lean](Square.lean) checks it on arbitrary words, without finiteness, closure or a multiplication table supplied as an axiom.

Every multiplicative bit respecting future equality therefore has a decoder from D, since b(x)=b(xx). The same argument works at D=0 by comparing to the zero vector in the span. Explicitly, if D(Qₓ)=0 then λ(xxt)=Qₓ(xt)=Qₓ(txt)=0. The row of xx is zero, so there is an actual zero. All required bits vanish there since every right ideal contains it.

## No extra coordinates

In the minimum extension write a state as an old word x followed by a subset u of toggles. Its responses to **old** suffixes are

    r(x,u) = Qₓ + Σᵢ uᵢ bᵢ(x) bᵢ.

The full response to (t,v) is r(x,u)(t) + Σᵢ vᵢ bᵢ(x)bᵢ(t). The earlier construction stored both r and the vector of bits to determine this answer. In fact D(r)=D(Qₓ). By the square theorem r alone determines every bᵢ(x), hence the entire full response. Conversely old answers are among the full answers. The old record is therefore faithful on the whole completed state space.

This sharpens the state formula of the [previous theorem](../sparse/Completion.md). Count the distinct r(x,u) alone. The possible rank increase of twice the number of missing independent directions remains valid. Separation of actual rows and linear independence of all probes are different requirements.

## The program and its limits

For each i use the unique value fᵢ(D(Qₓ))=bᵢ(x) on attained records. Extend by zero elsewhere. Define on the old response coordinates

    Uᵢ(r) = r + fᵢ(D(r)) bᵢ.

These transformations commute and square to the identity because none changes D. On the attained states they implement exactly the required toggles. The original action a still acts by r(t) ↦ r(at), as follows by expanding r(x,u). Thus the old shift and these programs produce the whole minimum extension inside a fixed set of question coordinates. Each Uᵢ on this orbit is forced by the old bit and the required displacement. No uniqueness is claimed off the orbit.

With jointly available profile entries, finite Boolean derivation suffices. D uses only XOR. Each fᵢ vanishes at zero, so its algebraic normal form uses only XOR and binary products, without constant one. The fixed vector bᵢ tells which wires receive the result. Every virtual profile also has an expression as a query on the original suffix domain, since actual rows separate suffixes by reciprocity and the mandatory bits vanish at an all-zero input. This uses [F9](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md) and [F17](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md) with their computational assumptions. No additional physical operation, clock or rule for choosing a program has been derived. In particular the [single-system obstruction](Witness.md) remains.

## A sharp joint nonlinear cost

Suppose h mandatory bits are outside the old span. Computing all the required transformed profiles from one given profile, with arbitrary shared intermediate results, needs **at least h paid binary products** in the constant-free model. The same holds with constants if an actual zero is included, since all target bits and old inputs vanish there. Evaluate the outputs at the empty suffix and XOR the input answer to obtain the h bits. They are independent modulo the old span by the [translation argument](../sparse/Completion.md#exact-rank-n--2h). Each paid intermediate can enlarge the span of available functions by at most one. This is a lower bound for a joint computation, without counting the cost of acquiring the original table.

It is attained for every h. In the [nine-state example](../sparse/Completion.md#examples), write r(j,a) for an upper-group probe indexed by j modulo three and a binary bit. Put zⱼ=r(j,0)+r(j,1). In all fifteen completed states the lower rows give zero, while for an upper state (i,a) we have zⱼ=[i+j≠0], independently of the toggle. Thus z₀ OR z₁ gives the bit, with just one product. It selects exactly the upper coordinates to flip. The [native program](Program.obl) checks this calculation. In a product of h copies take one bit per factor. Each is mandatory by selecting the lower identity in that factor and the top identity elsewhere as source. To isolate a coordinate use zero suffixes elsewhere. Restriction to one factor with the others zero shows each bit is outside the old span. Running these h computations together meets the bound.
