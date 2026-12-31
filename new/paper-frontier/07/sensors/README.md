# S · A loop can be perfectly readable while a cut almost never fires

[Interactive plate](access.html) · [Vector plate](access.svg) · [Exact tests](sensor.py) · [Six-bin reference](six.json)

The same binary sign has three different costs. All proper edge reductions can hide it. A joint Wilson parity attains the optimal single-copy information. A particular classical continuation then gives an exact decoder from probabilities but a much weaker experiment per preparation. All bridges below specify additional operations. No priority or hardware claim is made.

## S1 · A reversible coding between the two experiments

Use Pauli $X,Z$, bits as computational basis labels and $g(x)=h_2((1+x)/2)$ in bits. On a permitted rectangle of neighboring bins label a cell $(a+u,b+v)$, $0\le a<b<m$, $u,v\in\{0,1\}$. In the four-dimensional span consider two equiprobable states
$$\rho_T=(I+rX_u+Tz Z_uZ_v)/4,\qquad T=\pm1,\quad r,z\ge0,\quad r^2+z^2\le1.$$
The notation $X_u$ denotes a flip of the first bit. This coherent extension is a modeling choice. A basis measurement yields the mixture of the aligned and crossed half-mass pairs with weights $(1\pm Tz)/2$. The two endpoints individually have uniform laws. Indeed the two quantum marginal states also agree across labels.

Append two maximally mixed qubits and apply the basis permutation
$$|u,v,h,j\rangle\longmapsto |u\oplus h,h,v\oplus j,j\rangle.$$
The output is
$$\sigma_T=(I+rX_1+TzW)/16,\qquad W=Z_1Z_2Z_3Z_4.$$
XOR of each neighboring pair recovers the old bit, and flipping $u$ flips the first edge alone. Invert the permutation and discard the ancillas for an exact CPTP left inverse on **all** input states. This keeps both spin axes and their product. It evades no restriction on erasing the product while fixing the axes.

This is the [framework's binary Wilson convention](https://github.com/WILLxORxBILLY/obelisk-everything/blob/736fd72d7954470df9ce7e4054fcecd3b29070e9/framework-20261223/checks/CommGauge.lean#L50-L55). Put four edges on a cycle. Changing the gauge at a vertex flips its incident pair. Every star commutes with both $W$ and $X_1$. The result is an invariant density matrix, with no projection to a prescribed star eigenspace assumed. Every proper edge reduction kills $W$ by tracelessness. A joint read of all four edge bits on one copy yields the loop. Independent proper marginals, even known exactly, have zero distinguishing power. Individual edge bits need gauge fixing as physical records. A measurement of $W$ alone is gauge invariant.

The [hidden-return circulation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/718b49e83bef9e7097d2bea20d28ca4d5526d238/new/hidden-return/CYCLES.md#L5-L27) here is the alternating square in the real table, a zero-margin direction. The binary loop acts on a different carrier. The permutation above is the supplied connection. [Endpoint X10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95bc14fc9c6fee22a826e8e57540a87ff93/new/paper-frontier/06/Wilson.md#L1-L18) instead uses a positive phase density and a complex observable requiring all phases and the matrix. Its variance barrier does not price binary parity.

**General access test.** For a graph with one qubit per edge and vertex flips as above, a nonempty edge set $C$ supports a gauge-invariant $Z$ word $W_C$ precisely when each vertex has even degree in $C$. This follows by counting the minus signs from each star. For a binary ensemble differing only by a multiple of $W_C$, a partial trace distinguishes the labels precisely when all of $C$ remains and the multiple is nonzero. If only commuting parity words from a specified list can be read jointly on each copy, the exact condition is that $C$ lies in their binary span. Indeed the spectral projections of the joint read expand into products from that span. Orthogonality of distinct $Z$ words kills the difference unless the target occurs, in which case a product recovers it exactly. A basis of all cycle parities is sufficient. Repeating incompatible fragments on independent copies never supplies a missing same-copy moment when every fragment distribution is label-independent.

## S2 · Exact information and the price of forgetting

The spin generators anticommute. Squaring their weighted sum and using trace zero gives equal multiplicities for the two branches. Thus
$$\chi=g(r)-g(\sqrt{r^2+z^2}),\qquad I_{\rm acc}^{(1)}=1-g(z).$$
The first quantity realizes the fixed-initial-radius bound with vector sweep $v=z^2$. The second equals the zero-initial-radius bound. They differ strictly for $rz>0$ by the positive series of $1-g(\sqrt{x})$, or its strictly increasing slope. Already at $r=3/5,z=4/5$ these are 0.721928 and 0.531004 bits. The state entropies on four edges include three extra bits, which cancel in the difference.

**Direct accessible-information proof.** A $W$ measurement achieves the binary symmetric channel of bias $z$. For any POVM effect $M$ put $(c,x,w)=\mathrm{Tr}(M(I,X_1,W))/16$ componentwise. The ball condition gives $x^2+w^2\le c^2$. Write $q=c+rx$. The effect probabilities are $q\pm zw$. For $z<1$,
$$\sqrt{q^2-z^2w^2}\ge c\sqrt{1-z^2}+rx/\sqrt{1-z^2}.$$
After substituting $w^2\le c^2-x^2$, the difference of squares is at least $z^2(1-r^2-z^2)x^2/(1-z^2)$. Sum the inequality over effects. With outcome weights $q$ and posterior signs $s=zw/q$ on positive weights, this says $E\sqrt{1-s^2}\ge\sqrt{1-z^2}$. The function $f(y)=1-g(\sqrt{1-y^2})$ decreases and is concave. Indeed writing $u=\sqrt{1-y^2}$ gives $f''(y)=(u-\operatorname{atanh}u)/(u^3\log 2)$. Jensen gives $I\le1-g(z)$. At $z=1$ the trivial one-bit bound suffices. Integration gives the same argument for general outcome spaces using the normalized trace as dominating measure. This calculation concerns single copies and the stated prior.

**Which measurements attain the bound?** For $z>0$ exactly the refinements of the loop read, up to null outcomes. For $0<z<1$, strict concavity and monotonicity force $|s|=z$, hence $|w|=c+rx$ per outcome. Then $c^2\ge x^2+(c+rx)^2$ forces $x\le0$ for $r>0$ and $x=0$ for $r=0$. Since the sum of $x$ is zero, each is zero, and $|w|=c$. Positivity places the effect entirely in one $W$ eigenspace. At $z=1$ exact discrimination of complementary full eigenspaces gives the same conclusion. Conversely any refinement has posterior magnitude $z$. For $z=0$ all measurements are optimal.

## S3 · Sharp timed acquisition from the sealed walk

Use [PairFold.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean#L14-L44), [X9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95bc14fc9c6fee22a826e8e57540a87ff93/new/paper-frontier/06/Walk.md#L9-L24), the [peer schedule and solver](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2371b26c67a71e43b98698e79f5e2e7bc29f05b/new/paper-frontier/07-walk/pairfold.py#L6-L76) and [calibration](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2371b26c67a71e43b98698e79f5e2e7bc29f05b/new/paper-frontier/07-walk/PEERS.md#L3-L9). The peer provides the six-bin experiment and general code. Here is an independent proof for its schedule.

There are $m+1$ bins, $m\ge2$, and known initial margins. A tap $(t,i)$ reads the cumulative probability that the larger endpoint is at most $i$ at tick $t$. Each tick attempts one of four directed moves with probability $1/4$, holding at a blocked boundary. For equal-profile differences the symmetric lifted double prefix $H$ has initial diagonal zero and independent upper coordinates $X_{ab}=2H_{ab}$, $0\le a<b<m$. Each multiplies a unit alternating square. Its update is one quarter of cut-grid adjacency with zero exterior values, and the read difference is the evolved diagonal of $H$.

Acquire at $1\le t\le m-1$, $0\le i<\lceil m/2\rceil$, omitting the last index at even ticks when $m$ is odd. This is exactly $\binom m2$ scalars with the earliest possible last tick and smallest possible peak taps at that deadline. Indeed any smaller number of fixed linear readings loses an interior perturbation by dimension, the far corner cannot propagate sooner, and division by $m-1$ forces peak at least $\lceil m/2\rceil$. The claims concern unrestricted equal-margin perturbations around interior tables, including positive laws by small scaling. There is no minimum over longer deadlines here.

**Invertibility.** Order the rows by $D=t+2i$ and columns by $a+b$. Entries above this causal frontier vanish by distance. At equality the row multiplied by $4^t$ has entry $\binom{D-2i}{a-i}$ by shortest paths, zero when $a<i$. The two mirror contributions cancel the half scale. For $1\le D\le2m-3$ the column indices $a$ run from $L=\max(0,D-m+1)$ through $U=\lfloor(D-1)/2\rfloor$. The row indices run from $J=\lceil L/2\rceil$ through $U-\lfloor L/2\rfloor$, by substituting the tick limits and parity exception. Thus the block is square. From each column factor $\binom{D-2J}{a-J}$, positive since $a\ge J$. For row $i=J+k$ the remaining entry is
$$\frac{\prod_{l=J}^{J+k-1}(a(D-a)-l(D-l))}{(D-2J)_{2k}}$$
with falling factorial. These are polynomials of consecutive degrees evaluated on strictly increasing nodes. The Vandermonde determinant is nonzero. Every block inverts and realizes the lower bounds.

For six bins [the physical inverse](six.json) has maximum absolute row sum 384 at $X_{24}=64y_{20}-256y_{40}+64y_{41}$. With exact initial margins and independent adversarial tap errors bounded by $e$, the sharp minimax maximum-coordinate error is $384e$ for sufficiently small $e$. The inverse gives the upper bound. Perturb an interior table by plus and minus the inverse of $e$ times the signs in that row. Both admit the central readings after error. Each cell sees at most four alternating squares, so $e\le1/(21\cdot4\cdot384)$ suffices around the uniform triangular table.

## S4 · The sharp exclusive-click experiment

For a known square, a one-sided detector clicks with probability $p>0$ on aligned atoms and zero on crossed atoms. Among the specified cumulative **yes** events, the complete list is
$$i\le a,\qquad t=a+b-2i,\qquad p=\frac{\binom t{a-i}}{2\cdot4^t}$$
restricted to installed taps. Indeed the first aligned atom needs exactly $t$ left moves. Each crossed atom needs one more, the other aligned atom two more. For any later tick a crossed atom can still be inside by further left moves or holding. If $i>a$ the aligned and crossed pairs first reach the cut simultaneously. Maximize the displayed value over these taps. The smallest allowed $i=J$ above always qualifies. Every maximum is at least $1/(2\cdot4^{m-1})$, attained at $(0,m-1)$. Earliest need not be strongest. At $m=20,(a,b)=(1,17)$ the tick-18 detector beats tick 16 by $18/16$.

A computational measurement of S1 followed by the walk gives click probabilities $p(1\pm z)/2$. Writing $q=p/2$,
$$I_{\rm tap}=h_2(q)-\tfrac12[h_2(q(1+z))+h_2(q(1-z))],\qquad v_{\rm tap}=z^2p/(2-p).$$
Posterior sign means are $z,-zp/(2-p)$. Their squared expectation gives the normalized [binary folded area](../../06/Area.md), distinct from $v=z^2$ in the spin experiment. Its binary entropy floor is strict for $z>0$ here because posterior absolute bias varies. Smaller $p$ is obtainable by thinning clicks. With $z=1$, $N$ independent re-preparations conditional on the same label, and only this tap per trial, the optimal average error is $(1-p)^N/2$. All-no-click leaves both labels possible at every finite $N$. In the six-bin corner $p=1/512$ at tick four and cut zero. Cut one has larger probability difference $4/512$ but fires also under crossing. No optimality over all sensors or joint trajectories is inferred.

The operational chain consists of a supplied encoding, compatible controls, and actual draws. Equal initial ports alone cannot reconstruct the loop. Dropping one edge erases the label. Reading all four in a common trial preserves its classical parity but dephasing loses the transverse spin. Inversion of a law and the finite logical test below certify neither an observed run on hardware nor survival under arbitrary continuations.

## Checks and scope

Run from this folder with the [parent pinned environment](../../README.md#reproduction-and-proof-scope), Python 3.12, and Playwright with Chromium.

~~~sh
python3 -I sensor.py | diff -u controls.log -
python3 -I certify.py | diff -u Six.lean -
"$LEAN36" -DwarningAsError=true -DmaxHeartbeats=4000000 Six.lean | diff -u six.log -
python3 -I native.py
"$LEAN36" -DwarningAsError=true -DmaxHeartbeats=4000000 Wire.lean | diff -u wire.log -
python3 -I plate.py
git diff --exit-code -- access.svg
~~~

* [sensor.py](sensor.py) uses ordered walker atom counts independent of the prefix solver, checks the coherent matrix identity, erased states, the squared POVM inequality, 364 squares through 13 cuts, all ten peer controls and the physical inverse exactly. [Receipt](controls.log). The bundled six-bin reference is byte-identical to the pinned peer fixture.
* [Six.lean](Six.lean) with [generator](certify.py) proves both inverse identities for the calibrated integer matrices, the 384 upper bound after denominator clearing, and an attaining sign pattern. [Axioms](six.log). The connection to the stochastic walk uses the separate full-control computation and written argument.
* [Wire.lean](Wire.lean) proves five Boolean basis and gauge identities and two homogeneous integer POVM discriminant results under Lean 4.36.0, [axioms](wire.log). [Wire.obl](Wire.obl) uses 16 attained cases. [Replay](native.py) checked nine judgments, all nine inverted controls and the ten [certificate declarations](Wire.cert.lean) after removing only the missing unused StandardComplexity import. [Native receipt](native.json) and [axioms](cert.log). Same locked Rust build and comparison stand-in as the parent. No proof holes. The analytic and all-size statements above are written proofs.
* [Plate replay](plate.py) checks 4,410 input settings across all ten square choices, including clamping at the ball, mobile bounds and the downloaded vector. This part is floating point.
