# What a distinction can do

*A companion to The Obeliskal Theory of Otherness · Obelisk v6 · 11–12 December 2026, Chicago*

A swimming cell has come back to its starting orientation. Its receptor gives exactly the reading it gave at the start. Can it tell which side was brighter? A quantum instrument has recorded both populations of a two-level system. Can it tell what coherence would be lost in deleting the off-diagonal entries? A family of observers has measured every angular acceleration available to its instruments. Can it tell whether a small volume of freely falling matter expands?

In each case the first calculation is to hold the record fixed and vary what could have produced it. The quantity to be explained is the range of answers that survives this variation. The first two cases even admit a common two-by-two matrix. The third exposes a component invisible to a whole family of readings.

This chapter uses **static alternatives** until a specific instrument, control, dynamics or organism enters the argument. No before and after is needed to compare two assignments. The distinction matters because the [light and cell conversation](codex://threads/01a2677b-b45f-7851-b9ee-fe721d2c3d28) explicitly withdrew an earlier temporal foundation. The [correction ledger](/Users/will/Developer/obelisk-v6-wt/otherness/CORRECTIONS.md) records what changed.

## 1. A measure of what remains undecided

Let $X$ be the allowed realizations, $R$ the record, and $f$ a bounded scalar question. The fibre $X_r$ consists of all $x$ with $R(x)=r$. Write $d_r=\sup_{X_r} f-\inf_{X_r}f$ for a nonempty fibre.

**Proposition 1.** With exact access to $R$, arbitrary decisions and absolute error,

$$
\inf_g\sup_{x\in X}|g(R(x))-f(x)|=\frac12\sup_{r\in R(X)} d_r .
$$

**Proof.** For any two realizations in one fibre a single estimate must serve both. Its two errors sum to at least their separation. Take suprema. The midpoint of the two extremes on each fibre attains the bound, including when an extreme is only a limit. The lower bound survives randomization by taking expectations. This is a statement about available information. It gives no guarantee that a machine can find either endpoint efficiently.

There is a useful noisy version. Suppose the laws of the entire accessible transcript are $P_x$ and $P_y$, with total variation distance $\mathrm{TV}$ defined as the supremum of differences in event probabilities. For every estimator the larger expected error is at least

$$
\frac{|f(x)-f(y)|}{2}\bigl(1-\mathrm{TV}(P_x,P_y)\bigr).
$$

Integrate the sum of the two absolute errors against the common part of the laws, whose density is the minimum of their densities with respect to $P_x+P_y$. Its mass is $1-\mathrm{TV}$. The arithmetic midpoint generally needs the exact fibre to be known. A finite sample does not grant it.

For binary $f$, zero ambiguity means $f$ is constant on every fibre. In the project notation, a question is perpendicular to a pair when it takes equal values there. Then $S^\perp$ contains the pairs invisible to every question in $S$, and $S^{\perp\perp}$ contains exactly the questions recoverable from those answers. For finitely many input bits, a decision tree implements each such question when the calculus supplies constants, XOR and a controlled comparison that realizes AND,

$$
[x\ne(-1)^yx]=x\land y,\qquad x,y\in\{0,1\}.
$$

Ordinary XOR alone produces affine Boolean functions. The extra operation distinguishes signed marks. An infinite stream illustrates a separate limit. Its complete record determines whether any bit is one, while every fixed finite expression can miss a lone one.

[Calculus and finite support](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/calculus/README.md) · [Double orthogonality](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/perp/README.md) · [Adaptive version in the light inquiry](/Users/will/Developer/obelisk-v6-wt/light-inquiry/synthesis/01.md)

### Keeping the joint occurrence

Exact marginal tables can hide a joint event. Use four possible labels and three slots. For each ordered triple give it the multiplicity in the corresponding column.

| Triple type | Distinct triples | Collection A | Collection B |
|---|---:|---:|---:|
| All equal | 4 | 6 | 9 |
| Exactly two equal | 36 | 2 | 1 |
| All distinct | 24 | 0 | 1 |
| Total with repetitions | | 96 | 96 |

Each fixed pair of equal labels occurs 12 times in either collection. Each fixed pair of unequal labels occurs four times. This holds on all three pairs of slots. Give the labels the group law of $\mathbb F_2^2$. Ask how many rows have $A_1\oplus A_2=X$ and $A_2\oplus A_3=Z$ for distinct nonzero $X,Z$. The answers are zero and four. One middle label determines the whole triple, which must have three distinct entries. Even exact knowledge of all three pair tables leaves worst-case error at least two on this joint count. Retaining the association of the observations with the same row resolves it.

[Simultaneous records and the allowed compositions](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/realization/README.md)

## 2. One matrix for a sensor and a quantum question

Assume a nonnegative first harmonic $r(\phi)=a+x\cos\phi+y\sin\phi$. Define front, back, left and right readings $F=a+x$, $B=a-x$, $L=a+y$, $R=a-y$. Then

$$
M=\begin{pmatrix}F&y\\y&B\end{pmatrix},\quad
u_\phi=(\cos(\phi/2),\sin(\phi/2))^\mathsf T,\quad
r(\phi)=u_\phi^\mathsf T M u_\phi .
$$

The half angle represents directions of real lines. After one revolution $u$ changes sign while the reading stays fixed. The matrix is exactly the real pairing operator in the repository. Recoupling exchanges $x$ and $y$, so the second pairing reads the side values on its diagonal. This exchange is a reflection in the two coordinates. A physical quarter-turn would change a sign as well.

**Proposition 2 · A joint consequence of the sensor and entropy studies.** Fix $F,B\ge0$ with $s=F+B>0$ and allow all the matrices above that are positive semidefinite. The record consists solely of $F,B$. Let $e$ be the minimax error for estimating the normalized difference $(L-R)/s$. In a second interpretation let $\rho=M/s$ be a real qubit density, $\mathcal E$ delete the off-diagonal entries, and let the Hamiltonian be diagonal. At temperature $T>0$ let $\mathcal L$ be the free-energy loss of applying $\mathcal E$. With $h$ the binary entropy in nats,

$$
\boxed{
e=\frac{2\sqrt{FB}}{F+B},\qquad
0\le\frac{\mathcal L}{k_BT}\le
h\!\left(\frac{1+\sqrt{1-e^2}}{2}\right).
}
$$

Every value in the loss interval occurs. The alternatives producing greatest absolute steering ambiguity are also the endpoints of greatest loss.

**Proof.** Positivity is equivalent to $y^2\le FB$. The possible normalized differences fill $[-e,e]$, so the first claim follows from Proposition 1. Set $p=F/s$. The eigenvalues of $\rho$ are

$$
\frac{1\pm\sqrt{(2p-1)^2+4y^2/s^2}}{2}.
$$

The reduction preserves mean energy and leaves entropy $h(p)$. Input entropy decreases continuously from $h(p)$ at $y=0$ to zero at either determinant-zero endpoint. Finally $(2p-1)^2=1-e^2$. This proves both the identity and attainability.

This is a synthesis of two existing calculations. Its optical interpretation uses a calibrated angular model. Its thermodynamic interpretation adds a state, Hamiltonian, temperature and actual operation. The equation does not assign a heat cost to a turn.

| $F=B=1$ | Left | Right | $\det M$ | $\mathcal L/(k_BT)$ |
|---|---:|---:|---:|---:|
| $y=-1$ | 0 | 2 | 0 | $\ln 2$ |
| $y=0$ | 1 | 1 | 1 | 0 |
| $y=1$ | 2 | 0 | 0 | $\ln 2$ |

At saturation a single sign distinguishes the two sides. Entropy alone cannot choose it. At a known contrast $x^2+y^2$ one sign also suffices inside the cone. Without either promise the magnitude is missing as well. For $FB=0$ there is no ambiguity, and for $s=0$ there is no normalized state. The nonnegative response $(1+\sin\phi)^2$ gives $F=B=1$ and $L-R=4$, violating the first-harmonic bound through a second harmonic.

[Pairing operator and recoupling](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Substrate/PairingSpace.lean#L46) · [Sensor identity](/Users/will/Developer/obelisk-v6-wt/fusion-turn/Turn.lean) · [Scope and control](/Users/will/Developer/obelisk-v6-wt/fusion-turn/README.md) · [Thermodynamic assumptions](/Users/will/Developer/obelisk-v6-wt/light-inquiry/synthesis/01.md)

### An independent optical example

The six ideal wavelengths 420, 460, 500, 540, 580 and 630 nm give six columns $(1,\lambda,\bar x,\bar y,\bar z)^\mathsf T$ in the [CIE two-degree observer table](https://cie.co.at/datatable/cie-1931-colour-matching-functions-2-degree-observer). Signed five-row minors span the kernel in the saved exact calculation. Their positive and negative parts have equal sum. Normalizing each therefore produces two spectra with disjoint supports, equal radiant energy, equal mean photon number in the stated vacuum-wavelength convention, and equal three colour coordinates. A channel isolating 500 nm transmits about 63.20% of the first source and none of the second. On that two-source family the first five readings leave a worst-case error of about 31.60 percentage points. The sixth channel makes the entire six-column map invertible.

The respective energy-histogram entropies are 1.02802 and 1.52574 bits. A fair message choosing one of the two sources gives zero information through the five ideal mean readings and one bit through the additional filter. Entropy of a histogram, information about a message, and thermodynamic entropy answer different questions.

[Design and assumptions](/Users/will/Developer/obelisk-v6-wt/light-inquiry/COLOR.md) · [Exact tabular output](/Users/will/Developer/obelisk-v6-wt/light-inquiry/checks/spectra.json)

## 3. What the cell adds

A rotating receptor supplies a physical relation between angle and reading. Take $s(\phi)=b+a\cos(\phi-\theta)$ with $b\ge a>0$ and $v(\phi)=(\cos\phi,\sin\phi)$. Over a full uniform sweep every source bearing has the same distribution of brightness. Retaining the angle paired with each sample changes the answer,

$$
2\langle s(\phi)v(\phi)\rangle=a v(\theta).
$$

Expand the cosine. Over a turn the mixed product averages to zero and each squared component averages to one half. For an actuator whose signed response uses the reading a phase $\delta$ earlier, twice the mean push is $a v(\theta+\delta)$. The source-directed component changes sign when the delay changes from zero to a half-turn. The light and mean-square input have stayed the same.

For the two bearings $\pm\beta$, $0<\beta<\pi$, the reading after one full turn is identical. The sign of the deviation from background at $270^\circ$ distinguishes them. At a proposed angle $u$ the exact error without that bit is $a\sin\beta\,|\sin u|$. Its value at a half-turn is zero. A test at that angle could fail to detect a perfectly preserved memory. The known background, known contrast and retained final reading are part of the cost accounting.

### What has actually been observed

In *Chlamydomonas reinhardtii*, [Wang and Tsang, Fig. 2C–D](https://pmc.ncbi.nlm.nih.gov/articles/PMC12184369/) measured the phase relation between eyespot rotation and helical swimming. During oscillatory phototaxis under steady illumination they reported the following means and standard errors.

| Portion of trajectory | Phase offset in radians |
|---|---:|
| Retreat, first half | $4.54\pm0.30$ |
| Retreat, second half | $2.24\pm0.44$ |
| Approach, entire leg | $1.89\pm0.36$ |

The sample comprised 34 retreat and 21 approach observations from six cells. The phase had shifted toward the approach value while the direction of travel still indicated retreat. The eventual turning points defined the halves retrospectively. A prospective test would have to use only data available before the turn on previously unseen cells. This measured phase and the model delay $\delta$ describe different quantities.

[Berthold and colleagues](https://pmc.ncbi.nlm.nih.gov/articles/PMC2483371/) recorded light-induced electrical currents in this alga. A different organism shows why a single electrical variable may be inadequate. [Eckert and Naitoh](https://pmc.ncbi.nlm.nih.gov/articles/PMC2203010/) found that anterior cilia in *Paramecium* reversed earlier and more strongly than posterior cilia during depolarization despite nearly uniform potential across the cell. Region and local sensitivity can matter even when an electrical reading looks the same.

A current becomes relevant to guidance when its variation reaches the machinery of action. To assign a biological value to that guidance one must specify an outcome for the organism independently of the cue. A reliable indicator of where light falls can give bad guidance about where to swim. This is where the inquiry into the organism and its milieu acquires an empirical question.

### The burden of demonstrating memory

With balanced world sign $W$ and trace sign $M$, put $p=\Pr(W=M)$. The joint law has diagonal entries $p/2$ and off-diagonal entries $(1-p)/2$. An optimal decoder succeeds with probability $\max(p,1-p)$. Either coordinate can be flipped independently without changing the law exactly when $p=1/2$. Simultaneous reversal always works. The two named Obelisk exchanges preserve the diagonal and off-diagonal classes separately for every $p$. Confusing those two permutation actions produced an earlier overstatement about broken symmetry.

An organism can act successfully on every symmetric choice $+u,-u$ by following the retained sign, since the contrast is $2y\sin u$. Success alone does not demonstrate internal evaluation of alternatives. At finite horizon a table of actions indexed by observation histories reproduces any deterministic simulator's external behavior without a memory bound. Evidence for an internal simulation would have to distinguish mechanisms, for example by showing that alternative-specific internal states influence a later choice when the immediate cue and action history are fixed. The biological observations above leave both that mechanism and any threshold for cognition unresolved.

[Cell, sensor and memory proofs](/Users/will/Developer/obelisk-v6-wt/cell-and-milieu/CELL.md) · [Controls and provenance](/Users/will/Developer/obelisk-v6-wt/cell-and-milieu/README.md) · [Symmetry correction](/Users/will/Developer/obelisk-v6-wt/fusion-turn/SYMMETRY.md)

## 4. The memory required by a question

Take histories as a new carrier and supply a family $\mathcal Q$ of permitted later tests. Assign each history its row $(q(h))_{q\in\mathcal Q}$ of answers. In an exact deterministic task the least number of distinguishable retained states equals the number $K$ of different rows. A common state cannot answer a separating test correctly on both histories. A row index suffices. A fixed-width binary register therefore needs $\lceil\log_2 K\rceil$ bits for finite $K$.

A bright half-turn in $2N$ slots can begin in any slot $1,\ldots,N$, with its start and finish invisible at slot zero. When $N=16$, the number of bright slots needs zero retained bits because it is fixed. Whether slot eight was bright needs one bit. If a single slot may be named **after** the turn, four bits are necessary. For starts $k<l$ the query at slot $k$ separates them. One physical revolution and one eventual binary answer can therefore require zero, one or four bits, depending on the question family.

For a predictive state, replace answers by laws of future transcripts under allowable controls. If the family includes every admissible continuation after each action and outcome, equality of rows survives updating on any common branch of positive probability. Divide equal joint probabilities for that branch and continuation by the common branch probability. The equivalence classes then form a sufficient Markov state. Every exact deterministic summary must refine them. Without continuation closure, an allowed operation can expose a distinction absent from the current row. With stochastic encodings one may realize many rows as mixtures of a few hidden states, so the count of distinct rows is no general lower bound on that different resource.

[Markov discussion](codex://threads/01a26769-2d38-7460-b812-8301d3c1b20f) · [Exact query count](/Users/will/Developer/obelisk-v6-wt/cell-and-milieu/CELL.md#L146) · [Execution and retained registers](/Users/will/Developer/obelisk-v6-wt/forcing/execution/README.md)

### Two sharp finite tests

For the four half-axis preparations in the plane and the two damped reflections $\theta\mapsto-\theta$ and $\theta\mapsto\pi/3-\theta$, both multiplying the radius by $a\in[0,1]$, a classical device with at most four hidden states suffices exactly when $3a^2\le2$. The 56 probabilities for two readings, four preparations and all seven words of length at most two already decide this. Each passing device works for every word. The key is that the span of prepared distributions has dimension at least three, leaving at most one rank increase in a four-state representation. Comparing one more gate establishes the intertwining on its invariant span. The geometric bound on invariant polygons supplies the threshold.

A different experiment requests ten mean vectors $\pm c e_i$ in five dimensions, using probability mixtures over six fixed states in the cube. The precise condition is

$$
c B_1^5\subseteq\operatorname{conv}(v_0,\ldots,v_5)\subseteq B_\infty^5
\quad\text{for some }v_i
\quad\Longleftrightarrow\quad
0\le c\le3-\frac{4\sqrt3}{3}
$$

for nonnegative $c$. At equality the simplex is unique up to signed coordinate permutations and state relabeling. The first cutoff and the six-state construction have Lean proofs. The unrestricted six-state upper bound and equality classification use a separate exact computer-assisted argument.

[Four states and the seven words](/Users/will/Developer/obelisk-v6/research/record-cutoffs/four_state_sixty.md) · [Six-state theorem and proof status](/Users/will/Developer/obelisk-v6/research/record-cutoffs/six_sharp.md) · [Attaining table](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Memory/HadamardSix.lean)

### A recorded measurement can reverse

In a specified weak-measurement model the two surviving Kraus operators are $K_+=\mathrm{diag}(2,1)/\sqrt5$ and $K_-=\mathrm{diag}(1,2)/\sqrt5$. Their product is $(2/5)I$. For a specified initial state the signed count $n=N_+-N_-$ determines the normalized state and hence all future outcome probabilities under fixed repeated use. It does not determine the probability of the entire past string. Each first-return word of length $2j$ restores the state, with probability $(4/25)^j$. There are $2C_{j-1}$ such words, where $C_j$ are Catalan numbers. The eventual return probability is therefore $1-\sqrt{1-16/25}=2/5$. With a uniform prior over the two basis states the next plus probability is $(4\cdot4^n+1)/(5(4^n+1))$, strictly increasing in $n$. Thus this count is also minimal for that predictor. A different measurement basis on the same auxiliary system gives reversible unitary branches with a retained flag.

The associated geometric claim changed under further review. In meridian coordinates $x=1-h$, $y=r$ the generator $yX+xJ$ has square $(y^2-x^2)I$ when $X^2=I$, $J^2=-I$, $XJ=-JX$. Additivity of a sector area under subdivision and scaling by the square of a common contraction give $A=A_0(y^2-x^2)$. Indeed $F(t)=A(t,1)$ obeys $F(xy)=F(y)+y^2F(x)=F(x)+x^2F(y)$. Those premises leave the area unit $A_0$ free.

A proposed two-qubit coupling $G=yJ\otimes X+xX\otimes J$ with free local complex unitaries permits perfect state transfer even at $x=y>0$, including correlations with an untouched spectator. In this control model the sharp interaction budget is $\pi/[2(x+y)]$. Thus exact transfer imposes a cost on the proposed interaction while allowing a zero meridian discriminant. The argument for a necessary positive physical area from recoverability fails.

[Earlier area proposal](codex://threads/01a26769-2d38-7460-b812-8301d3c1b20f) · [Revised proof and controls, Proof.md §§2–4](/Users/will/Downloads/Obelisk-Recovery-and-Area.zip) · [Independent session reporting the correction](codex://threads/01a26759-4efe-76b1-b0b8-2292d8568d7c)

## 5. How much quantum structure survives

Three statements about a balanced comparison have different hypotheses.

**A binary sign record.** For aligned signs $U,V$ and a specified weighting of samples,

$$
\Pr(U\ne V)=\frac{1-\mathbb E(UV)}2,\qquad
H_2([U\ne V])=h_2\!\left(\frac{1-\mathbb E(UV)}2\right).
$$

Here $h_2$ is in bits. Orthogonality of the uncentred sign columns gives exactly one bit of disagreement entropy. For independent draws of one binary source with probability $p$, disagreement $q=2p(1-p)$ determines the source entropy $h_2((1-\sqrt{1-2q})/2)$. It generally differs from $h_2(q)$. For three outcomes the distributions $(1/2,1/2,0)$ and $(2/3,1/6,1/6)$ have identical disagreement $1/2$ but different entropies. A binary-tree decomposition recovers the full entropy if every conditional comparison and node mass is retained. At ten identifiable positions with answer names erased, a 5–5 split permits 126 patterns while 4–6 permits 210. The asymptotic rate peaks at balance even though the finite code length can fall there.

**Three charge measurements.** Choose one of three axes uniformly. Draw independent signs from two prepared vectors $v,w$ conditional on that axis. After discarding the axis label the mismatch probability is $(1-v\cdot w/3)/2$. Consequently one bit means orthogonality of these **bias vectors**. Orthogonal pure quantum rays have opposite Bloch vectors. The crossed preparations $(2,1,-2)/3$ and $(1,2,2)/3$ have conditional mismatch rates $7/18,7/18,13/18$. Their pooled entropy is one bit and the mean conditional entropy about 0.926854 bits. A separate detector can still be biased.

**Complex amplitudes.** For $x,y$ not both zero set $p_z=\|x-zy\|^2/(\|x-zy\|^2+\|x+zy\|^2)$ for $|z|=1$. The two balances $h_2(p_1)=h_2(p_i)=1$ kill the real and imaginary parts of $\langle x,y\rangle$ separately. A single phase fails on $y=ix$. This is a norm identity. Calling these ratios frequencies adds a detector model.

[Binary and tree proofs](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/entropy/README.md) · [Amplitude and inversion theorems](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/reverse/README.md) · [Counterexamples preserving selected tests](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/falsification/README.md)

### What a detector must respect

On eight two-slot signed records let $X$ exchange slots, $Z$ reverse the second mark and $C$ reverse both. Their operations obey $XZ=CZX$ and $(XZ)^2=C$. The four names obtained by identifying opposites forget the order difference. Keeping real contrasts odd under $C$ makes $C=-I$ on four real components. In a suitable orthonormal frame write $v=(a,b,c,d)$ and $Kv=(-c,-d,a,b)$. Then $K^2=-I$ and $K$ commutes with both exchanges. The quarter-turn $XZ$ also squares to $-I$ but anticommutes with the exchanges. The scalar role of $K$ requires the commutation property.

Impose $0\le w(v)\le\|v\|^2$, the parallelogram law for the weight, constant normalized response separately on the definite $Z+$, $Z-$ and $X+$ sectors, and a unit input of certainty and one of impossibility. Polarization yields a bounded symmetric quadratic form. The sector tests reduce ten real coefficients to four, exactly those of a Hermitian two-by-two matrix. Bounds and calibration make its eigenvalues one and zero. For unit $u$ at certainty,

$$
w_u(v)=(u\cdot v)^2+(Ku\cdot v)^2
=\left|\langle(a_u+ic_u,b_u+id_u),(a+ic,b+id)\rangle\right|^2 .
$$

For normalized inputs this recovers the Born transition formula in this representation. The missing coordinate matters. The states $(1,\pm i)/\sqrt2$ agree on the real $X,Z$ readings and differ maximally on $Y$. Declaring every hidden change individually invisible removes that direction. Comparing the two orders of hidden changes retains it.

An integer route in the [formula-atlas follow-up](codex://threads/01a26b9b-c271-7340-81c4-9c7d6d50e380) adds a separate premise. If comparing two collections distributes over concatenation in either input and self-comparison is empty, expanding the comparison of $AB$ with itself makes $K(A,B)$ and $K(B,A)$ mutual inverses. Expanding $K(AB,CD)$ in two orders and cancelling the end terms forces generated answers to commute. This derives an abelian group of outcomes. It allows torsion and trivial outcomes. Faithful signed integer counting needs a suitable representation.

In that integer model the alternating operator $H(a,b,s,t)=(-s-t,t-s,a+b,a-b)$ has $H^2=-2I$. The determinant of the response table with columns $(a,b)$ and $(-b,2a)$ is $2a^2+b^2$. This explains the square in the count. For two counts $9,3$ the rules $N/(N+M)$ and $N^2/(N^2+M^2)$ give $3/4$ and $9/10$ while agreeing at certainty, impossibility and equality for all nontrivial pairs. A rule identifying a normalized count with observed frequency still carries content.

A stronger failure survives continuous tests. For unit $v,w$, put $t=v\cdot w$, $c=v\times w$. The smooth detector
$$
p_1(v,w)=\frac{1+t}{2}+\frac{t(c_1c_2c_3)^2}{4}
$$
respects reciprocity, exchange-axis calibrations, conjugation by the preparation and every orthogonality tie. At $v=(1,2,2)/3$, $w=(2,2,-1)/3$ it gives $768437/1062882$ instead of $13/18$. A randomized mixture test distinguishes the rules. The counterexample and the conditional reconstruction are compatible because the detector lacks the stronger pooling structure.

[Real contrasts and detector reconstruction](/Users/will/Developer/obelisk-v6-wt/forcing/reconstruction/README.md) · [Integer exchange](/Users/will/Developer/obelisk-v6-wt/forcing/bridges/README.md) · [Covariant detector control](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/falsification/Covariant.lean)

### What the entropy record can recover

On the full real unit ball, five fixed pooled entropies at $e_1,e_2,e_3,(1,2,2)/3,(2,1,-2)/3$ determine $v$ up to $v\mapsto-v$. Equal entropies determine equal absolute projections. Each reference kills either the sum or difference of the two candidate vectors. At least three kill the same vector and every triple spans. With four references, split them into pairs and choose a nonzero perpendicular to each pair. The sum and difference of these two perpendiculars, scaled into the ball, defeat the proposed recovery.

Eleven specified initially balanced tests with fixed references constrain an affine ball map to $v\mapsto av$. Nine axis tests remove translation and off-diagonal terms. Two oblique tests equate the three diagonal entries. Ten homogeneous equations leave dimension at least two in the twelve-dimensional affine parameter space, allowing a small nonscalar ball map. For a stationary semigroup satisfying the eleven tests at every time, either all positive times erase the signal or $a(t)=e^{-\gamma t}$ with $\gamma\ge0$. Indeed $a(t)=a(t/2)^2\ge0$ and, if it survives, $-\ln a(t)$ is additive and nonnegative. Matching the entropies alone cannot replace the semigroup law on states, since the measurements lose a sign.

The entropy deficit of a sign product with mean $m$ is $1-h_2((1-m)/2)=m^2/(2\ln 2)+O(m^4)$. At positive decay rate and nonzero starting overlap, comparing to a fixed reference gives an asymptotic deficit proportional to $e^{-2\gamma t}$. Comparing two independently prepared copies that both decay gives $e^{-4\gamma t}$. Here elapsed time and stationary composition have entered explicitly.

[Five and eleven tests, proofs, and limits of the formal replay](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/reverse/README.md) · [Sign-changing semigroup control](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/falsification/Rate.lean)

## 6. What survives a physical boundary

There are three separate costs in the recent work. How much state space must cross a boundary? How much free energy does enforcing an observation rule remove? How much work does a device spend to acquire a record? Even one binary record gives three different answers.

### The observable algebra

Let $\mathcal B\subseteq\mathcal R$ be finite-dimensional unital matrix algebras closed under adjoint and $\mathcal E$ the trace-preserving conditional expectation onto $\mathcal B$. Equal $\mathcal E\rho$ means equality on all visible effects. For arbitrary finite experiments with memory and independent copies, enlarge the visible algebra $\mathcal V$ to include the laboratory memory and the tensor products of the visible inputs. Suppose the adjoint of each recorded instrument branch satisfies $\Phi_y^*\mathcal V\subseteq\mathcal V$. Pulling a final effect backward along any chosen branch keeps it visible. Thus equal visible inputs give equal laws for the entire adaptive transcript, including all failures. It is essential that the hypothesis holds for each recorded branch. A random basis change with a recorded flag can reveal information that averaging over the flag hides.

For $H\in\mathcal B$ and a temperature $T$, the free-energy change under the specified reduction is

$$
\mathcal L(\rho)=k_BT\,[S(\mathcal E\rho)-S(\rho)]
=k_BT D(\rho\Vert\mathcal E\rho).
$$

Trace pairing preserves mean energy and the expectation of $\ln(\mathcal E\rho)$ on its support. For qubit dephasing a coherent equal superposition and the maximally mixed state have the same populations and losses $k_BT\ln 2$ and zero. The worst error over all qubit states under branch closure is exactly $k_BT\ln 2/2$, by the common transcript and a constant midpoint. A 45-degree polarization analyzer distinguishes that pair but misses their circular-polarization counterpart. On two independent copies the singlet probability $(1-\operatorname{Tr}\rho^2)/2$ recovers purity and hence the loss alongside the population readings. Correlated copies invalidate this formula.

[Adaptive indistinguishability and optical controls](/Users/will/Developer/obelisk-v6-wt/light-inquiry/synthesis/01.md)

### A graph of overlapping records

With represented binary edge labels $x\in\Sigma$, vertex parities $y=\partial x$ and spaces $U_x$, the overlap permits coherent blocks within a parity class. Reading each edge separately removes the off-diagonal blocks. Put $m=\max_y|\{x\in\Sigma:\partial x=y\}|$. Then $m\le 2^{\beta_1}$ because the difference of two equal-parity labels is a cycle. Equality requires at least one full cycle coset in the represented support.

For a fixed visible density $\sigma=\bigoplus_x\sigma_x$, use the descending eigenvalues of each subnormalized block as the joint probabilities $\Pr(X=x,J=j)$ and write $Y=\partial X$. The set of possible losses in units of $k_BT$ is exactly

$$
[0,H(X\mid Y,J)]\ \subseteq\ [0,\ln m].
$$

Indeed factor each parity block of a completion as $AA^\dagger$. Each block row $A_x$ has $A_xA_x^\dagger=\sigma_x$. For a rank-$k$ projection the trace against $\sum_xA_x^\dagger A_x$ is at most the sum of the largest $k$ eigenvalues of every summand. Aligning the ordered eigenspaces attains these bounds simultaneously. The resulting spectrum is the law of $(Y,J)$, which minimizes entropy by majorization. The visible state itself has entropy $H(X,J)$. Interpolation supplies every intermediate value.

The archived four-cycle example uses two equally likely edge labels with visible blocks $[1/2]$ and $I_2/4$. Allowing correlated preparations for two copies with exactly the same product visible record raises the maximum from $2M_1=0.954771$ to $M_2=1.045741$ nats. The respective optimized spectra are $(9,3,3,1)/16$ for the product and $(9,5,1,1)/16$ for the joint completion. In the many-copy problem the per-copy maximum approaches $H(X\mid Y)$. The cycle count by itself does not settle the physical loss.

[Fixed-record proof and asymptotic cases](/Users/will/Developer/obelisk-v6-wt/light-inquiry/synthesis/02.md) · [Categorical overlap worktree](/Users/will/.codex/worktrees/categorical-overlap/obelisk-v6/research/categorical-overlap/overlap.md)

### The work of writing can remain invisible

The driven register model fixes total jump rates $a=\nu e^{d/2}$ and $b=\nu e^{-d/2}$, hiding three mechanisms for each jump. Their fractional rates sum to one in each direction. Changing their allocation leaves every observed state path and dwell time unchanged, even under feedback that cannot address individual mechanisms. A hidden driven fraction $\theta$ and dimensionless work amplitude $A$ add mean work $\theta A\tanh(A/2)$ in thermal units per jump. For the specified finite write at tilt magnitude $\ln 3$, $A=\ln81$, and fractions $1/4$ and $3/4$, the error is $3/8$ and the acquired information about 0.03158 nats for both. Their respective mean work costs are about $0.483\,k_BT$ and $1.174\,k_BT$. Even a perfect visible record of the write leaves that cost undecided.

[Detailed balance, controls and work accounting](/Users/will/Developer/obelisk-v6-wt/light-inquiry/synthesis/03.md)

### Quantum memory at one common cut

In one parity sector of $2m$ Majoranas, $D=2^{m-1}$. A single trace-preserving quantum encoder and decoder through dimension $k$ must return every specified even monomial $P_S$ of degree at most $2t$ in one fixed basis to operator-norm error at most $\varepsilon$ in the Heisenberg picture. Every transmitted flag counts. If $R_t$ is the limiting minimum $\log_2 k/(m-1)$, the shared-cut manuscript gives, for fixed $t$ and $0<\varepsilon<1/2$,

$$
1-R_t=g\!\left(1-(1-\varepsilon)^{1/(2t)}\right),\qquad
\lim_{t\to\infty}t(1-R_t)=C_Q\frac{-\ln(1-\varepsilon)}2 .
$$

Here $g(x)$ is the supremum of $(S(\rho_R)-S(\rho_B))/n$ in bits over finite $n$-mode matching-parity bipartite states with defect at most $x$. The defect is $1-\operatorname{Tr}(\rho\sum_i\gamma_i^\mathsf T\otimes\gamma_i/(2n))$. The multiplier $C_Q$ optimizes the same entropy gain per defect over positive defects up to one.

The paper bounds $1.078066172756<C_Q<1.91227328896$. Random discard has leading multiplier one. The improvement is at least 7.8066% **relative to the leading savings of random discard**. A translated-filter proposal failed the common-cut constraint even though individual Kraus ranks looked small. Both marginal conditions force the total Bell weight at any fixed shift to be at most $k/D$. A channel supported entirely at zero shift therefore requires $k\ge D$. The unrestricted optimum remains undetermined. The rate formula is a written research proof. The supplied small-matrix checks verify algebraic identities and numerical bounds, without certifying the asymptotic proof.

[Shared-cut theorem and converse](/Users/will/Developer/obelisk-v6-wt/joint-record-memory/shared-cut/shared-cut.tex#L46) · [Recorded verification](/Users/will/Developer/obelisk-v6-wt/joint-record-memory/shared-cut/verification.txt) · [Earlier collective construction](/Users/will/Developer/obelisk-v6-wt/joint-record-memory/joint-records.tex)

A separate exact compression problem exhibits the price of forgetting a sign. For an even number $m\ge2$ of parallel phase comparisons with $L=m|E|s^2/2\le\pi/2$, the allowed saving $1-k/D$ is at most $\sin^2 L$ for a known sign and $\tan^4(L/2)$ for one code valid for either sign. Both bounds are attained under the stated calibration at zero field, fixed-magnitude preparation, joint controls and full purification preservation. The leading behavior moves from $L^2$ to $L^4/16$. At $k=D/2$ the threshold moves from $\pi/4$ to about $1.39837$. These are properties of a specified preparation and a shared decoder.

[Exact phase experiment](/Users/will/Developer/obelisk-v6-wt/gravity-signed-queries/signed.tex#L31) · [648 reconstructed states](/Users/will/Developer/obelisk-v6-wt/gravity-signed-queries/verification.log)

## 7. Three questions often folded into gravity

A comparison can define a quadratic form. A family of measurements can recover a curvature tensor. A source law can predict how the geometry changes. Each claim requires its own argument.

### Which quadratic form?

On the four invariant Boolean rules use the inequality matrix $D=\mathbf1\mathbf1^\mathsf T-I$. Signed counts give $Q(v)=v^\mathsf T Dv=(\sum_i v_i)^2-\sum_i v_i^2$. The constant vector has eigenvalue three and the three contrasts have eigenvalue minus one. Restrict to differences of unit-mass distributions and the positive direction disappears. Alternatively the squared norm of the measured response $Dv$ has eigenvalues $9,1,1,1$. The measurement statistic and variation of total count both do work in obtaining the Lorentzian signature.

For positive four-bin counts $p,q$ of totals $t,s$, choose the normalized score $K_0(p,q)=1+2Q(p-q)/(3ts)$. In the real extension define $X=(p_1+p_2-p_3-p_4,p_1-p_2+p_3-p_4,p_1-p_2-p_3+p_4)/\sqrt3$ and $f=4Q(p)/(3t^2)=1-|X/t|^2$. The second-order part of $2(1-K_0)$ gives $g_0=(-dt^2+|dX|^2)/t^2$. In this chart the free trajectories of the competing family are the unparametrized geodesics of $g_\lambda=f^{-\lambda}g_0$. Equivalently, keeping constant $g_0$ speed and putting $W=-\operatorname{grad}_{g_0}\log(f)/2$,

$$
\nabla^0_VV=\lambda\,[g_0(V,V)W-g_0(V,W)V].
$$

The right side is orthogonal to $V$, even under velocity reversal, and parallel to $V$ on null paths. On the full positive domain $f$ can be determined from the global score profiles, giving covariance under global score symmetries. Yet for initially parallel transverse variations at the central launch,

$$
j''=(1-\lambda)j,\qquad j(0)=1,\quad j'(0)=0.
$$

At $\lambda=0,1,2$ the respective separations are $\cosh s,1,\cos s$. Since all real $\lambda$ are allowed in this family, the possible initial acceleration has unbounded diameter for the same static score. A law uniquely definable in the unmarked *local* score language would commute with local comparison reversal. Reversibility would then force zero tangent acceleration. The extra definability requirement selects a smaller class of laws.

With a marked four-cycle $C$, two permutation readings recover a useful omitted statistic,

$$
\frac{Q(p)}{t^2}=\frac3{16}\,[1+2K_0(p,Cp)+K_0(p,C^2p)].
$$

The two original named swaps have two orbits, leaving a contrast invisible. The four-cycle is transitive. Once the statistic is available both proposed clocks can be computed. Their elapsed times on prescribed common rescaling paths have different ratios between a tie and a uniform bag, $\sqrt{2/3}$ and one for $\lambda=0,1$. The choice of which clock a physical instrument follows remains empirical.

[Count geometry](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/counts/README.md) · [Family and symmetry argument](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/selection/README.md) · [Local reversal](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/local-reversal/README.md) · [Four-cycle and rival clocks](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/sufficiency/README.md)

### Which curvature?

On the added four-dimensional bi-invariant Lorentzian group model the invariant bracket obeys $g([u,v],w)=\mathrm{vol}(a,u,v,w)$. The Levi-Civita connection on invariant fields is half the bracket, giving
$$
R(u,v)w=-\tfrac14[[u,v],w],\qquad
\mathrm{Ric}(k,k)=g(a,k)^2/2=\omega^2/2
$$
for null $k$. An initially parallel unit beam has $A(s)=\cos^2(\omega s/2)$ before its first caustic. In the separately calibrated three-charge experiment $q(s)=(1-\sin(\omega s)/3)/2$ and $H(s)=h_2(q(s))$. Differentiation gives

$$
-A''(0)=\mathrm{Ric}(k,k)=-\frac{9\ln 2}{2}H''(0).
$$

A finite algebraic version follows by averaging the two amplitude orders $GA$ and $AG$ with $G=\operatorname{diag}(z,1)$ and $A$ in the transverse Pauli plane. The resulting squared factor is $|(1+z)/2|^2$. With $z=e^{-i\omega s}$ this is the same cosine square. At $z=-1$ the coherent sum vanishes while a random choice of either unitary ordering preserves unit norm. Even here, $H$ is one bit both at the start and at the first caustic.

Outside the homogeneous class the wave metric
$$
ds^2=2\,du\,dv+dx^2+dy^2+d(x^2-y^2)\,du^2
$$
has vanishing Ricci tensor for $d=0$ and $d=1$. The corresponding initially parallel beam areas along the central ray are $1$ and $\cosh s\cos s=1-s^4/6+O(s^8)$. The fourth derivative distinguishes flat space from the wave where the Ricci trace misses it. Likewise a plane pulse can leave two bundles at equal width $4/5$ with slopes $-3/5$ and $-3/10$. Unit free drift gives areas $1/25$ and $1/4$. An area alone omits a velocity. In spherical collapse fresh rays after the pulse still encounter a tide, a different kind of persistence.

The compass calculation takes a known four-dimensional Lorentz inner product, calibrated observers and initially parallel geodesic separations. Four distinct timelike velocities give at most 17 independent angular readings. Five specified velocities supply 19 of 20 components, leaving the scalar constant-curvature mode. A volume acceleration resolves it. A different optical construction obtains rank 19 from nine traces and ten shear contrasts. These are inverse problems with a specified geometry and ideal derivatives.

[Algebra and beams](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/focusing/README.md) · [Order comparison](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/geometry/README.md) · [Vacuum control](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/falsification/README.md#L45) · [Compass and scope](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/gravity/README.md) · [Optical rank and pulse checks](/Users/will/Developer/obelisk-v6-wt/gravity-recovery/replay/stdout.txt)

### Which law couples a source to the geometry?

The spherical model makes that question tractable. For $N=\begin{pmatrix}0&1\\0&0\end{pmatrix}$, $N^2=0$, each shear $I+tN$ preserves the determinant of a Hermitian matrix $H$ under congruence. Average the matrices first for a centred random $t$ of variance $\beta$. The result is $H+\beta NHN^\dagger$, whose determinant changes by $\beta H_{22}^2$. Average the determinants first and the change is zero. These are different physical prescriptions even on the same signed records.

The finite square-table calculation adds stability under inserting labels, cone preservation, additive identical writes, dilution of the mean single-event response, uniform initial data, and equal sharing within each row. With one coincident position per row it gives $u=\beta k/n$ after $k$ events among $n$ labels. Add an areal radius $r=hn$, packet energy $\varepsilon_h$, common propagation symbol and spherical interpretation. The radial metric coefficient becomes

$$
f=1-u=1-\frac{2G_*E}{r},\qquad E=k\varepsilon_h,
\qquad G_*=\frac{\beta h}{2\varepsilon_h}.
$$

The smooth ingoing limit in that model has the Vaidya form. Its exterior after a pulse is Schwarzschild. From the saved finite calculation at $h=1/16$,

| Radius | Tangential contrast | Radial contrast | Relative error |
|---|---:|---:|---:|
| 4 | $-12287/262080$ | 0 | 0.01628% |
| 8 | $-49151/8388096$ | 0 | 0.00407% |

The magnitude ratio is $8.00097682085$ against the target eight from $r^{-3}$ scaling. Determinant-first averaging gives a flat control. Erasing the record gives zero exterior response, and removing row sharing lets individual probes disagree. In the distinct charged model the saved reconstruction at $r=10$ gave $0.805000010$ for a target $0.805$. Raw coupling estimates at radii 10 and 20 were $0.998347$ and $0.996646$ with the calibration set to one. Two provisional numerical error constants failed. These are calculations against known mathematical targets.

An associated symmetry result uses the entire group of complex invertible matrices with determinant of modulus one. In dimension two, $C(U)=U/\det U$ is the unique nonidentity continuous automorphism over the same action on all Hermitian forms in this model. The phase cancels under congruence and $\det C(U)=1/\det U$. A coherent comparison of alternating pairs with common endpoints and reference can detect the reversal. On determinant-one matrices it is the identity. This distinguishes the extended phase model from the original determinant-one joins.

[Square-table hypotheses](/Users/will/Developer/obelisk-v6-wt/gravity-cells/README.md) · [Raw rational scores](/Users/will/Developer/obelisk-v6-wt/gravity-cells/evidence/stdout.txt) · [Charged model and failed tolerances](/Users/will/Developer/obelisk-v6-wt/gravity-record-dynamics/README.md) · [Two-cell nonadditivity control](/Users/will/Developer/obelisk-v6-wt/gravity-record-pulse/joint.log)

### A clock can keep the scale finite

One fixed-strength tick of duration $h$ gives $G_*=h^2/(2\pi\hbar)$ in the exchange-clock proposal and hence vanishes under refinement. For involutive unitary exchanges $U_j$ let $P_j=(I-U_j)/2$ and stack the comparison outcomes $C\psi=\bigoplus_jP_j\psi$. Define $K=C^\dagger C$ and $L=CC^\dagger$. Associativity gives $LC=CK$, even for noncommuting projectors. Thus $V C=C U$ with $V=e^{-i\pi L}$ and $U=e^{-i\pi K}$. The matched accumulation

$$
B_0=0,\quad B_{k+1}=VB_k+CU^{k+1},\quad
B_m=mCU^m,\quad B_m^\dagger B_m=m^2 K
$$

follows by induction. Assign source energy $E=(\pi\hbar/h)\langle K\rangle$ and adopt the same radial prescription for one persistent source. Then $\beta=m^2\langle K\rangle$ and $G_*=T^2/(2\pi\hbar)$ at fixed $T=mh$. Independent fresh comparisons instead give $m\langle K\rangle$. At sixteen ticks their normalized gain is $1/16$, a single tick gives $1/256$, and matched accumulation gives one. The calculation introduces a comparison register, specific phase winding, matched clock and a nonunitary shear of coefficients. Its recording duration $T$ has no independent microscopic prediction here.

A collision with source map $S$ transports an existing comparison by an isometry $A$ satisfying $A C_i=C_o S$ exactly when $S^\dagger K_o S=K_i$. Necessity follows by taking the Gram matrix. Conversely this equality makes $A(C_i\psi)=C_oS\psi$ well-defined and inner-product preserving on the active range. With generator intertwining as well, twelve constructed channel transfers at tick 11 of 16 reached full strength. Restarting from blank gave $25/256$. A family of already mature records can propagate at arbitrary scale, so transport alone does not determine the coupling.

The blank-start obstruction is quantitative. Assume a positive causal covariant release law for an isolated null packet whose momentum $p$ is its sole datum. Null rotations fixing $p$ force its finite probability measure onto the ray. In coordinates $u=t-x$, $v=t+x$, the ratio $y/u$ translates under those rotations. Disjoint unit strips would have equal probability away from $u=0$, which forces zero mass there. Causality removes the remaining transverse coordinates. A boost sending $p$ to $2p$ therefore gives $F_{2p}(T)=F_p(T/2)$. If $F_p(T)=1$ and $F_p(T/2)\le1/4$, two co-located $p$ packets differ from one $2p$ packet by at least $3/4$ in released fraction at the deadline. The quadratic profile reaches the bound. A rule intended to see only additive null flux must explain which premise it drops or which additional physical datum it retains.

[Clock, controls and null-packet proof](/Users/will/Developer/obelisk-v6-wt/gravity-scale/README.md) · [Saved collision and delay results](/Users/will/Developer/obelisk-v6-wt/gravity-scale/checks.txt) · [Kinetic hypotheses and independent reader calibration](/Users/will/Developer/obelisk-v6-wt/gravity-collisions/README.md)

### Inference and computation have different limits

In the three-register packet problem, two histories give identical counter records at $n=6$ and both have four packets in total. During the quiet interval one has $k=4$ early packets and the other $k=0$. Under the stated spherical calibration the dimensionless curvature $\mathcal I=12(k/n)^2$ is respectively $16/3$ and zero. The exact record therefore leaves worst error $8/3$ over these two cases. Observing whether the distinguishing packet fired resolves this ambiguity.

A different question asks whether **every** compatible history gives positive curvature. The session's reductions from three-dimensional matching make polynomial-time decision of that universal property equivalent to $P=NP$ for the encoded family. A polynomial algorithm for the decision would still give no information about which of the two compatible histories occurred. The polynomial reductions are written arguments and the finite algebra has a separate Lean check. The equivalence solves neither the general complexity question nor the microscopic origin of the metric.

[Packet model and statement](/Users/will/Developer/obelisk-v6-wt/gravity-complexity/README.md) · [Reduction](/Users/will/Developer/obelisk-v6-wt/gravity-complexity/hardness.md) · [Finite controls](/Users/will/Developer/obelisk-v6-wt/gravity-complexity/evidence/stdout.txt)

## 8. What the synthesis claims

The common object across these studies is a family of alternatives together with the comparisons that can reach a particular reader. Logical consequence concerns the questions constant on its fibres. Quantitative inference concerns the range of the remaining questions. A physical theory must say which operations can transform the fibres and how the result reaches an instrument. Biology adds an organism whose action can change the next accessible comparison and whose condition supplies a reason for the difference to matter.

The elementary case is still the clearest. Keep both population readings. Preserve the full brightness histogram. Even preserve the entropy. The two opposite saturated sources remain possible. Now pair one intensity with the body's angle. That single relation tells the reader which way the contrast points. The formal result is universal over systems with those stated observations. The concrete achievement of a cell is to make such a relation available to its own motion.

**Evidence boundary.** This companion reads the original studies, archived logs, source code and named sessions. A separate Lean development for this synthesis checks the exact minimax result and the finite-transcript bound in Proposition 1. It checks the complete error and binary entropy interval in Proposition 2, both characteristic polynomials and exact recovery from one additional phase. The thermodynamic interpretation, continuous-transcript extension and biological discussion remain written arguments. Published observations are credited at the point of use. Other study numbers are drawn from the original logs or displayed formulas. No new biological observation or gravitational measurement was performed for this chapter. The scope of each recorded verification is described in its linked study. Some links require the original local workspace.
