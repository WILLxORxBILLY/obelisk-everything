# Can a distinction be entirely static?

[Proofs](Static.lean) · [Interactive figure](index.html) · [Vector](witness.svg) · [8100 px](witness.png) · [Replay log](check.log)

## The Static Distinction Theorem

Yes. Two unequal elements with the ordinary inequality relation suffice. The structure has no time coordinate, successor, register, observer or event. If a transition relation is requested, even the diagonal alone works. If only actual changes count, the relation can be empty.

Even the full [Obelisk comparison space](Boundary.lean) has a concrete static model. Take the four binary pairs, componentwise XOR and B((a,b),(c,d)) = ad XOR bc. The rows separate points. B(10,01) is true. Lean checks this table, its nontrivial exchange and the diagonal-only relation together in Static.Example.static_pair. Static.rest allows the diagonal in every such space. The earlier [Actuality result](../Otherness-Actuality/README.md) also allows an empty occurrence relation.

Even a nonidentity symmetry can fail for a bare symmetric irreflexive comparison. Take a triangle 0,1,2 and add edges 03,14,45. Vertex 0 is the only degree-three vertex adjacent to a leaf. That fixes 1 as the other degree-three vertex. Their common neighbor fixes 2 and the remaining vertices follow. All rows are distinct. The Python check tries all 720 permutations. This example lacks Obelisk's closure of rows under XOR.

## The One Survivor Theorem

In Obelisk, consider any single-valued assignment F from positions to positions that uses no marked data. Formally F(gx) = gF(x) for every symmetry g of B. No invertibility, preservation of B or occurrence of F is assumed. If any output has a positive comparison with anything, F is the identity everywhere. Otherwise all outputs share the unique all-zero row and F is constant.

Proof. For a position t, the static permutation Tt(x) = x + B(x,t)t preserves comparisons ([Next.is_sym](Next.lean)). If B(x,t) is zero it fixes x, hence fixes F(x). Therefore every probe silent on x is silent on F(x). If F(x) has a positive probe u, then x is positive there too. Any other positive probe v for x has u+v silent on x, hence on F(x). So F(x) agrees on v too. Separation gives F(x)=x.

Fixing one active x fixes every positive neighbor by symmetry under the exchange below. For any other active y without a common positive neighbor, take positive probes t for x and v for y. The cross comparisons vanish, so t+v is a common positive neighbor after all. The zero row is fixed as well. See Static.unmarked and Static.one_survivor. A map with an extra pair as input, a set of outputs, or a physical law with preferred data is outside this theorem.

## The Witness Theorem

For B(p,h)=1 let D be the positions t with B(t,p) different from B(t,h). Every comparison-preserving map sending p to h must move every member of D. Otherwise its fixed position t would give B(t,p)=B(t,h). This implication works for any binary table (Static.forced).

In Obelisk the bound is attained simultaneously for all t. Put c=p+h. The map T_c exchanges p and h. It fixes t exactly when the two answers agree, since B(t,c) is their XOR. When that answer is one, adding c must change t. This proves

    D = intersection of moved sets of all symmetries taking p to h.

Moreover T_c is the unique comparison-preserving map taking p to h while fixing everyone outside D. Its fixed set follows from the bound. It preserves comparisons against every fixed position, so [Boundary.rigid](Boundary.lean) applies. See Static.support, swap, unavoidable and least. No requirement to minimize anything enters the intersection. A physical requirement to enact the least exchange would be extra.

The figure uses two binary symplectic planes with B equal to the XOR of their comparisons. For the chosen pair each level has the same orthogonal component t + B(t,h)p + B(t,p)h. The two other coordinates are B(t,p), B(t,h). The levels have arbitrary display order. Gold segments encode pairs under a permutation. The table is static in either view.

## Verification

Run ./check.sh with Lean 4.36.0 and Python 3. The copied Boundary and Next modules are unchanged from ../symmetry-from-otherness. No local axioms or proof holes. The function equality in Static.least uses standard extensionality. The finite check lists all symplectic bases in four binary dimensions. Their linear maps exhaust all symmetries because comparison symmetries preserve addition by separation (Next.natural). The 16-position example is illustrative. The general proofs have no size assumption.

The optional browser test runs with Node and Playwright. Set PW_PATH and CHROMIUM where necessary. ART=1 node viewer.cjs checks 240 selections and exports the figures.
