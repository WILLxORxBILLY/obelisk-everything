# A swap with borrowed memory

An expression can reuse the input many times and discard all its intermediate results. Can the same swap be made by reversible instructions when every other register starts with an arbitrary unknown value and must finish with exactly that value?

Let \(W\) be a binary vector space of even dimension \(d\ge4\) with a nondegenerate alternating pairing \(B\). Fix \(a\ne b\), put \(z=a+b\), and write \(\sigma\) for the transposition of these two vectors in \(W\). Take a stock of fixed references \(U\le W\) and allow every element of \(U\) as a fixed constant. We count its dimension. Use the [comparison flip](base/Origin.lean)
\[
 T_v r=r+B(r,v)v.
\]
The machine has addressed \(W\)-registers. Its complete instruction set is
\[
 r\gets r+u,\quad r\gets T_u r,\quad
 r\gets r+s,\quad r\gets T_s r,\qquad
 u\in U,\quad s\text{ a different register}.
\]
Every instruction is an involution. Only the last is called a **live flip**. The schedule is fixed. There is no external bit control, fresh zero, copy instruction, reset, or implicit storage for a direction expression. References are available as parameters. Each borrowed register ranges independently over all \(W\). The output must be \((\sigma(x),y_1,\ldots,y_n)\) on every input \((x,y_1,\ldots,y_n)\).

## The Borrowed Register Theorem

**One borrowed register is necessary and sufficient.** The minimum reference dimension remains \(d-1\), and the only minimizing stock is \(U=z^\perp\). Both minima hold simultaneously.

With one register alone, all instructions are affine. A nonidentity affine map fixes at most half the addresses, since its fixed set is empty or a proper affine subspace. The requested swap fixes more.

To bound the references even with arbitrarily many borrowers, specialize all their starting values to zero. Put \(\rho(x)=B(x,\cdot)|_U\). Inductively every wire has the form
\[
 e(\rho(x))x+F(\rho(x)),\qquad e\in\mathbb F_2,\quad F\in U
\]
where the two coefficients depend only on the displayed reading. Indeed comparisons of such wires have no other dependence on \(x\), because \(B(x,x)=0\). If \(U\) is proper, every reading fiber has at least two points. Injectivity forces the output coefficient \(e\) to be one throughout. The moved addresses are therefore whole fibers, each a coset of \(U^\perp\). A two-point support forces \(U^\perp=\langle z\rangle\). This argument transfers the [minimum-reference obstruction](gram.md) to reversible programs.

**Construction.** From now on \(U=z^\perp\). Write \(U=L\oplus\langle z\rangle\) with \(L\) nondegenerate, and choose \(p,q\in L\) with \(B(p,q)=1\). Define
\[
 m(x)=[\rho(x)=\rho(a)],\qquad P_f(x,y)=(x,y+f(x)).
\]
The desired action is \(x\mapsto x+m(x)z\). The function \(m\) is used in the proof to describe a circuit. It is never provided as an instruction.

We have \(P_x,P_u\) directly. Products of translations add their subscripts. Conjugating \(P_f\) by a flip on \(y\) of direction \(v=x\) or \(v=u\in U\), then composing with \(P_f\), gives
\[
 P_{J_v f},\qquad J_v f=B(f,v)v.
\]
For a bit \(c=c(x)\), applying \(J_u\) then \(J_x\) to \(cx\) gives \(c B(x,u)x\), by idempotence of the bit. Adding the old subscript gives the complemented literal instead. Starting with \(P_x\), multiply in this way by the \(d-1\) matching literals on a basis of \(U\). This gives \(P_{mx}\). If \(B(a,p)=1\), a last \(J_p\) gives \(P_{mp}\). Otherwise compile for \(a+q\) and conjugate by \(x\gets x+q\). This again gives \(P_{mp}\).

For the last step use the affine shear
\[
 A(x,y)=(x+B(y,q)z,y).
\]
To implement it, reverse the roles in the translation construction, obtaining the increment \(B(y,q)q\) by \(J_q\) on \(y\). Conjugating this increment on the target by \(T_{p+z}T_p\) replaces \(q\) by \(q+z\). Adding both increments gives the shear. It preserves \(\rho(x)\) since \(z\in U^\perp\). Write \([G,H]=GHG^{-1}H^{-1}\) with rightmost maps acting first. Then
\[
 [A,P_{mp}](x,y)=(x+m(x)z,y).
\]
Indeed both occurrences of \(m\) agree and the two shear increments differ by \(mB(p,q)z\). No value of \(y\) was assumed. This proves sufficiency. In the exceptional dimension \(d=2\) the swap itself is \(T_z\) or its translate by \(z\), so no borrower is needed.

## The Exposure Theorem

In **every** correct one-borrower implementation at minimum reference dimension, the two swapped starts with the same \(y\) give equal comparison bits throughout the run if and only if \(y\in U\). If \(y\notin U\) even the **first** live flip distinguishes them.

For \(y\in U\), treat its initial value as another reference. The preceding induction shows that all comparisons depend only on \(\rho(x)\), even comparisons one could have made but did not execute.

For \(y\notin U\), until the first live flip the differences of corresponding wires are \(\alpha_i z\). Let \(k_i=B(z,r_i)\) be the same on both runs. Initially \(\alpha=(1,0)\), \(k=(B(z,a),B(z,y))\). Fixed operations preserve both columns. Each register addition performs the same row addition on both. Thus
\[
 \alpha_1 k_2+\alpha_2 k_1=B(z,y)=1.
\]
The left side is exactly the change in the comparison between the two registers. Some live flip must occur by the affine obstruction. This is a statement for identical initial borrower values in the two runs. It makes no assumption on averaging over an unknown distribution.

## The Linear Compiler Theorem

At the minimum stock and with one borrower, both the minimum live-flip count and the minimum total instruction count grow as \(\Theta(d)\). In particular the live count is at least \((d-2)/2\) and can be at most \(8192(d-1)\). The upper constant is a construction bound.

**Lower bound.** Set \(y=0\). Take a linear functional with value one on \(z\), solely to analyze the output. Applying it gives Boolean degree \(d-1\), since its nonlinear term is the indicator of a point on the \(d-1\) independent reading bits. In a backwards substitution through a live flip, each changed coordinate has the form \(r_i+s_i Q\) with the same quadratic bit \(Q=B(r,s)\). A monomial of degree \(j\) produces terms with at most \(j\) linear factors times at most one \(Q\), since \(Q^k=Q\) for positive \(k\). The degree grows by at most two. All other substitutions are affine. This gives the lower bound.

**Upper bound.** The elementary translation induction above may repeat a word exponentially often. We replace the construction of \(P_{mp}\). Choose paired basis vectors \(p_i,q_i\) of \(L\), \(0\le i<s=(d-2)/2\), with \(p=p_0,q=q_0\). Pairings between different pairs vanish. Use these \(2s\) vectors together with \(p_0+z\) as the reading basis of \(U\). The programmer selects each literal or its complement from the desired address. All controlled maps below are implemented by words and leave \(x\) unchanged when complete.

**Moving a fixed pair.** Any ordered independent pair in \(L\) can be carried to any other with the same pairing by at most four fixed flips. To send \(v\) to \(w\) when they pair to one use \(T_{v+w}\). For distinct orthogonal vectors go through a vector pairing to one with both, which exists by nondegeneracy. After the first vector has been placed at \(c\), the second move must fix \(c\). The direct flip does so since \(B(c,v)=B(c,w)\). In the two-flip case choose the intermediate vector \(h\) also satisfying \(B(c,h)=B(c,v)\). The three linear requirements are consistent by independence unless \(c=v+w\), in which case the last equation follows from the other two. Equal vectors need no move.

**One literal.** Assume \(s\ge2\). For a reading vector \(u\) let \(\lambda=B(x,u)\). Pick a different basis pair \(v,t\) in \(L\) orthogonal to \(u\). On the borrower put \(G=(T_xT_u)^2\). If \(\lambda=0\) the factors commute and \(G=1\). Otherwise the two flips act as two distinct transpositions of the three nonzero vectors in their plane and fix its perpendicular, so \(G^3=1\). With \(\beta=B(x,v)\), the vectors \(Gv,G^{-1}v\) both equal \(v\) unless \(\lambda\beta=1\), when they are \(v+x\) and \(v+x+u\) in some order. This follows by applying the two flips. In the latter case the two vectors pair to one and sum to \(u\). Hence
\[
 T_{Gv}T_{G^{-1}v}T_{Gv}T_v=(T_uT_v)^{\lambda\beta}.
\]
Here \(T_{Gv}=GT_vG^{-1}\) by preservation of the pairing. Substituting and using \(G^3=1\) leaves four copies of \(G\) or \(G^{-1}\), eight live flips. Repeat with \(x\) translated by \(t\) and undo the translation. Only \(\beta\) has been complemented, yielding \((T_uT_v)^\lambda\) in sixteen live flips.

For \(u=p_0+z\), conjugate by \(T_{q_0+z}T_{q_0}\) to replace \(u\) by \(p_0\) while fixing \(v\). Fixed pair moves now give any product \(T_aT_b\) on independent orthogonal vectors in \(L\), controlled on this literal. Multiplication by the unconditional product complements the control. For a pair with \(B(a,b)=1\), use \(T_aT_r\) and \(T_rT_b\) with a nonzero common perpendicular \(r\in L\). This costs 32 live flips.

**A block of literals.** For \(2\le k\le s-1\), use the \(q_i\)-coefficients \(y_i\) of the borrower. The elementary operation \(E_{ij}\) adds \(y_i\) to \(y_j\) and acts by the inverse transpose on the \(p_i\)-coefficients. Its formula is
\[
 E_{ij}=T_{p_i}T_{q_j}T_{p_i+q_j}\qquad(i\ne j).
\]
It fixes \(L^\perp\). In a three-dimensional totally isotropic subspace the product of the seven nonzero flips is the identity. They commute and the sum of their increments vanishes because each matrix entry is a polynomial of degree at most two in three binary coordinates, zero at the origin. Extend \(\langle p_i,q_j\rangle\) by a third perpendicular basis vector from a different pair. The other four flips in this three-space therefore implement \(E_{ij}\). Grouping them into two orthogonal products gives a one-literal controlled \(E_{ij}\) in 32 live flips.

Let \(D_i\) apply \(E_{i-1,i}\) on literal \(\lambda_i\), \(1\le i\le k\). Apply \(D_2,\ldots,D_{k-1}\) in order to define \(P\), allowing the empty word. Then \(V=PD_1P^{-1}\) adds
\[
 y_0\lambda_1\cdots\lambda_j\quad\text{to }y_j,\qquad 1\le j<k .
\]
This follows by transporting the increment of \(D_1\) along the chain. Thus \([D_k,V]\) is \(E_{0k}\) controlled on the full product. All other changes on the chosen coordinates cancel and the partner coordinates carry exactly the inverse transpose, since this rule respects composition. No intermediate bit needed to start at zero.

Let \(E\) denote that conditional result. Then \(S=[E,T_{q_0}]\) is the conditional \(T_{q_0+q_k}T_{q_0}\). Multiply \(S\) by the inverse of its conjugate under \(T_{p_k+q_k}\). The two central factors cancel, leaving the conditional paired product \(T_{q_0+q_k}T_{q_0+p_k}\). Fixed pair moves put it into the standard form \(R=T_pT_q\). The chain commutator used \(4k-4\) literal-controlled elementary operations and this conversion uses it four times. The cost is at most \(512k\) live flips, also valid for the direct single-literal case.

**Assembling the blocks.** Conditional paired products can be combined by a commutator. Take \((a_1,a_2,a_3,a_4)=(p_0,q_0,p_0+p_1,q_1)\). They pair to one exactly at adjacent positions. Conjugate the two conditional products to \(A_1=T_{a_1}T_{a_2}\) and \(A_2=T_{a_3}T_{a_4}\). When both are active,
\[
 [A_1,A_2]=T_{a_1+a_2+a_3}T_{a_3}.
\]
Indeed \(A_1\) sends \(a_3\) to \(a_1+a_2+a_3\) and fixes \(a_4\). Otherwise the commutator is the identity. The resulting pair has pairing one, so we can return to \(R\).

For \(s\ge3\), split the \(2s+1\) literals into at most four blocks of size at most \(s-1\). A balanced tree of depth at most two uses each block at most four times. This gives \(R^{m(x)}\) on the borrower. Its commutator with translation by \(q\) gives \(P_{mp}\) since \(Rq=q+p\). The final shear commutator finishes the swap. These two commutators multiply the live cost by four, giving \(4\cdot4\cdot512(d-1)\). Every component uses boundedly many fixed instructions per elementary operation, so the total is also linear. For \(s=2\) use five singleton blocks at depth three, costing at most \(4\cdot8\cdot32\cdot5\). For \(s=1\) the original translation induction has at most \(5t+2\) live flips after adjoining a literal to a word with \(t\), starting at zero. Three steps and the two final doublings cost at most 248.

## The Private Borrowing Theorem

Keep \(U=z^\perp\). If **the comparison bits actually used by the instructions** must agree on the two swapped starts for every common choice of arbitrary borrowers, the exact minimum rises to **two** borrowed registers. The instruction count remains \(\Theta(d)\). This differs from making every potential comparison silent. For instance, the initial comparison with any borrower outside \(U\) would already distinguish the endpoints.

Necessity is the Exposure Theorem. For sufficiency use \(y,w\) as borrowers. A shift of \(w\) by \(\lambda(x)q\) for any chosen literal is affine. For a direction \(u\) in our reading basis, first obtain \(B(x,u)u\) as a translation of \(w\) by the fixed \(J_u\) construction. Conjugate the target by fixed flips sending \(u\) to \(q\), using the preceding pair moves or first removing the \(z\) component. Add \(q\) for a complemented literal. All comparisons in these shifts are against fixed references. During such a shift the two runs differ only by multiples of \(z\) on each wire, and at completion only \(x\) differs.

Take \(d\ge6\). Every nonlinear part of the linear compiler starts with orthogonal products \(D=T_aT_b\) on \(y\) controlled on a single literal. Replace each by the following procedure. Execute \(D^{B(w,p)}\) by the ordinary one-literal word with \(w\) in place of \(x\). Shift \(w\) by \(\lambda(x)q\), execute that same word, and undo the shift. Since \(D^2=1\) the result is
\[
 D^{B(w,p)+B(w+\lambda(x)q,p)}=D^{\lambda(x)} .
\]
Each replacement has bounded cost. All live comparisons now occur between borrowers agreeing across the two runs. The final shear uses only fixed comparisons and returns the difference of the two data inputs to \(z\). This proves equality of the entire executed transcript.

For \(d=4\), suppose we can translate \(w\) by \(c(x)p\), beginning with \(c=1\). Translate \(y\) by
\[
 f(w)=B(w,p)B(w,q)p .
\]
This word uses \(P_w\) on \(y\), then \(J_p,J_w,J_q\) on its subscript, and a fixed flip interchanging \(q,p\). Take the double commutator with the two translations of \(w\) by \(c(x)p\) and \(\lambda(x)q\). Its increment on \(y\) is
\[
 f(w)+f(w+cp)+f(w+\lambda q)+f(w+cp+\lambda q)=c\lambda p .
\]
The register \(w\) returns to its original value and the only change in \(y\) is this increment. Interchanging their roles in the next word permits repetition through all three literals. At every completed shift, the borrowers agree across the two runs, and the live comparisons within the finite difference are between agreeing borrowers. This yields the same private \(P_{mp}\) and hence the swap.

## Replay

[The compiler](borrow.py) emits the primitive words and [the log](borrow.log) records their checks. The numerical examples use one fixed direction \(z\) and several endpoint masks. The proofs cover every direction. The counts in the log are construction costs.

Run `python3 -B borrow.py` with Python 3.9 or later. It compares packed truth tables over the binary symplectic coordinates used in the proof. With one borrower it executes complete words on every input and borrower value for eight masks at dimension four and four masks each at six and eight. At dimension ten it checks the translation and shear separately on every input with the borrower zero or a basis vector. This covers those four masks on arbitrary borrowers because each segment is affine in the borrower for fixed input. The first live comparison is checked on all borrowers for one selected pair in each dimension.

The two-borrower replay uses one mask per dimension. It checks the full three-register truth table at dimension four and six choices of borrower values per input at the larger dimensions. Separately, it compares **every executed comparison bit** between the two endpoint runs, using every pair of initial borrowers at dimensions four and six, then 256 and 1024 deterministic samples at dimensions eight and ten. The general claims rest on the proofs above.
