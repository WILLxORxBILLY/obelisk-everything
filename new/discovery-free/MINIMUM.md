# Fifteen products are necessary and sufficient for the sparse decoder

[Compiler and finite proof](decoder.py) · [155 first helpers and witness](minimum/certificate.json) · [181-product controller](minimum/net.json) · [Cost](minimum.json)

Recover the state pin sets and the required sparse masks by [support analysis](../discovery-speed/NARROW.md). The sparse bank asks for 13 indicators of individual points S in the five-bit cube. Under the convention of binary products with free affine operations, the minimum for **these 13 simultaneous indicators** is exactly **15**. This is a local optimum with all decoder intermediates open. It is not a minimum for the controller. Dropping the requirement to expose these indicators would change the problem.

## Lower bound

Write A for the six-dimensional space of affine truth columns. Restriction to the 19 other points D is injective on A, checked by the first dictionary size. Thus all 13 target indicators add independent dimensions. With at most 14 products the final span restricted to D can have dimension at most seven. Indeed its kernel already has dimension 13 and the full dimension is at most 6 + 14.

Skip products that are already affine until the first nontrivial one h. Its operands are affine. Complementing either operand changes the product only by an affine column, so the enumeration can use linear operands. The initial scan checks that every product whose restriction to D is affine is already affine on the full cube. All nontrivial first products therefore spend the only extra dimension on D. There are 155 classes after reducing by A. The checker verifies that two representatives of the same restricted class are also equal modulo A on the whole cube.

Fix a class, put B = A + span(h), and list every product of two B columns whose restriction belongs to B restricted to D. Subtract its unique B representative agreeing there. Take U to be the union of the supports of these residuals. Complements can again be omitted. The maximum size of U over the 155 cases is **12**.

This rules out every future sequence with only that extra dimension. By induction all available wires agree with a member of B off U. For a product of any two available wires, multiply their B representatives. Its restriction must be allowed and its residual is therefore supported on U. Sums preserve the invariant. A requested point outside U is impossible because its B representative on D is zero. This includes arbitrary later changes of basis and product ordering.

## Construction

Try a maximum-coverage first class with a second affine product from each other class. Of 154 attempts, 76 cover S. The selected helper operand masks are (10,23) and (6,19) in the discovered local pin order. For each residual, subtract points already exposed and split the remaining group by a distinguishing input bit. A group of size r takes one generating product and r−1 splits, since each split gives its complementary child by XOR. This spends 13 products beyond the two helpers. The chosen realization uses 26 XORs. Every one of the 32 input rows is checked.

Replace the old decoder and trace live wires backwards. The entire [184 / 998](NEXT.md) becomes **181 / 1011**. All 8192 responses match. The two packed linear maps and all mixed product inputs are identical after pure-function lowering. A CPU gain cannot follow from this substitution alone.

```bash
export PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact
d=$(mktemp -d)
OUT="$d" python3 -B decoder.py next/t1/net.json ../discovery-marker/machine/raw.bin
diff -qr minimum "$d"
```

CPython 3.12.14, exit 0. Discovery, emission and checking starting at the 184 program took 0.552 wall seconds. The support language, linear cost convention and upper-bound construction order are supplied. The lower bound covers all circuits in the stated scalar model.
