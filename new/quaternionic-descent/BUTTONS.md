# Derive two working banks from an uncalibrated binary device

[Joint sign test](PACKED.md) · [Actual button compiler](buttons.py) · [Frozen scripts](buttons.json) · [Challenge and scorer](ground_trial.py) · [Physical memory price](PROGRAM-PRICE.md)

**The interface can be certified from classical questions at a causal boundary.** Give one uncalibrated device two command buttons and a single binary stop measurement. Give a separated reader a joint classical question and require a byte in reply. With the laws below, perfect correlations force two independent 16-level logical banks, their exchange and the entire positive-turn library on the space reached by all histories. No numerical dimension bound, calibrated quantum preparation, known measurement, known gate, fixed initial register size, inverse query or assumed ability to isolate a particular internal subsystem is used.

This is an exact statement about the probability law. There is no universal finite test horizon. The output is a logical tensor factorization. The theorem allows implementations that leave the original data in place during every command. [The price of that ambiguity](PROGRAM-PRICE.md) gives a converse about actual moving memory.

## 1. Specify what still enters from outside

Use [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol), in the acquisition and enactment layers. Cases are arbitrary bipartite quantum deployments with the following access. The retained record is classical. The target is **one common representation on all reachable histories**, including reuse. Charge input alphabet, settings, communications, number of calls and actual participating memory separately. Hilbert spaces, channels and measurement operations here are adjacent mathematics. All new native programs use only the original dictionary.

* Before questions the two stations Alice and Bob share any state. Use ordinary tensor-product quantum mechanics in arbitrary finite dimensions. An unobserved purification may be kept outside. No source label, known pure state, projective detector or restriction to qubit implementations is given.
* The referee draws fresh choices independently of that state. Each station receives only its own instructions. Neither station can signal the other's input or output to its partner before the answers are secured. This includes elapsed time, stopping, refusals, previous trial information about current choices and the referee's marks. The questions can be correlated with each other as specified below. The referee must be able to bind a reply to the intended trial and endpoint.
* Bob receives just a stream of two possible symbols, a and c, then a request for one bit. Every symbol acts by its own unknown trace-preserving quantum channel on Bob's whole memory. The stop effect is fixed and unknown. Include counters, classical modes, instruments, local randomness and changing policies in that memory. Bob cannot be supplied future commands, the prefix cut or the length at launch. Such an extra input could change an earlier transition. Alice receives one setting and returns eight bits by an arbitrary measurement. The initial law is common across settings. For claims comparing different histories we need that same deployment law.
* A population success of one is the hypothesis for exact extraction. Full support over finite words can be sampled with a geometric length of mean one. Under any finite truncation a sufficiently late counter can break a claimed future operation. Count a missing answer as failure.

These are causal and physical assumptions. A `line` declaration cannot force isolation or cause an experiment to run. No property of a named laboratory is inferred from source code.

## 2. The ideal deployment that generates the tests

Prepare two real maximally entangled pairs of dimension 16, one half of each at each station. Let J_x be the signed matrices [obtained from the eight native profiles](NATIVE.md). On a charged address t write R_t=(I+J_t)/√2. All of these quarter turns are real orthogonal. Write V for the chronological word

    2, 4, 8, 32, 128, 64, 16.

This order means R₂ is applied first. Define the two *targets*, on Bob's two logical slots, by

    U_a = R₁ ⊗ I,                U_c = (V ⊗ I) SWAP.

Stop measures J₆ on the first slot. On the other side a setting is one of [fourteen pairs of commuting bases](PACKED.md). Each slot has four generators. Encode eigenvalue −1 as bit one. Every nonzero entry in their span is a product up to a computed sign. Thus a byte gives thirty possible predictions, fifteen per slot. The emitted table stores slot, raw grade, binary selector on the byte and multiplication sign. All read grades satisfy q=0, so J_x is symmetric and its Bell transpose has the same sign.

**Derive the compiler.** The signed Heisenberg rule follows by expanding R_t† J_x R_t. A silent comparison fixes the grade and sign. A hit gives grade t+x with additional bit η(t,x)+1. The forward conjugation omits the last one. [The program](buttons.py) reads both the grade transitions and the sign bits from the actual Rust compilation of [native-bank.obl](native-bank.obl). It verifies both conjugation directions independently on each signed column for each original axis. The original bank itself is regenerated in [the full run](replay.sh). The first six joint settings use [the all-word source](packed.obl).

The search is breadth first on (slot,grade,sign). Start at the stop question and prepend a or c, updating by inverse conjugation. The orbit has **540** states, all signs of all 135 singular nonzero labels in either slot. The longest shortest signed script has length 44, or 42 when the sign can be corrected separately. Use the positive scripts below. Starting instead at charged grade 1 on the first slot and using forward conjugation gives all **480** charged signed states. This is a finite address calculation, independent of hidden hardware dimensions.

For the second orbit suppose h sends J₁ to ±J_t in the requested slot. The chronological word h⁻¹, a, h implements R_t or its inverse there. Every inverse is compiled using only forward symbols since the orders on signed conjugations are 4 and 24. Equality as channels suffices. The raw scalar of an entire unitary is unrestricted. Finally c followed by the compiled inverse period on the first slot implements SWAP. The explicit compiler checks all 122,880 positive turn images on raw grade inputs, plus the swap. The longest emitted positive turn takes 733 calls and the swap 3,228. These are upper bounds. Two command symbols are minimal for this complete channel action since powers of one command commute whereas the two target actions do not. The stop signal is separate and is not reusable as a third command.

## 3. The classical experiment

For every trial choose a finite prefix w independently of a uniform setting j and a uniform index r among its thirty entries. Give each finite word positive probability. The example takes a fair decision to stop or extend and a fresh fair letter at each extension. Let X=J_x on the specified logical slot. Compute the signed grade

    U_w X U_w† = (−1)^b Y

by the finite transition table, where Y has the canonical positive sign. Append to w the canonical script s(Y) which pulls the stop question back to Y. Bob sees only the concatenation. Alice sees only j. The referee computes the raw X prediction from the byte, then flips it by b. Pass if this equals Bob's bit. In the ideal deployment every trial passes by the Bell transpose identity. The same cell, even from different settings, gives the same Bob script.

The suffix is picked by a classical controller. There is no coherent choice of command lengths. Prefix and suffix are never tagged for Bob. The largest mean total cost under this sampler is bounded by 45 calls. The only actual decision at Bob's endpoint is a bit. In particular the protocol does not ask an untrusted apparatus to report its commutation or sign convention.

## 4. Why every perfect deployment contains the same two banks

**Extract Alice and the initial state.** Represent each of Alice's decoded binary answers by a Hermitian contraction A_{j,X}. Bob's whole script gives a Hermitian contraction by pulling his binary detector back through the actual channels. On an initial purification ψ, unit correlation between contractions A,B at opposite ends implies

    (A⊗I)ψ = (I⊗B)ψ,      ‖Aψ‖ = ‖Bψ‖ = 1.

This follows by Cauchy, absorbing the prescribed sign in B. Each operator preserves its local state support, by projecting this equality off that support. On support each squares to identity since I−A² and I−B² are positive with zero expectation. If two Alice questions use the same Bob script, their decoded operators agree on that support. Use the empty prefix to apply this to each repeated label.

The marginals of one joint measurement, now sharp on support, commute and obey the same products as the decoded bit functions. Indeed compress the positive joint effects to the support. Each lies under the corresponding eigenspace projection, so is supported in that eigenspace. Summing over the other effects gives every required joint product. [The packed proof](PACKED.md) therefore applies to the actual Alice operators, not just to a hypothetical table. They realize the two real matrix banks and all 270 tested single-slot observables, with an arbitrary multiplicity. The eight binary pairs generate a full matrix algebra of size 256 by 256 on the two slots.

Mirrored Bob operators on the initial support carry the reversed products. For a product move one letter at a time across ψ. Any zero relation on Alice moves to a zero relation on the initial Bob support by the same support argument. In real coordinates these are transposed products. On the symmetric generators the transpose is identical. Alternatively split the eight X,Z pairs on each side by their eigenspaces as in the packed proof. The shared state is fixed by the matching X⊗X and Z⊗Z on every pair. Z equality leaves only equal basis indices, and X equality equates all their coefficient vectors, including the external purification. The state is thus a 256-level Bell pair times an arbitrary residual state. This derives the previously assumed calibrated input and binary effects at the level of observable predictions.

**Reach every actual history.** Denote Bob's initial support by H₀ and his actual button channels by families of Kraus maps. A path K_w is a product of such maps for the word w, including every internal alternative. Let

    R = span{ K_w H₀ : w any finite word, all its paths }.

This is invariant under every button map by appending one letter. Write B_Y for the actual stop effect in ±1 convention pulled back through the fixed suffix s(Y), and B_{−Y}=−B_Y. Let X₀ denote the initial Bob realization of X. Perfect prediction for prefix w gives, as maps on H₀,

    B_{U_w X U_w†} K_w = K_w X₀.                         (1)

To prove it, dilate the prefix by retaining its Kraus index in an inaccessible register. The post-prefix purification is Σ_k K_{w,k} ψ ⊗ |k⟩. The later suffix acts only on Bob's current memory. Apply the same unit-correlation equality, move Alice's action to X₀ on ψ and compare components of the retained index. This proves (1) on the entire initial support. No conditioning on an observed Kraus path or controller access to one has been used.

For each history the signed conjugation permutes the tested labels. Consequently each B_Y preserves each path range. On that range any polynomial in the B_Y acts by the corresponding polynomial conjugated back by the ideal U_w and transported through K_w. Every linear and multiplicative identity of the ideal matrices holds there. The same identities hold on the span R, even for overlapping, nonorthogonal path ranges. This gives **one** representation on R with B_Y=Y⊗I after a single change of coordinates, by the matrix unit argument. The empty suffix at grade 6 identifies the actual stop observable itself.

**Force the transitions.** For any physical Kraus map L of letter l, compare (1) at w and at wl. For every Y,

    B_{U_l Y U_l†} L = L B_Y       on R.                  (2)

In the common coordinates (U_l†⊗I)L commutes with every tested generator. These generate the entire logical matrix algebra, so L=U_l⊗D_{l,L}. Trace preservation implies Σ_L D_{l,L}†D_{l,L}=I. Thus on the reachable space the actual letter is exactly the desired unitary channel times an arbitrary residual channel, even on inputs entangled with a reference. The same is true of the compiled positive turns and exchange. The residual may irreversibly record the entire word. The controls need not be physically reversible on it. This proof contains no invertibility assumption on a device and no comparison of two unrelated output bases.

Any such realization with the extracted inputs and effects passes. This establishes the converse as well. A new placement outside R or a physical change after a terminal measurement is unconstrained.

## 5. What can be tested at finite cost?

**Two specific interventions.** Table, slot and cell numbering in the files start at zero. Compare two histories, one with no prefix and one with the specified extra prefix. The same suffix and the same Alice question and cell are used on both. The predicted sign is reversed. [The price replay](program_price.py) checks these actual strings.

| Command tested | Extra prefix | Setting j | Index r | Common suffix |
|---|---|---:|---:|---|
| a | aa | 0 | 7 | `accaccccccccccccccaaacc` |
| c | twelve copies of c | 0 | 4 | `ccccccaccccaccccaccaccccccccccccccacc` |

With a private fair choice and no other route from that choice into the responses, any deployment insensitive to the added calls has average success 1/2. At observed population success p≥1/2 the two joint response laws must have total variation at least 2p−1 by binary testing. A clock seeing the timing change, or a controller recording the added commands, can explain a distinction. The experiment is evidence of influence, not evidence of which particular carrier moved. These paired trials should be run separately from the uniform setting experiment.

**Separated classical devices.** Under arbitrary prior shared randomness and no communication, condition on the randomness and a prefix. Each input grade has a definite Bob prediction independent of the Alice context in which it is asked. This uses the canonical suffix depending only on the target and prefix. In the first six settings each of the four signed squares imposes at least one failed cell among its eighteen incidences by the parity proof. These four failures are on distinct entries. Therefore with a uniform choice from 14×30 entries the success probability is at most 416/420=104/105. Even with prior memory, if the same bound holds conditional on each previous history, 314 out of 314 exclude this classical null at 5% with zero implementation allowance. This ceiling need not be sharp. The conclusion does not estimate distance to the quantum implementation.

**Continuity for matched histories.** Write e(w,j,r) for the conditional error on one chosen experiment. On the normalized post-prefix purification the two contractions A and signed B differ in vector norm by at most 2√e, since their squared norms are at most one and their correlation is 1−2e. Let V_l be a Stinespring isometry of the next actual command. On the same post-prefix state the root mean square mismatch of the two sides of (2), with signs adjusted as in (1), is bounded by

    2√e(w,j,r) + 2√e(wl,j,r).

This follows by inserting the common Alice observable on the two post-prefix states and commuting it through V_l. The same bound holds for a whole inserted word with the corresponding endpoint errors. With total average loss ε under the example sampler, each e(w,j,r)≤min(1,420·2^(2|w|+1) ε). Such bounds become weak at large depths. No operator-norm rigidity for all states is inferred. The explicit [delayed clock](REACHABLE.md) explains the obstruction. Even a simple counter withholding a sign change at the stop until beyond the tested length defeats any finite-horizon extrapolation.

## 6. Replay and prospective use

~~~sh
python3 -B packed.py "$OBELISK_LANG"
python3 -B buttons.py "$OBELISK_LANG"
python3 -B ground_trial.py
python3 -B program_price.py
python3 -B ground_trial.py --new /tmp/button-plan --trials 320
python3 -B ground_trial.py --score /tmp/button-plan --csv responses.csv
~~~

The first four commands are local tests. The generator in the fifth line uses system randomness with an unused private directory. Give Alice only the setting number. Send Bob only the word one symbol at a time, followed by stop. Keep the schedule file, prefix cut, verification bit, optional stopping policy and incoming answers private from both stations. The last command expects the header `trial,alice,bob`, one row per trial in order from zero, with Alice's byte as an integer, Bob's answer as a bit or either as `lost`. Losses count as failures. A practical test would also need an independently justified allowance and an implementation of the no-communication and scheduling conditions.

The [fixed table](buttons.json) is regenerated and compared byte for byte. The dry run checks all 6,300 cases through prefix depth three, the joint sign tables and missing-answer behavior. These are finite checks of the implementation, separate from the all-history proof. Neither a positive software verdict nor a repeated pattern of supplied settings creates the physical experiment. See the [ledger](GROUND-SOURCES.md) for the self-testing literature, the prior Obelisk games and the assumptions inherited here.
