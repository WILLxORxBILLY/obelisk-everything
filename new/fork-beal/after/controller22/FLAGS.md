# 22.3 · Which first products can actually begin an optimum?

[Pinned discovery obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dff1df1ab758f7c2b6c8bfb2c9f16c28e07a55c/new/joint-acquisition-frontier/PRESENTATION-INVARIANT-DISCOVERY-20270101.md) · [Checks](flags.py) · [Cases](flags.json) · [Native](Toggle.obl) · [Receipt](flags.log)

## 1. Rigidity

On the full binary cube let $q=\sum_{i=1}^m x_i y_i$ with $m\ge1$. Supply affine functions including unit for free. Price every binary `change` once across the DAG. The peer result established price m and the obstruction to equivariantly selecting a first plane. It explicitly left open which planes can start an optimum.

**Every optimal shared cascade is parallel after collecting free linear combinations.** The possible ordered lists of product classes modulo affine terms are exactly the ordered orthogonal decompositions of the dual polar space into nondegenerate planes. Every such list works. No isotropic plane can start an optimum. The result holds with any affine summand in the target.

*Proof.* Flatten free operations. Each operand is a raw linear form plus a constant and earlier paid nodes combined linearly. If a direction annihilates all raw operand forms, all paid gates are invariant along it by induction. Thus the output difference along it is constant. The polar form of q is nonsingular, so only direction zero works. Consequently $2k\ge2m$ for k gates. The displayed expression attains equality.

At equality the $2m$ raw forms are independent. Use them in pairs $X_i,Y_i$ as coordinates. Each paid node has form
$$p_i=(X_i+u_i)(Y_i+v_i),$$
where $u_i,v_i$ involve only constants and earlier paid nodes. No nonempty sum of paid nodes is affine. Its last node contributes the monomial $X_iY_i$ uniquely. The output must use the final node since otherwise it has no nonlinear dependence on its final pair. Taking the Boolean difference in $X_m$ yields $Y_m+v_m$ up to a constant. Quadraticity forces $v_m$ affine and thus constant. Likewise $u_m$ is constant. Remove the final node's contribution. The remaining target has no polar coupling to this pair and is nonsingular on the remaining coordinates since its polar form plus this isolated rank-two block was nonsingular. Repeat. This handles arbitrary sharing and attempted cancellation.

In the original paired basis write J for the matrix exchanging mates. The operand matrix M with these forms as rows satisfies $M^tJM=J$, equivalently $MJM^t=J$. This gives the stated orthogonal decomposition. Conversely choose bases of the planes. Their product polar matrices add to J. Remove the affine discrepancy for free. A basis change in one plane preserves the product class modulo affine functions. Distinct planes have different classes since the range of a product's polar matrix is its plane.

Even an ordered list of growing **spans** of readings recovers the planes. The only rank-two nonzero polar combinations in a prefix are individual blocks. A sum of r disjoint blocks has rank $2r$. Exactly one new block occurs at each step.

## 2. Exact alternatives for discovery, including a literal target

In dimension $2j$ the count of possible first planes is
$$ N_j=(4^j-1)2^{2j-1}/6. $$
Choose a nonzero vector, then one pairing to one. Each plane has six ordered bases. Recurse in the orthogonal complement. The number of ordered optimal flags is $L_m=\prod_{j=1}^m N_j$, and there are $L_m/m!$ unordered decompositions. At m two the counts are 20 and 10. All 15 isotropic planes fail. At m three the counts are 6,720 and 1,120. The symplectic group acts transitively by sending paired bases to paired bases.

This is a symmetry even if the target must be preserved *literally*, provided affine payload renamings preserving the raw bank are permitted. For symplectic g, $q(gx)+q(x)$ is linear. There is a unique b with $q(gx)+q(x)=B(gx,b)$ by nondegeneracy. Thus $q(gx+b)=q(x)+q(b)$. The two level sizes differ since $\sum_x(-1)^{q(x)}=2^m$ by product over pairs. A permutation cannot interchange those levels, so $q(b)=0$. These unique lifts compose. Translations do not affect product planes.

Hence for $m\ge2$ even an equivariant nonempty **set** of optimal flags must contain all $L_m$ flags. A singleton selector fails even for unordered decompositions. Externally varied fixed-width labels distinguishing every ordered optimum need and suffice to have $\lceil\log_2 L_m\rceil$ bits by counting and indexing. Replace $L_m$ by $N_m$ for first planes. These prices apply only to the stated indexing tasks. An ordered compiler can pivot by elimination without transmitting that index. Given the polar matrix and affine correction this takes polynomial work in dimension. Obtaining those data through another interface has its own cost. Nothing here implies a time lower bound on an ordered compiler.

## 3. A reusable controller with denial

Keep the full payload fixed as a public grade. Make t a private sign demanded now, on each advance and on denial. Both values are admitted at every grade. The request is either a tick or a refusal with enable bit a. Tick toggles t by q. Refusal holds it. Demand next payload, sign and status. Grade alone is Both already for current sign. One private bit is necessary and sufficient. All future answers follow by iteration. This is a separate test of the same cost rules with a declared enable.

* Unconditional tick costs exactly m. Fix t for the lower bound. The upper uses the parallel products and free XOR.
* With actual enable and denial the exact joint price is $m+1$. Use the extra product $a q$. Conversely set current sign to zero. If m gates suffice, on $a=1$ rigidity forces a basis of raw payload forms, no dependence on earlier gates in any operand and use of all products in the output. Changing a can change constants only. Thus on $a=0$ the polar form remains nonsingular, contradicting the required zero.
* The transition lower bound survives **every** private bit naming $t^*=t+f(x)$ with f arbitrary. The payload remains fixed, so the toggle law on the stored bit is unchanged. If literal sign decoding is required as well, f can increase the cost. Identity naming attains the stated minima.

The exact sign question has no conflicting pair after repair. It still takes unbounded paid formation. In the enabled problem an invariant first productive plane under the affine payload lifts would have zero projection to the payload dual for $m\ge2$ by transitivity. It would lie in the plane spanned by t and a and become free after fixing t to zero. This would leave only m gates for $a q$, already excluded. The symmetry acts on payload names covariantly and fixes sign and the request.

## 4. Controls

[Arithmetic](flags.py) enumerates planes through m four, checks affine transvections preserving the literal target and a movement witness for each plane at m two through four. Through m three it evaluates an affine-corrected construction for every ordered optimum at every input. At m two it also tests all 35 first classes against all 465 unordered distinct nonzero pairs of operand classes from the five-dimensional raw-plus-first bank modulo constants. Dependent operands are free and cannot suffice. All 60 successes use no paid feedback. A different representative of the first class changes later operands only by available affine functions.

[Toggle.obl](Toggle.obl) computes the three-product enabled case on all 64 rows. The seven claims include a current-sign omission collision, recovered coverage, hold and Both, with the opposite polarity failing each time. Rigidity and counting are written proofs. The Lean files concern other reductions in Report 22.
