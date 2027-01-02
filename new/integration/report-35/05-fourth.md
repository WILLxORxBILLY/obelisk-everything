# 35.5 · What a fourth copy catches and what survives

## What is forced

**Theorem 4.** At $Q=32$ for every $9\le r\le31$, there is a degree-six positive functional satisfying (1) and the retained flatness equations that **cannot** extend to order four (degree eight). A single additional inequality separates these examples. Nevertheless at every $8\le r\le32$, another degree-six functional passes the new inequality and both output flatness equations simultaneously. Its spectra on the single output registers agree with those of a genuine isometry that solves the coordinate-input version. Thus even combining these tests with exact spectral feasibility on that coordinate experiment does not decide the original problem.

This is a strict separation between levels of a proof method on these instances. The second set of tables is not certified to extend to all degree-eight tests.

## What is supplied

Keep the isometry $V$ with input dimension $D=256$. On $E\otimes Q$ put
$$
  C=I-VV^*,\quad k=Qr-D,\quad S=\operatorname{Tr}_E C=r I_Q-D\rho_Q .
$$
The projection $C$ measures the unused part of the receiver and remainder tensor space. No operational measurement of that projection is assumed. The following tests use only exact isometry, so they also apply to the original experiment without a product assumption.

## Minimum repair and proof

### A degree-eight inequality on third moments

For any fixed real $\alpha$ define $H=I_r\otimes(S-\alpha I_Q)$. Then
$$
   \operatorname{Tr} S(S-\alpha I)^2
         =\operatorname{Tr} H C H
         =\|CH\|_{\mathrm{F}}^2\ge0 .                                         \tag{6}
$$
The left side has degree at most six in encoder entries. On the right the matrix being squared has degree at most four. Equating them uses $C^2-C=V(V^*V-I)V^*$ multiplied and traced against $H^2$, so the certificate needs degree at most eight. A negative value on a degree-six functional proves that this degree increase is essential on that instance. This argument also explains why substituting a projection before counting the degree can give an invalid lower bound.

Take $\alpha=k/Q$. Use the message-swap and three-cycle moments $u,v$ of the normalized tensor. The residual is
$$
  Qr^3-3Dr^2+3rD^2u-D^3v
      -2\alpha(Qr^2-2Dr+D^2u)+\alpha^2 k .
$$
For $(20,13)$ the first formal solution gives $-170430112/7921875$. At $(32,9)$ it gives $-52891208/253125$. These are exact counterexamples to interpreting the tables as actual encodings. The test rejects 36 of the 46 original choices. For the eight remaining interior ranks 13 through 20 at $Q=32$ we minimized this linear residual over positive tables, rounding only the free coordinates and checking each proposed table exactly. All eight additional tables give strict negative values. These 44 failures certify the strict separation. They exclude those specific tables, not all solutions at their dimensions.

### The counterattack

Impose also $\rho_Q=I_Q/Q$ through the same degree. In the diagram test this traces the three other legs at the marked pair and closes the remaining message link with factor $1/Q$ when needed. [The second bank](certificates/flat) contains a new rational table for **each** of the original 46 dimension pairs. All the equations through this degree and all 288 positive blocks pass, including both marginal constraints. Equation (6) now has the same value as on a scalar $S=(k/Q)I_Q$, namely zero at the chosen $\alpha$ and a nonnegative value for every $\alpha$. The [exact audit](beyond.py) checks the two banks and the eight extra stress cases.

Thus a proof that bounds only moments of the two individual outputs using exact isometry must deal with the doubly flat possibility. The following adversary instantiates it as far as coordinate cases go.

### A genuine coordinate encoder for all 25 ranks

Use integer names $0\le a,b<16$ for the two real coordinate bases. Write $t=2a+\lfloor b/8\rfloor$ and $s=b\bmod8$. For $8\le r\le32$ set $\omega=\exp(2\pi i/r)$ and use the single map
$$
 |a,b\rangle\ \longmapsto\
 \frac1{\sqrt r}\sum_{e=0}^{r-1}\omega^{se}
       |e\rangle_E\, |(t+e)\bmod32\rangle_Q .
$$
Different shifts are orthogonal by the paired addresses. Within a shift the phase sum vanishes for distinct $s$ by the geometric series, since $r\ge8$. Every coordinate product has marginal $I_r/r$ because the sent addresses are distinct at fixed $t$. Averaging the full orthonormal basis gives $I_{32}/32$ on the sent register and $I_r/r$ on the retained register. $t,s$ are basis indices of the linear map. The sender is never handed the write history or a branch label.

But hold $a$ fixed and use the permitted old line $(|0\rangle+|1\rangle)/\sqrt2$. The first retained diagonal entry becomes $2/r$ instead of $1/r$. This is a failure on an actual line of the product tape, with no need for a limiting real test. Even full individual output spectra of the normalized isometry, plus the individual spectra at every coordinate input, do not force the required continuation. The pair-line test supplies the missing comparison. This example is a control for spectral reasoning, never an upper bound of 32 for the original problem.

## Next irreducible reduction

An obstruction exploiting four copies must also test how different real product directions share the output support. The complementary projection moments on their own allow the doubly flat escape. Even a proof that every exact solution has nonflat spectra would still need to exclude the remaining spectra or exhibit an attainable one.
