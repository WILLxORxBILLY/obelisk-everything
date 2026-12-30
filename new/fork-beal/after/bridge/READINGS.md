# 3. Four readings of one full word

[Earlier identity and complexity classification](../witness/blueprint/README.md) · [Stops.lean](../witness/blueprint/Stops.lean) · [Sides.lean](Sides.lean) · [Reports](Sides.log)

Use the single-origin labelled-stop specialization, retaining every stop including weight zero. The event $H$ tests the entire threshold word $((n-j)\bmod2)_{j=0}^{n-1}$. Read [the independent record implementation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/200cf220435f8e4641f439ae87942f13fa836682/new/blueprint-dec21/src/record.rs#L10-L49) and [Force::sides](https://github.com/WILLxORxBILLY/obelisk-everything/blob/200cf220435f8e4641f439ae87942f13fa836682/new/blueprint-dec21/src/lib.rs#L5-L21) at revision `200cf220435f8e4641f439ae87942f13fa836682`. The [general realization boundary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/200cf220435f8e4641f439ae87942f13fa836682/new/blueprint-realization/REPORT-02.md#L187) has broader inputs. The heterogeneous permanent identity here is the study's independent proof.

| Reading | Yes side | No side |
|---|---|---|
| Count | $n!$ | $(n+1)^n-n!$ |
| Possible | always | iff $n>0$ |
| Count parity | odd iff $n<2$ | parity of the count in this column |
| Mass | $\mathrm{per}(W_{>0})$ | $\prod_i\sum_j W_{ij}-\mathrm{per}(W_{>0})$ |

The subscript $>0$ refers to column **indices**. At $n=0$ the unique empty assignment gives Force Is. At $n\ge1$, zero stops throughout give a miss and the identity permutation gives a hit. Thus Force is Both regardless of the weights. Restrict the record to hits only, misses only or neither and it becomes Is, Isnt or Neither for $n>0$. The ratio exists only for positive retained total mass. With two identical rows $(1,1,0)$ including column zero, the two hits have zero mass. Restricting to hits gives Is and an undefined ratio. Deleting zero-weight alternatives *before* counting instead changes the support and can remove both hits. That is a different input.

For explicitly supplied independent natural weights, nonzero hit mass asks for a matching, mass modulo two is a determinant modulo two, and exact integer mass is #P-complete under polynomial-time Turing reductions on the stated family. The [hypotheses, reduction and citation](../witness/blueprint/README.md) are essential. Neither count parity nor a vanishing mass certifies absence in the unrestricted record. In the CNF problem a failed fix means no witnesses. An even number of witnesses, two positive-side completions, and a zero-mass outcome do not certify that failure.

The new Lean file checks counts, the unfiltered two-sided result and eventual evenness. The six finite tables replay all four filters by literal enumeration. No general weighted realization or uniform complexity separation follows.

**Cross-check.** The later [Blueprint cyclic report 03, line 115](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/REPORT-03.md#L115) explicitly credits the independent identity at `aca20c478` and separates it from its own explicit live-fibre feasibility theorem. This provides a cross-reference to the same result, with no second independent proof claimed.
