# Must charge preserve its own population?

**No.** A closed reversible interaction preserves the recoverability of its inputs. The distribution seen by an observer who follows just the target can change. The result depends on how the next controller is obtained.

The main result here is a long-run classification. Draw two independent charges from the current population, let one turn the other, and repeat using the new target law. For full initial support the system approaches the uniform law if finite. If infinite, the largest probability goes to zero. No stationarity premise enters this classification.

## Setting and provenance

We continue the binary comparison construction in [the preceding study](../charge-finitude/README.md). Charge and otherness motivate the problem. The XOR completion of reports, identification of coincident profiles, binary symmetric zero-diagonal comparison and the reversible turn rule are the working mathematical model. Probability, independence, a protocol for reusing controllers, and the choice to track a marginal are extra inputs. We impose no dimensional cutoff.

Let \(V\ne0\) have a nondegenerate alternating form \(B\) over \(\mathbb F_2\). Write \(D=V\setminus\{0\}\). Active labels act by
\[
 T_q x=x+B(x,q)q.
\]
Each turn fixes its own label, is an involution, preserves \(B\), and satisfies \(T_{T_qv}=T_qT_vT_q\). For \(B(x,y)=1\), \(T_{x+y}x=y\). Any two active labels have a common positive neighbor because the two nonzero functionals either agree or are linearly independent. Hence two turns suffice to connect any two active labels. These algebraic facts are in [Transvection.lean](Transvection.lean), [Cone.lean](Cone.lean) and [Action.lean](Action.lean).

All population claims below are discrete. Every active label initially has positive probability, allowing a countably infinite population. In the Lean files a probability law is extended by zero at \(0\). The results concern selectable charge labels. They leave physical space, total energy and gravitational dynamics undetermined.

## The Retained Controller Theorem

For the closed joint operation \(F(x,q)=(T_qx,q)\), \(F^2=I\). Thus reusing the very same controller restores the entire joint law on the second turn, from any initial law. The comparison \(B(T_qx,q)=B(x,q)\) is also unchanged.

On a single binary plane, the three active charges \(A,B,C\) compare positively in every distinct pair. Starting with independent identical probabilities \((a,b,c)\), one step gives the target law
\[
 (a^2+2bc,\ b^2+2ca,\ c^2+2ab).
\]
The case \((.60,.30,.10)\) gives \((.42,.21,.37)\). All labels remain accessible. Independence at the input, reversibility, identical sampling and preservation of the comparison all hold and one-step statistical persistence fails. Reusing the controller gives the original law. Drawing a new independent pair from the new population gives \((.3318,.3549,.3133)\) on step two.

Open [the interactive joint distribution](turns.html) to switch between the protocols. Bars represent the target and controller immediately after each interaction, with the initial product at turn zero. The line gives the chance that two independent targets sampled from the displayed marginal match.

## The Redrawing Theorem

At generation \(n\) take \(X,Q\) independently from \(w_n\), and let \(w_{n+1}\) be the law of \(T_QX\). Thus
\[
 w_{n+1}(x)=\sum_{q\in D}w_n(q)\,w_n(T_qx).
\]
The weights in this averaging operator evolve with the state. Full support persists since \(w_{n+1}(x)\ge w_n(x)^2\).

For a finite \(D\), \(w_n\to \mathrm{Uniform}(D)\). For an infinite \(D\),
\[
 \boxed{\lim_{n\to\infty}\sup_{x\in D}w_n(x)=0.}
\]
In the infinite case even a moving set of at most \(k\) labels has asymptotically zero mass, for each fixed \(k\). The total probability remains one throughout. There is no limiting uniform probability on a countably infinite set.

The update can be realized for any finite depth \(n\) starting with \(2^n\) independent labels, pairing them, retaining every controller as a record and passing each target to the next layer. Different branches use disjoint inputs and yield independent targets. This entire circuit is invertible by replaying the layers backwards. The observation concerns one surviving output. No independence is asserted for a recycled pair, and the exponentially many inputs in this construction carry a real resource cost.

### Proof

**1. A cut cannot lose its crossing controllers too quickly.** Fix a set \(H\subset D\). Write \(R=\{q:T_qH\ne H\}\) and \(r_n=w_n(R)\). If \(q\notin R\), conjugation gives
\[
 v\in R\quad\Longleftrightarrow\quad T_qv\in R .
\]
Consequently independent sampling gives \(r_{n+1}\ge(1-r_n)r_n\). If \(H\) is nonempty and proper, transitivity makes \(R\ne\varnothing\), hence every \(r_n>0\). Then \(\sum_n r_n=\infty\). Otherwise choose a tail with sum below one half. The product of the factors \(1-r_n\) on each finite stretch of this tail is at least one minus the tail sum. Thus every later \(r_n\) is bounded below by half the first tail value, a contradiction.

**2. A persistent positive peak would create a fixed high-probability set.** Let \(S_n(k)\) be the sum of the largest \(k\) masses, padding by zeros as necessary. A discrete probability has a largest atom, and successively removing largest atoms realizes every such sum. Each \(S_n(k)\) decreases weakly because a mixture of permutations cannot increase the mass achievable on \(k\) labels. Write \(L=\lim_n S_n(1)\).

Assume \(L>0\). Choose the largest \(k\) with \(\lim_n S_n(k)=kL\). It exists since \(k=1\) works and \(S_n(k)\le1\). The top \(k\) atoms all tend in value to \(L\). The next atom tends to a value strictly below \(L\). Thus from some time on the set \(H_n\) of top \(k\) labels is unambiguous, each member has mass at least \(L/2\), and any other \(k\)-set has mass at most \(S_n(k)-g\) for some fixed \(g>0\).

If \(x\in H_n\setminus H_{n+1}\), the preimage \(T_x^{-1}H_{n+1}\) misses \(x\), since \(T_xx=x\). Its mass is at most \(S_n(k)-g\). All other preimages have mass at most \(S_n(k)\). Controller \(x\) alone therefore forces
\[
 S_n(k)-S_{n+1}(k)\ge w_n(x)g\ge Lg/2.
\]
This cannot keep happening in a convergent sequence. The high set is eventually fixed, say \(H\).

**3. A fixed high set must be the whole population.** Every crossing controller now costs at least \(g\) in the conditional mass of \(H\), so
\[
 w_n(H)-w_{n+1}(H)\ge g r_n .
\]
If \(H\) were proper, step 1 would make the total decrease infinite. Thus \(D=H\) is finite and every mass tends to \(L=1/|D|\). Conversely a finite population always has peak at least \(1/|D|\). This proves both alternatives.

The Lean proof implements the same reasoning with approximate maximizing sets. This avoids a sorting assumption on the infinite space. See [Flow.lean](Flow.lean), [Peak.lean](Peak.lean), [Limit.lean](Limit.lean), [Dichotomy.lean](Dichotomy.lean) and [FiniteLaw.lean](FiniteLaw.lean).

## The Return Theorem

Let \(C_n=\sum_x w_n(x)^2\) measure the chance of two independent targets matching. Since \(C_n\le\sup_x w_n(x)\), the redrawing theorem gives
\[
 \lim_n C_n =
 \begin{cases}1/|D|& |D|<\infty,\\0& |D|=\infty.\end{cases}
\]
The same limit holds for matching a fixed independent original draw, \(\sum_x w_0(x)w_n(x)\). Thus it is enough for **one** fixed label to have positive probability bounded away from zero along an unbounded subsequence. Exact stationarity, a uniform probability floor on all labels and a prescribed finite dimension are unnecessary. This is a criterion for finitude, with no premise that a return must occur.

## The Spectator Theorem

Take three independent labels \(X,Q,Z\) from the same full-support law \(w\). One observable, the equality of the target with a spectator, satisfies
\[
 \Pr[X=Z]-\Pr[T_Q X=Z]
 =\tfrac12\sum_q w(q)\sum_x \big(w(x)-w(T_qx)\big)^2 .
\]
Expand the square and use the fact that \(T_q\) permutes the labels. All terms are summable, since the squared distance between probability vectors is bounded by two. Equality forces \(w\) invariant under every active turn, hence constant by transitivity. This is possible exactly for the uniform law on a finite active set. The spectator stays untouched. This comparison uses equality of labels, equivalently agreement of all comparison profiles. Merely preserving \(B(X,Q)\) tells us nothing about this loss. Exact equality here is a statement of probabilities, beyond what finite sampling can certify.

## The Shared Choice Theorem

Even joint stationarity under every internal pair update, exchange symmetry of arbitrarily many copies, and positive probability for every finite input tuple are compatible with infinitely many active labels.

Take a countable direct sum of binary planes. Draw \(J\ge1\) with probabilities \(2^{-j}\). Conditional on \(J=j\), take arbitrarily many independent labels, each uniformly distributed on the \(4^j-1\) active labels of the first \(j\) planes. Any finite tuple fits in a sufficiently large block and has positive probability. A controlled turn of any two coordinates permutes that block's product sample space. Every finite composition of such controlled turns and coordinate swaps preserves the joint law. Averaging over \(J\) preserves this invariance. The common choice of \(J\) induces dependence among the labels.

For any fixed number \(r\) of copies, even approximate independence in total variation does not suffice. Put probability \(1-h\) on a fixed block and probability \(h\) on the original mixing law. The joint distribution is within \(h\) of the fixed block product. The product of its marginals is within \(rh\) of that same product by coupling each coordinate. The distance is at most \((r+1)h\). Full support and exact joint invariance survive for every \(h>0\).

## The Bounded Dependence Theorem

For a jointly invariant pair with equal full-support marginals \(w\), let \(J(x,q)\) denote the joint mass. Suppose some constants \(0<c\le C<\infty\) satisfy
\[
 c\,w(x)w(q)\le J(x,q)\le C\,w(x)w(q)
\]
for every active pair. Exact independence corresponds to \(c=C=1\). Invariance under the joint turn gives
\[
 c\,w(x)w(q)\le J(T_qx,q)\le C\,w(T_qx)w(q).
\]
Cancel \(w(q)>0\) and compose at most two turns. Then \(w(y)\ge(c/C)^2 w(x)\) for every active \(x,y\). Fixing one positive atom makes the population finite. [Joint.lean](Joint.lean) verifies this result. The shared-choice example evades it through uncontrolled relative dependence on rare events.

## What has been established

| Question | Result |
|---|---|
| Does the bare comparison rule select a probability law or controller protocol? | No. The same algebra admits all the protocols above. |
| Do reversible turns force marginal stationarity? | Refuted on three labels. |
| Does arbitrary repetition with independent redrawing force a limiting uniform probability? | Exactly in finite systems under full support. |
| Does one recurring label suffice under that protocol? | Yes, with a positive limsup of its probability. |
| Does complete joint stationarity with every finite tuple accessible force finite capacity? | Refuted by the shared choice construction. |
| Can bounded relative dependence replace independence under joint invariance? | Yes. |
| Does charge and otherness force recurrence or the required bound on dependence? | No in this model. Both have explicit counterexamples. |

## Reproduction

Run `./check.sh /path/to/obelisk-v6` with a built checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`, Lean 4.36.0 and the dependencies of the existing Obelisk bridge. Run `python3 -B verify.py` for exact finite checks. This folder contains four copied foundational modules and seven new modules. [Lean log](check.log) · [Finite checks](verify.log)

The Lean process structure explicitly assumes a sequence of full-support normalized discrete laws satisfying the independent event update. Its finite and infinite limit proofs are conditional on that definition. The update defines such a process by elementary independent sampling and the self-loop inequality above. The procedural realization, spectator and return identities, correlated mixture and finite examples are mathematical arguments in this note. The separate finite enumeration checks the three-charge example, the spectator identity, all 32,766 nontrivial cuts for one 15-label law and a finite correlated mixture. These calculations do not substitute for the general proofs.
