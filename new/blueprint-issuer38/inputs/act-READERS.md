# A first mover forced by a reading

This test does not start with a clock, accounting rule or quadratic charge. For a binary reading f of acts, ask whether

    f(produce(a,b)) = f(a) XOR f(b)   whenever B(a,b)=1.

The equation defines a class of diagnostic functions on single products. It is never a law adding effects of multiple issued acts. Every original comparison f(x)=B(x,p) satisfies it. If there is an earliest act with f=1, **that act has no earlier positive parents**. Otherwise exactly one parent would have f=1 already. In particular, finite nonempty support of even one comparison forces a source in every total order. An infinite regress of earlier explanations must keep passing the same positive reading to an earlier act.

## Complete classification on all nonzero profiles

For nondegenerate finite rank r≥4 the binary solutions form a space of dimension **r+1**. In any basis take Q as in [Sources](SOURCES.md). All solutions are

    f(x) = ℓ(x) + c(1+Q(x)),   x ≠ 0,

where ℓ is linear and c is a bit. At rank two only the linear part is needed.

**Proof.** Define the defect d(x,y)=f(x)+f(y)+f(x+y) for distinct nonzero inputs. It vanishes on positive pairs. Fix x. If y,z are in x-perp outside {0,x} and B(y,z)=1, then

    f(x+y)+f(z) = f(x+y+z) = f(x+z)+f(y).

So d(x,y)=d(x,z). The graph of positive comparisons inside this punctured perpendicular space is connected. In the quotient by the line of x all these vectors are nonzero. Two different images are independent, hence there exists a common positive probe by solving two linear equations. For equal images one equation suffices. Lift the probe back. This makes the defect constant on independent cold pairs with fixed x. By symmetry the constant propagates across cold pairs. Even a hot pair has a common nonzero orthogonal vector because its plane has a complement of dimension at least two. Thus there is one constant c on all independent cold pairs.

On nonzero inputs 1+Q has defect 1+B(x,y). Subtract c times this function. Extending the remainder by zero gives an additive map, including equal inputs and zero. The converse follows by substitution. Independent cold pairs make the extra direction genuinely nonlinear. In rank two every pair of distinct nonzero inputs is positive, so extension by zero is already additive.

## What this proves about origins

Map each act to the lifted vector (x,1+Q(x)). In any ordering, a position is the first positive of some such binary reading exactly when its lift is outside the span of the earlier lifts. This is finite linear separation. The lifts span rank r+1 by the classification. **Every order therefore has exactly r+1 positions detected as sources by these readings**, even orders with more sources. Ordinary comparisons alone detect exactly r. Which positions they detect can vary with the order. This explains the extra source without importing any initial charge. The argument counts earliest responses of different readings. It does not turn those responses into a simultaneous first event.

More generally, dropping the XOR condition, any binary indicator whose zero set is closed under positive production gives the first-positive implication. For a chosen position x, some such indicator detects it exactly when x is outside the entire positive closure of the preceding set. Take that closure itself as the zero set. An act lacking a direct pair of earlier parents could still be in this closure through intermediates that have not yet appeared.

## Native derivation and controls

[witness.py](witness.py) constructs the homogeneous equations from the learned positive triangles and solves them over the binary field, without input Q. The 120-act closure yields 1,120 equations and dimension eight. On 255 acts, 5,440 equations leave dimension nine. Requiring zero on each of the original ports leaves one unique nonzero solution. Its support is precisely the 135 missing acts. [Parity.obl](data/Parity.obl) checks native contact and the learned solution over every triangle. [Extra.obl](data/Extra.obl) derives the bit from the port readings on 256 profiles, extending by zero on the null profile. Deleting any port destroys coverage. [Readers.obl](data/Readers.obl) uses 512 candidate readers. Evaluations at the nine exhibited sources determine the reader, and removing any one fails.

These two acquisition problems are different. Recovering a bit **of an unknown profile** costs eight port reads in this menu. Recovering **which reader** was chosen costs nine binary evaluations. The latter lower bound also follows from counting. The finite elimination uses at most N(N−1)/6 equations of N bits for N nonzero profiles, with ordinary binary row reduction. This is exponential input enumeration in r. [Exact support and pivot acts](data/witness.json).
