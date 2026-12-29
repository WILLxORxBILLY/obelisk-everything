# Exact price of protecting future distinctions in the two triples

[Example](Frames.md) · [Finite refinement theorem](Context.md) · [Independent group enumeration](Frames.py)

The same six commands have two natural state spaces.

| Required state | Reachable values | Least values for a finite preserving refinement |
|---|---:|---:|
| Internal matching only | 6 | 36 |
| Both labeled triples | 36 | 972 |

In each case every command is an involution, so the price is the order of the group it generates on the given states. A record of the two triples, despite having exactly 36 values, is **not** the required 36-value record in the first row. The two-word collision in [Frames](Frames.md) proves the difference directly.

## Matching

Write f for the relative permutation. All maps f ↦ l f r are generated, since we have every transposition on both sides. These 36 maps are distinct, as two agreeing everywhere would give a central difference and the center is trivial.

## Both triples

Identify the three slots and three labels with integers modulo three. Every permutation is x ↦ s x + t with s=1 or −1. Represent a state by the first triple A(x)=s x+t and the matching f(x)=e x+b. The second triple is A composed with f. The transposition fixing slot i is τᵢ(x)=2i−x.

* Tᵢ changes f to τᵢ f and keeps A.
* Uⱼ changes f to f τⱼ and A to A f τⱼ f⁻¹. Thus it adds 2s(b+ej) to t and negates s.

Along a word the final matching is l f r. The new s is the original s times the sign of r. Meanwhile e always stays a fixed sign times its initial value and the current b is a linear combination of 1,b,e in the initial coordinates. Consequently the final t is the initial t plus s times a linear combination of 1,b,e. For each of the 36 matching transformations this allows at most 27 transformations on the full triples.

For the matching identity, Tᵢ Uⱼ Tᵢ Uⱼ returns f and composes A on the right with (τᵢ τ_{f(j)})². This translates its argument by i−f(j) modulo three. The functions i−b−ej span the three independent functions 1,b,e by varying i,j. All 27 shifts therefore occur. Composing with a representative of each matching transformation gives 36·27 = 972. All 36 configurations are reachable since either triple can be rearranged by the other while leaving that other triple fixed.

## How many test inputs identify an operation?

Three suffice and two never suffice in either row. For the matching use f(x)=x, x+1, −x. A transformation fixing all three has l=r⁻¹ and commutes through both a three-cycle and a transposition, forcing identity. Any two inputs leave a nontrivial freedom since a single permutation has a nontrivial centralizer in this group. For the full state take those same matchings with A fixed. The three resulting rows (1,b,e) are independent modulo three, identifying all shift coefficients in addition to the matching transformation. Any two inputs still allow a nonzero linear combination vanishing on both. [Frames.py](Frames.py) checks both minima exhaustively.
