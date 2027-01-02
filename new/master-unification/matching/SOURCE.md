# A return test that consumes the same live source

See [the masked upgrade](WIRE.md) for the sharper, length-independent joint risk at a wire.
[Signed derivation](frames.py) · [Controlled matrices](controls.py) · [Classical alternative](boundary/README.md) · [Coefficient](COEFFICIENT.md)

## 1. What the certificate says

The issue is **which records can affect the next contact**. A return path can hold an arbitrary quantum memory B, including copies of old actors, clocks, the previous detector record and even the nominal discarded output. We give a single-run intervention. It neither resets B nor assumes that B is independent between challenges. The price is a trusted way to interrupt the same path and hold the actual payload privately.

First use the **wire experiment**. The nominal contact Ψ of the coefficient theorem runs once. Its output E of dimension d=16 is meant to re-enter the next contact unchanged. Store it privately while testing the actual receiving path. An unknown operation on E and B may try to read, modify or substitute the payload. The tester releases E into that path at a private random slot, routed just as the preceding test rays were. Store the received payload privately before the next nominal contact. Repeat for N contacts including the last return. All unwanted influence from prior apparatus into the next nominal computation must traverse these tested interfaces. The nominal contact may send arbitrary discarded systems **out** to B. Its action on E with B ignored at the output must be Ψ even on correlated inputs. Prescribe the contacts in advance.

More generally a tested slot may be a whole implemented block with a specified isometry V from E into E′ and an exposed output C. The wire case is V=I. The **coherent experiment** uses V a specified purification of the target block, tr_C V(·)V† equal to the intended memory update. Test the full image, including C. On live use isolate C permanently. This requires a coherent implementation, a reference for V and much greater access. One cannot substitute a measurement of the mixed E′ alone. A joint projection onto the authorized ray and a standard blank at a complete receiving port may be used if that blank is part of V.

**Protocol.** At each of n tested interfaces, repeat slots until release or rejection. At each slot, privately release the live input with probability θ∈(0,1). Otherwise send one of the 32 rays below, uniformly. Reject unless the output passes the projector onto the corresponding V ray. Stop on the first rejection or on missing required execution. A finite cap may abort before an additional slot. The apparatus may be adaptive, including knowledge of every previous challenge. At the current slot the only clue to test versus release before output is the offered quantum system and what B already holds. An untrusted delayed return must be counted as B and may reach the payload only through a later tested input. Test outcomes and slot choices may be disclosed after that slot's output is irreversibly delivered. Branch on a failed test only to abort.

Write A for the actual subnormalized accepted output, including a private spectator, p=tr A, T(X,Y)=‖X−Y‖₁/2 and

    η = d √(2n θ/(1−θ)).

**Same-source theorem.** For arbitrary initial correlations, there exists an ideal accepted substate G, made from the same history of controlled interventions with a trace-nonincreasing operation only on B at each live crossing, such that T(A,G)≤η. In particular,

* For the wire experiment G≤Ω, the ordinary untested nominal joint output on E and the spectator. For p>0, **T(A/p,Ω)≤1−p+2η**. If Ω is at half diamond distance β from replacement on the memory, then the distance to replacement with the original spectator is at most β+1−p+2η. This is a bound on the whole experiment law. One observed success does not supply a lower bound on p.
* For the coherent experiment without other exchange with B, G results from applying the prescribed channel sequence to a subnormalized input selected on B alone. If the sequence has complete replacement error β, then **T(A,σ⊗A_spectator)≤β+2η**, with σ the comparison output. For a conditional guarantee divide by p. Initial B can be entangled with the input. No demand that B be erased follows.
* Exact zero rejection on all encountered positive-probability tests, with all calls completed and no cap, gives the exact nominal output. A finite number of observations cannot establish zero rejection probability. For a hardware claim one must supply the path access, preparation and calibration evidence below.

For N nominal calls take β from the [twelve-call estimate](COEFFICIENT.md), or any better independently proved bound. The wire version has n=N. For a coherent full-block test n can be one, but each slot then costs N contacts and its entire purified output test. At fixed θ the expected number of slots is at most n/θ. The theorem protects the accepted use even if all earlier trials are run on one physical device with unknown memory.

## 2. The actual derivation, starting with the missing comparison

Use [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190). The bank consists of the 256 signed grade offsets on the original eight. The record is the vector of four terminal comparison changes. The question is identity up to phase, the singleton zero grade. A silent offset other than zero passes every ray test on the same frame. [Reissue](frames.py) both production tables and [VIII's grade-six cycle](../reset/SENSOR.md) in the historical reader, then recover the terminal axes from their actual returned profiles.

| Chart | Original terminal axes | Least collision | Four-axis repairs among eight |
|---|---|---|---:|
| E | 135,147,255,6 | 0 and 6 | 20 |
| U | 142,147,255,6 | 0 and 6 | 32 |

[Search E](data/SearchE.obl) and [Search U](data/SearchU.obl) test all 163 subsets of size at most four. The kernel has sixteen elements. Each added comparison removes at most one binary dimension, so four are necessary. Ten four-axis sets work simultaneously. Take the first, **1,2,8,32 in chronological order**. Issue actual F18 turns and repeat the coverage test after every prefix in [E](data/ProbeE.obl) and [U](data/ProbeU.obl). Both give **165,153,214,38** after four turns. The least residual twin remains grade 6 until the last turn. Every deletion from the eight combined readings reopens a collision. Each transvection changes a subspace by at most one dimension, so fewer than four positive quarter turns from the original frame cannot succeed, even with a larger choice of positive actor. This is a two-frame relative-turn minimum, with one starting frame fixed.

The two silent subspaces meet only at zero. In the paid signed lift a rank-one terminal projector is 1/16 times the sum of its sixteen stabilizing signed monomials. Trace orthogonality leaves only the identity in the cross inner product. All cross probabilities are 1/16. This derives the complementary bases used below. A remaining nonzero silent grade would be a traceless unitary passing both frame tests with zero process fidelity to identity. One frame alone cannot certify a general wire.

**Issuing a private slot.** The grade-six instrument is a separate trusted preparation path, isolated from B and the stored E. With s private decision bits, use s+9 completed binary reads separated by the original seven positive turns. Discard the first four without forwarding them, use the next s for the live decision, the next for the frame, and the terminal four for the ray. These suffix signs are fresh by [the moving comparison theorem](../reset/YIELD.md). Use θ=2⁻ˢ, releasing on all zero decision signs. Execute the selected four turns or four identical positive root turns for the original frame, which are scalar. Prepare on live slots too and switch the private input only at injection. This takes s+9 reads and 7(s+8)+4 positive turns per offered slot before the wire. Slot choice needs s−1 products for the all-zero indicator in the binary XOR and product menu with constants. An AND circuit attains it. In square-free Boolean algebra a product of r affine outputs of a circuit with k products has degree at most r+k, by eliminating the last product and using its idempotence. The indicator has degree s.

On a wire test undo the four turns, then the last three sensor periods, and read the four original comparisons in forward order. Inverse quarters cost three positive quarters each up to phase. This gives 12+63+21=96 additional positive turns and four reads per dummy. The decision and associated settings must stay private through delivery. Switching, aligned ports, detector accuracy, private storage, isolation of the waste, and actual time are extra physical charges. Operations during storage cannot be allowed to modify the payload silently. The press count contains no clock assumption.

## 3. From the two frames to a correlated live input

Fix any reached history. Purify everything and represent the slot by an isometry U:E⊗B→O⊗B′, where O is the entire tested output and B′ includes the environment. Use V:E→O as the specified target. This is an analytical representation of the channel. It does not provide a physical reference for free.

Feed half a **normalized** maximally entangled pair to the slot independently of B, with B in its actual marginal ω. For the resulting Choi state J on reference and O put p₀=1−⟨V|J|V⟩, where |V⟩ is the normalized vector of V. Write r for the conditional rejection probability on an actual random dummy. Each basis test has mean success tr(JΠ) with Π the projector onto the orthonormal vectors |v̄⟩⊗V|v⟩ in that basis. The two cross Gram matrices of these vector lists have entries 1/d. Their spans meet on |V⟩ and the remaining parts are orthogonal. Thus

    r ≤ p₀ ≤ 2r.

This is the complementary classical fidelity inequality. The factor two is attained by a grade silent in just one frame. No entangled dummy is needed.

To pass from the independent dummy to a live input correlated with B, set

    A_B = (1/d) Σ_i (⟨V i|⊗I) U (|i⟩⊗I),     D=U−V⊗A_B.

The operator A_B is the compression of the isometry using the two normalized Bell vectors. It is a contraction. Orthogonal projection on the Choi vector gives

    tr[D†D (I/d ⊗ ω)] = p₀.

For any live purification ψ on E,B and a spectator, its EB marginal is bounded by d I⊗ω. Indeed pinch into the d input blocks and apply Cauchy–Schwarz to the block sum. Each diagonal block is at most ω. Therefore ‖Dψ‖≤d√p₀. The half trace norm between the two unnormalized pure outputs is at most this vector distance by the triangle inequality and both lengths ≤1. Trace away any unused systems. **Replacing one live slot by V⊗A_B costs at most d√(2r)** on this actual prefix, including all correlations. No trace distance between calibration and deployment states has been assumed.

## 4. Pay for all live slots using the first failure

On the tree of actual reached slots write w for each prefix probability, including every previous decision and passed challenge. Condition on a prefix before its current private choice. Hidden variables and coherent memory may remain inside the density matrix. The expected number of live crossings is Σwθ≤n. First failures are disjoint, so Σw(1−θ)r≤1, or at most 1−p. Replacing live slots with their contractions, keeping the **actual prefix and ideal suffix** in each hybrid, costs at most

    Σ wθ d√(2r) ≤ d √(2 Σwθ Σwθr) ≤ η.

Conditioned test operations are trace-nonincreasing on B and leave the payload privately held. For a finite tree, sum over outcomes as a flagged instrument, which is trace-norm contractive on Hermitian differences. For an unbounded schedule use finite truncations. The probability of not selecting n live positions in M independent slots goes to zero, and earlier abort only reduces that tail. A device that can stop needs a trusted failure or timeout record to count it as abort. The estimates concern performed or explicitly aborted experiments.

For the wire version, complete the ideal filters on B by adding failure outcomes and continue with the prescribed contacts on every branch, without letting any outcome affect E. Even if the discarded systems from nominal contacts enter B, ignoring the flags gives Ω since these operations on B are then trace preserving. The all-pass output G is a positive substate of Ω. For any effect F,

    tr F(A/p−Ω) ≤ (1−p) tr F A/p + tr F(A−G) ≤ 1−p+2η.

For the coherent version with C isolated, ideal filters act only on the initial B and its private successors. They commute past the entire product of V maps. Applying the nominal replacement bound to this filtered input gives T(G,σ⊗G_spectator)≤β. Use the triangle inequality and partial trace contractivity twice to obtain the advertised estimate.

There is no reset penalty hidden in w. A useful refinement is η√(1−p) whenever the success probability is independently lower bounded. A fixed publicly recognizable live position is unsafe. A counter can pass every earlier test and replace exactly that input.

## 5. What an exact test can close

There is also an all-continuations version with **stationary** complete apparatus and exact probability laws. Allow arbitrary private input preparations at the same port. Start with the actual residual marginal ω, possibly correlated with the payload. Inject tracial inputs for a random number of calls with positive probability at every finite length, for example stop on the first fair positive sign. Keep the actual B, including the spent control paths. With T the resulting stationary reduced map on B, its mixture ω* has support equal to the span of the supports of T^j(ω) for j≥0. This space is invariant under every input-output block of every slot Kraus matrix, since the tracial input includes each basis input with positive weight. Equivalently each term in an output sum of positive matrices has range inside the range of that sum. Thus all future histories from the start, also with correlated payloads or measurements on the outputs, stay in this span. Include each permitted command with positive probability in the mixture and test each if there is more than one. A control register capable of counting calls must be included in B.

Zero mean rejection implies D vanishes on E tensored with this whole span, by positivity in §3. Hence the actual dilation there is V⊗A_B and A_B is an isometry on the reachable space. In the wire case this proves absence of any influence on the returning payload for all allowed continuations. It does not erase the residual. In the coherent version it proves the specified exposed action, including any complete receiving-port blank that was actually tested. This application of [the peer faithful-prelude idea](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdec5d2701883d9d722251bdfc0ce516ad34aee5/new/quaternionic-descent/SEQUENCE-CUT.md) needs no a priori residual dimension cap. The stationary prelude experiment and the finite single-run protocol have different conclusions. A tiny mixture weight can hide an arbitrarily late fault.

## 6. Sharp failures

**Selection through old trash.** Use a perfect SWAP contact with a fresh tracial visible label, h=f=1, ε=0 and nominal replacement by I/d. Give B the emitted classical label. If it is in a fixed subset of fraction q, the receiving path is identity. Otherwise apply a grade outside both silent subspaces. Every dummy in that case rejects. A live slot first occurs with probability θ. Therefore p=q+(1−q)θ, and as θ decreases to zero the accepted payload tends to the uniform subset, at distance 1−q from the nominal output. This attains the wire's selection penalty in the limit despite a nominal one-call reset. Forwarding nominal waste while ignoring success bias would give a false guarantee.

**The square root in audit effort.** A constant phase rotation exp(iαJ₆) is silent in the first frame and has loss sin²α on the second. At each slot let r=sin²α/2=θ/(1−θ) for θ≤1/3. Release before rejection has probability 1/2. A live second-frame ray departs by trace distance |sin α|. Thus even one unfiltered interface has accepted error of order √θ. The lower bound concerns this test, without a claim of optimality over other intervention menus.

**Correlations cost dimension.** For general d with a balanced sign Z, take the nominal purified replacement V|x⟩=|Φ⟩_{E′F}|x⟩_G with a normalized maximally entangled pair. On E⊗B use V⊗I except that the unit input vector |Φ⟩_{EB} maps to

    [cos α |Φ⟩ + sin α (Z⊗I)|Φ⟩]_{E′F} ⊗ |Φ⟩_{GB}.

This remains an isometry, since the second term is orthogonal to the nominal image. The live entangled input has marginal I/d on B. Its E′ error is |sin(2α)|/2. Every independent dummy with that same marginal sees rejection

    r = [sin²α + (1−cos α)²(1−1/d)] / d².

Indeed the exceptional input has weight 1/d², and the old nominal component of that exceptional vector has squared projection 1/d on the tested output ray after discarding B. Consequently live error divided by √r tends to d. A dimension-free conversion for arbitrary correlated inputs is impossible.

**Same physical port is indispensable.** Permit a switch that identifies current challenges before delivery and routes them to a duplicate nominal device while routing the live payload to a fixed replacement. The entire diagnostic record, including any diagnostic of the switch following the substituted path, is identical to honest operation. On a wire a single binary payload suffices for failure. Equally, a silent side latch can keep a bit forever without changing this port. If that latch counts as output or later reaches the payload by an untested wire, the conclusion does not extend to it. This instantiates [the physical binding criterion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a2a5aeff6a95ad5b7944f3d19b3c151e5b27da7/new/entropy-geometric-frontier-20261228/event53/Physical.md#L7-L16). No test confined to reassignable reports can certify its own attachment. Capturing every route, or a separately justified receiving intervention restricting those routes, is an irreducible physical grant.

The [classical controller test](boundary/README.md) trades quantum access for a complete classical tap and a bound on causal states. Its delayed native actor passes every two-call cold test while preserving a quarter of a bit's initial population contrast. These examples distinguish permitted continuation, actual performance, observable delivery, and disposal. No apparatus readings are reported here.
