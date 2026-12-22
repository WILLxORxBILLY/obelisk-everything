# Does distinguishability force reuse?

[Six histories in 3D](Six.html) · [Lean proof](Reuse.lean) · [Storage theorem](Budget.lean) · [Kernel log](verify.log) · [Obelisk Core checks](finite.log)

**An archive defeats unconditional reuse.** For a positive pair $(x,y)$ the previous [departure theorem](../Otherness-Departure/README.md) gives a report $r=x+y$ under its hypotheses. Store $(y,r)$ and stop. Since $x=y+r$, every question about the input pair remains answerable. No further comparison is required. This is the countermodel in `archive`. Even insisting that the pair evolve reversibly allows $(x,y)\mapsto(y,x)$.

## The point at which stopping becomes impossible

Take the completed binary space $V$ with nondegenerate alternating comparison $B$. Allow all ordered pairs with $B(x,y)=1$. Equivalently, allow all $(y,r)$ with $B(y,r)=1$, by substitution. Suppose a handoff is required. The present charge $y$ stays, and a device seeing only $r$ emits either a stop code or a proposed next charge $z$. Nothing else survives. The tags for stopping and continuing are distinct. Assume

1. Every continuing output is legal, so $B(y,z)=1$ for every compatible $y$.
2. The retained charge and emitted symbol together determine the old pair exactly.
3. Renaming charges by comparison-preserving transvections leaves the decision to stop unchanged. Codes themselves may change.

The last condition constrains only the stop decision. There is no assumption that the output charge transforms covariantly or depends linearly on the input.

**Theorem.** For $N=2^d$ states, if the device has fewer than $N-1$ distinct stop codes, every active report must continue as itself. With $N-1$ codes every report can stop. The threshold is sharp.

*Why the output must be the report.* Suppose $z\ne r$ and $r\ne0$. There exists a $y$ with $B(y,r)=1$ and $B(y,z)=0$. For $z=0$ take any positive partner. Otherwise the two nonzero distinct binary linear forms are independent. Such a $y$ makes $z$ illegal. Thus a continuing device can only emit $r$. This argument uses the full set of possible currents.

*Why the stop codes cannot be shared.* Any two nonzero reports have a common positive partner $y$. Distinct reports with the same stop code would give identical surviving data at that $y$. Therefore all stopped reports must have distinct codes, even though the decoder knows $y$. This is also the Obelisk recovery criterion on the report channel, formalized in `decoder`.

*Why even one stop matters.* The mathematical relabelings $E_q(v)=v+B(v,q)q$ act transitively on nonzero charges. Thus a single stop would require every report to stop. Storing an injective label of $r$ attains the threshold. Without condition 3, one blank can stop one preferred report while every other report continues. More generally $k$ codes can stop exactly any chosen subset of up to $k$ reports using distinct codes. The counting bound survives deletion of symmetry.

The interface therefore gives $(x,y)\mapsto(y,x+y)$. Three applications return the pair. The rule fixes the next operand **when the handoff is invoked**. Neither an invocation, a physical comparison instruction, nor an infinite succession of handoffs follows from the storage bound. A wire can forward a value without recomputing it. If the device also sees $y$, it can return $x=y+r$ instead, and a stopping encoder can index the $N/2$ compatible reports separately for each $y$.

## Why the binomial count appears

One report has $N-1$ possible values. A second report after reuse is $y+(x+y)=x$. Together $(r,x)$ determine $y$. Thus the minimal number of records preserving both answers is exactly the number of ordered positive pairs,

$$M_2=(N-1)\frac{N}{2}=\binom{N}{2}.$$

Each nonzero $y$ has $N/2$ positive partners because a nonzero binary functional splits the space in half. The equality is numerical. The histories are ordered. All later reports are determined already. In fixed-width binary storage the jump is from $d$ bits to $2d-1$ bits for $d\ge2$. The stop budget, in contrast, counts just the device's stopped symbols, with the current charge held separately.

| Binary dimension | Frozen report | Both reports | Minimum stop codes for universal stopping |
|---:|---:|---:|---:|
| 2 | 3 | 6 | 3 |
| 4 | 15 | 120 | 15 |
| 6 | 63 | 2,016 | 63 |
| 8 | 255 | 32,640 | 255 |

## Scope and replay

[Reuse.lean](Reuse.lean) and [Budget.lean](Budget.lean) contain 12 named theorems including the countermodel, forced continuation, cycle, general stop budget and attainment. Run `bash verify.sh` with the built v6 checkout at `$HOME/Developer/obelisk-v6` or set `V6`. Two generated recursion helpers in the earlier Cone module are excluded from replay. The finite cardinality formulas above are written deductions.

Run `python3 check.py` with the workspace's [Obelisk Core](../obelisk-core/README.md) executable available. The [request](cases.json) and [receipt](core.json) cover ten finite cases in dimensions two and four. The action in the reuse cases is supplied explicitly. Core computes minimum observation-preserving quotients and reports collisions for the blank-stop channel. The independent script checks partner sets through dimension eight and enumerates all report-only devices with zero to four stop symbols on the binary plane. For one blank there are eight legal devices, four preserving distinctions, one also treating stop status symmetrically.

This argument uses the distinctions between [occurrence and an answer](../minimum-recovery/occurrence/README.md), [shared continuations](../memory-arrow/README.md), and [available operations and derived profiles](../composition-plus-one/README.md). It establishes a conditional rule for an information interface. It does not establish a universal law of physical motion.
