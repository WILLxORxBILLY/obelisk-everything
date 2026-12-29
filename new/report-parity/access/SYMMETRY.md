# Can the interactions select a bit on one item?

**No nonconstant individual label is invariant under every starting turn on a connected attained geometry.** Fixing two items changes the answer. A nonconstant extra label can then be invariant. Yet even specifying the two label values does not by itself specify a representative away from their profile span.

[Symmetry.lean](Symmetry.lean) proves these statements using [Orbit](../before/ORBIT.md) and [Envelope.lean](../before/Envelope.lean). A turn here is a map on the parity geometry. The argument introduces no execution or observation rule.

## Which symmetries?

Suppose the available structure consists of the attained set, comparison and positive products, with no distinguished start. Starting turns preserve this structure and act transitively by `Orbit.transitive`. Therefore any individual label unchanged by those turns is constant on the attained set (`constant`). If the label adds by XOR even on one witnessed positive pair, that constant is zero (`zero`).

This is a conditional obstruction. A named start list, a retained construction tree, or two individually fixed witnesses can reduce the symmetry group. For instance, turning one endpoint of a positive starting pair by the other gives their sum, which may be absent from the start list. The turn argument does not give transitivity for the automorphisms preserving that list.

For a particular additive label $l$, the turn by $t$ changes its value at $x$ exactly when $B(x,t)=1$ and $l(t)=1$ (`changed`). If such a $t$ is attainable and silent against both named witnesses, `moving` produces a word in the starting turns fixing the witnesses and changing the value at $x$. The condition on $t$ can fail.

## Exactly what two supplied values determine

Let $V$ be the formal parity space with pairing $B$, radical $R$, and attained set $S$. A marking $l$ is additive on $V$. An **extra** marking in this note is determined by current profiles on $S$ but does not factor through profiles on all of $V$. The definition is `Extra`. For spanning starts, [Envelope.on_queries](../before/Envelope.lean) says that two additive markings agree on $R$ exactly when their difference is an old additive function of profiles on all queries.

Give the entire restriction of $l$ to $R$, a positive pair $a,b$, and both values $l(a),l(b)$. Among additive markings with those data, `determined` proves

$$l(x)\text{ is fixed}\quad\Longleftrightarrow\quad x\in R+\langle a,b\rangle.$$

For spanning starts, this is the four-profile plane $0,[a],[b],[a+b]$. Outside it, `ambiguity` constructs a different answer using only an old linear evaluation,

$$l'(v)=l(v)+B(v,t),\qquad B(a,t)=B(b,t)=0,\qquad B(x,t)=1.$$

Indeed $C(y)=y+B(a,y)b+B(b,y)a$ clears both anchor comparisons. It satisfies $B(x,C(y))=B(C(x),y)$. Outside the plane $C(x)$ is nonradical, so choose $y$ meeting it and set $t=C(y)$. The witness $t$ need not be an attainable actor. It defines a profile functional, which is why this is a proof of ambiguity among representatives and does not assert an available turn fixing both witnesses. The theorem `alternatives` proves that if $l$ was extra then $l'$ is extra too.

## A fixed pair can preserve an extra marking

Take five formally independent starts with every distinct pair positive. Concretely use $V=\mathbb F_2^5$ with coordinate seeds and a matrix of ones off the diagonal, zero on it. Assign one to every seed and extend linearly. This is the parity of the number of seed occurrences. The hypotheses of `Five.counterexample` are the complete comparison table and freedom to extend seed values. Ordinary coordinate linear combinations give this freedom, also formalized abstractly by `Envelope.basis`.

All attained vectors are single seeds or sums of two distinct seeds. The first have rows of weight four, the second weight two, so their marking is readable on attained profiles. The sum of all five seeds has zero row but marking one. Thus this marking is extra (`Five.extra`).

Name any two distinct starting witnesses $a,b$. On attained items, `Five.formula` proves

$$l(x)=1\quad\Longleftrightarrow\quad
x=a\ \text{or}\ x=b\ \text{or}\
\bigl(x\ne a+b\ \text{and}\ B(x,a)=B(x,b)=1\bigr).$$

Every word fixing both witnesses preserves the displayed tests, including equality to their sum. This proves `Five.fixed`. Since every attainable turn is a seed word, allowing all these turns does not alter the conclusion. The formula also exhibits invariance under any automorphism of the attained geometry fixing the pair and its product. In this example the named items can be recognized by their complete profiles. The formula uses those equality tests as well as two comparisons. It supplies no protocol for an expression limited to fewer tests.

## Verification

Lean 4.36.0 with `Orbit.olean` and `Envelope.olean` on `LEAN_PATH`. Run `lean -j2 -DwarningAsError=true Symmetry.lean`. Exit 0. All [13 axiom reports](logs/Symmetry.log) list only standard Lean axioms.
