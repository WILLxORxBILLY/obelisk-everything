# What actually switches on?

There are three different claims. A return partner exists. A device must be able to distinguish two inputs in order to solve a specified task. A physical event takes place. Each has a different proof obligation.

## A compelled output and a free event

For a strict ordered pair, first match the outgoing mark and then close on the boundary. The unique second entry satisfying both equations is the swap. Even the first match alone suffices if the second entry is constrained to the same two unordered marks. Thus a device asked to *supply* that second entry must change the field. This conclusion uses neither a linear state space nor a reversible device. It applies point by point including the depth-one rim. It also shows why the word “asked” matters.

Let a device choose whether to attempt a return, with a Boolean flag a. If idle it keeps the entry. If called it must produce the return partner. The most general resulting side update is x ↦ x XOR a. Fix the entire setpoint model, the incidence table, signed counts, all static operators constructed from them and any schedule-independent calculation. Interpret a as zero everywhere in one extension and one everywhere in another. Both respect all return obligations conditional on a call. Both are reversible on the oriented entries. Every observation consisting of the unordered marks coincides forever, including after any prescribed sequence of such updates. The oriented observations differ after one update on a strict pair.

This is an explicit obstruction to deducing even one actual call from the two fields. It persists for any elaboration by definitions of the same static data. To separate the two constant policies requires at least one extra binary answer. Either one side read after a known strict input or one boundary closure check on the input and output suffices. A single boundary point cannot serve, since it is fixed. For a sequence of unknown decisions on the same pair, one final side read gives only their parity. Recovering the entire sequence of k decisions requires k bits in the worst case and is attained by reading the side after each decision.

If the two possible actions are identity and local exchange on every allowed context and adjacent cut replay is imposed, the [previous dichotomy](../side-exchange/Proof.md) makes **one mandatory strict return** sufficient to select the exchanging class throughout a connected chain of classical sections. For a quantum device with invariant hidden sectors, success on just one state only certifies an active component. Uniform success on all states at one gap kills the inactive sector. No occurrence time follows from either conclusion.

## One whole-boundary question in place of local forgetting

Here is another route. It uses ordinary finite-dimensional quantum states. It needs just one return question, independent of chain length. It has no odd-cycle requirement and no minimum total number of intensity channels. Instead it restricts how the record is assembled. It does not start from a sharp local detector, perfect predictability, a known exchange amplitude or a common flip basis.

Let Z_i be commuting binary signs distinguishing the two orientations at each gap. Compare to a fixed cap by prefix products if one starts with comparison signs. Let R be the whole-section return, a Hermitian involution reversing every Z_i. The incidence permutation J for the entire path is one example. One can also pair hidden fibers by unitaries. Only R Z_i=−Z_i R and R²=I are used. The pure state average of J is the same signed return count divided by the squared norm, extended with conjugation to complex fields.

Each gap has an unknown binary reader with mean observable T_i, a Hermitian contraction. Assume its effects commute with the other orientation readings Z_j for j≠i, and the T_i commute across gaps. The observed distribution is that of the product of the effects (I±T_i)/2. Independent local implementations are sufficient. There can be arbitrary spectator spaces and the orientation signs need not have been given in tensor coordinates.

**Only require that the exact joint output distribution determine whether the mean return is zero for every input state.** There need be no specified estimator. Access to a distribution is stronger than one sample. The following conclusions are forced.

1. For some real biases b_i, each T_i−b_i I is invertible, is odd under Z_i and commutes with all other Z_j.
2. Taking its spectral sign gives a commuting family S_i of sharp exchanges. After a single choice of basis within the orientation spaces these are all ordinary flips. The original T_i can have classical noise. The S_i are operators in their algebra.
3. For either definite S_i answer, both incident comparisons are unbiased, even after conditioning on any fixed spectator orientations of positive probability. The same holds in every eigenspace of T_i. A noisy *sample* of an unsharp T_i need not prepare such a state.
4. The whole return is ± the product of the S_i. If the record must also give the correct return probability by stochastic relabeling on **one shot**, each T_i itself is sharp and unbiased as an operator, and parity is the only successful decision up to sign conventions.

### Proof

The maximally mixed input has mean return zero by anticommutation. For any Hermitian perturbation invisible to every joint effect the trace is zero, and a sufficiently small perturbation of that input is a state with identical frequencies. Its return must still vanish. Finite linear duality therefore puts R in the real span of the joint effects. Expand it in square-free products,

    R = Σ_A c_A ∏_{i∈A} T_i.

Write A_i=(T_i+Z_i T_i Z_i)/2 and B_i=(T_i−Z_i T_i Z_i)/2. Each part commutes with both parts at other gaps. Project the identity above onto operators odd under every Z by successive half-differences under conjugation. Only one term survives,

    R = c_all ∏ B_i.

All B_i are invertible. Projecting instead to the parity odd everywhere except i gives

    0 = (c_all A_i + c_without_i I) ∏_{j≠i} B_j.

Thus A_i=b_i I. Taking signs S_i of B_i preserves both oddness and commutation at separate gaps. The product identity and R²=I give ∏ |B_i|=I/|c_all|. No requirement of scalar individual noise follows. For example, a hidden flag can reduce the first amplitude in one sector and the second in another with constant product. Transport an orthonormal basis of any nonzero orientation space to the other words by the S_i. Every word appears at equal multiplicity and the basis is path independent. The anticommuting orientation and comparison signs have zero compressions on either eigenspace of S_i. Each eigenspace of T_i lies within one of these spaces by invertibility of B_i.

In the single-sample case the decoding sign g on the output strings satisfies |g|≤1. Its expansion coefficients are ordinary binary Fourier coefficients. Thus |c_all|≤1, while ‖B_i‖≤1 and R unitary require |c_all|≥1. Equality forces g to equal parity or its negative on every string. Every B_i has all singular values one. Then the scalar b_i must vanish since b_i I+B_i is a contraction and B_i has both signs. This proves the stronger claim.

### What happens if the distribution has other explanations?

A correlated joint apparatus can simply measure R centrally, choose m−1 independent fair bits, and fill in the final bit to obtain its parity. All individual marginals are fair coins for m≥2, including when conditioned on any orientation eigenstate. None of their individual effects contains an exchange. The joint effects are (I+parity(s)R)/2^m. They are not products of the marginal effects. Requiring only compatible unsharp marginals would therefore be insufficient.

Three outcomes per gap also change the frequency result. Randomly select a sharp exchange reading with probability 1/2, preserving its two outcomes, or use a third null outcome. Even this allows arbitrary losses of efficiency. For an example where no individual outcome has a pure exchange direction, use the three qubit effects (I+n·σ)/3 with n=(0,1), (√3/2,−1/2), (−√3/2,−1/2) in the X,Z plane. The second minus the third recovers X/√3. Their products recover the return from frequencies, though every individual effect has a nonzero Z component. This identifies where binary output enters.

### A robust single-sample prediction

Suppose a fixed decoder with |g|≤1 estimates the mean return with uniform absolute error at most δ<1 on all states. Then for its Fourier coefficient c on parity,

    |c|≥1−δ,      smallest singular value of each B_i ≥ 1−δ.

Indeed the all-odd projection contracts operator norm. The product c∏B_i is within δ of R and thus bounded below by 1−δ. The commuting factors are contractions. Every partial factor obeys the same lower bound. Consequently the normalized signs still give the exact exchanging algebra. The decoder's average discrepancy from signed parity on uniform bit strings is at most δ. The probability that the coherent exchange component B_i changes the side, measured by its squared length, is bounded below by (1−δ)². This last number is a matrix-element bound, not a probability for an unspecified instrument.

For a quantitative estimate on the raw readers, ‖A_i‖≤√(2δ−δ²) since A_i²+B_i² is the average of T_i² and its Z_i conjugate and is at most I. Also ‖B_i−S_i‖≤δ. Therefore

    ‖T_i−S_i‖ ≤ δ + √(2δ−δ²).

The same reasoning with the one-even projection gives the alternative bound δ+2δ/(1−δ), because every proper Fourier coefficient of g has size at most 1−|c|. There is no chain-length penalty in either bound.

### A measurable sweep

Take two inputs proportional to |x⟩+|complement x⟩ and |x⟩−|complement x⟩ in the permutation realization with ordinary X_i. Their orientation probabilities agree. Every proper subset of the returned signs has the same statistics on these states. The product of all signs is respectively +1 and −1. With independent symmetric readout attenuation η_i the two parity means are ±∏η_i. This tests the global statistic. On its own the sweep cannot exclude the correlated apparatus above. To use the inference one must know how the readers are assembled.
