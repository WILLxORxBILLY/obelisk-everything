# The first departure

[Interactive model](Ignition.html) · [Device](Device.lean) · [Autonomous feedback](Loop.lean) · [Hilbert space](Sector.lean) · [Perfect pairings](Pairings.lean)

**Verdict.** The hidden order qubit can control future encounters, yet any sharp trigger supported entirely on that qubit leaves an ordinary fixed origin unchanged. A compulsory first departure from perfect pairings alone is false. Even imposing sensitivity, exact word equations, coherent storage of order, microscopic reversibility and active self-control leaves a counterexample.

![Two rules at zero](Birth.svg)

## 1. What the record forced

### The Reversible Address Theorem

Use eight charges ordered 1, i, j, k, −1, −i, −j, −k, numbered 0 to 7. The two proposals multiply on the right by i and j. Choose B exactly at charge j. At the identity the two proposals therefore elicit opposite choices. The observable choice after any proposal word satisfies AA = BB = ABAB in all contexts, since all three products are −1. This is the earlier law on visible choice. It places no equality requirement on physical histories.

Attach a nonnegative integer address n. On entering −1 or −k replace n by 2n plus the source choice bit. Otherwise preserve n. These rules on the forward states are injections per letter. To see their full reversible completion, add two countable families of spare states labelled by a bit and an address. For each proposal, the two expanding destinations respectively receive odd and even addresses. A spare with address 2k fills the missing address of its own bit parity at one of these destinations. A spare with address 2k+1 goes to spare k of the same bit. Hence each proposal is a permutation. Its image remembers the previous choice by parity at the two expanded destinations, by the spare bit in the spare sector and by zero elsewhere. Both proposals give the same decoder. Both following and declining are consequently permutations everywhere. Device.left, right, sync and mixed check these statements with no finite truncation. Device.actual and law prove the visible law on every finite word.

At the base charge −1 let U follow four times. Let D follow twice, decline once and follow once. Both return to −1. The charge paths are

    U     −1   −i   1   i   −1
    D     −1   −i   1   j   −1

The induced address operations are exactly U(n)=2n and D(n)=2n+1. Thus U fixes address zero while actively moving through four distinct charges. The two orders, U then D and D then U, land at 4n+1 and 4n+2 respectively. The hidden qubit from [the preceding result](../Report.md) lives in paired basis vectors at precisely those addresses. Its orthogonal branches can be decoded by undoing the last operation. All future tests of the original charge and choice under common proposal words ignore the address.

The infinite address space matters. No finite exact carrier can support both return isometries indefinitely. Each bounded experiment uses finitely many forward states. A paused finite matching already refutes unconditional execution. The countable construction meets the much stronger unbounded-history test.

### The Autonomous Gate Theorem

A feedback rule f reads the address before a contact. If false, follow. If true, decline on the four charges 1, k, −1, −k and follow elsewhere. On the full physical space this is exactly the original follow permutation preceded, when enabled, by the charge rotation 1 → k → −1 → −k → 1 at fixed address. The rotation has fourth power identity. This proves reversibility for every f. Every microscopic action is one of the original two proposals.

When this **same gate** is repeated, a return from the base has one of two forms.

| f(n) | Charge path | Contacts | New address |
|---|---|---:|---:|
| 0 | −1, −i, 1, i, −1 | 4 | 2n |
| 1 | −1, −j, k, −i, 1, j, −1 | 6 | 2n+1 |

The six-contact route is different from the four-contact test D. It implements the same address operation using a single homogeneous feedback gate. Elapsed time is counted afterwards in the proof. No step counter is consulted. The original observable remains the proposal selector. Enabling feedback changes which proposal is applied. The feedback flag itself was never required to satisfy the common-square equations.

For every f the sequence of addresses at returns obeys

    n₀ = 0
    nᵣ₊₁ = 2 nᵣ + f(nᵣ).

Consequently a first nonzero return exists **if and only if f(0)=1**. When it occurs, it occurs on the first return. For every positive n the address after k more returns is at least 2ᵏ n. Its predecessor and the decision are recovered by division by two and the remainder. Device.recovery uses Obelisk.recovery_iff_constant_on_fibres.

Finally any permutation E is a product of two fixed-point-free involutions on a doubled set. Pair (x,0) with (Ex,1) and then pair equal states across layers. Pairings.perfect, realized and birth check the actual composition and the exact criterion. A choice to execute the ordered composition is supplied. Even granting perpetual execution does not force the deviation.

## 2. What it did NOT force

### The Hidden Trigger Theorem

On the Hilbert space of the forward base sector write U,D for the restrictions of the two return unitaries. They are isometries with orthogonal ranges. They are onto only in the larger reversible system where inverse routes may leave the base sector. Let z be a unit vector fixed by U. In the constructed device z is the zero-address basis state.

Every hidden-order vector has the form DUx + UDy or a limit of such vectors. Since z=Uz and the two ranges are orthogonal,

    ⟨z,Dx⟩ = 0
    ⟨z,DUx + UDy⟩ = 0.

Let P be any orthogonal trigger projection and let the return-level feedback be

    Tψ = U(I−P)ψ + DPψ.

Then T is an isometry. Exactly

    Tz = z    ⇔    Pz = 0.

Indeed equality implies UPz=DPz, hence both are zero. The converse is direct. If P has range in the hidden-order code, self-adjointness gives ‖Pz‖²=⟨z,P²z⟩=0. Thus every iterate fixes z. This holds for arbitrary rotations of the encoded qubit, and successive applications of different such triggers also fix z. A detector of absence acts outside that code. This is why replacing a trigger by its complement changes the answer.

Sector.hidden, Sector.noIgnition and Sector.coupled check the vector identities. The explicit basis device and the interpretation as a closed Hilbert subspace are connected by linear extension in this written proof.

### The Mirror Sector Theorem

Swapping UD with DU inside their code is allowed and fixes the blank. Swapping the two generators U and D is a much stronger symmetry. If an internal unitary S intertwines SU=DS, then Sz is fixed by D. Every D-fixed y is orthogonal to every finite return word applied to z. For the empty word use ⟨Uz,Dy⟩=0. For a word beginning in operator notation with U use orthogonality, and for one beginning with D cancel D against Dy=y and use induction. Therefore no such S exists in the sector cyclically generated by z. Sector.mirror and noSwap prove this.

The obstruction is sharp. A second copy carrying the exchanged generators admits the sector swap. The fixed origin in the first copy still persists. In the original basis example, every address is reached from zero by its binary digits. An implementation of generator exchange needs room for an orthogonal mirror. This is a statement about orthogonal sectors, not doubling the cardinality of a countably infinite basis.

Even literal generator exchange without a fixed origin does not force a detour. On the basis of all finite binary words let U and D prepend 0 and 1. Bitwise complement interchanges the generators and fixes the empty word. Repeated U alone produces longer strings of zeros forever. The two isometries extend individually to permutations on a common countably enlarged basis by matching the unused inputs to the unused outputs, and the second extension may be chosen by conjugating the first by complement. This defeats the fixed orbit while preserving a never-deviating execution.

## 3. Exact minimum repair

### The Blank Bit Theorem

Consider rules agreeing on every positive n. Set the common response there to one exactly when n is 1 modulo 4. They therefore distinguish the two hidden orders and use that information in their motion. Choose f(0)=0 in the first device and f(0)=1 in the second. Return addresses from the blank are

    0, 0, 0, 0, 0, 0, ...
    0, 1, 3, 6, 12, 24, ...

The record consisting of all occupied-address responses has the same value on the two rules. The target “ever leaves zero” differs. By Obelisk.recovery_iff_constant_on_fibres recovery fails, and adjoining f(0) suffices for all rules by Pairings.birth. The exact auxiliary alphabet has two symbols. This is the cost to specify the missing response. It is not an extra qubit required to store an already chosen law.

[Native receipts](evidence/native.log) cover the rule collision, hidden-order collision and sixteen distinct ages, each before and after repair. For the last two cases a common base charge is the coarse record. The repaired targets are order parity within the two-code family and the exponent of two in an address 2ᵏ. The general age decoder on a positive address counts its trailing zeros. Six jobs were compared with obelisk-local and each core SHA-256 was replayed with the expected digest.

## 4. Next foundational reduction

### The Last Departure Clock Theorem

The subspaces UʲD M and UᵏD M for different j,k are orthogonal. Cancel the common power and apply range orthogonality. This is Sector.ages. In the basis example they are exactly the addresses 2ʲ(2n+1), partitioning all positive addresses. There is a single remaining blank direction. An age exists after departure even when no observer consulted a clock.

For a separate coherent law W=aU+bD with |a|²+|b|²=1, Sector.repeated proves the exact amplitude ⟨z,Wᵐz⟩=aᵐ. Writing p=|b|², the blank probability is (1−p)ᵐ. The probability of last-departure age j for 0≤j<m is p(1−p)ʲ, by grouping the orthogonal terms UʲD Wᵐ⁻¹⁻ʲz. This uses one final readout. When p is positive the blank weight tends to zero. Unless p=1, it remains positive at every finite step. The coupling is supplied, and the probability law does not assert an actual intermediate measurement.

### The Stationary Orientation Theorem

A stationary normalized origin of a coherent branch aU+bD selects its coefficient direction. If another origin is fixed by cU+dD then their inner product equals itself times conjugate(a)c+conjugate(b)d. Distinct normalized coefficient vectors therefore have orthogonal fixed origins. Sector.distinct checks the algebra. In a separable space only countably many distinct such exact orientations can coexist.

If a unitary fixes z and exchanges Uz and Dz, stationarity under aU+bD forces a=b by comparing coefficients in two orthogonal directions. With normalization the branch weights are one half. Sector.balanced checks the equality. This does not imply an observed random trial. An explicit example uses the natural-number basis, Ue₀=(e₀+e₁)/√2, De₀=(e₀−e₁)/√2 and Ueₙ=e₂ₙ, Deₙ=e₂ₙ₊₁ for n≥1. The equal superposition of the two operations fixes e₀ exactly. The required exchange on the two output vectors fixes e₀ and negates e₁. Thus even balanced branch amplitudes can be stationary. This example differs from the ordinary fixed origin assumed in the blank-probability formula.

**Scope.** Lean checks the explicit permutation device, all-word proposal law, feedback, pairing decomposition and abstract operator identities. The basis-space realizations, closure arguments, coherent probability interpretation and second-copy construction are written deductions. The diagrams use the same charge table as the replay. The continuous sphere is a representation of a logical qubit, not physical space. No theorem assumes the existence of an observer, and no theorem forces a physical measurement.
