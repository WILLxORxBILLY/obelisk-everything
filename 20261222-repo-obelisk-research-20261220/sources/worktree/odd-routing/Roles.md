# What exchanging the two fields forces

[Port and product tests](Roles.lean) · [Minimum case](Slots.lean) · [Larger witness](Double.lean) · [Checks](exchange.log)

Exchanging two occupied input ports alone cannot force transport of a label. There is a stronger positive result. **At minimum reusable memory, one exchange that interchanges two separating readings and preserves fresh interactions forces an executable cycle.** This derives rotation without postulating a cycle or all permutations of the letters. It needs more than the availability of a port swap.

Use the visible table and directions of [Arbitrary](Arbitrary.md). Label transport means a permutation of visible names implemented by a fixed sequence of strict mixed writes with all borrowed records restored, respecting fresh mixed writes. The exchange of roles is compared between frames. If it is itself required to be a strict restored program on a single record, the preceding no-reflection theorem applies.

## Three different requirements

1. Swap the two input registers including hidden state. This is an involution commuting with every encounter since F(a,b) = F(b,a). The destination is untouched by the swap itself. This works for every memory.
2. Swap the two binary readings of each record. Assume the readings separate the four labels and idle reads 00. Name 10,01,11 by A,B,C. Swapping readings then interchanges A and B and fixes C. This is a deduction from the readings, not from swapping arguments of F.
3. Require that exchanging roles before or after the mixed write agrees on the entire occupied destination. For the exchange E and induced map f this means

       E(write(p,F(a,b))) = write(E(p),F(f(b),f(a))).

   Taking a=b gives E(p·a) = E(p)·f(a). In particular E transports fresh letters, up to the image of blank. This is the substantive extra compatibility condition. It already has symmetry content.

The existing [v7 swap](../../obelisk-v7/core/ObeliskV6/Bridges/SwapExtension.lean) exchanges two characters on a supplied quaternion model and sends k to −k. One must identify the actual fresh lifts before attributing condition 3 to that construction.

## Even a product-preserving exchange can fail

Use the reusable sixteen-state semidirect product in [Arbitrary.lean](Arbitrary.lean) with chronological words. Write its elements as (u,v) modulo four. It has the involution

    (u,v) ↦ (−u + (v mod 2),v).

This preserves the product. In the rival's own naming, assign B,C the readings 10,01 and A the reading 11. The involution swaps the two readings, but takes fresh A to its inverse. Roles.unmarked checks the whole table. The original port swap is also available.

No implementation whatsoever in this model can preserve fresh interactions and nontrivially permute names. BA acts as C and AC acts as B, at every preparation. The only ordered triple of distinct active letters satisfying both equations is (A,B,C) in that naming. Roles.rigid checks this even for an arbitrary function on histories. Enlarging the available circuit gates cannot rescue this model without changing what transport means.

## Why a single compatible exchange suffices at minimum

This is a written reduction with a kernel-checked finite step. Assume a finite reachable memory with the original reversible persistent letters, a product of independently stored histories and conditions 2 and 3. Reachable histories form a group G under concatenation since the generators act by permutations. If E moves blank, normalize by left multiplying by E(blank) inverse. By condition 3 the normalized map sends each word to the word with A and B interchanged. It is therefore an automorphism σ whose square fixes every generator. This reasoning grants only one transposition.

Let K consist of histories with visible zero. In chronological product notation put

    S = C²,   P = AB C⁻¹,   Q = BA C⁻¹.

The exchange fixes 1 and S and interchanges P and Q. Repeat persistence gives S ≠ 1 and order persistence gives P ≠ Q. Thus K contains four distinct elements. The visible projection has four equal fibres. Sixteen states are necessary. The previous positive construction with Slots.compatible attains sixteen.

At equality K is an abelian group of order four. Name 1,S,P,Q by 0,2,3,1 respectively. Multiplication is either XOR or addition modulo four. Indeed S is the fixed nonidentity element of σ, so in the cyclic case it is the element of order two. Write τ for σ on K, interchanging 1 and 3 in the numerical encoding.

Put a = A², b = τ(a) = B². Let α,β be conjugation by A,B on K. Then α fixes the identity and a, α² is identity since a lies in abelian K, and β = τατ. Conjugation by C is αβ since AB = PC. Two short constraints now suffice.

* Expanding (AB)(BA) in two ways gives P αβ(Q) S = α(b) a.
* From A(AB) = aB and (BA)A = B a we obtain AC = α(P)⁻¹ a B and CA = Q⁻¹ β(a) B. Order persistence therefore requires α(P) β(a) ≠ Q a.

Slots.unique checks these constraints with a ≠ 1 in group notation across both kernel laws, every possible square and every map α fixing identity. Only XOR, a = S and α = identity survive. Consequently K is central, A² = B² = C² = S and BA = S AB. The subgroup generated by A and B has eight elements with the quaternion relations. P is an independent central involution, and C = P⁻¹ AB. This gives Q₈ × C₂.

In the coordinates k times a fresh representative, the multiplication increments for AA,BB,CC are S, for AB,BC,CA they are P, and for BA,CB,AC they are Q. Slots.table identifies exactly the delta table of [Positive](Positive.lean). Hence its already checked two 1,610-write exchanges implement a rotation in these coordinates, preserving every borrowed record. Repeating supplies the other direction. Relabelling coordinates in the proof requires no extra physical gate.

The compatible exchange of the readings itself moves two records over zero. Slots.externalExchange proves that exchange is external to the strict program language. The internal rotation is a separate constructible operation. No step composes a single involution with itself to obtain order three.

## Why minimum size matters

Run two copies of the rigid model in parallel. Give the first each fresh letter and the second its reflection interchanging B,C. Exchanging the copies is now a compatible exchange of readings, including fresh writes. The [independent replay](role_check.py) checks 32 reachable states, all 1,024 products and the persistence tests. Double.coherent and Double.reusable check the exchange and composition laws.

BB and CC have equal records from blank. Either rotation separates the rotated words at every possible new starting record. Double.noDecode applies Obelisk.recovery_iff_constant_on_fibres directly to those two words. Thus even an unrestricted decoder cannot recover a rotated history and no fresh-write-preserving cycle exists. This example keeps the compatible exchange while dropping minimization.

## Reproduction

Run `sh roles.sh` in this folder. It uses the local Lean objects or builds missing prerequisites with Lean 4.36.0, one job and warnings as errors. The v7 Recovery object is read-only. The general reduction to the four kernel slots, the identification of the group and the transport of the existing circuit through that identification are written arguments. The finite constraints, specific devices and recovery obstruction are checked separately.
