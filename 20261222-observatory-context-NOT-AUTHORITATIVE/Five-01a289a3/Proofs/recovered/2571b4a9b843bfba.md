# One axiom for exchange

**Two responses agree exactly when the other anchors coincide or the probe is the shared anchor.**

One type of port. One ternary table $S_{ab}z$. Equality is logical equality of ports. When the two anchors coincide, the notation $S_{aa}z$ simply means $z$. The raw table is never consulted in that case.

## The sentence

Choose $a,b,c$ with $b,c$ each different from $a$. Write $F=S_{ab}$ and $G=S_{ac}$, allowing either input order independently in each abbreviation. Choose $p,q$ independently from

$$
\{b\}\ \cup\ \{S_{t,Ft}(Gb) \mid t\notin\{a,b\},\ S_{t,Ft}(Gb)\ne a\}.
$$

Write $M_p=S_{a,S_{bp}a}$. For $p\ne b$ let $L_p=S_{ab}M_p$ and $R_p=M_pS_{ab}$. For $p=b$, both leave their input untouched. Composition is right to left. These are abbreviations only. In particular there is no assumed inverse and no separate charge readout.

For all those choices and all $x,y,z$, impose just

$$
\boxed{
 F\big(S_{xy}\big(G(L_p z)\big)\big)
       = S_{F x,F y}(R_q z)
 \quad\Longleftrightarrow\quad
 b=c\ \lor\ z=a .
}
$$

[The exact sentence](Axiom.lean#L14) quantifies exclusively over ports. [The abbreviations](One.lean#L14) are finite substitutions using the table and equality. The set display above abbreviates a choice of an input or the result of a table lookup. No constructor for sets, predicate on ports, numeric constant, sign, order, length, coordinate or geometric object belongs to the primitive language. An equivalent formulation with names for the two input orders is checked by `axiom_iff`.

This is a proposed law. The earlier record of charge and otherness does not itself select the law. There is no shortest-description claim.

## How to read the axiom

At $p=q=b$ both auxiliary evaluations disappear. At $x=y$ the inner test disappears too. The comparison becomes

$$
F(Gz)=z\quad\Longleftrightarrow\quad b=c\ \lor\ z=a.
$$

Taking the same pair twice gives involutivity. Reversing just one occurrence shows that anchor order makes no difference. When $b\ne c$, $FG$ fixes exactly $a$. Its inverse $GF$ has the same unique fixed port, and $F$ conjugates one product to the other. Hence $F$ fixes $a$. Reversing the roles of its two anchors shows that $F$ fixes $b$ too. Any further fixed port $z$ would also be fixed by $S_{az}$, contradicting the test for the two different pairs. This argument uses a triple of distinct ports.

Now keep the inner test and set $b=c$, $p=q=b$. The same sentence gives $F S_{xy} F = S_{Fx,Fy}$. Multiplying by $F$ derives the transport law. In the [prior study](../universal/Carry.lean), transport, symmetry, involution and the precise fixed set were independent inputs to the proof. [Here they are all consequences](One.lean#L58).

Whenever $S_{ab}$ trades $e,d$, transport implies that $S_{ed}$ commutes with $S_{ab}$ and preserves its fixed pair. It fixes neither member and must trade them. Take $a,b,e,d$ to mean *isn't, is, both, neither*. The two named swaps follow. [Axiom.fourth](Axiom.lean#L46) also proves $d\ne S_{ae}b$. Thus changing which input is being answered produces another port even when both answers would receive the name *neither*.

## Why the other samples matter

Fix distinct $a,b,e$. Choose $c=S_{be}a$. Reciprocity gives $G b=e$. The allowed samples now match the earlier exchange construction in [Gap](../universal/Gap.lean). For a nontrivial sample the pair $t,Ft$ trades $a,b$. Its response to $e$ cannot be $a$ since the only port sent there is $b$.

For every sample $p$, $L_p b=Fp$ and $R_p b=p$. To see this for $p\ne b$, reciprocity says $M_p b=p$. Now take $x=y$ and $z=b$ in the axiom. The right side of the biconditional is false. The left side must fail, giving

$$
F G F p\ne q,\qquad
\text{equivalently}\qquad S_{a,S_{b,F e}a}p\ne q.
$$

This is exactly the exclusion that used to be an additional premise. [Derive.lean](Derive.lean#L34) proves it. The case $p=q=e$ already prevents the two fourth responses from collapsing onto the same port.

## Why a finite system cannot pass once it has a triple

Name the initial ports temporarily as $\infty,0,e$. The reference exchanges $r_t=S_{\infty,t}$ define displacements $T_t=r_{m_t}r_0$, where $m_t$ is the unique center taking $0$ to $t$. Write $[k]t$ for the result of applying that displacement $k$ times to $0$. These indices only count proof steps.

If the progression of $e$ returns, [Prime](Prime.lean) proves its first return has odd prime period $p$. In this cycle the response to $e$ across $[k]e$ and its partner is $[k^2]e$ for each nonzero index. Zero itself is allowed. The forbidden exchange sends index $u$ to $-1-u$. Over a prime field some two squares sum to $-1$, so an allowed sample would be sent to another allowed sample. This contradicts the axiom. [Free](Free.lean) checks the argument directly on the abstract cycle without assuming a projective representation.

[Unbounded](Unbounded.lean#L57) removes the temporary port labels and proves the carrier is infinite from the single sentence and the presence of a distinct triple. [Derive](Derive.lean#L83) proves equality of constructed fractions exactly by equality of cross products. The [existing proofs](../universal/Generated.lean) then give addition at a common denominator, inversion and unique division. The construction of the complete signed rational projective line from those results is a written argument in the [earlier study](../universal/README.md).

## A model check

On the rational or real projective line, take the involution which, in coordinates sending its anchors to infinity and zero, negates the probe. The maps preserving that unordered pair are scaling and scaled inversion. Both commute with negation, so the operation is well defined. A projective change of coordinates carries each exchange to the exchange with the transformed anchors. This also proves the required transport law for this example.

Normalize $a=\infty,b=0,c=t$. Then $Fz=-z$, $Gz=2t-z$ and $Gb=2t$. An active sample across $x,-x$ is $x^2/(2t)$. At $t=0$ such a response would be infinity and is excluded. Only the sample zero remains. For a nonzero sample $p$, the center in $M_p$ is $p/2$, so $L_p z=z-p$ and $R_p z=z+p$. The identity case gives these formulas at zero too.

After transport and cancellation the comparison at a finite probe is $z-p-2t=z+q$. If $t\ne0$, multiplying by $2t$ would make a strictly positive square plus two nonnegative terms vanish. If $t=0$ both samples are zero. At infinity the comparison always succeeds. This verifies the biconditional on the whole line. [Models](Models.lean#L89) checks the normalized computation given transport and involutivity of the inner test. The construction of the projective model and the change of frame are supplied in this paragraph, outside Lean.

## Scope and replay

The axiom is universal. A singleton satisfies it vacuously and the identity table on a pair works too. Its infinity theorem starts from an actual distinction among three ports. It gives no global permanent charge labelling, no choice of the real completion, no metric and no derivation of every theorem of Obelisk.

[Replay log](check.txt) covers twelve Lean modules. Run `./check.sh /path/to/obelisk-v6` from this directory against a built checkout at the revision in the log. The replay compiles in an empty temporary directory with warnings as errors. The copy of `Prime.lean` here exposes the earlier private scaling lemma `limited` for `Free.lean`. The original study remains unchanged.

