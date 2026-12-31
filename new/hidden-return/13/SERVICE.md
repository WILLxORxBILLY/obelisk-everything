# Appendix C · Three different kinds of return

## C1 · What the experiment can and cannot distinguish

**Theorem 13.5.** There are 16-point reversible devices with identical laws under every legal script of §1, even with all seven steps and both tail orientations, but with opposite deterministic parity at every date. An additional single sign after two distinct same-date signs distinguishes the two preparations with certainty. A different additional reading can reveal physical action within a sealed contact.

Fix $\sigma=\pm1$. Let X and Y be independent uniform triples $(A,C,B)=(a,c,\sigma ac)$ with $a,c$ independent fair signs. Wait exchanges X and Y. Read the first triple. Within the A contact either hold X or turn it by
$$ (a,c,b)\longmapsto(-a,c,-b) .$$
Both preserve its parity. Undo actually acts by the same map a second time. Use identity contacts and undos for the other names.

Every pair of distinct signs in a triple is uniform, as is every cross-register pair. Same-name comparisons at even delays agree, again independently of parity and implementation. At the requested ten positions all means vanish. This proves equal causal transcript laws by restriction to each legal branch. At entry, one or two individual signs cannot distinguish the parities. The triple product does. One trusted bit giving the product suffices under a menu permitting that joint function. A bit reporting $CB$ suffices with A. Either changes what the instrument may access.

To distinguish hold from turn, keep the entrance answer A and sample A inside the contact before undo, using a separately authorized nondisturbing tap. The product is $+1$ versus $-1$. One inner sample alone has a fair marginal. A sealed contact gives no such evidence even if the outside script can query arbitrarily many subsequently restored profiles. The transition from the inner state must still be undone. [Native contact](native/Contact.obl) implements the A toggle as two actual turns for the round trip and the B change by bit addition.

<!-- page -->

## C2 · What is sharp about sixteen

Require a fixed known parity relation on the underlying signs at each of the first two dates, as well as all ten zero means and the cross tail. At either date the parity and the fair independent pair A,C fix the uniform four-profile law. On that plane the constant and three coordinate functions form an orthogonal basis. All nine cross products between the dates have zero mean, including both AC directions by the finite tail argument. Thus expectation factors on a pair of bases and hence on all indicator products. Every one of the sixteen ordered profile pairs occurs with probability $1/16$. Determinism from a common start requires sixteen positive starts and at least sixteen physical points. C1 attains both. The lower bound uses the **parity promise**. Dropping it changes the realization question.

**Disclosed read errors.** For this calculation alone attach independent sign flips of probability $\epsilon\in[0,1/2]$ to observed answers, independent of the specimen and the actions. No new randomness is required of the device in §1. A product of $j$ readings has its mean multiplied by $\lambda^j$, $\lambda=1-2\epsilon$. With equal prior odds the two parity alternatives give the triple law
$$ \Pr(y\mid\sigma)=(1+\sigma\lambda^3 y_1y_2y_3)/8 .$$
Optimal single-run success is $(1+\lambda^3)/2$. The posterior mean is $\lambda^3 y_1y_2y_3$ and squared prediction risk $1-\lambda^6$. For the tap with two noisy answers the corresponding exponent for bias is two. For $0<\epsilon\le1/2$ every possible output has positive probability in both worlds. No finite such transcript certifies parity with zero error. This differs from exact identification of a supplied distribution. For known $\epsilon<1/2$ one can recover latent pair means by division by $\lambda^2$ before applying the exact tests, if those errors really are independent and downstream.

<!-- page -->

## C3 · Restoring profiles and verifying occurrences

Extend the point to $(X,Y,u)$ with $u$ uniform and independent in $\mathbb Z/H$, $H\ge3$ odd. Let the hidden mechanism be one of
$$ W_s(X,Y,u)=(Y,X,u+s),\qquad s\in\{0,1\}.$$
Contacts leave $u$ untouched. Coupling X and Y across the two mechanisms shows that any history with observations, timing and commands factoring only through the profiles agrees path by path. No additional profile probe can distinguish the mechanisms. Yet the least positive uniform return times are 2 and $2H$. After an observed even delay $2d$, $1\le d\le L<H$, the former returns the point and the latter fails at every point. From that deadline $2(H-d)$ additional positive waits restore the latter and work for both. Zero extra waits suffice in the hold case if known. One reverse wait on demand has forward implementation cost $2H-1$ for the moving device. This assumes repeated forward waits are legal for that purpose. Ordinary read undo costs one supplied inverse command.

**Theorem 13.6.** A verifier knows the current phase and receives an authenticated value of a function of the original phase written before $d$ is chosen. It must determine full return for both mechanisms on every allowed start and delay. The sharp number of token values is
$$
 M=\left\lceil H/\lfloor H/(L+1)\rfloor\right\rceil.
$$
The minimum fixed width is $\lceil\log_2 M\rceil$ bits, even if the verifier sees $d$. A binary authenticated verdict suffices for an exterior that trusts this comparator. The token must survive separately from the coordinates to be restored. This is a memory price under a specified access contract. It does not price the physical implementation of authentication or grant the observer direct phase access.

<!-- page -->

## C4 · Proof of the receipt price

Identify $u=2i\bmod H$. A move of $2d$ waits advances this index by $d$. If starts $i$ and $i+d$ have the same token, moving from the first and holding at the second give identical final data and opposite verdicts for that same delay. Every same-color cyclic gap must thus exceed $L$. At most $m=\lfloor H/(L+1)\rfloor$ starts share a color. This proves the lower bound, also for any zero-error randomized encoder by choosing one supported code per start in a finite alphabet.

Use the color
$$ F(i)=\left\lfloor\frac{mi\bmod H}{m}\right\rfloor . $$
For $1\le d\le L$, $m\le md\le H-m$. Thus two residues in the same interval of length at most $m$ cannot differ by $md$ modulo $H$. At most $M$ values occur, proving equality. In fact, given final index $j$, the possible starts $j,j-1,\ldots,j-L$ have distinct colors. This verification token also recovers the start, without disclosing the delay. It need not identify the initial register when the comparator lacks the final phase.

![Seven phases with allowed delays two and four. The ring advances by two physical waits per arrow.](atlas/02.png)

[Native token](native/Token.obl) checks the seven-phase instance and a failing three-value merge. The universal lower bound uses the gap proof. When receipt generation can read $s$ directly, or a live comparator retains the original phase at no charge, this storage problem changes.

<!-- page -->

## C5 · Inference and physical asymmetry

For a chosen command with kernel $K(x,y)$ and supplied input law $\mu$, put $\nu=\mu K$. The backward conditional row on $\nu_y>0$ is
$$ K^\leftarrow(y,x)=\mu_x K(x,y)/\nu_y .$$
It is the adjoint of the pullback on functions in the two weighted inner products. One verifies this by expanding the joint sum $\sum_{x,y}\mu_x K(x,y) f(x)g(y)$. For a bijection the row is concentrated on the unique predecessor, with no assumption of stationary weights. A controller can apply an inverse only when it has the corresponding operation, or can synthesize an allowed word. A proof that retraces an action supplies neither. Conditioning on a future receipt changes past beliefs. Feedback instead selects an available next command from a record the controller has.

**Three tests for asymmetry.**

* A fixed waiting permutation can have unequal forward and reverse observations in a fixed calibrated menu. Under $(A',B')=(B,-A)$ with a uniform pair and an independent fair constant C, $E[AB']=-1$ and $E[BA']=1$. Reversing the actual drive reverses both signs. The inverse can be implemented by three forward waits if admitted. A directed observed signal here is compatible with exact reversibility.
* In C2 the posterior over a noisy triple is a change of evidence. Multiplying by an error likelihood neither changes $\sigma$ nor returns a specimen. Stochastic reverse rows can mix predecessors. That uncertainty alone says nothing about dissipation.
* Changing the phase origin, relabelling a private sign, or reflecting an entire word along with the tests can be a coordinate convention. An observation at the same fixed port under a different activated transition need not agree. Neither a direction of physical time nor a law compelling any activation has been derived.

The 3D view uses only a signed diagnostic and conditional probabilities at the current cursor. No spatial embedding of the whole predictor or physical trajectory through that display is assumed.

<!-- page -->

## C6 · The signed defect gives a matrix of prediction losses

Specify a finite weighted law. Work in $L^2$ modulo null atoms. For a record R use $P=E[\,\cdot\mid R]$. For a sign $Z_i$ on this same space let $T_i$ multiply by $Z_i$, a self-adjoint involution. This is the signed XOR representation of [December 21, G00580](https://github.com/WILLxORxBILLY/obelisk-everything/blob/63a43075969a365addfc087313f26a21dd3999a7/recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245). Write
$$
 L_i=(I-P)T_iP,\quad
 D_i=PT_i^2P-(PT_iP)^2=L_i^* L_i.
$$
Restricted to record functions the defect multiplies by $1-m_i^2$, $m_i=E[Z_i\mid R]$. Its expectation on one is the minimum squared error predicting $Z_i$ from R. For any record guess $g$, the extra loss is $\|g-m_i\|^2$. Merging cells of masses $s,t$ and mean predictions $u,v$ increases the minimum by $st(u-v)^2/(s+t)$, the [entropy merge test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/glue/README.md).

**Proposition 13.7.** Polarizing the leakages on one gives
$$ K_{ij}=\langle L_i1,L_j1\rangle=E[Z_i Z_j]-E[m_i m_j].$$
Its quadratic form is the least squared prediction error for the associated linear combination of signs. Its kernel consists exactly of combinations measurable in R. A merge adds the positive outer product of the difference of mean vectors times $st/(s+t)$. For a constant record and fair temporal C signs, this is precisely A1's Gram. The *diagonal alone* is identically one there. A full record can instead make the entire leakage vanish even for high temporal rank.

<!-- page -->

## C7 · What the entropy score misses

For the [entropy packet norm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/intrinsic/loss/README.md) let $t$ be the sum of specified signs at one site, evaluated on a law held fixed across allocations. For a prediction $(x,y,z)$ the error is
$$
 (x-t^2)^2+(y-2t)^2+(z-t)^2
 = x^2+y^2+z^2-(4y+2z)t+(5-2x)t^2+t^4 .
$$
The optimal record prediction uses the conditional means of the three target coordinates, by the same orthogonal decomposition. For a fixed allocation and fixed guesses, equality of the first, second and fourth moments suffices for equality of scores, independently of any optimization. Necessity for every subset uses the separating menu in the cited work.

For C1, negating the six signs carries one preparation to the other. All even moments coincide and each individual sign is centered. Every such unconditioned packet prediction has the same score in both worlds, even across the two registers. On one profile $E t^2=3$, $E t^3=6\sigma$, $E t^4=21$. The score at zero is 36. All pair leakages also agree for the constant record. Yet, after retaining a clean $A=a$, the other two signs obey $CB=\sigma a$. For their sum the score at zero becomes 36 if $\sigma=a$, zero otherwise. At that record even the off-diagonal leakage of C and B separates the worlds while the two scalar variances still agree.

This last diagnostic needs access to the conditional **joint** score. The base observer after reading A can ask for C or B, and cannot form their product from that one further sample. Thus the prediction invariant gives a witness under an enlarged comparison experiment. It cannot serve as an uncharged receipt. [Moment controls](service.py) · [Score and merge arithmetic](proof/Budget.lean).
