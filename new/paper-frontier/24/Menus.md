# One readout dominates every delayed linear question

## Exact theorem

Use [Checkpoint 23's finite stable forward-channel model](../23/Frontier.md). The kernel $K$ is an elementary binary group of size $h$ acting freely on each fibre of grade orientations $F\in O$. Use labels $U_F J_b$, $b\in K$, with chosen section. A menu $L\le\widehat K$ requests the true grade and all signs $\chi_z(b)$ for $z\in L$. A protocol commits to its probe and makes all calls **before** learning the menu. Grant arbitrary later quantum readouts. Score success of the whole requested output. Take uniform input or guarantee each input, for each menu. The same convention for $b$ must be used throughout.

For an even positive call budget $t$, let $s_z$ be the fraction of the $|O|$-dimensional coefficient space present for input character $z$. For a signed real bank it is exactly $S_z((t-2)/2)$ in the [even-sector theorem](../23/Frontier.md#even-pairs-and-the-exact-threshold). More generally all that is needed is a finite unitary query representation with the right abelian subgroup action on the oracle labels, and transitive left action preserving its coefficient span. Central signs at fixed query parity may be quotiented as in that proof.

Put $D=\mathrm{diag}(\sqrt{s_z})$ and let $P_L$ average within cosets of $L$ in $\widehat K$. The entire simultaneous upper region is the downward closure of
$$
  R_L(x)=\|P_L D x\|^2,\qquad x_z\ge0,\quad\|x\|_2=1,
$$
with $x$ supported where $s_z>0$. **Every adaptive protocol is dominated in all coordinates by a single parallel probe and one ordinary full-label measurement.** Retain the resulting classical label and answer any later menu by restriction. A wrong sign outside the requested span is harmless. This assertion concerns the success region, not simulation of the algorithm's entire noise model.

## Proof of the common upper bound

Purify to a vector $v(F,b)=\sum_z\chi_z(b)v_z(F)$. Its scalar coordinates are query coefficients by expansion over intermediate indices. Set $x_z^2=|O|^{-1}\sum_F\|v_z(F)\|^2$. Orthogonality gives unit norm. The available scalar functions at $z$ have evaluation norm squared $s_z$ in counting norm on $O$ because their projector diagonal is constant by left covariance (a change of section only inserts phases). This is also valid with a fixed vector operator applied to every output.

For menu $L$ let the requested bits take values $c$ in its dual group, $|L|$ choices, with POVM $E_{F,c}$. Average the correct squared amplitude over the possible $b$ giving $c$. Orthogonality kills terms from different cosets $C$ of $L$. Within each coset the relative phases have modulus one and depend only on $c$. For each $z$ the squared norm over the $(F,c)$ array of its correct amplitudes, with weight $1/(|O||L|)$, is at most
$$
 (|O||L|)^{-1}\sum_{F,c}s_z\sum_{G}\|\sqrt{E_{F,c}}v_z(G)\|^2
 =s_z x_z^2/|L|.
$$
Apply the triangle inequality inside each $C$ then sum squares. This is exactly $R_L(x)$. Its $x$ depends only on the state before the choice. The argument allows the POVMs to be incompatible.

For attainment let $\Pi_z$ project onto the coefficient subspace at $z$. Prepare the orbit with output states
$$
  \psi_{F,b}=\sum_{z:s_z>0} x_z\sqrt{h/s_z}\,\Pi_z\delta_{F,b}.
$$
These are normalized because the summands are orthogonal with projector diagonals $s_z/h$. They are a left orbit, embedded in the parallel tensor power with spectator multiplicities as in [23](../23/Frontier.md#construction-and-projective-labels), conjugating coefficient spaces if needed. At coordinates with correct $F$ the amplitudes are exactly
$$
  h^{-1/2}\sum_z x_z\sqrt{s_z}\,\chi_z(b+\hat b).
$$
Summing squared magnitudes over $\hat b$ with the requested characters correct gives the claimed formula, on every input and from one measurement. For odd calls in the real bank, full and grade maxima already agree by the odd tensor reduction, so the full optimum attains every intervening score simultaneously.

## Optimization and the punctured character space

For a nonnegative weighted average of menus the optimum is the largest eigenvalue of $D(\sum_L w_L P_L)D$. Entrywise absolute values suffice in its Rayleigh quotient. Under a grade-certainty requirement simply delete all coordinates with $s_z<1$ since $P_{\{0\}}=I$. A worst-menu optimum equals the minimum of this eigenvalue over probability weights. Indeed the expressions in $p_z=x_z^2$ are concave by the geometric mean, so finite-dimensional convex minimax applies on the simplex. Exact simultaneous readout requires $x$ to be constant on cosets of the sum of the requested spaces and supported on perfect coordinates. Equivalently that sum has a coset wholly inside the perfect support. This works for arbitrarily overlapping menus.

At twelve calls on the original bank $s_0=1-784/348364800$ and all other values are one. Certain grade punctures precisely the zero coordinate. A set of linear requests is therefore exactly soluble iff its combined span is proper. Choosing a fresh preparation for each menu would erase this obstruction.

For all rank-$r$ menus, put $k=2^r$. Their uniform average has diagonal $1/k$ and off-diagonal $(1-1/k)/(h-1)$. The constant vector on the punctured space maximizes the average and serves every menu equally. The exact worst-menu success is
$$
 1-\frac{1-1/k}{h-1}.
$$
This gives $509/510$ for a delayed nonzero single character, $32513/32640$ for any seven independent signs, and $255/256$ for the full lift. Without certainty, symmetry reduces the answer to the largest eigenvalue on the origin and normalized constant complement, using the same diagonal and off-diagonal coefficients and the two $D$ factors. These partial-task optima are specializations of the general orbit argument, with the common delayed requirement made explicit.

## A basis versus every direction

For the eight designated independent sign bits alone the uniform average is $(I+A/8)/2$ on the punctured eight-cube, where $A$ is adjacency after deleting the origin. Its positive Perron vector is symmetric in coordinates, so its average score is attained equally on each bit. Restrict to Hamming layers $i=1,\ldots,8$. The row weights to adjacent layers are $i,8-i$, omitting the move to zero. The exact answer is $1/2+\lambda/16$ for the largest zero of
$$
 t^8-112t^6+3584t^4-32768t^2+40320,
$$
about 0.998348403139. Two distinct seven-bit panels reduce to three cells, their intersection minus zero, their symmetric difference and their common outside. The largest eigenvalue of
$$
 \frac1{256}\begin{pmatrix}126&128&0\\63&128&64\\0&128&128\end{pmatrix}
$$
is about 0.996124265716. [Calculations](menus.py) compare with direct 255-coordinate matrices and include earlier call budgets. The spectral prices assume grade certainty unless specified.

The method uses characters of the actual sign fibre. It does not grant independent access to the hidden orientation, an occurrence record or a prepared phase reference. Nonlinear partitions need not be dominated by the same measurement. In particular the [singleton obstruction](../23/Price.md) remains.
