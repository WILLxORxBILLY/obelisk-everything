# A factor of two in the nine-mode entropy proof

[Overview](README.md) · [Exact rerun](frontier.log) · [Code](frontier.py) · [Source manuscript](/Users/will/Developer/obelisk-frontier/lanes/evenclifford/nine_mode_proof.md) · [Power theorem](/Users/will/Developer/obelisk-v7/research/v7/arbitrary-mode-entropy/arbitrary-n.tex)

## The arithmetic that matters

In the positive extremizer argument fix $\tau X^2=1$, $D=\tau X^2\ln X^2$, $E=\tau XN(X)$, $\beta=D/E$, $g(x)=2x\ln x$. The stationary equation and its contraction give

$$g(X)=\beta N(X),\qquad D=\tau Xg(X)=\beta E.$$

The [original power theorem](/Users/will/Developer/obelisk-v7/research/v7/arbitrary-mode-entropy/arbitrary-n.tex#L51) has $\ln\tau X^r\le r(r-2)D/4$. At $r=3$ the upper bound is $\exp(3\beta E/4)$. Yet [the model](/Users/will/Developer/obelisk-frontier/lanes/evenclifford/model_n9.py#L96) takes $D_{\rm hi}=\beta_{\rm hi}K(1-b_{\rm lo}^2)/2$ before the log cap, and slopes the secant in $E$ by multiplying by $\beta_{\rm hi}/2$. It really uses $E=2a_1+4a_2+\cdots+18a_9$ and $g=\beta N(X)$. The [exploratory script](/Users/will/Developer/obelisk-frontier/lanes/evenclifford/check_v0_cubic_only.py) similarly takes half of $xg(x)$. This cannot be cured by renaming $D$ without changing the exponent.

In fact under the probability measure $X^2d\tau$, Jensen gives $\ln\tau X^3\ge D/2$. The putative pointwise upper bound $3D/8$ is below this for any nonconstant positive normalized amplitude. This alone does not decide a *coarse* secant on a box.

## Exact test of the saved dual

The [tree](/Users/will/Developer/obelisk-frontier/lanes/evenclifford/cover_n9.json) has 283 certificate leaves. I ran the original exact auxiliary checker using the stored boxes and multipliers. Every leaf passed. I then changed just the power-envelope routine in process to use

$$D_-=\max(343/1000,2\beta_-(1-b_+^2)),\quad
D_+=\min(\beta_+K(1-b_-^2),-4\ln b_-),$$

omitting the log term at zero and using the inherited outward rounding and convention for empty intervals. The corrected slope in $E$ is the slope of the exponential secant times $\beta_+$. Of the 283 saved multiplier lists, **233 fail** the original residual check with that replacement. Exactly 233 use a positive cubic coefficient. The other 50 pass this part. The [receipt](frontier.log) lists the failures in left-first tree order. This test concerns the auxiliary dual only. It does not claim 233 feasible boxes, a complete new tree replay, or impossibility of different multipliers. The finite rank Harper program uses other inputs.

**Decision.** Keep sharp nine-mode entropy unconfirmed from this proof. The [eight-mode argument](/Users/will/Developer/obelisk-v7/research/v7/eight-mode-proof/README.md) and the all-mode cubic norm theorem do not depend on this secant. Refit using the full exponent or replace the power row with an independent spectral or operator constraint. A bound for the third moment of a *damped* input is not the disputed estimate for the undamped extremizer.

## A physical counterexample to the proposed scalar exclusion

The [proposed next lemma](/Users/will/Developer/obelisk-frontier/lanes/evenclifford/NEXT.md#L12) asks to rule out a law satisfying all of

$$\mathbb E x^2=1,\quad\mathbb E x\ln x=0,\quad b=\mathbb E x\le1/4,\quad
D\ge6(1-b^2),\quad\mathbb E x^3\le e^{3D/4}.$$

Take $T=4095$, $m=\sqrt T$ and probabilities $1/(T+1),T/(T+1)$ on $m,1/m$. This is the spectrum of the old two-class rival at 32 modes in [section 5 of the all-mode manuscript](/Users/will/Developer/obelisk-v7/research/v7/arbitrary-mode-entropy/arbitrary-n.tex#L161). The following construction realizes it **inside the Clifford algebra**, with vanishing second and fourth degrees.

Take the 12 shifts by $0,\ldots,11$ of the 23-bit polynomial $1+x+x^5+x^6+x^7+x^9+x^{11}$ and append an overall parity bit to each. The [exact enumeration](frontier.py) checks their pairwise orthogonality over the binary field and the weight enumerator

$$1+759z^8+2576z^{12}+759z^{16}+z^{24}.$$

For each row take its ordered Majorana word on 24 letters. Each is a Hermitian involution since the weights are multiples of four. They commute by orthogonality. Independence implies their product of positive projections $P=\prod_j(I+U_j)/2$ has trace fraction $1/4096$ since only the empty product contributes a scalar. Thus it is a rank-one even projection on 12 modes. Put $X=mP+m^{-1}(I-P)$. Its nonscalar support begins at length eight. It also commutes with $N(X)$ since all its words commute.

The first two moments above follow by direct substitution, and

$$b=\frac{2\sqrt T}{T+1},\qquad D=\frac{T-1}{T+1}\ln T>6,\qquad
\mathbb E x^3=\frac{T^2+1}{(T+1)\sqrt T}<\sqrt T< e^{3D/4}.$$

For the strict lower bound use $T>2^{11}$ and $\ln 2>2/3$. The law even passes the full power envelope. With $L=\ln m$, $\ln\mathbb E x^r=\ln\cosh((r-1)L)-\ln\cosh L$. Concavity of $v\mapsto\ln\cosh(L\sqrt v)$ follows from decrease of $\tanh z/z$ on positive $z$, and its tangent at one gives the envelope.

On this physical example $E=12(T-1)^2/[T(T+1)]>D$ by the enumerator and $\ln 2<7/10$. It fails full ratio stationarity since $g(X)$ is affine in $X$ on two values while $N(X)$ has distinct multipliers on its nonconstant components. No counterexample to sharp entropy follows.

## The collision across models

Append 20 idle modes. This gives the same one-point law in each parity sector as the scalar two-class example at $n=32$. In that relaxation the centered multiplier is $k=8$, giving $E_{\rm scalar}=8(1-b^2)<D$ since $\ln4095>8$ (use $4095>2^{11.9}$ and $\ln2>0.69$, or $4095>(11/4)^8$ with $e<11/4$). Thus the whole real power curve and the absence of the first two nonconstant degrees cannot detect the difference. The scalar rival violates physical support restrictions. This is a collision across a relaxation and a true state, not two counterposed physical answers to log-Sobolev.

There is also a collision **within** the physical model. Duplicate every bit column of the 12 checks and append idle modes to reach 32. The rank fraction, spectrum and absence of degrees 2 and 4 are unchanged. Every participating nonzero length doubles, so energy doubles. The first weighted length moment separates both physical models. A minimal repair for energy from the whole power curve therefore takes one additional exact scalar in the model allowing that observation. Inferring the sharp inequality in general still requires a constraint on that scalar.
