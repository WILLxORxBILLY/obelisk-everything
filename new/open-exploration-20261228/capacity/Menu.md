# Can a rule justify itself using only the experiments it permits?

[Three-command result](Crossing.md) · [Native collisions](Products.obl) · [Finite checks](Crossing.py)

There is a possible circularity in guarding experiments. A proof that a step preserves all further distinctions could rely on an experiment that would itself be forbidden. Here the circularity can be resolved exactly.

Keep the same expression and display. Allow all three fixed commands A_a, A_b, A_c, one per possible product of an original pair. Include the crossing X and the current product P. This gives five commands without a privileged original product.

For any proposed menu S let Q^S be the answers to words in S alone, including the empty word. Use those words both for the competing continuations and for the experiments that tell their endpoints apart. At state q put

    T_q(S) = {z in the five commands such that for all u,v in S*,
              Q^S(q z u) = Q^S(q z v) implies Q^S(q u) = Q^S(q v)}.

Here Q^S(p) denotes the complete response at p. A candidate z is tested once even if it is outside S. This tests whether exclusion is justified. Require S = T_q(S). A menu that merely forbids everything would meet the weaker inclusion S ⊆ T_q(S). Equality is the precise extra question investigated here. We use one stationary menu for each test, without changing the alphabet midway.

**Theorem.** At every state the unique solution is the four appends. The same menu works at every subsequent state. Every crossing fails using just two one-command alternatives and only allowed experiments to show their previous difference.

## Proof

Here is a more general reason why proposed exclusions fail. Take any finite control with permutation commands on the control alone, plus commands emitting a product determined by the control and leaving it unchanged. The only display consists of strict signs of finitely many integer margins. Each emission adds either +1 or −1 to each margin. The emission table does not consult the margins. The allowed permutation commands in S generate a group on the control because their inverses are positive powers.

**Lemma.** If S equals its passing menu, S contains every emission command.

If S tests no emissions, every pair of its words gives the same display and all further answers agree from a fixed start. Every command then passes. Otherwise choose any tested emission B. It passes by hypothesis.

Consider two test words u,v. Their final controls can be moved within the same orbit by the allowed permutations. If from those two controls any common sequence of permutations followed by a tested emission gives different votes at some probe, follow the permutations and repeat that emission sufficiently often. The corresponding signs diverge regardless of the starting margins. Thus equality after any candidate emission requires the two endpoints to agree on the whole future vote table.

Call a probe mixed if both votes occur somewhere on this orbit among the tested emissions. Once the endpoint tables agree, an arbitrary integer shift of a mixed margin can be made simultaneously at both endpoints. Move to a setting with the chosen vote and repeat that emission. Hence equality after the candidate requires the margins at every mixed probe to agree already before it. An initial extra emission contributes identically on both words.

At each remaining probe all tested votes have one direction. Prepend sufficiently many copies of B to u and v. It leaves the control unchanged, so it contributes equally to the two mixed margins at each mixed probe. At every one-direction probe it moves both values far enough in the common direction that all later answers there agree forever. There are only finitely many probes. Consequently the two words prefixed by this many copies of B have identical S-futures. Cancel the copies one by one using the original test for B on successively shorter pairs of words in S*. This proves the endpoints of u,v already had identical S-futures. The candidate was arbitrary. ∎

Apply the lemma to the five commands. All three fixed products and P must be in S. If the current product is x and the next is y, compare P with A_y. Before crossing, their products differ and repeated fixed appends can expose the margin difference. After crossing, they give the same state. Thus X cannot belong to S.

Finally with exactly the four appends, every probe is mixed. All words from the same starting phase end in that phase. The fixed commands can shift each margin either way, so two such endpoints have equal futures exactly when their margins agree. An extra append translates both by the same vector. All four appends pass. The preceding witness still excludes X. This proves existence and uniqueness. After any sequence of these commands the same fixed commands distinguish counts, so irreversibility is detectable even under the restricted future tests. ∎

## A check against assuming a solution

With just the original three commands X,P,A, **no** such fixed menu exists at birth. The lemma forces both P and A. Without X, only one product can be made from the original phase. The empty word and P differ at birth, but merge after P under these restricted experiments. With X, the [three-command theorem](Crossing.md) excludes X. The conclusion in that theorem concerns preservation measured against the original legal alphabet. The five-command version settles the stronger self-consistency question.

## Bounded controls

[Crossing.py](Crossing.py) tries all 32 subsets at each of the three zero-margin phases. For its endpoint key, a mixed probe retains the full margin. A positive-only probe retains min(1,m), since exactly the nonpositive values can still change answer at different lengths. A negative-only probe retains max(0,m). With no emission only the current display matters. The other entry of the key records all future products of P under available rotations when P is tested. These entries suffice by direct update. They are necessary by repeated tests as in the lemma. The program checks separation of distinct keys by actual population votes on all states with at most two previous products for each menu, and compares word pairs through length four at birth. The uniqueness theorem for arbitrary histories is a written proof.
