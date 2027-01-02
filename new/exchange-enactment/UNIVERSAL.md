# Exactly which profile laws can be expressed without turn?

Work uniformly over binary alternating spaces. Inputs v₁,…,vₙ with n≥1 are the only leaves, with no named external constants. Let G be their matrix of pairwise comparisons. Put m=n(n−1)/2. A profile term denotes one output vector.

**Classification.** The terms using just native other and produce express exactly

    F(v₁,…,vₙ) = Σᵢ fᵢ(G) vᵢ

for *arbitrary* Boolean functions fᵢ of the m independent comparison bits. Adding turn changes nothing. Each coefficient table gives a different uniform function. Hence the exact number is 2^(n·2^m). On one fixed small space there can be coincidences. The sums describe profile other only. No composition of changes, selection of an issued command or round of interactions is assumed.

## Derivation from the evaluator

The forward direction is straight induction. A term with coefficient vector c has value Vc, where V is the list of inputs as columns. For two such terms, other adds coefficients and produce returns (cᵀGd)(c+d). This is still a function of G. Any G occurs on independent vectors in a 2n-dimensional space with dual basis eᵢ,hᵢ paired across the two halves. Take vⱼ=eⱼ+Σᵢ<ⱼ Gᵢⱼ hᵢ. This proves uniqueness as well as the sufficiency of independent test frames. No independent-input restriction is needed for the equations.

The difficult direction is to transfer one comparison bit to an unrelated vector without a Boolean input, external branch or designated turn. [universal.py](universal.py) asks the historical Rust evaluator for the produce tables of all eight triple diagrams, by measuring three dual projections of every ordered pair in each span. [1,536 native answers](data/Triple.obl). It then searches over the learned operations and native other (coefficient XOR). The target signature across the eight diagrams is 0,4,0,4,0,4,0,4, where 4 means the third independent input. The first minimum tree found by the search was

    other(produce(x,y),
      other(produce(z,produce(x,other(x,y))),
            produce(y,other(x,other(z,produce(y,z))))))

[Native replay and deletions](data/Mask.obl) · [Level counts and expression](data/synthesis.json).

Write b=B(x,y), t=B(y,z), and P for produce. The three terms inside the outer XORs evaluate to

    P(x,y)                 = b(x+y)
    P(z,P(x,x+y))          = bt(z+y)
    P(y,x+z+P(y,z))        = b(x+(1+t)(y+z)).

Indeed P(x,x+y)=by. The last comparison is b+t+t²=b. Cancelling gives **bz**. No property of B(x,z) enters. This works even when z is silent to the entire triple, or when some inputs coincide. In the silent case z can be recovered as an output visible to *other* probes.

For any coefficient table, branch on its m bits by Boolean Shannon expansion. The profile conditional with high value U and low value L is

    other(L, Mask(x,y,other(U,L)))

when the current bit is B(x,y). Each leaf is a fixed subset sum of the inputs, with other(v₁,v₁) supplying zero. This proves the converse. With sharing the full tree needs at most 12(2^m−1)+max(1,n−1)2^m binary nodes. The table itself takes n·2^m bits. Evaluation given a table or a compressed rule has a different cost from synthesizing it. No speedup for arbitrary Boolean problems follows.

## What fails if other is removed too?

In a produce-only tree, zero propagates to the root. Simulate every node as if hot, assigning to each subtree its constant XOR coefficient c. The real output is the root coefficient applied to V if every gate obeys cᵀGd=1 on its two simulated children, and zero otherwise. This is exact by induction. On independent inputs a non-leaf thus has empty support or support an affine flat of size 2^(m−rank) in the diagram space. A successful root cannot output a vector in the radical of the input span. Its comparison with either child is one.

Choose independent x,y,z with B(x,y)=1 and z silent to x,y. No successful product root can output z there. The leaf z fails on the cold diagram and the other leaves already fail on this one. Thus even unlimited production cannot express this conditional. Exact triple closure independently stabilizes at **67** functions including zero and the three leaves.

With other restored, the displayed tree costs exactly **ten** binary calls. For each size below ten, enumerate pairs of smaller signatures whose minimum sizes sum to one less, keep one representative per new signature and ignore swapped operands and equal operands. Both operators are commutative, and equal operands give zero. Zero cannot improve a nonzero minimum because it is neutral for other and absorbing for produce. Replacing a nonminimum subtree always shortens a tree. The complete levels from size zero to nine contain 3, 6, 22, 97, 429, 1576, 5895, 19127, 62820 and 182674 new signatures, respectively, all missing the target. The search stops upon finding the size-ten witness. This is a tree lower bound. Sharing is allowed in the separate [binary cost theorem](NORMAL.md).

## Consequence for the first act

Even granting **every** law of this entire class for choosing a new profile, all outputs factor through the same input values and comparisons. A history variable can vary while these remain fixed. No law of this kind can distinguish two such histories. That limitation persists if the output is unique, positive, or different from every input. It applies even if one agrees to treat *any* primitive, including other or produce, as an act when actually evaluated. A separate argument is needed to show any evaluation occurs.
