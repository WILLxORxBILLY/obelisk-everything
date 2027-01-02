# Testing the cut from its two sides

[Issued controls](probe.py) · [Native E](data/CounterE.obl) · [Native U](data/CounterU.obl) · [Replay log](probe.log) · [Lean](Horizon.lean) · [Axioms](lean.log)

## 1. What is forced

**Measure the future after an actual contact.** A letter is a supplied command and its observed output. For a word w let p(w) be its cylinder probability under the indicated commands. Deterministic tests use just 0 and 1. In the quantitative layer assume a causal, normalized law on this finite alphabet, so p(empty)=1 and summing over one command's next outputs returns the old probability. Use an explicit absorbing stopped symbol if needed. A contact c is a designated command and its successful recorded output, with p(uc)>0 for some history u. The case bank consists of such histories. The old record is just c. The questions are all continuation cylinders v under fixed commands. Reset means that p(ucv)/p(uc) is independent of u for every v. Under deterministic laws this asks whether c forces all future observations. Under stochastic laws it asks whether c forces the conditional law. Future adaptive decision trees obey the same law by summing their leaves provided the same policy is used after c. This does not establish occurrence, erase a hidden register that is never probed, or immunize a later use against a new external record of the past.

**Sharp two-sided certificate.** Given a finite upper bound r on the real Hankel rank of p, form

    B[u,v] = p(ucv),           |u|, |v| ≤ r−1.

Reset holds exactly when B has rank one. A zero B means the proposed contact cannot occur. Equivalently keep any row a with B[a,empty]>0 and check

    B[u,v] B[a,empty] = B[u,empty] B[a,v].

The worst possible required total length, including c, is **2r−1** for r≥2. Both sides can require r−1 in the *same* witness. For rank one and an admitted c there is no reset question left. At hidden quantum dimension d≥2 with arbitrary fixed instruments and a classical command/output interface, the exact worst total length is **2d²−1**, even with strictly positive Choi matrices.

**Proof.** The Hankel matrix is H[u,v]=p(uv). Its rows through depth j span spaces of increasing dimension starting at one. Appending a letter to every prefix defines a linear map on the rows, since any dependence can be evaluated on suffixes starting with that letter. A plateau therefore implies closure under every letter. By depth r−1 all rows are spanned. The same argument prepending a letter to suffixes spans the columns. Short rows and short columns thus interpolate every entry of the infinite contact matrix bilinearly, first evaluating on cv and then on uc. Rank cannot increase under this extension. Every nonzero contact row has positive empty entry by causality. Normalizing that column gives precisely the stated criterion. If it holds, successive successful contacts restore the same future law under the fixed policy, including after any previously recorded transcript. Conditioning on a later successful contact can still select earlier data if success depends on history. A deterministic boundary or a separate account of these selection probabilities is required for unrestricted sampling.

This is the finite linear-representation argument underlying equivalence of probabilistic automata, as in Wen-Guey Tzeng, *A Polynomial-Time Algorithm for the Equivalence of Probabilistic Automata* (1992). The additional question here is rank one *across a named event in one process*, with a matching two-sided delay under physical positivity. The rank test itself uses elementary linear algebra. The [hidden-return lane, §30.26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/62c8b35e15848c4edee39acc6d347e455d643f04/new/hidden-return/30/ONE.md) gives a private-counter obstruction beyond six steps. Our horizon charges such a counter in the bound. [Core XLIII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ef5128c87b49d44492f471f860f378e31902cfe/new/joint-acquisition-frontier/core-concordance-v1/MARKOV-RETURN-AND-QUATERNIONIC-REFERENCE-HOLONOMY.md) exposes a returning profile that can flip a hidden reference. That reference has to enter the continuation alphabet to be certified here.

## 2. What is supplied

The main theorem presumes the rank bound, the validity of one fixed causal law including all clocks or adaptive internal choices, and actual access to the specified cylinder laws. A finite transcript does not by itself grant these probabilities. No random reset is needed to *state* the test. Repeatedly estimating the table from restarted trials without independent control of the start would be circular. The deterministic construction below avoids that loop on a fully specified bank. A fixed r-state classical apparatus gives rank at most r by propagating unnormalized state weights. For a d-level quantum memory, fixed completely positive instrument elements propagate unnormalized Hermitian matrices in real dimension d². Carrying additional probes or reference systems between commands requires counting their effective memory or proving another rank bound. The theorem permits no undeclared memory.

For g command/output letters the full rectangle has at most (1+g+…+g^(r−1))² entries. One pivot suffices for a linear number of arithmetic checks in that table size. With a supplied minimal rank-r matrix representation, close row and column bases under each generator, testing independence by elimination. At most gr candidates on either side require O(gr³) arithmetic operations altogether with incremental elimination. This is an arithmetic count. Rational inputs pay for numerator and denominator lengths, and the model-access algorithm is a different resource from physical acquisition.

## 3. Minimum repair and attainment

### A delayed event on an actual cyclic source

Use r states numbered from 0 to m=r−1. Start at 0. A step S reports whether the **old** state is m, then increments cyclically. A contact C reports success and sends state i to a fixed unknown bit bᵢ. The all-zero table resets. Changing only bₘ to 1 leaves every command history of length ≤2m unchanged from that start. Indeed a difference can first arise at a contact after m steps. In the remaining fewer than m steps neither output from starts 0 and 1 can reach a wrap report, even with additional contacts. The word Sᵐ C Sᵐ distinguishes at the last report. From the empty prefix C yields state 0, and after Sᵐ it yields state 1 on the faulty table. Reach all r states before steps, then distinguish them by the first wrap time. The r deterministic distinct responses to r steps give an identity submatrix of H. Thus the rank is exactly r on both devices. Without an upper bound no fixed finite horizon suffices.

### Native derivation and one uninterrupted stream

Apply [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1179). For r=8 the bank is the 256 offsets of each original reciprocal table. The actual native comparisons of the eight roots with offset x give bᵢ=B(2ⁱ,x). The tables exhaust the 256 possible Boolean contacts in both charts. The contact update above, a cyclic three-bit holder, the selection of the addressed root, a constant one and the availability of every next issued command are supplied. This is an explicit test of a contact model, not a derivation of that model from the word grammar. The external tester cannot read x or directly choose the address.

After C the register bits are bᵢ,0,0 in low-to-high order. Given bits a,b,d, the step emits (ab)d and updates to (a XOR 1, b XOR a, d XOR ab). These are native other and change. Each step uses two distinct products for carry and report, necessary for the cubic report with free affine operations. Products are logical costs per independently issued step. Hidden state erasure by C would require retention of distinctions for a reversible implementation.

The search issues every wrap read through seven steps after each first contact address. Rust covers first succeeds for nonconstancy at total horizon 15. The last failed native pairs at 14 are (0,104) in E and (0,103) in U. Dropping any of the eight surviving reports fails. The Rust force check exposes a free answer on a single retained bit, and derive supplies the joint answer. [Logs](probe.log) include both directions twice and every deletion. The schedule below uses those exact informative reports, one per address. The host controls branch choice and time counting.

**No external restart.** For all r≥2 at least r calls of C are necessary on a constant table even for a decision. Otherwise changing just one unvisited address preserves the whole run. With exactly r calls, acquiring the **full table** in one stream has sharp worst total command costs

    known start 0     r² + r(r−1)/2,
    unknown start     r² + r(r−1)/2 + r−1.

For r=8 these are 92 and 99. The total-command optimality is for full acquisition at minimum C count. The decision alone could require fewer steps.

**Construction.** Once the current position is known, move forward to an unread address. Prefer m when standing at m, otherwise take the smallest unread address. Call C and issue m steps. The final report gives bᵢ exactly and leaves position 0 on a one and m on a zero. Each block costs r, excluding travel. From 0 the travel to j is j. From m the travel to j<m is j+1 and to m is zero. Starting at 0, the first extra opportunity from m while m is unread saves m, enough for every later one-step surcharge. If no such saving occurs then m is read last and no surcharges occur. For unknown start step until a wrap or m steps without a wrap. In the first case start the known-zero strategy. In the second case the current state is m. Take it first, saving m against the baseline and paying at most m later surcharges.

**Lower bound.** Between two calls of C, or after the final call, S can reveal at most the one bit returned internally by that call. For a fixed known start, distinguishing all 2ʳ tables with exactly r calls requires every one of these binary branchings on every path. A missing branching would leave fewer than 2ʳ leaves. Thus at least m steps must follow each C before the next C or the end. Every address must be visited. On the all-ones table, after the mandatory m steps every block leaves position 0. The extra travel is at least the sum of the addresses. With unknown start, on a no-wrap prefix of length k<m at least two initial positions remain possible. If C were issued there, a given internal bit would still leave at least 3·2^(r−2) possible tables, since either address could have that bit. The remaining r−1 calls have at most 2^(r−1) leaves. Hence from initial 0 at least m steps precede the first C. If there are exactly m, address m is first and on the all-zero table every subsequent address incurs the one-step surcharge. If more, from that start at least one entire cycle is paid before the first address, so the all-ones bound gains at least r. This proves both claims. [The independent simulation](probe.py) checks all 4,096 chart, table and start triples. It simulates the supplied state updates, not laboratory motion.

### Tight quantum realization

Let r=d² and m=r−1. Take traceless Hermitian P₁,…,Pₘ with tr(PᵢPⱼ)=d δᵢⱼ, and P₀=I. Write a memory matrix as (xI+ΣzᵢPᵢ)/d. Its trace is x. Start at I/d. The probe S has two classical outcomes with unnormalized updates

    S±(x,z₁,…,zₘ) = (x ± η zₘ, η x, η z₁,…,η zₘ₋₁)/2.

Compare a successful reset C(x,z)=(x,0,…,0) with the defective contact C′(x,z)=(x,η zₘ,0,…,0). The two probe effects sum to a trace-preserving map and each contact preserves trace. The probe Choi matrices multiplied by 2d are

    I⊗I + η ( I⊗P₁ + Σ_{j=1}^{m−1} Pⱼᵀ⊗Pⱼ₊₁ ± Pₘᵀ⊗I ).

The defective contact Choi matrix multiplied by d is I⊗I + η Pₘᵀ⊗P₁. Since each operator norm is at most √d, choosing η=1/(2dr) makes every Choi matrix strictly positive. For Pauli products operator norms are one and η=1/(2r) works. These are actual finite-dimensional quantum instruments in the mathematical model.

From the initial memory a nonzero zₘ requires m events. Only then can C′ introduce a difference in z₁. Once introduced, this difference needs at least m further events to affect an observed probability. In detail a zero-trace difference beginning in mode 1 shifts by at most one mode per step until it reaches m. A contact before that annihilates it. Telescoping over the occurrences of C in a fixed word proves agreement for every word shorter than 2m+1, including words with repeated contacts. Equality for adaptive policies follows by branch expansion. On S₊ᵐ C S₊ᵐ the defective probability exceeds the reset probability by exactly η^(2m+1)/2^(2m). C′ at the initial state agrees with C, so this is a genuine failure of reset across histories. The states produced by S₊ʲ for j=0,…,m span by their successive nonzero leading modes. The trace functionals after j such events span by the corresponding reverse staircase starting at mode m. The common Hankel block on those histories is nonsingular. This proves full rank on both processes. The construction uses an arbitrarily small but nonzero response. It is a worst-case exact result, with no assertion of statistically efficient distinguishability.

### Stability with an observable frame

A finite test can certify a **uniform approximate reset** without multiplying an error by the length of the future. Take a nonsingular short Hankel submatrix F=[p(i j)] of size equal to the actual rank, for example a minor attaining a known rank upper bound. Let K=Σ|F⁻¹ᵢⱼ|. Take a short successful anchor a with future law f(v)=p(acv)/p(ac). Assume the measured errors on the selected rows and columns satisfy

    |p(icj) − p(ic) f(j)| ≤ ε.

Then for every history u with p(c|u)≥λ>0, and every common adaptive future policy,

    TV(post-contact output law at u, anchor law) ≤ min(1, K² ε / λ).

Indeed express the row normalized by p(u) in the selected rows. Its coefficients are [p(uj)/p(u)] F⁻¹ and have total absolute value ≤K. For any event E in a finite adaptive future tree, the column p(· E) is a sum of cylinder columns. Its coefficients in the selected columns are F⁻¹[p(i E)] and likewise bounded by K, since E is an event of one policy. Bilinear interpolation applies to the centered contact matrix. The resulting error in p(ucE)/p(u)−p(c|u)f(E) is at most K² ε. Divide by p(c|u) and take the supremum over events. The same bound extends to the generated infinite-output sigma algebra for a fixed continuing policy by approximation with cylinder events. At each admitted past the future law is therefore close to the same anchor, giving at most twice this bound against the corresponding mixture of futures. This is a classical transcript bound. A quantum joint-state norm needs a spanning probe model and its own conditioning.

For k successive blocks with an assured actual reset event between them and the same post-event policy, telescoping conditional laws costs at most k times the one-block anchor bound. For a successful event with variable probability, the conclusion applies locally after that event. Do not remove the selection information from later conditioning. In a measured implementation enclose F, its inverse, the anchor and the residuals in simultaneous confidence intervals and charge a guaranteed lower bound for λ. If only a small empirical rank is known and no prior cap is justified, the missing modes can invalidate this test.

**Why conditioning matters.** Even at rank two let a write command set a hidden bit to 1, let C leave it alone, and observe independent Bernoulli(η) clicks while the bit is 1, none while it is 0. Start at 0. After histories with or without a write, the probability of any click in t readouts differs by 1−(1−η)ᵗ ≤ tη. As t grows, that difference approaches one. Against the device where C genuinely resets, every adaptive experiment of bounded length t has transcript distance ≤tη by coupling until a differing click. Both devices have rank two, witnessed by the empty/write rows and empty/click columns. A finite absolute precision alone gives no uniform bound, even with certain contacts. Here the inverse of that two-by-two block diverges as η decreases.

## 4. Remaining reduction and evidence boundary

The single-stream result assumes an immobilized table, the stated cyclic response, a genuine reported wrap and continued eligibility to issue the next command. The table and transducer are a specified comparison model. A supplier that switches the update after the last trial defeats extrapolation. The open task is to certify a sufficiently conditioned observable span and a genuine upper bound on all active memory using the same history, or physically enforce them. No finite-window success alone certifies those assumptions.

Run `bash replay.sh /absolute/path/to/obelisk-lang` here with Lean 4.36.0 in PATH, Python 3.12 and SymPy. The historical Rust reader and its documented repository core stand-in are as in [Master VII](../../continuity/README.md). The Lean development proves the deterministic delay at all sizes and the finite rational bilinear factorization step. The rank-closure, positivity, optimization and stability proofs remain written arguments. Exact code checks Choi dominance and full rank at d=2,4, all words through length seven at d=2, the cyclic menu and the rare-event inequality. No physical device was sampled.
