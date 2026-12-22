# A stationary perspective formed by scattering

**Yes under the existing operational test.** Two freely travelling finite patterns, absent from the eventual centre in the remote past, produce a single stationary four-phase pattern. Exactly one site retains its capacity to distinguish self from other forever in one temporal sense. The opposite continuation reaches an actual failure. The earlier seven-site reader identifies the site and sense from step 13 onward. The previous interaction and reader tables are unchanged.

This is a written proof with an [exact finite certificate](certificate.py), a [second history](scope.py), [check output](checked.log) and a [trace](trace.json). No new Lean result is claimed. The search identified specific ingoing packets. This is an existence theorem with an explicit counterexample to inevitability.

## What was fixed

The [previous law](../uniform/Probe.lean#L10) acts on two binary fields per site of the integer line. Write a state as the pair of finite supports (P,D), and use ⊕ for symmetric difference. The two probe readings at i are 1 ⊕ pᵢ and 1. Thus i ∈ P means the two readings differ. The target asks, at a fixed site, whether they would continue to differ at **every** step starting now for each of the two undisturbed continuations F and F⁻¹.

The time reversal J leaves P alone and replaces D by E = D ⊕ P ⊕ (P−1). The involution G leaves D alone. At every site it toggles p by the XOR of the two adjacent bond bits and the correction specified in the previous ten-bond table. The update is F = J ∘ G. Its inverse is G ∘ J = J F J. Both commute with all translations. The code copies the exact two tables and checks them against their source. The rule is defined on every input. There is no collision switch, preferred address, initialized recorder, phase signal, temporal sign or preservation objective in the update.

Let R(S) = (S,S) and L(S) = (S+1,S). For the specific sets below a direct one-step check gives F R(S) = R(S+1) and F L(S) = L(S−1), respectively. By translation covariance and invertibility each is a freely travelling solution for every integer time. This is a statement about the listed shapes. It does not apply to arbitrary S.

## Incoming states

At time zero take the XOR of the following packets.

    A = R({−15, −13, −5})
    B = L({5, 9, 10, 11, 12, 13, 15, 17})

Neither packet alone has a persistent site in either direction. In its own translating frame the pattern is constant in both directions, so even following its motion supplies no preferred preserving sense. Neither alone triggers the old reader. In the remote past every fixed finite patch of the joint history is eventually empty. The packets can start arbitrarily far apart. They are selected shapes with a specified relative alignment. No assumption of probabilistic independence is needed.

The distance between the nearest nonzero bonds of A and B is ten. For all earlier times it only increases. A ten-bond window spans differences at most nine. Therefore each kick sees at most one component, and J is linear under XOR. This proves exact independence for all earlier steps. The table check gives the free superposition through t = 5. At t = 6 the combined evolution first differs from the independent one.

## The all-time certificate

After 24 iterations the exact field is the XOR of L({−19}), C₀ and R({15,20}). The stationary component cycles through these four pairs.

| Phase | P | D |
|---|---|---|
| 0 | −1, 0, 1, 2, 3 | −3, 0, 1, 4 |
| 1 | −2, −1, 1, 3, 4 | −1, 2 |
| 2 | −2, 0, 1, 2, 4 | −3, −2, 3, 4 |
| 3 | 1 | −3, −2, 0, 1, 3, 4 |

The certificate computes every nonzero kick by enumerating exactly the sites whose ten-bond window meets D. All other sites have zero kick. There is no finite box boundary. It checks the 24 transitions and inverse transitions, the four identities F(Cⱼ) = Cⱼ₊₁ modulo four, and both travelling identities. For every phase, the gap from the left packet to the core is at least 15 and the gap from the core to the right packet is at least 10, including P, D and E. Each step increases the lower bounds because the two packets move outwards. Hence no kick can mix the three contributions. Induction gives, for **all** k ≥ 0,

    x(24+k) = L({−19−k}) ⊕ C(k mod 4) ⊕ R({15+k,20+k}).

The intersection of the four P columns is {1}. At any other fixed site the outgoing packets eventually leave and some phase is silent. At site 1 direct calculation gives p = 0 at step 10 and p = 1 at every step from 11 through 24. The formula proves every later step. Going backward from any age t ≥ 11 first reaches failure at step 10. Every other site also fails in the backward sense since the remote past is locally empty.

This proves a stronger statement than merely finding a recurring cycle. Over the entire history the preservation question is true precisely for site 1, t ≥ 11 and the outgoing continuation F. Translate or reflect the input and the place follows. Apply J and the preserving sense interchanges with F⁻¹. The equations privilege neither history.

A bounded final cycle alone could never have come from the two incoming waves. In a bijection the unique predecessor of a point on a cycle belongs to that cycle. The departing signals keep the full state off the cycle. In reverse, those signals reconverge and undo the formation. This is how genuinely different incoming and outgoing histories coexist with reversibility.

## What can be read locally

The two six-bond rows in the [existing reader](../uniform/Probe.lean#L27) are D and E. On this trajectory the earlier reader is silent through step 12. From step 13 it reports exactly site 1 and F. Under J it reports exactly site 1 and F⁻¹. This follows from the finite approach, four phases, isolated packets and the same gap argument. From step 14 the comparison d₁ = e₃ also gives the correct answer at the identified site. Both bits vary.

For a decoder covering the first two active steps as well, keep the old reader and include the four additional positive codes 494, 1900, 2957 and 3613 when the local p is active, swapping the rows for the inverse question. Codes use the same low-bit-first order D + 64 E. This extends the readout only. It never affects the dynamics.

**Sharp instantaneous radius for this family.** Permit all translations, spatial reflections, reversals, both solitary controls, all queried sites and all ages of the first history. The record is p at the queried site and all internal (d,e) pairs in a centred neighbourhood. The target includes both unbounded continuation questions. At step 16 around site 1 the inner five sites have record (1,6,6) on both the history and its reversal, yet the answers are opposite. By [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), every repair must distinguish them. One additional symmetric shell suffices. The decoder above works on all 535 attained seven-site records. To exhaust them the certificate enumerates windows meeting each finite intermediate support, the separated components and the vacuum. At other ages every window is a translate of one of these. This proves a minimum radius of three among these nested observations.

## How far the result generalizes

1. **Interaction is insufficient by itself.** Under the very same rule R({−5}) and L({6}) scatter into L({−7}) and R({8}) at step 16. They then separate forever. No stationary perspective survives.
2. **Local cycle orientation and the history of formation can come apart.** The [second certificate](scope.py) starts from R({−5}) and L({6,11,13,17,18,20}). At step 24+k it gives a single right-moving packet R({20+k}) and the core J C((1−k) mod 4) translated two sites to the right. The new site 3 stays active from step 12. The original local reader would assign the opposite direction on the late core. Its calibration depends on the admitted histories.

For an exact ambiguity, take the first trajectory at a sufficiently large t divisible by four. Compare the second at t+1 after applying J and translating it left by two. The two stationary components now agree exactly in phase and site. For any prescribed finite observation radius and finite horizon, choose t large enough that all packets stay outside throughout the observation window in both directions. Both local movies coincide, including all mixed sequences of F and F⁻¹ up to the horizon. The first preserves under F, the second under F⁻¹. By [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), a decoder on this two-case record must separate them. A one-bit history label attains the minimum by selecting the corresponding answer. This is an information bound on that pair. Nothing in the construction supplies such a tag universally.

The result concerns the operational capacity to distinguish and its temporal direction. It makes no identification with felt consciousness. The unresolved stronger question is whether the relationship can retain the link between its local cycle and its formation history across different ways of being formed.

## Reproduction

Run `python3 -B certificate.py` and `python3 -B scope.py`. Both use ordinary finite sets of integers and standard-library Python. The [discovery search](scan.c) screened candidates for persistence and asymmetry. It was heuristic. The exact certificates above start from the two specified fields and do not rely on the search's finite width or any claim of exhaustive discovery. The [figure](arrival.png) plots the actual p supports in [trace.json](trace.json). The colour coding of departing signals is an annotation of the solution.
