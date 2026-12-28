# Must the surviving charges keep their state?

**No, for an unrestricted physical intervention. Yes, for a deterministic operation confined to the group being removed.** There is a sharper answer for the opposite-charge code. Even a collective device can be certified, and one can derive the geometric consequence without certifying its full output.

## The Local Discard Theorem

Forgetting a group is restriction to the questions asked of the other group. In finite-dimensional tensor-product quantum mechanics the density operator representing that restriction is the partial trace. This definition makes no dynamical claim.

An actual operation confined to the removed group \(P\), with all outcomes pooled, has Kraus operators \(A_j\otimes I_Q\) with \(\sum_j A_j^\dagger A_j=I_P\). For every surviving effect \(F\),
\[
 \sum_j (A_j^\dagger\otimes I)(I\otimes F)(A_j\otimes I)=I\otimes F.
\]
Thus all surviving probabilities, hence the entire marginal, agree even on entangled inputs. Exchange the roles to obtain the other direction. This requires operational access to both local processes. One operation never licenses its mirror merely through algebra. Conditioning on which outcome occurred invalidates the sum. Allowing an interaction before discarding invalidates the tensor product. For related distinctions see [Beckman et al.](https://arxiv.org/abs/quant-ph/0102043).

Already a swap before discarding one of the two opposite charges reverses the surviving sign on definite inputs, preserves total charge and respects simultaneous reversal. The next counterexample also passes every definite-word test.

## The Outlet Theorem

Take the previous [neutral sector](../neutral-records/README.md) of \(n\ge1\) addressable pairs. Write \(s_i=\pm1\) for the signs in the group being removed. The basis of the joint code is
\[
 |s\rangle_P|-s\rangle_Q.
\]
The true survivor of a density matrix \(\rho\), written in route coordinates, is \(\sum_s\rho_{ss}|-s\rangle\langle-s|\). This uses orthogonal sign states with no extra internal degrees of freedom in the retained code.

Require the **calibration** that each definite input word leaves the correct pure surviving word. Model the device with an isometry and include all discarded systems, records and purified randomness in an outlet \(E\). Since a pure marginal forces a product vector, calibration implies
\[
 V|s,-s\rangle=|-s\rangle|e_s\rangle,\qquad \|e_s\|=1 .
\]
This formula allows arbitrary collective interactions. It is an isometry for every such list of normalized vectors because the survivor words are orthogonal. On the code the resulting channel is
\[
 \mathcal R(\rho)=
 \sum_{s,t}\rho_{st}\langle e_t|e_s\rangle|-s\rangle\langle-t|.
\]
This is a correlation-matrix or Schur channel in relabeled coordinates, as in [Levick, Kribs and Pereira](https://arxiv.org/abs/1709.01752). The following requirements are equivalent.

1. Every input gives its true surviving marginal.
2. Distinct removed words leave orthogonal outlet states.
3. The entire removed word is perfectly readable from the outlet.
4. The uniform positive superposition of all route words gives the maximally mixed survivor.

The formula proves 1, 2 and 4 equivalent because every entry of that test input is nonzero. Orthogonal states admit a distinguishing measurement. Conversely a perfect distinguishing effect acts as identity on its accepted vector and zero on the others, proving orthogonality. In particular the outlet needs at least \(2^n\) dimensions for exact universal preservation on this code. That bound concerns a purification of the discarded information. No observer has to read it. [Elementary.lean](Elementary.lean) proves the entrywise criterion and one-input test.

This is the precise additional requirement beyond classical calibration. All distinctions have to survive **somewhere outside the returned group**, even if they are inaccessible in practice.

## The Balanced Reversal Theorem

Suppose sharp additive charge is conserved with a fixed initial apparatus charge. Calibration forces the outlet to carry the removed signed charge \(Q(s)=\sum_i s_i\), up to a common offset. Indeed the input has total zero and the survivor has charge \(-Q(s)\). Distinct eigenvalues label orthogonal outlet subspaces. Also suppose the outlet retains every internal comparison, equivalently \(s_1s_i\) for \(i>1\). This retention is an added physical condition. The existence of comparisons before an operation does not ensure they survive it.

The report \(r(s)=(Q(s),(s_1s_i)_{i>1})\) satisfies
\[
 \boxed{r(s)=r(t)\iff t=s\ \text{or}\ (t=-s\ \text{and}\ Q(s)=0).}
\]
Comparisons force identical or opposite signs throughout. Reversal negates total charge, so the second case is possible exactly at zero. This proof uses binary opposites and the signed additive charge convention. The conclusion applies symmetrically whichever group is removed.

* Odd \(n\) forces exact marginal preservation under these hypotheses. For one pair, conservation and calibration alone suffice.
* Even \(n\) leaves \(\binom n{n/2}/2\) ambiguous two-word classes. The outlet might distinguish each class internally, but the report does not require it.
* One additional sign bit, the sign of the charge on any fixed odd subset, separates all of them. A single chosen leg works. The odd subtotal itself can replace the total for injectivity. No function of additional internal comparisons can resolve a simultaneous reversal.

[Outlet.lean](Outlet.lean) checks the collision condition, the odd cases and the smallest failure.

### Sharp counterexample

Use \(n=2\), \(s=(+,-)\), \(t=(-,+)\). For **every** word take \(e_w=|r(w)\rangle\) with orthogonal vectors for distinct reports. This is a deterministic quantum channel, charge conserving on the code, with a reversal action on the outlet negating the charge field. It is a joint intervention. It cannot be implemented by operations confined to the removed group.

The two inputs
\[
 |\Psi_\pm\rangle=\frac{|s,-s\rangle\pm|t,-t\rangle}{\sqrt2}
\]
have the same true surviving marginal \(I_2/2\) on the balanced two-word subspace. But \(r(s)=r(t)\), so the returned states are \((|-s\rangle\pm|-t\rangle)/\sqrt2\). A charge-conserving, reversal-invariant exchange between the two surviving words has mean zero before removal and means \(+1,-1\) afterwards. Every individual sign and every diagonal charge statistic survives unchanged.

These two possible devices can have exactly the same **readable report**. One carries an additional orthogonal record of the words into the environment. The other uses just the report. Their behaviors on coherent inputs differ.

## The Half-Distance Theorem

Under calibration and sharp retention of the report, set \(c_s=\langle e_{-s}|e_s\rangle\) for balanced words. Each ambiguous class contributes a two-by-two Hermitian difference with zero diagonal and off-diagonal \(\rho_{s,-s}c_s\). Consequently the exact worst-case trace distance to the true marginal is
\[
 \boxed{\sup_\rho \tfrac12\|\mathcal R(\rho)-\mathrm{Tr}_P(\rho)\|_1
       =\tfrac12\max_{s:Q(s)=0}|c_s|.}
\]
Here the route state is identified with its joint embedding and the empty maximum is zero. Sum the absolute off-diagonal magnitudes over unordered classes, then use \(|\rho_{s,-s}|\le(\rho_{ss}+\rho_{-s,-s})/2\). An equal superposition in a maximizing class attains equality. The two-pair example reaches \(1/2\). This is a state-distance result with no external reference in the optimization.

## The Separate Charge Theorem

For a positive construction, remove one leg at a time. Require only that on each definite input the remaining word is left intact, that each step conserves charge with a fresh sharp-charge apparatus, and that released systems never interact again with the survivors. The devices may depend on all the surviving digits. There must be no uncontrolled side channel from earlier released records back to the surviving system.

At the first removed digit on which two words differ, charge conservation assigns distinct outlet eigenvalues to their records. Their cross term vanishes on discarding that outlet. Earlier steps may have already killed it. No subsequent step can restore a zero operator. Diagonal words remain correct by calibration. Upon finishing either bank this gives precisely its partner's true marginal. The product-overlap version is [separateLegs](Elementary.lean). The same argument works with more general irreversible stages whenever the first differing record is exported and never returned.

This eliminates a postulate of full quantum marginal preservation in favor of definite-case calibration and independent charge transfer. The joint counterexample shows why allowing the device to pool and coherently erase those individual records changes the result.

## The Rotated Release Theorem

**The geometric consequence needs even less.** Suppose only one direction of single-leg release is available, together with the earlier half-turn symmetry. No assumption that the survivors have their true marginals is required. They may even be scrambled.

Take the earlier equal-energy beams \(p=(1,1/2,0,0)\), \(q=(1,0,1/2,0)\) and \(P(v)=vv^{\mathsf T}/v^0\). Write \(J(\rho)\) for the reproducible joint tensor response. The physical hypotheses are as follows.

1. For each index \(i\), a release of the \(p\) leg sends its sign to a sharp outlet. Let the remaining state be \(\mathcal E_i(\rho)\), excluding that outlet. All information capable of affecting the remaining response must be included in this state. Write the response as \(H_i(\mathcal E_i(\rho))\).
2. The three regular tangent contacts from the [packet model](../gravity-fusion/README.md) are available for this release. They give \(J(\rho)-H_i(\mathcal E_i(\rho))\in\mathrm{span}\{P(p)\}\). This follows from the constraints \(p^0D^{ij}=p^iD^{0j}\) and symmetry of the jump \(D\). It is a physical assumption to have the required interfaces.
3. The proper half-turn \(U:(x,y,z)\mapsto(y,x,-z)\) exchanges \(p,q\). The preparation family includes rotated trials and the response is covariant under this turn. Its action \(T\) on the route densities is involutive and commutes with forgetting a phase between opposite values of digit \(i\). Swapping the two banks sends each route to its complement and has this property.

Let \(D_i\) delete matrix entries between words differing at \(i\), equivalently average the identity and the sign phase flip at \(i\). The two sign sectors have orthogonal outlets, so
\[
 \mathcal E_i(\rho)=\mathcal E_i(D_i\rho).
\]
No calibration of the other outputs is used here. In an outlet basis resolving the sign, an amplitude for \(s\) and an amplitude for \(t\) with \(s_i\ne t_i\) cannot both be nonzero at the same outlet coordinate. This is [exported](Elementary.lean).

Subtract the two contact tests. Their remaining responses cancel, giving
\[
 J(\rho)-J(D_i\rho)\in\mathrm{span}\{P(p)\}.
\]
Repeat the same test on the rotated inputs, then rotate the tensor back. The **same difference** lies in \(\mathrm{span}\{P(q)\}\). Distinct velocities force the intersection to vanish. Iteration over the digits gives
\[
 \boxed{J(\rho)=J(\mathrm{diag}\,\rho).}
\]
This argument uses only alternative trials, never a sequence that physically removes an entire bank. It works on the dephasings of the state in question and their rotations. The full combined algebraic implication is [rotatedRelease](Directions.lean). It does not require affine response to eliminate coherence. Without the second direction or its symmetry substitute, a correction proportional to an exchange expectation times \(P(p)\) passes the first directional comparison.

If the definite-word responses have the common gain from the earlier Half-Turn Theorem and the response to diagonal mixtures is their mean, this yields
\[
 J(\rho)=J(0_{\rm vacuum})+\kappa n[P(p)+P(q)] .
\]
This is a statement about the chosen local source tensor. No law of motion, value of the coupling, free tidal field or experimental realization of the contacts has been obtained from the primitive. A Hilbert-space discard does not by itself implement a regular spacetime interface.

## Audit

[Lean replay](check.log) · [Finite checks](verify.log) · [Exact verification program](verify.py)

The package includes five unchanged dependencies from the previous studies and three new Lean modules. The replay checks the Boolean and integer classification, the entrywise criterion, the sharp outlet trace calculation, the independent product calculation and the tensor deduction through rotation. The physical readings, isometry argument, quantitative trace bound and laboratory interpretation are written proofs. The exact program enumerates reports through ten pairs, checks odd subsets through seven, constructs the two-pair isometry, tests reversal, charge, both exchange phases and their distances, and checks the single-leg matrix units and spatial turn. It is not a physics experiment.

Run `shasum -a 256 -c SHA256SUMS`, `./check.sh /path/to/built/obelisk-v6` and `python3 -B verify.py`. The logged environment uses Lean 4.36.0 in checkout `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` and SymPy 1.14. The external project links are background only.
