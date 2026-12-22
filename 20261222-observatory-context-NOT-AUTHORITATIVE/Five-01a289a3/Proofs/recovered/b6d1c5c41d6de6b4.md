# What survives the delay?

*Obelisk · Acquisition studies V · 12 December 2026*

A common choice made before the inputs disappear can make some entangled protocols cheaper. The earlier calculation let both stations remember that choice for free. We now charge every retained record, including the choice itself. There is an exact answer to this version of the problem.

**The one-pair design survives.** Its price rises slightly. The old optimal price at that width requires a surprisingly large common label. With 256 input profiles, each station must be able to distinguish at least 85 settings if the choice is supplied separately and the station is to recover the previous minimum. Paying for a slightly more entangled source removes that need entirely.

The most important distinction is between a memory of which encoding was used and fresh randomness generated when a question arrives. The latter cannot reproduce the former. The final scheduling experiment studies a different physical resource, a common clock that changes the encoding from one row to the next.

### The experiment

Take $n=2k\ge4$, $D=2^n$, $N=D-1$ and the binary vector space $V$ of dimension $n$. Denote the dual characters by $\chi_a(x)=(-1)^{a\cdot x}$. The even subsets of $n+1$ sites with the overlap pairing give the same table after a change of coordinates. At $n=2$ the one-pair and full-quantum widths coincide and no intermediate setting is needed.

A row consists of two inputs $(x,y)$ from one unknown law. Rows are independent and identically distributed. Detect zero matches versus a match probability of at least $2/D$ with at least 95% success for every law in either class. Timing matters.

1. A fresh finite-dimensional source, independent of the row and of the later question, supplies the stations. Shared randomness at writing is allowed. Each station sees only its own input, applies a local channel and discards the input. They cannot communicate.
2. The same channels, resource law and memory capacities are used every row. Devices reset independently between trials. All fresh readout coins are independent of the source and writing. Only billed registers survive. These may include classical flags, quantum systems, or classical blocks of different quantum sizes. A label that lets the reader know how this row was written must fit in that bill. Independent private randomness and fresh common randomness first generated at reading are allowed.
3. The controller selects a nonzero mask $a$ after the writing, independently of the current inputs and station randomness. It may use earlier answers. Only the product $B$ of two local binary outputs reaches the controller. For each named mask, the best available version obeys
$$
\mathbb E[B\mid x,y,a]=\beta_a\chi_a(x+y),\qquad 0<\beta_a\le1.
$$
   Weaker versions may attenuate that sign. No erasure flag or side record reaches the controller. Local decisions, preparation and readout are otherwise unrestricted. The calibration in this equation is essential.
4. Charge the whole reserved run of $R$ fresh rows. A station with $L$ classical values and maximum quantum dimension $Q$ pays $w_C\log_2 L+w_Q\log_2 Q$ per row, with $w_C,w_Q>0$. Add $\delta E$ once across both stations, $\delta\ge0$, for the supplied state's entanglement of formation in bits. This is the least mean Schmidt entropy over pure decompositions. Include accessible source flags in the state or charge conditionally on them. Local transient workspace, preparation and gates are outside this tariff. It measures storage and source use. It does not measure heat.

### The statistical reduction

For clarity we give the decision calculation here. The global exclusions used later are proved in the accompanying earlier chapters. Put $H=\sum_{a\ne0}\beta_a^{-1}$. Ask $a$ with probability $1/(H\beta_a)$. The character sum gives expected sign $(D\Pr(X=Y)-1)/H$. Majority with fair ties attains
$$
S_R(H)=\Pr(U>R/2)+\tfrac12\Pr(U=R/2),\qquad
U\sim\operatorname{Binomial}(R,(1+1/H)/2).
$$
For a converse use $X=0$ and give $Y$ the two laws $D^{-1}(1\pm\sum_{a\ne0}\chi_a(y)/(H\beta_a))$. They are nonnegative, sum to one, and give mass $0$ or $2/D$ at zero. Every question has bias $\pm1/H$ under them. Even adaptive transcripts can be generated from $R$ independent signs with those biases. At equal priors majority is the likelihood test. This proves optimality.

Write $R_0$ for the first clean count with $S_{R_0}(N)\ge19/20$, and $\beta_0$ for the smallest common strength with $S_{R_0}(N/\beta_0)=19/20$. Here the subscript on $\beta_0$ denotes a threshold. We always assign the constant mask strength one. The count $R_0$ is odd because the preceding odd count gives the same success as each even count. The clean single-vote probability $2^{n-1}/N$ has odd denominator. So does the clean odd majority, precluding equality to $19/20$. The positive derivative of the odd majority success gives $0<\beta_0<1$.

Put
$$
F_0=\frac{1+N\beta_0}{D},\qquad \epsilon=1-F_0.
$$
We will use $0<\epsilon<10^{-4}$. At $n=4,6$ this follows by exact recurrence at common strength $0.9999$ and $R_0=607,10737$. At $n\ge8$ the [Angular Majority Theorem](previous/Frontier.md) gives $\beta_0>\sqrt{1-2/R_0}$, and $R_0\ge175927$ by monotonicity. See [the numerical certificate](Window.log).

## The Forgotten Setting Theorem

Give each station a total delayed dimension $D/2$. This is a saving of one binary unit per station. Allow arbitrary quantum encoding and reading in these dimensions. At $R_0$ rows **the exact minimum entanglement of formation per row** is
$$
\boxed{\displaystyle
E_{\rm fixed}=G_2(F_*),\qquad
F_*=1-\frac{\epsilon}{1+(4/3-D/N)\epsilon},
\qquad G_2(f)=h_2\left(\tfrac12+\sqrt{f(1-f)}\right).}
$$
Here $h_2$ is binary entropy in bits. The same minimum is attainable with one qubit and $n-2$ ordinary bits at each station. The earlier free-setting price $G_2(F_0)$ is strictly smaller when $n\ge4$.

**Construction.** Split the input into $n-2$ directly recorded coordinates and two coordinates written into one entangled pair. For the pair, use a two-qubit isotropic state, a mixture of the reference Bell state with probability $F_*$ and the three other Bell states each with probability $(1-F_*)/3$. The [Entropy–Visibility and Uniform Visibility Theorems](previous/Entropy.md) give its cost $G_2(F_*)$. In particular it can be prepared by averaging a suitable partially entangled pure state over conjugate local unitaries and erasing the random choice before the writers receive it. A further bilateral Pauli average diagonalizes the Bell basis without changing its diagonal.

Use the two classical bits to choose a Pauli at each writer, transposed at the left station. A paired question is answered by a corresponding Pauli and its conjugate. Their product has the required character, with the sign of the commutator against the Bell error. For any nontrivial Pauli, two of the three possible nonidentity errors reverse the sign. Multiply by the ordinary stored parity on the remaining coordinates. Including the constant mask the resulting pattern is
$$
v_a=\begin{cases}1&\text{on a quarter of all masks},\\
b=1-\frac43(1-F_*)&\text{on the other three quarters}.\end{cases}
$$
Its arithmetic mean is $F_*$. Its nonconstant reciprocal sum is $D/4-1+3D/(4b)=N/\beta_0$ by the displayed choice of $F_*$. This attains the statistical target. No shared setting needs to survive the delay.

**Converse.** The next two chapters prove the local estimates. The joint argument that follows proves the matching lower bound against arbitrary mixed sources, encoders, early coins and readers. It does not assume a Pauli implementation or a linear split for a competitor.

