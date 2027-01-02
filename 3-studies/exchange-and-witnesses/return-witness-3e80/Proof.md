# How much of an invisible return must survive?

[Interactive figures](index.html) · [Native run](native.log) · [Kernel checks](lean.log) · [Earlier graph proof](../descent-3e80-ports/Proof.md)

A crossing network can carry a qubit through a fibre on which every allowed classical continuation gives identical answers. We quantify the best possible imitation by a smaller device, even when it can falsify the statistics of the sector it claims to occupy. The result concerns a single designated cut. There is no bound on work space on either side.

## The operational contract

Start with a finite hidden binary group K of order L, a fixed relative basis state |0⟩ and calibrated coherent access to returns u ↦ h u + v, for every translation v and every h in a linear group H. Products of available words suffice. The controller can choose a word or idle in superposition with known relative phase, reverse it, and use private ancillas. No path history escapes. On the hidden register the only allowed gates are these controlled permutations and their compositions. Only controller outputs are inspected. The interface is available on both sides of the cut.

In the returns experiment b=1. An optional extension b>1 gives coherent access to b observable positions with transport to a chosen base position and a clean position query. In transported coordinates all primitives have matrix entries in the span of returns. The initial position is fixed. These conditions describe the extension completely.

A simulator may use arbitrary CPTP operations, an m-dimensional quantum link (m≥1), and unlimited forward classical storage. Count every surviving quantum system, including any share of an entangled resource. No outside entanglement bridges the two halves of the simulator. A tester may retain an isolated reference and use arbitrary adaptive experiments, with a final joint effect. Define error as the supremum absolute difference of outcome probabilities over these tests, minimized over simulators. Permitting a retained reference strengthens the tests. The lower-bound tester never delivers its reference to the simulator. No other channel carries its unknown input to the decoder.

## The Return Transmission Theorem

For each orbit i of H on the characters of K set

    dᵢ = b |Oᵢ|,     pᵢ = |Oᵢ| / L,     tᵢ = min(1,m/dᵢ).

The least exact link dimension is max dᵢ. This holds even if the simulator has no specified operator representation.

**Proof.** In the Fourier basis |χ⟩ = L^(−1/2) Σᵤ χ(u)|u⟩, translations supply eigenvalues χ(v) and linear returns permute characters by inverse pullback. Every permitted gate preserves the orbit subspaces including their position copies. With controller ancillas the gates are block diagonal. Tracing out the device removes every off-diagonal orbit term, including for adaptive tests by keeping a register of outcomes. Thus we may sample i initially and initialize its normalized projected state. Its probability is pᵢ since |0⟩ is uniform in characters. Carrying i classically and the dᵢ-dimensional state across the cut suffices.

For necessity, read the character using one Hadamard, controlled translation and Hadamard per binary generator on fresh controls. This clean extraction also works in superposition. At the start measure the extracted label and announce its orbit. Reset the character to a chosen representative within that orbit by a known return. The input challenge arrives only after the announcement. All branches count.

Within i we can coherently transfer any unknown dᵢ-level input. For each index j select a word taking the representative to the jth basis vector, correcting known phases. Control these words by j. Extract the resulting label coherently, subtract its index from the input modulo dᵢ, then undo extraction. The old input is zero. In the extension, extract position, transport conditionally to base, extract character and restore position before the subtraction. The inverse circuit with a fresh zero register decodes. Hence the device transmits half a maximally entangled pair of order dᵢ perfectly. An m-link with classical flags gives a mixture of vectors of Schmidt rank at most m by refining the encoder and decoder into Kraus branches. A unit vector of rank s has squared overlap at most s/dᵢ with that pair by Cauchy–Schwarz on its Schmidt coefficients. Every positive-probability branch requires m≥dᵢ. ∎

## The Optimal Imitation Theorem

The exact worst-case error, allowing false sector frequencies, is

    E(m) = 1 − max_{qᵢ≥0, Σqᵢ=1} Σᵢ min(pᵢ, qᵢ tᵢ)
         = max_{λ ∈ {tᵢ}} [Σᵢ pᵢ min(1, λ/tᵢ) − λ].

Allocate unit probability in descending tᵢ order, filling up to pᵢ/tᵢ at each step. Ties can be broken arbitrarily. If the early orbit frequencies in the transmission experiment must be exact, the answer instead is

    E_fixed(m) = 1 − Σᵢ pᵢ tᵢ = Σᵢ (dᵢ−m)₊ / (bL).

**Lower bound.** Run the transmission experiment. On announced i, test the decoded pair against the maximally entangled projector. Count a pass only with independent probability wᵢ=min(1,λ/tᵢ). Honest acceptance is Σpᵢwᵢ. Any simulator has acceptance at most Σqᵢtᵢwᵢ≤λ, regardless of its announced distribution. Invalid announcements fail. With prescribed frequencies use all wᵢ=1. The announcement precedes fresh entanglement preparation. Conditioning on an event selected afterwards would invalidate this proof.

**Upper bound.** Simulate sector i with probability qᵢ. At the cut in dimension d=dᵢ, put s=min(d,m). Use all coordinate subsets J of size s with Kraus maps P_J / √C(d−1,s−1). Each coordinate occurs C(d−1,s−1) times. Send the subset classically and the projected state isometrically in s levels, then embed it back. For d>1 the resulting channel fixes the diagonal and multiplies off-diagonal entries by (s−1)/(d−1). Equivalently it is identity with weight s/d and the uniform mixture of the d−1 nontrivial powers of the diagonal clock diag(exp(2πij/d)) otherwise. This follows by summing roots of unity. For d=1 just use identity.

Thus for every tester, including one entangled with the memory, ideal and simulated output distributions share mass at least Σ min(pᵢ,qᵢtᵢ). The remaining probability bounds their difference. Choose the greedy allocation above. It is optimal since each unsaturated increment earns slope tᵢ until its cap. At λ equal to the last funded slope, all strictly higher slopes are filled, lower slopes receive zero, and direct substitution gives the displayed dual equality. This proves optimality with a single randomized binary test. ∎

For k=4 and orbit sizes 1,1,4,4,6 take b=1,m=2. In units of 1/16 the honest weights are 1,1,4,4,6. One optimal imitation uses 1,1,8,6,0. Its common mass is 9/16. The test uses λ=1/2, accepting successful singleton trials half the time and all other successes. Honest acceptance is 15/16 versus at most 8/16. Enforcing the honest frequencies costs the simulator another 1/16 of error.

## The Spectrum Recovery Theorem

The fixed-frequency error curve determines the full multiset of orbit dimensions when bL is known. With the formal endpoint E_fixed(0)=1,

    bL [E_fixed(m−1) − E_fixed(m)] = #{i : dᵢ ≥ m}.

This is the one-step difference of the positive parts. Taking another difference counts blocks of each exact order. This reconstruction uses optimal errors at varying budgets. A single experimental score generally gives only a bound.

A simpler test uses two bases. After decoding, choose the standard or Fourier basis uniformly and measure the reference in the conjugate basis. The equal-outcome projectors have product equal to the Bell projector since every cross overlap between the paired basis vectors is 1/d. Their average is bounded by half the sum of identity and the Bell projector. At fixed frequencies the optimum score is 1−E_fixed/2. The subset instrument attains it, since the standard check always passes and each nontrivial clock power fails the Fourier check. The basis choice is private until both registers are delivered. Either basis alone allows perfect classical measure and prepare.

## The Repeated Return Theorem

For independent devices with separate return controls and arbitrary joint controller ancillas, tuple sectors have product weights and dimensions. Let Y=log₂ dᵢ with probability pᵢ. The sharp asymptotic rate for vanishing error in either model is E[Y] qubits per copy, with error tending to one below this rate.

Indeed with m=⌊2^(aR)⌋ for a copies, above the mean the fixed-frequency error is at most Pr[ΣY>log₂ m], tending to zero by the law of large numbers. Below the mean choose R<c<E[Y]. Common mass on products smaller than 2^(ac) is bounded by their honest probability, and on the rest by 2^(a(R−c))Σqᵢ. Both vanish. The proof permits a joint simulator that correlates all announcements. At equality no general limit is asserted. For the triangle b=1 the mean is 1/2 qubit although zero error needs one per copy. For a clique tail it is log₂ b + k − H₂(Binomial(k,1/2)), by substituting the layer probabilities. ∎

## From named crossings to the experiment

Use the [preceding graph theorem, sections 1, 4 and 5](../descent-3e80-ports/Proof.md). Sites have labels mod 4 with a unique minority parity, quotient by simultaneous x ↦ ±x+c. A crossing on opposite parities maps pivot-first (a,b) to (2a−b,a). Availability and equality on selected edges are visible. The predictive record includes outcomes for all finite named continuations. A vacancy walk transports majority tokens with known flips. At fixed vacancy and zero visible differences the hidden assignments form K, constant on comparison components modulo common complement. Out-and-back crossings toggle individual tokens via conjugation by approach paths. Products realize any hidden translation. Remove the offset of each affine return by a translation. This supplies H. A coherent lift here acts on relative configurations with unit permutation amplitudes.

In the full extension b is the number of predictive classes. Read the class reversibly by computing finitely many distinguishing tests, copying their joint label and uncomputing, using coherent access to availability and equality. Guard illegal steps and undo legal ones. Paths transport whole classes bijectively and are reversible because the fourth power of each crossing is identity. In transported coordinates each legal class-to-class move is a return, each test is scalar on a class. This verifies the extension assumptions when such coherent queries are supplied. Returns alone require no coherent sensor access.

For n=k+3 take the path 1 through n with sensor 1–2. Optionally complete sites 3 through n into a clique. With the vacancy at 3, the two left tokens stay in the left branch on any closed walk. Their relative bit is the only visible comparison at this vacancy. Indeed the right tokens cannot cross to the left while the vacancy is there, and excursions from 3 restore the partition. The left bit can be read immediately. There are b=2n classes in full access. On a tree the reduced vacancy walk cancels backtracks, so the token permutation is trivial. In the clique every pair of right tokens can be swapped by a triangular walk, then offsets removed. The hidden dual is a k-bit cube. Its orbits are singletons on the path and Hamming layers of size C(k,j) on the clique. Graphs have different menus. Comparing them equates their classical costs, not their lists of named experiments.

At n=5 set A=34, B=35, C=45 with lower pivot, words in execution order. In (0,0,1,2a,2b), AA toggles a, BB toggles b and BBBCA swaps a,b up to frame. The two-bit character probe gives each sign label with probability 1/4. Conditioned on weight one, normalize to 01 by a possible swap. Control BBBCA by an input |+⟩. At the cut the input is now the isolated reference R. The graph holds character 01 on R=0 and 10 on R=1. Extract the first character bit into a fresh output using H, controlled AA, H. Swap conditional on that output. The graph resets to 01 and the two external qubits are Bell paired. Replacing both swaps by idle gives |+⟩|0⟩. The conditional two-basis classical ceiling is 3/4. This idle control scores 1/2. In the all-branch game, where singleton challenges are trivial, the classical ceiling is 7/8.

## What the record forced

A fixed relative basis start, calibrated controls and the specified accessible outputs force the operational cost above. The [native replay](witness.py) exhausts reachable rows for the three right sites, checks all return actions on four characters with Obelisk Core and replays both 16-dimensional circuits. The flag probe uses exact integer sums. The independent optimality checks use rational arithmetic. [Lean](Return.lean) checks the fibre obstruction and its binary repair, basis decoding, the discrete spectrum identity and a scaled cap inequality. The channel, graph and asymptotic arguments are written proofs.

## What it did NOT force

The classical record is identical for all four hidden assignments. Character states also have identical raw basis probabilities. Supplying only classical requests permits classical simulation. Even coherent controls with translations alone admit a sampled character and scalar phases. No observation, coherent access or autonomous choice of interaction follows from a bare pairing. In particular the sign measurement here is an added interference experiment.

## Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres, a constant record cannot recover two distinct labels. One bit distinguishing them suffices. For the orbit target on all four characters the path requires four auxiliary symbols, the triangle three. Local and v8 check those counts, Core checks two binary probes. These counts concern classical labels. Coherent preservation instead needs respectively one and two levels in the return experiment. Indeed merging two classical orbit labels can increase quantum cost.

## Next foundational reduction

The lower test only requires clean preparation of the chosen orbit and a reversible write and read of its basis indices. The upper proof requires confinement to the same blocks. Thus any replacement interface satisfying those two conditions has the same error curve, even if it implements different intermediate words. Losing phase control can break the first condition. Fully dephasing every word choice gives a classical countermodel with identical classical histories.

### Reproduction

From this directory use `bash replay.sh` with the sibling checkouts and runtimes in place. The scripts write local logs, receipts, the generated vector plate and Return.olean. The manifest covers source, figures, replay logs and native JSON. The JavaScript checks use a mock DOM, with no browser screenshot. The five-site native replay models the final reference as the original plus-state control kept outside the graph. A trusted implementation can equivalently prepare a Bell pair and use its second half as control, clearing that half by coherent character extraction. This gives the isolated-reference version used for the bound. The native replay is a circuit check, not a certification of untrusted hardware.
