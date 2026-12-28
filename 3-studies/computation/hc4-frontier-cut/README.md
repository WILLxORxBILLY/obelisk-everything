# HC₄ | What survives a shared change of coordinates

[Figure](cuts.svg) · [All bases, gates and counts](results.json) · [Pinned kernel receipts](receipts.json)

**Result.** In the scalar XOR–AND model for directed Hamiltonian parity on four vertices, give the circuit every Boolean function of the six pair differences r for free. It still needs at least six ANDs. In particular, any circuit spending five products exclusively on r costs at least eleven, even with arbitrary interleaving and fan-out. This rules out that entire strategy for nine and ten products.

The [existing lower bound](../multi-cut-complexity/hc4-kernel-and-scaling/HC4Nine.lean#L1403) and [upper bound](../../obelisk-frontier/lanes/hcfour/HC4Fourteen.lean#L114) leave the unrestricted cost at 9–14. This is a finite obstruction to a lower-bound method and a conditional strengthening for a class of circuits. P versus NP remains open.

## The failed inference

Use lexicographic directed edges without loops, indexed from zero. H is the XOR of the six monomials with masks 785, 2145, 674, 1290, 1108 and 2188. A mask in a linear form instead means inner product over F₂. Use the [original dual coordinates](../multi-cut-complexity/hc4-kernel-and-scaling/gauss.json)

    z = [512,128,8,2048,64,1024]
    r = [516,144,9,2304,66,1056].

Each r coordinate pairs its z bit with one distinct remaining bit by XOR. The change is invertible. Translating z at fixed r flips both corresponding raw bits.

Take the XOR of three products of linear forms with mask pairs (1126,1775), (517,3620), (3515,758), and the indicator of r=0. Each operand in the three pairs is its corresponding z bit plus a linear form in r. Five products implement the indicator by ANDing six complemented independent forms of r. The exact tree matters for the rank tests. See Eight in [the verifier](verify.py) and the decoy entry in [the data](results.json), where gate operand bit 0 is one, bits 1–12 are raw variables and bit 13 starts the product bank.

This single eight-product circuit passes every [coordinate rank test](../hc4-one-01a29159/README.md) with 16,128 ranks of seven and 247,296 of eight. It scores seven on the separate noncoordinate witness. Every Walsh coefficient agrees with H modulo 64. Yet 1,936 outputs differ, 1,636 Walsh coefficients disagree modulo 128 and the function has degree six. On zero of the 588 cube-direction choices can even a fresh affine combination of all the wires read H on the cube. Counting available dimensions loses the position of H in that space.

The spectral agreement persists for every linear shear z ↦ z+Lr. Without the indicator, the sign transform of the three paired products on z is ±8 by factoring into three two-bit sums. Summing over r after the shear multiplies this by 64 or zero. Flipping the r=0 slice makes a correction independent of L. Thus one exhaustive comparison modulo 64 certifies the whole family for that modulus. The rank histogram concerns only the stated tree and shear.

## The scalar obstruction

Write the circuit with free XOR, constants, reuse and arbitrary functions of r. The z slopes of a free reading are fixed across r. Multiplication by a function of r still costs a product.

For each four-dimensional direction space U in the six z directions, restrict H to z=b(r)+Ut, with t four bits and any offset b(r). On every r slice the z degree is at most three, checked by all fourth differences. Hence translation leaves the cubic coefficients unchanged, even for offsets chosen separately on each slice. Collect the four coefficients into C_U(r). Define

    ρ(U) = dim span { C_U(r) + C_U(0) | r in F₂⁶ }.

A basis change acts invertibly on degree-three terms modulo lower degree. Each coefficient is the XOR of eight values at the corresponding three-dimensional face. This measures variation of one output across slices. It imposes no obligation to compute a vector of derivatives.

**Elimination.** Suppose five products suffice. Whenever the first remaining product has no variable slope, absorb it into the free functions. Otherwise take an operand with nonzero variable slope. Set it to zero by solving for one coordinate. This costs one direction, kills that product and preserves fixed slopes on the remaining coordinates. The offset may depend freely on r. Repeat until at most three products remain, restricting further if necessary to exactly four directions. The same U works for all r because all solved slopes were fixed.

**Three-product lemma.** Any such three-product output of slice degree at most three has cubic variation rank at most one. Here is the Boolean ring calculation. Letters for free forms have constant slopes and arbitrary offsets in r. Let p=uv be the first product. Expand the second as

    q = (b+αp)(d+βp) = bd + p l,
    l = αd + βb + αβ.

The Greek coefficients are fixed bits. Expanding the final gate and readout and using q²=q and p²=p gives

    f = q(c+γp) + p e + h,

where c,e are free forms and h has degree at most two. This includes a gate with q in both operands. After substitution the only possible terms of length four are

    p(lc + γbd).

If α=β=0 this is at most one fourfold product. Otherwise choose m=b when α=1 and m=d otherwise. Then lm=bd modulo terms of degree at most one, by b²=b and d²=d. Thus the expression reduces to one fourfold product uv l(c+γm) plus terms of length at most three with fixed coefficients. Every triple has fixed cubic part. Four independent slopes in the fourfold product would give degree four by the determinant formula, impossible here. With at most three independent slopes all changing cubic terms lie in the third exterior power of that span, of dimension at most one. This proves the lemma, including arbitrary offsets and reuse.

**Contradiction.** There are (63×62)/(3×2)=651 possible U by counting independent pairs of annihilating equations modulo changes of basis. The two enumerations agree space by space.

| ρ(U) | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Spaces | 0 | 0 | 315 | 0 | 336 |

Elimination and the lemma require a space with ρ≤1. None exists. The same proof applies to any family of cubics in six variables with this minimum variation property.

## Reuse accounting

Let B span all raw affine readings and all functions of r. Its dimension is 64+6=70. For product wires Y let d be the dimension added to B. In execution order substitute each dependent wire by a free reading plus previously retained wires. This leaves d products. Therefore d≥6 for every exact circuit. After a prefix of k gates with rank d, total cost is at least k+max(0,6−d). Each gate counts once regardless of how many cuts it serves.

The decoy has d=3. Retaining it requires at least three additional products. The two earlier nine-gate banks have d=3 and 4. The [previous 258-row proof](../hc4-one-01a29159/README.md) gives a stronger bound for those particular banks. The exact fourteen-gate circuit has d=14. A nine-gate solution can lose at most three dimensions modulo B. The proof permits nine independent mixed products.

## Audit

Run here with Python 3.12 and the adjacent source directories present.

    python3.12 -B verify.py
    python3.12 -B independent.py
    python3.12 -B chart.py

[Search](search.py) generates the witness with seed zero. [Verifier](verify.py) invokes the [pinned original kernel](../hc4-one-01a29159/native.py) on sixteen 256-row batches, replays each digest and compares every product and scalar to a separate packed computation. The kernel evaluates circuits. Python checks the ranks and transforms. For the coordinate histogram, each relation vanishing on a cube can add one outside difference. An affine form already supplies the common outside offset. A rank increment occurs exactly when some relation has nonzero outside difference. The counts include multiplicity.

[First enumeration](fiber.py) uses reduced row echelon bases and packed differences checked against the kernel truth table. [Independent enumeration](independent.py) takes kernels of equation pairs, switches the representatives of the 64 slices and evaluates faces directly from the monomials. The new proof is written mathematics with finite Python checks. It has not been formalized in Lean.
