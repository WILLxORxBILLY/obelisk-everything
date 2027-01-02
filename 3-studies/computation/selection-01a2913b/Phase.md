# Four dimensions, two uses and a forced phase

[Main theorem](Report.md) · [Exact construction](native/dense.py) · [Results](native/dense.log) · [Real alternative](native/coherent.py)

Use the ordinary fixed-order calls in the report. The payload has dimension four and no additional carrier is available. All fixed isometries are therefore unitaries. Fix S as the real cyclic permutation of the four signed Bell vectors. In particular S⁴=I, det S=−1, and its eigenvalues are the four distinct fourth roots of unity.

## The determinant obstruction at any fixed number of uses

Every A_w has determinant +1. Indeed det(P⊗Q)=(det P)²(det Q)² here, and both two-dimensional determinants are ±1. For any fixed circuit the determinant of the output matrix is therefore independent of w. Divide out the common output scalar of the zero challenge. For an odd advance the output is αSᵗ, hence

    1 = det(α Sᵗ) = −α⁴.

Thus α is a primitive eighth root of unity. No real orthogonal four-dimensional circuit works, however many times the same challenge is supplied in a fixed sequence. This is an orientation obstruction in the specified representation. It uses the given real representatives of the input gates. Global phases for different classical challenges have no independent observable meaning. Changing those representatives can change the phase statement. The real obstruction compares real representatives, for which the only possible rephasings are signs.

## Classification at the two-use minimum

One use fails by §2 of the main report. Here is a normal form for every successful two-use implementation. Normalize the call to B₀=I, B₁=X₀, B₂=Z₀, B₃=±X₀Z₀ as in the report. Write a circuit as L Bₜ M Bₜ N. After dropping the common phase of LMN we can take LMN=I. Thus it is the product of two conjugates of Bₜ, by L and LM respectively.

Denote the left conjugates of X₀,Z₀ by X,H and the right ones by Y,K. Each pair consists of anticommuting Hermitian involutions. The required relations are

    XY = α S,      HK = β S²,      XH YK ∝ S³.

Since XYHK = αβS³, cancellation gives HY=εYH. Squaring the conjugation by H gives ε=±1. Anticommutation within each pair then yields

    H S H = −ε S,     Y S² Y = −ε S².

But Y S Y = α⁻² S⁻¹ by inversion of XY. Squaring and using α⁴=−1 gives Y S² Y=−S². Hence **H and Y commute**. H anticommutes with S and commutes with S². From K=βHS² and K²=I follows β=±1.

Write ω=exp(iπ/4), α=ωʳ with r odd. In the eigenbasis S|j⟩=iʲ|j⟩, H sends line j to j+2 and Y sends it to −r−j, all indices modulo four. These commuting involutions act freely and transitively on the four lines. Starting with one unit vector in line 0, choose the others by applying H, Y and HY. This fixes their phases consistently because H and Y commute and square to I. In this gauge they are plain permutations. The remaining two operators are forced,

    X = α S Y,      K = β H S².

This classifies the two conjugated generator pairs up to simultaneous changes of basis commuting with S. It leaves freedom in the fixed gates implementing those conjugations. The classification does not claim a unique laboratory circuit.

## Attainment

Take r=−1 and β=1. In the same eigenbasis put

    Y|j⟩ = |1−j⟩,        H|j⟩ = |j+2⟩,
    X = ω⁻¹ S Y,         K = H S².

Here YSY=iS⁻¹, HSH=−S, HY=YH and YS²Y=−S². It follows that X and K are unitary involutions and thus Hermitian. X anticommutes with H and Y anticommutes with K. Therefore

    XY = ω⁻¹ S,      HK = S²,      XH YK = ω⁻¹ S³.

The same calculation works for every odd r using the preceding normal form and either sign of β. To implement a conjugation of a pair, choose an orthonormal basis of the +1 eigenspace of its second member. The first member maps it to an orthonormal basis of the −1 eigenspace. Matching these paired bases between source and target realizes both matrices by a single unitary change of coordinates.

In the checker, Fⱼₘ=iʲᵐ/2 carries label columns to the displayed eigenbasis. The two changes of coordinates are computed explicitly. The arrays in the code use unnormalized integer numerators and check each denominator. Products are taken modulo ω⁴+1 and the answer is converted back to the signed Bell chart. The four outputs in t order are

    I,   ω⁻¹ S,   S²,   ω⁻¹ S³.

This uses arbitrary fixed complex transformations. There is no deduction that Ising braid generators alone provide them. The two calls are to the identical classical intervention.

## What one spare changes over the reals

Take the [real one-use construction](Report.md) on eight dimensions. The exterior bit is now e. In the second use conjugate the relative generators to X_s and Z_s on that spare, acting trivially on the payload. This is possible by the same paired basis argument over the reals. The operation X_s^e Z_s^z takes |e⟩ back to |0⟩ up to a scalar sign. This proves exact return of the spare on every payload, even with an arbitrary reference. See real_two in [the implementation](native/coherent.py).

In eight dimensions this spare can be reused at every two-call position. Distinguish the two resource questions. The spare is present during the circuit, but its final state carries no information about the input. The complex construction requires no spare at any point.
