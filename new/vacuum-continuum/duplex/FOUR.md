# The order-three sweep supplies a four-element scalar field

## What emerges, and what remains ambiguous

For a successful [direct sweep](SWEEP.md), let $\omega$ act on the binary grade space by $T$. The polynomial $t^2+t+1$ is irreducible over the binary field. Its relation on $T$ therefore makes this a four-dimensional space over $\mathbb F_4$ without extending the set of 256 grades. Conjugation sends $\omega$ to $\omega^2$.

In the convention linear in the first argument, put

$$h(x,y)=B(x,Ty)+\omega B(x,y).$$

Then $h(Tx,y)=\omega h(x,y)$ since $T^{-1}=I+T$. Similarly $h(y,x)=\overline{h(x,y)}$. Additivity is immediate. The binary field trace of $h$ is $B$ and its diagonal is $Q$. This form is nonsingular since a vector silent for $h$ is silent for $B$. It is uniquely specified by the trace and the scalar action, as applying the trace after multiplication by $\omega$ supplies the other binary coordinate. Conversely a Hermitian form on this bank with that trace and diagonal, with $\omega$ acting by $T$, forces $B(x,Tx)=Q(x)$ by taking the trace of $\omega^2 Q(x)$.

Every nonzero orbit is a triple $x,Tx,x+Tx$. These are the nonzero points of one scalar line. Thus there are 85 lines, 40 charged and 45 uncharged. On a charged line every distinct nonzero pair compares positively, exactly the F5 charge plane. The other lines are silent. This is **finite field** geometry constructed after an ordered program is fixed. There is no ordered positive norm, complex scalar field, Born probability, physical vacuum or time evolution in this assertion. Replacing $T$ by $T^{-1}$ conjugates $h$ and preserves $B,Q$ exactly. Even observing every diagonal and trace cannot orient it.

## Which action was used?

[Complete enumeration](orders.py) of the original eight ports, each used once, gives 1,862 distinct maps among the 40,320 permutations. The 7,296 orders satisfying direct charge recovery yield 38 maps, closed in 19 inverse pairs. These are counts in this program family only. Each inverse pair gives the same partition into lines. Conversely any linear operators generating the same four-element lines and satisfying the polynomial are either equal or inverse. On independent vectors choosing opposite orientations would take their sum off its line, so the choice agrees across lines.

The identification experiment assumes the **same unknown map** is reproducibly available. A reading is one binary $B(Tx,y)$ with supplied grades, without releasing the intermediate grade. The actual program spelling among equivalent permutations cannot be identified from such readings.

**Seven fixed readings are necessary and sufficient, even if arbitrary fused grades may be used. Six adaptive readings suffice and are necessary in the worst case.**

* All answers are linear combinations of 64 matrix entries. The diagonal entries are one. For two original basis ports the sweep recovery formula gives $B(Tp_i,p_j)=B(p_i,p_j)$ when $i$ precedes $j$, zero in the reverse order for distinct ports. Thus only one bit for each of the 12 positive edges is needed, with the other direction its complement.
* [Census](census.py) enumerates these twelve-bit records by direct column updates, independently of the row enumeration. The 38 records have 128 pairwise XOR differences including zero, of rank seven. Hence those differences form the full seven-dimensional binary subspace. A fixed set of six linear questions has a nonzero kernel there and necessarily loses an actual pair. The lower bound covers all linear combinations of the matrix readings.
* The seven fixed pairs in one-based original port numbering are $(2,1),(3,1),(4,2),(5,1),(6,2),(7,3),(8,4)$. All 38 answer strings are distinct. [Identify](data/Identify.obl) replays all 456 elementary comparisons and checks the fixed decoder and each deletion.
* A binary adaptive tree needs depth at least six since $32<38$. The [saved tree](census.json) has four leaves at depth four, fourteen at five and twenty at six. Each node is a triplet of the zero-based column index, zero child and one child. A number is the index into the order list. Direct evaluation on each of the 38 records checks attainment.

The matched task counts oracle answers. Literal independent interrogation uses eight turns and one comparison per answer, at most 56 turns for the fixed menu or 48 adaptively, plus input preparation, access, restoration, readout and decoding. Full access to $Tx$ changes the task. Exhaustive search, synthesis of questions and table construction are separate work. The comparison with the [hit-return bound](../residue/CLOCK.md) is methodological only. Both linear lower bounds use actual difference coverage.
