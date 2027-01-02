# Report 31.1 · First use of a redundant bit

[Input](../rigid30/REPORT.md) · [110 supports](../rigid30/Profiles.md) · [Counts](rect.csv) · [Lean](Rect.lean)

Work on binary words in a space X of dimension 2m. A partial answer f is required on the attained set A. Assume m products, with arbitrary XORs of earlier products and affine functions of X in their operands. The output is an affine function of X and the products. Assume every gate live in the syntactic ancestor cone of the output and the 2m raw rows a basis, as required on the active line in Report 30. No bound on depth or fanout is used.

## 1. An obstruction at any size

Let H be a plane such that f is constant on each inhabited H-coset after an allowed affine correction. Suppose some entire H-coset occurs. Suppose also that for **one** nonzero s in H and **each** p outside H, both parities of f(x)+f(x+p) occur on actual rectangles

    x, x+s, x+p, x+p+s.

Then this circuit is impossible on A. All four points in each rectangle must occur. The two rectangles witnessing opposite signs need not start in the same fibre.

Choose the first product using s. By an invertible change of its two operands write it as UV with U toggled by s and V unchanged. This operation only adds an available linear expression to the product, which is passed forward. The raw change is invertible block triangular. Let p,q be the inverse raw columns toggling V only and U only respectively. Let d be the inverse raw image of this gate's feed into later operands, zero through the present pair. In particular d=0 or d is independent of p,q.

For the shifts p and p+d, the change of the product is U. For p+q and p+q+d it is 1+U+V. Earlier gates do not change. Require the indicated change to equal e, where e is the coefficient of d in the chosen shift (use both tests even if d=0). Every later operand is then unchanged by induction, as the raw change cancels the transmitted one. On that side of the test, the answer difference is fixed by the affine correction and the output coefficient of this gate. On translating by s the tested bit toggles, so every actual rectangle in that shift realizes the prescribed side. Both parities cannot occur. Hence **all four shifts lie in H**.

Now p,q span H, so d=0. On the entire H-coset only the current gate changes among products. Its output coefficient must be one by liveness, contradicting the odd four-corner parity of UV. Liveness here follows from [Report 30 §1](../rigid30/Eleven.md#1-from-the-bank-to-this-question). An operand change cannot erase the last use of the current gate because its own coefficient in the substitution is one.

## 2. Exact test

[data.py](data.py) takes the support and the corrected sign in Report 30 order, with the two low bits giving H. [rect.cpp](rect.cpp) counts missing (shift,parity) pairs for each s. Each count ranges from 0 to 8,184. A zero entry and a full fibre suffice. This excludes **17,31,15** descriptions with respectively zero, one and two coupled pairs. A positive count is inconclusive. The direction test uses O(|H|·|X|²) bit-table visits and O(|X|) words of storage. The test is on the explicit record domain, exponential in m. It never assigns an answer to a missing row. Lean checks the two Boolean changes, downstream cancellation, incompatible sides and four-corner impossibility. The basis argument and general induction are written proofs.

    python3 -IB data.py > /tmp/records31
    g++ -std=c++17 -O3 rect.cpp -o /tmp/rect31
    /tmp/rect31 < /tmp/records31 | diff -u rect.csv -
    lean -DwarningAsError=true Rect.lean
