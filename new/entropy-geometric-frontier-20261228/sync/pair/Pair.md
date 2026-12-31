# Ten measurements, two different realizations

[Actual peer fixture](six.json) · [Independent replay](replay.py) · [Exact data](data.json) · [Results](replay.log) · [Pins](pins.txt)

## 1. Which physical information has been acquired?

Use [PairFold-6-v1 at b2371b26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2371b26/new/paper-frontier/07-walk/PEERS.md) byte for byte. The [X9 argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95b/new/paper-frontier/06/Walk.md) starts from the [v6 PairFold generator](../../../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean). Its four-bin [native control](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95b/new/paper-frontier/06/Delay.obl) tests different rows. Here six ordered bins index upper triangular masses. The known records are both endpoint profiles, the row and column sums. Use the supplied step $I+\mathrm{sealedL}/4$, equivalent to choosing one of four directed moves of the two endpoints, holding on a blocked move and sorting. A site $k$ records cumulative mass with larger endpoint at most $k$, for $0\le k\le4$.

The experiment requires protected observations of the actual preparation at specified sites and ticks, authenticated ordering and a calibrated reference with the same endpoint profiles. Reading a copy of an arbitrary claimed number cannot establish these facts. All tables below evolve as masses. A single occupied cell can produce a random path under a supplied kernel, but its position does not report the entire cumulative distribution. Exact access needs a mass instrument, an exact ensemble or a calculation on an acquired initial table. The last option predicts the future without attesting that it happened.

Use lexicographic coordinates $01,02,03,04,12,13,14,23,24,34$. For the difference between tables with the same endpoints, let $X_{ab}$ be the double prefix through $(a,b)$. Inverting prefixes expresses the difference as the sum of $X_{ab}$ times the signed square on rows $a,a+1$ and columns $b,b+1$ with positive main diagonal. Write $y_{tk}$ for the cumulative difference. The measured equations are
$$
                  4^t y_{tk}=B_{tk}X .
$$
The [replay](replay.py) computes every integer row from the full ordered lift and checks the peer's inverse, signed test and all twelve positive controls. For example the $04$ corner of strength $1/2$ is silent until tick four, then gives the installed pair $(1,4)/512$. All cuts at all previous ticks leave that pair ambiguous.

On an open positive fibre the exact test for a requested linear action list $JX$ is whether the rows of $J$ lie in the span of the authenticated rows. Indeed a sufficiently small perturbation in the observation kernel preserves positivity. The converse follows by linear combination. This is the attained-fibre criterion. It gives ten necessary scalar readings for the full table even under adaptive choice. On any interior branch with fewer than ten, the same null perturbation reproduces the entire branch. It gives no such lower bound for arbitrary nonlinear encoders or a restricted finite support.

## 2. The sharp space, time and precision frontier

Use exact initial profiles and errors bounded independently in absolute value on cumulative readings. Suppose both preparations lie on a $1/Q$ mass lattice. Distinct differences have integer $x=QX$. For the following schedules write $\gamma/Q$ for the minimum nonzero maximum separation of the read vectors. All lower bounds hold for every $Q$. Equality is attained at or above the displayed threshold, allowing any common profiles. The error radius for certain decoding must then be strictly below $\gamma/(2Q)$. At equality the adversary can return the common midpoint.

* **Peer.** Read cuts $012,01,012,01$ at ticks 1 through 4. The integer determinant is $-12$. Here $\gamma=1/256$ from $Q=4$.
* **Three sites.** Read $023,023,023,2$. Determinant $-270$. Here $\gamma=6/256$ from $Q=2$.
* **Two sites.** Read $03$ at each of ticks 1 through 5. Determinant $-6520$. Here $\gamma=12/1024$ from $Q=24$.
* **One site.** Read cut 0 at ticks 1 through 9 and 11. Determinant $603427968$. Here $\gamma=759/4^{11}$ from $Q=46$.

Ten readings attain each indicated deadline. These deadlines are minimal for at most three, two or one fixed installed sites respectively, even when one may read every available site each tick. Before tick four the last corner is invisible. Two sites require five ticks by dimension. At one site, odd ticks are the only observations of the six odd-separation columns, by parity of the lattice walk. Six such ticks require tick eleven.

**Certificate of optimality.** For each full-rank schedule split into odd and even tick blocks, with respectively six and four columns. To test the integer gap $g$, enumerate the integer outputs $z_{tk}$ of each block $B'$ in the closed box $|z_{tk}|\le4^t g$. Keep exactly the vectors for which $(B')^{-1}z$ is integral, by divisibility against the determinant. The code verifies that no nonzero candidate is strictly inside and gives an attaining integer input. This small exhaustive proof uses bounds on outputs, so no unproved cutoff on the entries of $x$ is required. The positive and negative parts of the resulting signed table have the same profiles. Their common total gives the listed threshold in units. Add identical mass to both for larger denominators.

The three new schedules maximize this guaranteed gap at their own earliest deadlines for sufficiently large $Q$. For three sites even the full bank sees at most $6/256$ on a unit last corner. For two, the only full-rank pairs at tick five are $01,03,14,34$ by elimination of all ten possibilities. The $01$ pair sees at most $4/1024$ on $x_{04}=-1,x_{24}=1$, with the other entries zero. Reflection accounts for its partner and for the second optimum. At one site only the edge cuts suffice. The odd witness giving $759/4^{11}$ remains invisible at tick ten. Thus even adding that tap cannot raise the bound. The universal upper bounds compare entire available read banks and so apply also to adaptive omissions on each installed bank.

## 3. A single-site obstruction at all bin counts

For $n\ge3$ put $m=n-1$ and index the cuts temporarily by $1,\ldots,m$. Let $A$ be the path adjacency matrix on the cuts. By prefix telescoping, the symmetric prefix array $H$ with zero initial diagonal and $2H_{a+1,b+1}=X_{ab}$ evolves by $(AH+HA)/4$. Its diagonal is the measured difference. The following gives a criterion for an arbitrarily long history at one cut $s$ to determine every input.

1. The cut number $s$ and $n$ are coprime.
2. Among unordered index pairs with repetition, all **nonzero** sums $\lambda_i+\lambda_j$ are distinct, where $\lambda_i=2\cos(\pi i/n)$ for $1\le i<n$.

These conditions are jointly necessary and sufficient. The normalized sine vectors $u_i$ diagonalize $A$ by the sine addition formula. Their symmetric outer products form an eigenbasis of the update, with eigenvalues $(\lambda_i+\lambda_j)/4$. A single diagonal entry tests such a mode by a nonzero constant times $u_i(s)u_j(s)$. Distinct eigenvalues separate by Vandermonde inversion including the known zero-time diagonal. Under the two conditions only zero modes can remain. They come from $i+j=n$. Their diagonals are proportional to $(-1)^{a+1}\sin^2(\pi ia/n)$. These vectors are independent for $1\le i\le\lfloor n/2\rfloor$, by adjoining their zero at $a=0$ and comparing the distinct cosine frequencies in $1-\cos(2\pi ia/n)$. Thus even this residual vanishes.

Conversely, a repeated nonzero sum supplies a nonzero symmetric eigenmatrix $M$ with $M_{ss}=0$. Failure of coprimality also supplies such a mode, by pairing a sine vector vanishing at $s$ with any index giving a nonzero sum. Let $D_{aa}=(-1)^a$. Since $DAD=-A$, the difference $M-DMD$ is nonzero with zero diagonal and produces zero output forever at $s$. This obstruction applies over rational inputs too. The first $m(m+1)/2$ powers suffice by Cayley-Hamilton, so a real kernel of these rational equations has a rational witness. For six bins the individual eventual ranks in order are $10,7,4,7,10$.

## 4. Independent demands made from real positive preparations

On the original ten peer taps, construct a binary challenge where each tap reports precisely one bit and nothing else. This is an extra preparation, without any new tap, move or implicit prior. Number the rows $0,\ldots,9$ chronologically. Let $B$ denote their integer matrix. Take $s_i$ to be the least positive multiplier making column $i$ of $B^{-1}$ integral. The sequence is
$$
                    s=(1,1,1,1,1,1,1,3,1,4).
$$
Convert the scaled inverse column into a signed triangular table $D_i$ by the alternating squares. Set $M_0=\sum_i(-D_i)_+$ entrywise. Then
$$
             M(z)=\frac{M_0+\sum_i z_iD_i}{81},\qquad z_i\in\{0,1\}.
$$
All 1,024 tables have identical endpoints, are nonnegative and have mass one. Relative to the base, tap $i$ returns exactly $z_i s_i/(81\cdot4^{t_i})$. The [data](data.json) contain the base, increments and calibration. The prefix ranks after the four ticks are $3,5,8,10$, while the full five-site bank gives $4,7,9,10$.

**81 is minimal** as a common denominator under the requirement that each tap have two fixed, distinct levels indexed solely by its own bit, with all words possible. In units, toggling a bit changes the corresponding scaled reading by a nonzero integer. The inverse therefore demands a nonzero integer multiple of $D_i$ in that direction. The negative masses of the primitive directions are respectively $19,10,7,13,9,11,4,2,4,2$. Reversing any direction has the same negative mass. Since all combinations are attained, the base must absorb the sum of the negative parts at each entry. Summing gives 81 and the construction attains it.

An explicit preparation uses ten disjoint batches of those sizes. Each batch chooses the positive or negative part, moving at most its own number of atoms between bins of the table. These are controlled preparations, requiring a source and routing. To implement the exact four-tick mass update by complete branching, produce four children with directed moves per input atom on every tick. This takes $81(4+16+64+256)=27540$ directed attempts with $20736$ final branches. Keeping a path index preserves the supplied moves. The count is an ensemble construction with fresh copies and labeled paths. It does not assert a native branching operation, a bound on optimized hardware, or access to a past window without retained evidence.

**Worst-case future action.** A new question requesting the positive versus negative part of batch $i$ requires its bit. Equivalently this is the upper versus lower calibrated level at tap $i$. A required set $J$ of these answers needs all its taps and $2^{|J|}$ distinct retained states if the device must answer them without returning to the source. If the demand can be any single index revealed only after acquisition, the whole word is required. Every missing bit has a pair differing only there. An independent uncertainty interval of radius at least $s_i/(162\cdot4^{t_i})$ can hide that bit altogether. With deterministic error rectangles the robust equivalence classes on this cube are exactly the words agreeing on all reliably separated bits. Arbitrary future decisions survive precisely by constancy there. These statements concern only the specified observation stream. A trusted preexisting copy of the batch choices changes the task.

If at most $b$ taps can be acquired, an independent random policy guarantees at best $1/2+b/20$ probability of correctly answering one adversarially chosen index, provided the input and index are fixed before the private randomization and the index is hidden until acquisition. Average over uniform inputs and index to bound any adaptive policy. Every unseen bit stays fair. A uniformly chosen $b$-subset with fair guesses attains the bound on every input and index. For the full word the sharp guarantee is $2^{b-10}$ by the same argument. An adversary choosing an index after seeing the acquired subset can force a fair guess whenever $b<10$. Randomization is additional. The deterministic worst-case exact guarantee below complete coverage is zero.

## 5. A physical state assignment and a different packet assignment

**Canonical state experiment.** Supply the uniform law on those 1,024 labels. Prepare in parallel the canonical state with ten anticommuting questions and vector
$$
 m(z)=\frac1{\sqrt{10}}\big((-1)^{z_0},\ldots,(-1)^{z_9}\big).
$$
For example five qubits give ten involutions using $Z$ on earlier positions, $X$ or $Y$ at the selected position, identity later. The first differing occupied position gives exactly one anticommutation. Preparing the state requires a coupled source. One can mix uniformly over the positive eigenspace of $m(z)\cdot Q$, of dimension 16. The physical taps are classical observations of the prepared masses. None is being interpreted as a joint measurement of the ten incompatible operators on the quantum state.

After $j$ distinct reliable taps the conditional mean is supported on the observed coordinates with squared norm $j/10$. Each new bit gives two opposite equiprobable displacements orthogonal to the old vector, each of squared length $1/10$. This holds even if the next distinct choice is predictable from the preceding values. Thus the sharp fixed-radius Holevo cost is attained at every fixed-length prefix, with increment
$$
                 g(\sqrt{j/10})-g(\sqrt{(j+1)/10}).
$$
The ten classical bits cost ten bits of exact storage under the uniform law. The total Holevo information is just one bit. The physical state alone cannot supply all ten exact decisions. Any two different labels differ in a requested answer, so universal exact recovery would require 1,024 mutually orthogonal supports. More locally, after a nonempty prefix the two next conditional states have overlapping supports. For instance the trace of their product is $(1+(j-1)/10)/32>0$. These sharp entropy costs are compatible with an explicit preparation, without physical implementation of a universal spin projection.

**Original packet experiment.** Return instead to the [actual rank 259 site](../../capture/Rig.md) at $n=18$. At each active address read ten successive sites of the same fixed installation, restore the address and use the [527-turn advance](../../capture/Reuse.md) between visits. Use the filtered receipts to control the ten batch choices, with $z_j=G_{i+j}$ in phase order. This consumes ten four-turn contacts, ten one-turn filters with thirty additions, ten four-turn restorations and nine advances before preparing the PairFold masses. This explicit bill of 4,833 turns leaves actuator setup, retained taps, gate selection, copying, batch preparation and cleanup separate. Undoing the advance sequence alone adds 4,743 turns. No source or hardware coupling is entailed. Acquisition here through the assigned PairFold interface is meaningful to a recipient lacking access to the preparer's copies.

Retain the 294 names and use the original 4,382 starts with the counted law. Flats require no change. For each selected tap set and active name let $p_c,q_c$ be plus and minus counts at the **initial** four-slide sign in each attained signature $c$. Then
$$
 U=\frac{4}{147\cdot512}\sum_c\frac{4p_cq_c}{p_c+q_c},\qquad
 C=\frac{4}{147\cdot512}\sum_c(p_c+q_c)\,
           g\left(\frac{p_c-q_c}{p_c+q_c}\right).
$$
The replay checks all 512 subsets of later taps appended to the first. **Only the empty extension preserves the first maximum.** The Bayes success of predicting the initial sign remains $119/128$ through six consecutive captures despite strict loss of the maximum after the first. By all ten it reaches $247/256$, with $U=673/282240$. This separates a decision threshold from the full conditional law.

The attained active histories by length, starting with none, number 1, 2, 4, 8, 16, 32, 63, 107, 155, 200 and 245. Each coordinate still has an attained pair differing only there. Thus exact support of all ten future site questions requires every tap in this installation. After capture there are 245 active codes, requiring eight fixed binary digits given the address. Recovering the original phase in addition takes a largest conditional fibre of 17 and hence five more digits in a separate local index. Keeping the phase directly costs nine digits and avoids this split. These are storage counts. A 245-label record need not itself support reversible future advancement. Exact continuation under every advance requires all 512 phases by the [closure theorem](../../capture/Reuse.md).

The two assignments share taps. Their priors, targets, accessible systems and installation bills differ. Execute `python3 -I replay.py | diff -u replay.log -` with pipe failure detection. Exact arithmetic determines ranks, gaps, evidence counts and variance. Logarithms in the generated [prefix data](data.json) are displays.

## 6. Sharp simultaneous prices with a hard acquisition budget

Keep the independent ten-label experiment and the post-acquisition single-index challenge from Section 4. Measure the information in the classical message $Y$ that reaches the answering party, including any relevant side information. Allow private randomized choices of at most $b$ direct taps. All chosen indices become irreversible costs against the budget even if absent from $Y$. Assume no other access to the input. The quantum system is a parallel encoding, unavailable to the answering party. Let $\chi(Y)$ be the Holevo quantity of that system grouped by $Y$. For a worst-case success guarantee $p\ge1/2$ set $u=2p-1$. Under the supplied uniform law,
$$
 I(z;Y)\ge 10[1-g(u)],\qquad
 \chi(Y)\ge 1-g(u),\qquad
 u\le b/10.
$$
Indeed each coordinate's posterior sign mean $c_i$ has $E|c_i|\ge u$ by the guarantee and the Bayes test. Conditional entropy subadditivity and Jensen give the first bound. The squared mean radius is $\sum_i c_i^2/10$, with expectation at least $u^2$. Concavity of $g(\sqrt x)$ gives the second bound. The action ceiling was proved in Section 4. Independent binary symmetric noise at each bit attains both information bounds given full access. Even at partial access the Holevo bound is sharp at the action ceiling. Read a private uniform $b$-subset, fill all other positions with fair guesses, and release only the resulting word. Every coordinate has posterior magnitude $b/10$ at every output. Further symmetric noise on the released word attains the Holevo bound for any smaller guarantee.

**At the action ceiling the exact minimum classical information is higher** when $0<b<10$. Draw $K$ with law $\operatorname{Binomial}(10-b,1/2)$. The price is
$$
             I_{\min}=10-H(K)-E\log_2\binom{10}{K}.
$$
To prove necessity, turn any successful decoder into a simultaneous prediction vector by privately drawing its coins for all indices. This cannot increase its information. Equality in the uniform-average action bound forces exactly $b$ taps and correct prediction on all queried coordinates almost surely. The unqueried bits remain independent fair conditional on the entire private interrogation, so the Hamming distance to the prediction has law $K$. Given the prediction and distance $k$ there are at most $\binom{10}k$ possibilities. This proves the lower bound. The same private-subset construction attains it because the error set given the output is uniform conditional on size. Strict excess over $10[1-g(b/10)]$ follows since its error vector has identical bit margins but lacks the full support of independent errors with those margins.

**Every intermediate guarantee has an exact joint frontier.** For $0\le u\le b/10$ let $L$ range over laws on $0,\ldots,b$ with $EL=b/2-5u$. With $K$ as above independent of $L$, put $W=K+L$. The sharp minimum of classical information is
$$
 10-\max_L\left\{H(W)+E\log_2\binom{10}{W}\right\}.
$$
Indeed we can pad any policy to exactly $b$ taps by reading extra available positions privately and ignoring them. For chronological access with no revisits, this padding is only an analytic enlargement of the record after the experiment, by conditioning on enough unused input bits. The unread residual signs stay conditionally fair. Let $L$ count errors within the padded set. Then $K$ is independent of $L$, and the guarantee forces $EL\le b/2-5u$. As before, the distance argument bounds residual entropy. The maximum under this inequality occurs at equality. When there is slack one can mix the law of $L$ toward $\operatorname{Binomial}(b,1/2)$, which achieves the unconstrained ten-bit upper bound. Concavity of entropy proves the assertion.

For attainment, select a private uniform $b$-subset, flip a uniform $L$-subset of its observed bits and guess the others fairly. The error distribution given each input is independent of the input and exchangeable in coordinates, attaining the entropy bound and success $(1+u)/2$ at every input and index. On uniform inputs the posterior means again have constant magnitude $u$ in every coordinate. Thus the same experiment attains both the classical minimum above and the sharp Holevo minimum. This is a finite concave maximization on at most eleven weights, with no assumption that the supplied policy is compelled by the geometry.

At the action ceiling for $0<b<10$, revealing the chosen subset in this construction raises the classical cost to $b$ bits and the quantum cost to $1-g(\sqrt{b/10})$. These conclusions require control over the visibility of choice, location, timing and discarded evidence. Private randomization and leakage-free storage are supplied resources.
