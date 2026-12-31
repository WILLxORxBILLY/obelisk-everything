# Delayed choice on the very same four phases

[Checkpoint 10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12/new/paper-frontier/10/Receipt.md) · [Block experiment](Width.md) · [Integer test](choice.py) · [Transcript](choice.log)

## 1. Optimal receipt with one additional terminal question

Keep the balanced public circuit, the sign interrupt with worst error at most $1/3$, the real later sign on a continuing run and the optimal matched survival $1/2$. At the cut allow another terminal alternative. Pick any one of the four names and ask whether it was the first letter. As in Checkpoint 10, no second measurement or physical reply aids this test. Use the same protected preparation and demand the accuracy on every payload. The apparatus has **one** encoding for all the alternatives. Requiring these particular alternative measurements costs no extra stored dimension at the joint optimum of 24. Decoder work is separate.

The sharp worst singleton error without signed recurrence on that output is **$1/10$**. With 512-step recurrence on every installed linear sign at the resulting binary record, it is
$$
 \boxed{\delta_* = 1-\frac{(1+3a)b}{a+b}},\qquad
 a=\cos(72\pi/256),\qquad b=\cos(105\pi/256).
$$
In particular $0.114271815415726<\delta_*<0.114271815415727$. This tests membership in a name, while the recurrence bank still comprises linear signs on the four phases. The membership predicate need not belong to that bank. These are conditional prices at best protected return, with no claim of native realization of the effects.

**Why the Checkpoint 10 optimum cannot be copied.** At any optimal matched return here, every pure payload gives vectors
$$
          (z+\eta w_s)/\sqrt2,\qquad s=+,-,\quad\eta=1,-1,
$$
where $z,w_s$ are unit, $z\perp w_s$ and the centroid $z$ is shared. The two $w_s$ need not be orthogonal. In the free delayed-choice model, equal off-diagonal inner product $R$ achieves the optimum. Allowing that same constant here would force $R=0$ by the two orthogonal commands per sign. Even the free optimum as a number is excluded. At error $1/10$ and four names the larger quadratic root is $R=(10+\sqrt{40})/30$, hence the free survival $(1+3R)/4$ exceeds $1/2$.

Fix a target and absorb its command sign into $w_s$. Let $E$ report yes. The two opposite-sign rivals imply $x=\langle z,Ez\rangle\le2\delta$ by averaging. The target has overlap $1/\sqrt2$ with $z$. Resolving the two effects $E,I-E$ bounds its yes probability by
$$
 \frac{(\sqrt{2\delta}+\sqrt{1-2\delta})^2}{2}
$$
when $\delta<1/4$. Indeed the distance between the two outcome-amplitude angles cannot exceed $\pi/4$, and the yes amplitude of $z$ is at most $\sqrt{2\delta}$. A yes probability at least $1-\delta$ requires $\delta\ge1/10$. Use the orthogonal three-copy realization from [the block proof](Width.md). Project onto $(z+2w_s)/\sqrt5$ in the mode factor, tensored with the identity on the payload. The four probabilities are $9/10$ and three copies of $1/10$.

## 2. Recurrence forces the three false answers to agree

It suffices to classify solutions with $\delta\le3/25$. Orient the three two-two splits positively at the target. Every one has a positive posterior mean after yes because even the sum of the two opposing false probabilities is at most $2\delta<1-\delta$. Its mean after no is negative since its prior mean is zero. The means are $a_l,-b_l$ where $a_l,b_l$ are positive cosines on the grid of $\pi/256$. For yes mass $p$, each ratio $a_l/b_l=(1-p)/p$ is the same and exceeds one, since $p\le(1+3\delta)/4<1/2$.

The positive grid has **unique unordered pair products**. To see this, abbreviate $c_i=\cos(i\pi/256)$ for $0\le i\le127$. These 128 numbers are rationally independent: a relation would give a polynomial in a primitive 512th root of degree at most 254 after clearing negative powers, below its degree 256. Now
$$
                2c_i c_j=c_{j-i}+c_{j+i},\qquad i\le j.
$$
The second term is positive for $j+i<128$, zero at 128, and a negative basis element beyond 128. In the last case it cannot cancel the first since $j<128$. The signed indices recover both the sum and difference, including duplicated terms. The [test](choice.py) also verifies all 8,256 signatures. By cross multiplication a common ratio greater than one therefore forces the same $a,b$ for all three splits. Consequently every false probability is the same $f$ and the target probability is $t$, with
$$
           p=\frac{b}{a+b},\qquad t=p(1+3a),\qquad f=p(1-a).
$$
This is a restriction on the actual observed table. No permutation averaging over instruments has been used.

## 3. Exactly which tables fit?

On the orthonormal pair $z,w_s$ the effect has diagonal $x,t+f-x$ and real off-diagonal part $(t-f)/2$. The opposite commands give $x\le2f$. Since $t>3f$ in the range considered, replacing $x$ by $2f$ and taking the off-diagonal real can only increase both determinants of the effect and its complement. Thus the exact remaining tests are
$$
              t\le9f,\qquad 4(1-2f)(1-t+f)\ge(t-f)^2.
$$
Conversely use the displayed matrix at $x=2f$ and zero on the opposite residual mode, tensored with the payload identity. Positivity and the contraction condition are exactly those tests. This implements all four targets as separately chosen tests on the same three-copy realization, compatible with every one of the 112 sign-test coordinates. The pair $(72,105)$ minimizes $\max(1-t,f)$ by the [integer certificate](choice.py). It bounds all $0\le i<j\le127$ from the earlier cosine enclosures, leaving exactly seven feasible pairs through the cutoff. Every other pair costs at least $1/2000$ more.

In this recurrent singleton experiment the four-slide means have magnitudes $a,b$ whichever target was asked. Thus the conditional geometry on each balanced block is $U_{\rm block}=1-ab$ and $C_{\rm block}=p g(a)+(1-p)g(b)$. The same input receiver has a different fold after the binary sign interrupt. This statement about alternative stops does not supply a single classical table of simultaneous replies.

**Remaining linear tests.** Orient the two independent residual splits as $\eta$ and $s\eta$. Simultaneous availability as alternatives with worst error $\delta$ requires each of $\|w_++w_-\|,\|w_+-w_-\|$ to be at least $2(1-2\delta)$. Indeed subtract the two command expectations of the Hermitian decision contraction for each sign and add with the indicated orientations. The parallelogram identity forces $1-2\delta\le1/\sqrt2$. The orthogonal model attains equality by exchanging $z$ with $(w_+\pm w_-)/\sqrt2$, taking zero on the complement. These means recur at order eight and the other independent splits have zero means after release. All constructions use one premeasurement apparatus. No classical answer is presumed available after use of a different terminal effect.
