# How far can two participants reverse an encounter?

Charge and otherness alone specify no clock, propagation law, or budget. We test necessity inside a reversible binary comparison model. Even with this much extra structure, growth can fail, reverse, or be fully controlled.

## The Single Pulse Theorem

Let V be a vector space over the two-element field with nondegenerate alternating pairing B. A turn about q sends x to

$$T_q x=x+B(x,q)q.$$

It preserves B by expansion and squares to the identity. Compare two histories F and G by the rank of F−G. This measures the dimension of the changes obtained by varying the initial state. For a nonzero q and any common invertible linear evolution U, the two histories $U^nT_q$ and $U^n$ differ by rank one at every n. Indeed, their difference has image spanned by $U^n q$. It can have many nonzero coordinates. All depend on the same bit.

This distinction matters for an internal observer. In a fixed context, two possible values of a single flag give at most two possible output records under deterministic dynamics. The ranks below count how many different input coordinates the flag can cause to matter across contexts. They do not count independent bits created by that flag.

## The Sharp Reversal Cost Theorem

Write $D=T_{a_{n-1}}\cdots T_{a_0}$ for a sequence with independent axes, and S for their span. The turns need not commute. Each displacement lies in S. A final displacement of zero requires every coefficient in the sum of successive displacements to vanish by independence. Thus no intermediate turn fired. Conversely an input orthogonal to every axis remains fixed. Hence

$$\ker(D-I)=S^\perp,\qquad \operatorname{im}(D-I)=S.$$

For the second equality the n functionals $B(-,a_j)$ are independent by nondegeneracy. Their joint map is onto the binary n-space since a proper image would have a nonzero annihilating functional. Thus the kernel has codimension n even for infinite V.

If a fixed correction word C of k turns satisfies CD=I, then $(I-C)D=D-I$. The correction axes must therefore span a space containing S. In particular k is at least n. The reversed list attains n. If every turn about every vector in a control subspace W is accessible, universal reversal is possible exactly when S is contained in W.

This concerns one word working for every unknown input. For one known pair of nonzero states x,y with unrestricted axes, one turn about x+y suffices if B(x,y)=1. For distinct orthogonal x,y choose z pairing to one with both by independence, then go via z in two turns. The zero state is fixed throughout. A controller able to inspect the entire state and select arbitrary axes has a different task.

## The Exact Recovery Fraction Theorem

For a uniform input on finite V and arbitrary choices of at most k axes in a single fixed sequence,

$$\max_C\Pr[CDx=x]=2^{-\max(0,n-k)}.$$

Indeed a linear map fixes a fraction two to the negative rank of its difference from the identity. From $D-I=(CD-I)-(C-I)D$ that rank for CD is at least n−k. Undoing the last min(k,n) turns leaves an independent prefix and attains equality.

For infinite V use uniform input on a finite subspace realizing all n pairing patterns, obtained by spanning preimages of the n unit vectors. The same rank argument restricted to that domain and the same prefix prove equality. More generally the displacement is uniform on S for uniform pairing patterns. Even an adaptive controller confined to one fixed k-dimensional W can restore only inputs whose displacement lies in W, a fraction at most $2^{\dim(S\cap W)-n}$. No uniform distribution on infinite V is assumed.

## The Nonreturn Theorem

A persistent encounter flag selects the active step $UT_q$ instead of the passive step U, where U preserves B and is invertible. This is an extra dynamical hypothesis. For instance retain a binary comparison e of two unchanged charges and update the remaining state by $(e,x)\mapsto(e,UT_q^e x)$. This is reversible and compares the two conditional evolutions. The flag itself is outside the target of the correction calculation.

In coordinates moving with the passive evolution,

$$D_n=U^{-n}(UT_q)^n=T_{U^{-(n-1)}q}\cdots T_{U^{-1}q}T_q.$$

Conjugating the next turn by $U^n$ proves the formula inductively. If the entire inverse orbit never repeats, every finite prefix is independent. Otherwise the first dependent term belongs to the span of its predecessors. That span is invariant under $U^{-1}$ and finite as a set, forcing repetition. Consequently the response rank and minimum universal correction length both equal n. Distinctness through a finite observation window alone does not establish this hypothesis.

With k(n) available corrective turns the unavoidable residual rank is at least max(0,n−k(n)), sharp for unrestricted axes. The deficit diverges exactly when n−k(n) tends to infinity in that model. Two participants need not have a fixed budget. With free drift and inverse drift, even a single available turn can be conjugated to reach the whole orbit. The cost counts effective turns in a common frame. It does not assign a duration, energy, or qubit cost to a turn.

## The Returning Record Theorem

Take the direct sum of binary planes with bases $e_j,f_j$, with only cross pairings $B(e_j,f_k)=\delta_{jk}$ and their reverses nonzero. Shift both bases by one each step and take $q=e_0$. On the integer line the successive turns toggle the $e_{-j}$ coefficient according to the input $f_{-j}$ coefficient. Every step accesses another independent coordinate. Each individual finite-support input still has only finitely many such hits.

On a ring of six planes the turns commute and a second visit cancels each first visit. For 0 through 12 steps the rank is min(n,12−n), repeating every 12 steps. The uncancelled axes are independent, so the same formula gives exact reversal cost. More generally on finite binary V both updates are permutations of finite order, so some common positive power returns both to identity.

## The Time Reflection Theorem

For any invertible linear updates L,M,

$$L^{-n}-M^{-n}=L^{-n}(M^n-L^n)M^{-n}.$$

The forward and backward ranks are equal. Linear growth away from a common preparation can occur on both sides. A physical arrow requires an explanation of the asymmetric preparation or access to controls. This model permits a growing burden for a restricted observer and supplies no universal time orientation.

## Verification

- Growth.lean and Orbit.lean prove the displacement and fixed-point arguments, finite-dimensional necessary control span and length bound, turn ordering, conjugation formula, and nonrepetition implication for finite prefixes. BlockDeletion.lean and Transvection.lean are supporting modules from the third-charge study.
- Run `bash check.sh /path/to/built/obelisk-v6` using the recorded Lean environment in check.log. The probability, rank symmetry and physical interpretation are paper arguments above.
- Run `python3 verify.py` for exact finite checks, including 22,905 ordered independent lists in dimension four. See verify.log for the results.
- Open growth.html locally. The blocks show dimensions of responses across inputs. Their depth is for legibility. The horizontal axis counts updates. The percentage assumes uniformly varied pairing patterns and one fixed correction sequence. The two shift examples use the same drift locally and different boundary conditions.

