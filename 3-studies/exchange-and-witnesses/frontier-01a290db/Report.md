# An encounter can transmit the means of another encounter

[Interactive calculations](explorer.html) · [Exact transfer diagrams](transfer.svg) · [Evidence, code and all 30 investigations](Evidence.md) · [Earlier source synthesis](../whole-board-01a290db/Board.md)

**Strongest consequence.** Of 16 deterministic rules for choosing which boundary to cross, four keep every interaction reversible on the record. Both fixed-side rules give three involutions. Both rules that let the record affect the choice generate an order-four cycle, up to reversal. The extra term in the actual sign equation is exactly the carry in addition modulo four. [Proof, controls and diagrams](Cycle.md)

![The four record states under fixed and conditional contact](cycle.svg)

## The result

An admissible pair of requirements at the fusion boundary singles out a question. In the construction below the answer travels through an already occupied pair. The same pair can carry the missing reference as well. Either member alone then has density matrix I/2. **Together they are a four-valued record, and that record is itself an admissible input to the next interaction.**

The decisive algebraic fact is that the parity which protects a relation during exchange also hides a fresh distinction from internal operations. One crossing out and one back make that distinction visible. They are optimal under the stated operations. A sequence of such encounters needs only its present sector, the current wiring and an enabled operation. The sequence does not need a global clock. Reading *which change occurred* additionally requires a comparison with the incoming sector.

These are deductions in a specified finite realization of Obelisk. They provide a mechanism for the three questions in the [original works](../whole-board-01a290db/Works.md). The identification of a shadow with a possible applied challenge, the path representation, the enabled operations and the measurement permissions are named inputs. The argument gives no automatic first event, unique dynamics of Γ or claim of priority in the literature.

| Exact task | Cost in adjacent Ising letters | Guarantee |
|---|---:|---|
| Move the three specified bonds of slots 1,2 to 3,4 on 12 strands | 16 | A logical qubit and one classical sector survive arbitrary occupancy |
| Bring two specified commuting input signs to independent receiver bonds | 24 | Both can be read as local X signs |
| Bring both signs while retaining the physical relative reading as the target middle bond | 26 | A Bell state at the receiver |
| Distinguish a new challenge on that pair and return to its Bell alphabet | 2 exterior letters | One use of the challenge, no extra prepared carrier |
| Carry the full algebra in the reflected ten-strand case | 29 or 35 | Changed observables in forward order or individual signs in reversed order |

The tasks differ. Costs count transport or the specified exterior letters. They exclude preparation, the challenge, classical comparison and the measuring instrument. All operator equalities use the entire indicated vacuum sector unless a preparation is explicitly imposed.

## 1 · The port calculation that survives the change of representation

Use the interior field, exterior field and fusion boundary Γ in the [vocabulary](/Users/will/Developer/obelisk-v7/ontology/vocabulary.md). Retain the two roles in the [exterior excitation](/Users/will/Developer/obelisk-v7/core/Obelisk/ExteriorField.lean) by writing P(p,k)w=p[k,w]. The determinant bracket gives [Pw,w]=[p,w][k,w]. A nonzero rank-one P has image p and kernel k as directions. Reversing the ports replaces P by −adj P and preserves the original reading. With N(P)=P−adj P and β the polar form of determinant,

    β(P(p,k),P(s,t)) = [p,s][k,t]
    resultant(E,F) = β(P(p,k),P(s,t)) β(P(p,k),P(t,s))
    cross(E,F)(w) = [N(P(p,k))w, N(P(s,t))w].

The [Lean probe](proof/Probe.lean) checks the latter two expanded identities against the existing definitions over a commutative ring. The [earlier proof](../whole-board-01a290db/Ports.md) supplies the matrix identification. These identities keep both ways of wiring the ports. Reduction modulo two loses ordered-field signs for linking. Even over the original field the triangle result does not fix every link scale, as the [calibration counterexample](/Users/will/Developer/obelisk-v7/OPEN.md#L3842) shows.

For the finite comparison use coordinates (a,b,c,d) with matrix rows (a,b),(−d,c). Its determinant is ac+bd. In the binary reduction the nine nonzero singular labels give the image–kernel square. Write X for bit flip, Z for the sign and J=XZ. A label denotes the representative XᵃZᶜ ⊗ XᵇZᵈ. Polarization gives the commutation bit B. The square of the representative is (−1)^(ac+bd). Here the nine bosonic labels and six fermionic labels have different squares. The minus sign from exchanging the two factors of a product on one site is essential.

    XI    IX    XX
    IZ    ZI    ZZ
    XZ    ZX    JJ

The [shadow and signed product derivation](../whole-board-01a290db/Derivation.md) relates a common order-two shadow 2w to a square function q+B(w,·) and demands B(w,r)=1 on required bosonic labels. This uses a common shadow across boundaries. A common translated Ramond state is a weaker condition. The new operation here implements the **difference** between square functions by conjugation, W_w W_r W_w†=(−1)^B(w,r) W_r. This does not change the square of W_r. It reads the character that compares the two choices.

Take A=IX and B₀=−JJ. These disjoint demands select exactly w=(a,b,a⊕b,1). The remaining row and column meet at C=IZ. Toggling a cycle of the undemanded graph gives another even completion. An equivariant informative probe must be a cycle edge fixed by the stabilizer. For these two demands C is the unique such edge. The empty square has none. [Full classification](studies/b01/Report.md) · [Remaining six-cycle](studies/b02/Report.md)

The same ambiguity reappears in the real operator model. Two anticommuting symmetric involutions in real dimension four have just two symmetric involutory completions anticommuting with both, ±C. In the positive eigenspace of the first, this is the choice of one of the two orthogonal complex structures of a plane. A reflection interchanges them. A coherent comparison C_L C_R removes a **common** reversal. Independent choices still need alignment. [Proof](studies/a03/Report.md)

| w | Change in the relative sign | Change in the outer sign |
|---|---:|---:|
| 0001 | 0 | 0 |
| 0111 | 1 | 0 |
| 1011 | 0 | 1 |
| 1101 | 1 | 1 |

The native recovery calculation finds exactly one single square reading for the first column and 15 minimum two-entry panels for w. Even the full algebra generated by A,B₀,C cannot tell w from w⊕1010. Their difference commutes with all three generators. One outer bond supplies the missing comparison. These are different questions with different minimum repairs. [Native result](native/protocol.log)

## 2 · From the selected corner to a measured channel

Take the A₃ Ising path with fixed vacuum ends, 12 strands and five internal binary heights. In order the heights are

    1 σ u₀ σ u₁ σ u₂ σ u₃ σ u₄ σ 1.

A bit means vacuum or ψ at an even height. The complex path space has dimension 32. Path order is incidence data. No metric, Euclidean background or simultaneous time slice enters the rules. An inner product belongs to the chosen readout representation. From the adjacent turn-back eⱼ put

    Qⱼ = √2 eⱼ − I
    Q₂ᵢ₊₂ = Xᵢ                    Q₂ᵢ₊₁ = Zᵢ₋₁ Zᵢ
    Rⱼ = exp(iπ/8) (I − iQⱼ)/√2.

Missing endpoint factors are I. Even e sums the two allowed heights with coefficient 1/√2. Odd e multiplies by √2 on equal neighbors and vanishes otherwise. Substitution in the braid formula with a=exp(3πi/8) gives R. [All matrix entries](native/paths.py) · [Source definitions](Evidence.md)

On slots 0,1 use A=X₁, B₀=X₀(Z₀Z₁)X₁=−J₀J₁ and C=Z₁. Then D=Q₅=Z₁Z₂ compares C across the bond and Q₁=Z₀ is the outer sign. All challenge words on 0,1 are available up to scalar from squared braids since Z₁=Q₁Q₃. The ten-strand split in [a06](studies/a06/Report.md) accounts for the two C factors. Here the carriers are path slots. Repeated independent five-strand blocks would introduce a [fusion multiplicity](studies/c06/Report.md).

If U carries a sign O to εO′, then Π_y(O′) U Π_x(O) vanishes unless y=εx. This proves the table for matched measurements on **any** prior, including entanglement. A maximally mixed prior makes a lone final sign uninformative. Measuring an initial sign projects away coherence between its sectors. The coherent transport theorem below does not require that measurement.

## 3 · Why an occupied pair can carry the relation

Read signed letters in execution order. For neighboring slots i,i+1 put q=2i+3. The four letters q, q+1, −(q−1), −q give

    W = (I + XᵢXᵢ₊₁ + ZᵢZᵢ₊₁(Xᵢ₊₁−Xᵢ))/2
    W |u,v⟩ₓ = (−1)^((1−u)v) |v,u⟩ₓ.

Bit 1 names the negative X eigenstate. W²=XᵢXᵢ₊₁. The sign gives an exact braid equation. The [four-letter minimum](studies/a08/Report.md) concerns those three generators. Apply W on successive left slots 2,1,3,2. The two middle moves commute. Multiplying the four signs gives

    V |a,b;c,d⟩ₓ = (−1)^((a⊕b)(c⊕d)) |c,d;a,b⟩ₓ.

Consequently V transports X₁,X₂,D to X₃,X₄,D′=Z₃Z₄ and fixes Q₁. A receiver of odd X parity reverses both individual Z readings. The product is unchanged. Even a receiver entangled with another system obeys the three operator identities. They generate the commutant of P=X₁X₂, isomorphic over the complex numbers to M₂ ⊕ M₂. This is one qubit in each of two sectors with no accessible coherence between sectors. The three logical coordinates in the explorer describe the restriction to D, X₂ and iDX₂. They do not specify the whole sector-resolved state.

**A collision that defeats every receiver measurement.** Input |00⟩ with receiver |+−⟩ and input |11⟩ with receiver |++⟩ both deliver |11⟩. Initial individual signs disagree. One spent parity bit resolves the collision and permits the correction P on the destination for odd parity. This recovers the source state on the receiving subsystem. Recovering an arbitrary joint state of both banks would require retaining coherence of the control. [Exact reduced states and native repair](native/occupied.log)

For an exchange network label carriers by their origins. Let M count crossings modulo two between each source carrier and each other carrier. Remove the known within-bank phases and identify the transported labels. The remaining phase is (−1)^(xᵀMy). A receiver matrix unit |x⟩⟨x′| survives precisely if Mᵀ(x⊕x′)=0. The y=0 input fixes the required decoder. Any violating y reverses the off-diagonal term, giving a collision between opposite superpositions. If r=rank₂ M, the accessible algebra has 2ʳ sectors of matrix size 2^(k−r). Exactly r classical bits specify the distinct needed corrections. This concerns correction of the source subsystem with classical information about the other bank.

A complete exchange of two nonempty blocks has rank one, whatever their widths. **A k-slot block carries k−1 coherent qubits and a sector bit through successive complete occupied exchanges.** The same algebra is preserved at every hop, even for initially correlated receivers. Two independent matched exchanges instead have rank two for width two and lose the relative phase. [General proof](studies/c09/Report.md) · [Word signs](studies/c08/Report.md)

## 4 · The missing bit can travel in the same relation

After V alone, 0001 and 1011 have the same action on the travelling pair. They differ on slot 0. Put the outer information into the pair *before* V. Use this ten-letter prefix

    2, 1, 3, 2, −6, −5, 4, −3, −5, −6.

It fixes D and sends Q₁ to X₁ D X₂. The 16-letter exchange sends these to

    D′ = Z₃Z₄                T′ = X₃D′X₄ = −J₃J₄ = −P′D′.

D′ and T′ commute. The second is precisely the two-skew-factor observable encountered in the initial square, now on different slots. The product −D′T′ is the central parity P′=X₃X₄. Thus the previously missing sign can be read using the same algebra that survived occupancy. This uses a different encoding of the input. It does not transport the full original two-slot algebra.

For known input signs, the output signs s,t fix the reduced density operator

    ρ(s,t) = (I+sD′)(I+tT′)/4.

It is a rank-one Bell projector. Tracing either slot gives I/2 because every nonidentity term is traceless on each factor. Therefore the pair is uncorrelated with the rest conditional on those definite signs, regardless of the initial unused degrees of freedom. It can be handed on by V again. This is a concrete sense in which a shared relation can be the live record. [All 64 states](native/bell.log) · [Native decoder](native/bundle.log)

**Why 24 and 26 are sharp.** Each adjacent braid permutes neighboring Majorana endpoints with a sign. The endpoint pairs of Q₁ and Q₅ are {1,2} and {5,6}. To deliver both as independent bilinears internal to the new four marked endpoints, these four indices must land on {8,9,10,11}. The sum increases by 24. Each crossing gains at most one. A stable move in 24 gives Q₈ and Q₁₀. To keep Q₅ as Q₉, the middle two positions must be the second pair. At least two marked–marked crossings must additionally occur. They make no progress in that sum. The prefix plus V achieves 26 exactly. The 26 counts transport. Measuring T′ directly is a specified joint test, or one can use braid preprocessing to read the disjoint bilinears. These minima apply to operator transport under the prescribed target conditions. [Checker and words](native/bundle.py)

## 5 · The same pair can take another reading

This step closes the loop. Give the receiving pair a fresh challenge W_w on **its own two slots**, with w=(a,b,a⊕b,1) again. Let u,v be its current D′,T′ sign bits, with zero meaning positive. Its internal bonds Q₈,Q₉,Q₁₀ generate the algebra commuting with P′. Using only those bonds, the fresh sign changes are

    (Δu,Δv) = (a⊕b, 1).

The alternatives w and w⊕1100 differ by P′ up to sign. No internal conjugation experiment can separate them. The very parity that made the relation durable obstructs a new distinction. [Native collision](native/reuse.log)

**Two letters suffice.** Choose the neighboring exterior bond Q=Q₇=Z₂Z₃ on the left, or Q₁₁=Z₄ on the right at the vacuum end. Apply R_Q, then the supplied challenge, then R_Q inverse. If W_w commutes with Q this implements W_w. If it anticommutes, expand the two factors to obtain iQW_w. Both Q choices commute with D′ and reverse T′. Thus

| Available interaction | Δu | Δv | Decoding |
|---|---|---|---|
| Interior only | a⊕b | 1 | Two possibilities |
| Cross Q₇ and return | a⊕b | 1⊕a | a=1⊕Δv, b=a⊕Δu |
| Cross Q₁₁ and return | a⊕b | 1⊕b | b=1⊕Δv, a=b⊕Δu |

The next state is precisely ρ((−1)^(u⊕Δu),(−1)^(v⊕Δv)). Reuse it without reinitializing either slot. For any specified w this update permutes the four states. In particular it does not require an ever-growing history buffer. It is the **change** between two labels that identifies w. If both prior bits are unknown the final label alone is compatible with all four challenges. Keeping just the current state suffices for evolution. A guard that wants a decoded change must have the prior or a fresh reference.

For Q₇, the branch a=1 applies Z₂ on the neighbor. The reading is independent of its state, while the neighbor can change. At the vacuum end the right Q requires no extra carrier. These identities hold for each classical w as full operator statements. A coherent superposition of challenges can retain relative phases and correlations with the neighbor. The classical automaton does not model that superposition.

**Two letters are necessary.** Allow arbitrary internal operations, one use of a supplied challenge, a Bell-sector input, and final internal readings. With no exterior operation before the challenge, every allowed input still commutes with P′. Hence w and w⊕1100 give identical states, including any retained internal transcript, even if a later exterior crossing is allowed. With no exterior operation afterwards, their outputs differ only by conjugation by P′ and all permitted effects commute with P′. One exterior letter cannot occur on both sides. The witness meets this bound. The statement excludes freely supplied external readout or coherent controls outside this algebra. [Exact operator and decoder check](native/echo.py) · [Lean update proof](proof/Probe.lean)

**Repeated interaction.** For a local role rule that moves the pair one block, the four encounters act on 2,1,3,2. The middle two form a commuting diamond. A last contact reenables the pair. The [explicit local rewrites](studies/c10/Report.md) prove progress on an oriented tiled path assuming an active pair and actual enabled contacts. A joint D reading can drive the next admitted direction if a conditional guard exists. Its sharp measurement changes a general coherent payload. A Bell-sector record already has that sign. This distinguishes a present distinction, an instrument that witnesses it, and wiring that lets the distinction affect the next event.

The [classification of conditional contact](Cycle.md) now asks which side choices preserve all four possible records. It derives a cyclic order from the local update.

## 6 · A boundary invariant and its exception

How much of the full pair might a longer braid carry? The answer depends on its position relative to the vacuum ends. Here is the general result for contiguous k-slot blocks, k≥2, in n slots on 2n+2 strands. Require all k X bonds and the k−1 intervening relative Z bonds to be sent to the corresponding target bonds. Allow either the forward or the reversed order, specified in advance. We consider exact receiver observables on unrestricted inputs.

A block beginning at s has 2k marked endpoints, numbered 2s+2 through 2s+2k+1. Define the two exterior counts

    L = 2s+1,       R = 2(n−k−s)+1.

**Invariant.** A source Pauli with an odd number of Z factors can become any receiver-supported observable only if the unordered counts agree. For a different start t this forces s+t+k=n. Thus a full transfer with these bond demands is possible at a distinct placement exactly at the reflected position, allowing a calibrated receiver algebra. Direct forward individual Z transfer remains obstructed for k≥2 there. Reversing the internal order removes the obstruction.

*Proof.* Represent Qⱼ by iγⱼγⱼ₊₁. Products have even endpoint supports. The sign with each Qⱼ records the difference of consecutive support bits. This determines support up to full complement in the fixed vacuum sector. Conjugation by a braid acts by a signed permutation on endpoints. The overlapping chain of demanded bonds fixes the marked endpoint images individually. [Details of the representation argument](studies/a09/Report.md)

A single Zₛ is Q₁Q₃⋯Q₂ₛ₊₁, with support on the whole left exterior and the first marked endpoint. Other odd source Paulis differ by products on the marked set. They therefore have exterior counts L or R. Even receiver Paulis have zero or L+R, and odd ones have the two target exterior sizes. Matching is possible only as claimed. Distinct Pauli labels modulo complement are linearly independent, so linear combinations cannot bypass the obstruction. For the twelve-strand input s=1, k=2, t=3, the two pairs are {3,5} and {1,7}. This proves maximality of the eight-dimensional algebra in §3 for **all braid lengths**. [Instance proof](studies/a10/Report.md)

For reflected positions any successful permutation must put the old left exterior into the right exterior and conversely. This follows because a receiver-supported odd monomial occupies an entire exterior, up to complement. Denote the three runs by L, M, R. Their new order is R, M, L. Counting inversions between runs proves a lower bound

    LR + 2k(L+R).

Stable run exchange attains it. Keep the marked run in order. After complementing, the image of Zₛ occupies the new left exterior and all marked endpoints except the first. Multiplying the target Zₜ by the target parity P toggles all marked endpoints. Hermiticity therefore gives ±iPZₜ. The adjacent relative signs fix the same choice for every slot. This is a full algebra in an explicitly changed frame. If the marked run reverses, the complement instead gives the usual target Z on the last slot, and likewise for all the others in reverse order. Reversal adds exactly k(2k−1) marked inversions.

The signs are attainable. Each marked endpoint crosses an exterior strand, so its sign can be chosen independently at one such crossing. Choose all marked signs equal for the forward case or alternating for reversed adjacent bonds. The remaining common sign on the odd observables can be flipped by reversing one crossing between the two exterior runs, changing one endpoint sign in each run. These choices add no letters.

With n=4, k=2, s=0, the costs are 29 and 35. A full ten-strand half twist would use 45. The ten inversions internal to the five-element right exterior are unnecessary for this task. This comparison concerns delivery of the specified source algebra. It does not demand a particular return channel on the spent degrees of freedom. [Eight exact matrices](native/mirror.log) · [Permutation and native checks](native/compare.log)

For the relative algebra alone, moving 2k marked endpoints by 2|t−s| positions costs exactly 4k|t−s| letters in forward order. The position sum gives the lower bound. A stable exchange with the intervening run gives the upper bound. This yields the 16 in §3.

![Exact words and the exterior counts](transfer.svg)

## 7 · What the other readings teach us

In the real four-dimensional normal form A=X⊗I, B=Z⊗I, C=J⊗J choose independent real product inputs in C eigenspaces. Score one binary guess of their sign product. Allow any effect in the specified real diagram algebra. The exact minimax successes are 1/2 for visible operations, 3/4 with whole-copy exchange, 3/4 with the Euclidean cup–cap, and 1 with both. The key identity is J⊗J=E−S where E is the unnormalized two-dimensional cup–cap and S the swap. The hidden antisymmetric and cup lines have sign +1 and the remaining plane has sign −1. A single resource singles out only one of the two lines. Uniform eigenbasis mixtures bound all strategies and explicit effects attain the bounds. [Proof](studies/b04/Report.md) · [Native tests](native/game.log)

If hidden labels pass through a confusion matrix M, the optimal joint success is (1+‖M(¼,¼,−½)ᵀ‖₁)/2. Random redraw from sector dimensions gives (1+η)/2, beating a clean single resource precisely for η>1/2. [Derivation](studies/b05/Report.md)

A whole-wire Euclidean cup has loop value 4. The Ising loop has value √2. Substituting one into the other's relations fails. The [five-strand encoding](studies/a05/Report.md) and [raw-coordinate comparison](studies/b06/Report.md) explain why a whole-copy swap, two commuting sign measurements and a single middle bond have different prices. Coarse-graining two signs recovers a parity distribution. It can destroy more coherence than the corresponding two-outcome Lüders instrument.

## 8 · What follows for the larger program

The exterior count determines when the individual signs can be localized again. The crossing matrix determines which coherences survive a specified network of exchanges. The central parity determines which new changes the localized participant can witness. These answer distinct questions about the same construction. The two-letter protocol shows how crossing the boundary converts an otherwise invisible action of the center into a detectable change in a shared record.

The most consequential unresolved choice is formation of the first asymmetric contact. The unmarked board cannot select an informative single corner equivariantly. Two disjoint requirements suffice. The six-cycle remaining after the first reading still needs a frame for a second equivariant single-corner choice. The outer bond supplies that frame here. A claim that the entire mechanism is forced by the primitive sentence would need to derive the available pair, a consistent side and the allowed operations from earlier structure. The closed reversible storage bounds in [c01](studies/c01/Report.md) and [c02](studies/c02/Report.md) explain why repeatedly filtering a candidate set has a different cost from evolving this four-state record by permutations.

This construction uses a specific Ising realization and the finite Ramond comparison. It leaves the higher fusion and SymTFT choices in the [source review](../whole-board-01a290db/fusion/Report.md) separate. In particular, shared exterior offers, the allowed splittings of defects and spectator sectors affect which operations actually exist. The exact test for a proposed realization is now concrete. Exhibit two disjoint requirements, a shared relative sign, a carrier of its missing comparison, and an allowed operation on each side of a new encounter. Removing either exterior interaction must restore the exhibited collision if the same algebra and challenge contract apply.
