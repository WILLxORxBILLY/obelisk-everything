# When does one reversible bit rule out every copy?

A derivation joining D04–05, D49–50, K19, K25, K46, P21, P57–58, R13 and R47. The model is supplied here. Its axes are available interventions. A command acts on the target, with the actor fixed. This differs from a swap of two mutable participants, from the paired histories in R, and from the equation system in C. This is a written proof, with finite checks below. No priority claim.

[K19](../memory-without-readout/README.md) already established the d+1 threshold for arbitrary binary questions with pure turns. [P21](../transport-cost/README.md) treated full turns and the capacity cost of implementing all visible outputs. Here we allow arbitrary mixtures of copy and XOR and ask only for a single reversible bit.

## The result

Let V be a binary vector space of even dimension d ≥ 4 with a nondegenerate alternating pairing B. The states X are all its nonzero vectors. Select a nonempty set A of available actors. Each acts by a fixed function fₐ. Silent targets stay fixed. For every positive pair the output may independently be **a** (copy the actor onto the target) or **x+a** (exchange by XOR).

These alternatives follow in this model if a positive encounter must move the target to an active state while creating no witness silent to both inputs. Indeed the output lies in the double perpendicular of their span, hence in {0,a,x,a+x}. Activity and motion remove 0 and x. This is where D04 and D49 enter. There is no assumed neutrality under renaming, persistence of operands, or uniform choice per actor.

Fix any nonconstant yes/no detector h on X. Prepare each x separately. Any finite word in A, including the empty word, may be requested. A classical implementation has a finite state set, one preparation per x, a fixed permutation per command and a fixed final readout. A quantum implementation uses a finite dimensional space, a fixed initial density operator per x, a fixed unitary per command and a fixed final two-outcome effect. Only the final bit is required. No intermediate read, reset, fresh environment or time-dependent control is supplied. In the quantum case even a fixed positive gap above random guessing on every trial suffices for the obstruction.

Write Tₐ(x)=x+B(a,x)a. Form the graph on X with edges x—Tₐ(x) for the **ordinary** turns of A.

**Theorem.** The following are equivalent.

1. This graph is connected.
2. For every choice of the local rules containing at least one copy, no nonconstant detector can be implemented reversibly for all words, classically or unitarily as above.

In the connected case, the all-XOR rule works for every detector. For each nonconstant detector, exact implementations require precisely 2ᵈ−1 classical states or that many complex dimensions. The minimum possible size of a connected menu is **d+1**. Disconnectedness means there exists a choice of copy and detector that evades the obstruction. It does not mean every choice evades it.

## Proof

**1. Repetition makes an erasure visible to the proof.** Write x ≡ y when every allowed suffix yields the same required bit starting at x and y. This equivalence is preserved by every fₐ by prefixing one command. The empty suffix preserves h. If fₐ(x)=a with B(a,x)=1, repetition leaves the required target at a. For a finite permutation some positive power is identity. For a finite dimensional unitary arbitrarily large positive powers approach identity. To see the latter, take a convergent subsequence of its powers by compactness and subtract indices of two sufficiently late members arbitrarily far apart. Their matrices are arbitrarily close, so their quotient approaches identity. This also holds for preparation density operators by continuity.

Prepend these repetitions to any fixed suffix on input x. The specified output is the one for a. The machine's probability approaches the one for x without the repetitions. Opposite answers would require disjoint closed probability intervals separated by the uniform gap. Hence **x ≡ a**. This uses the guarantee on every word. It does not require the hidden machine to report its target or to decode its history.

In fact, for a single copy and any suffix that separates x from a, the repeated command already defeats a finite reversible realization. The rest of the proof explains why, for a connected menu, some collision must matter to every nonconstant bit.

**2. Replace mixed commands on the quotient.** In the same positive plane let y=x+a. Either y also copies, or fₐ(y)=x and the next application copies. In either case sufficiently many repetitions leave y at a, so y ≡ a as well. Thus on every positive pair, including every copy site, fₐ(z) ≡ Tₐ(z). The equivalence is therefore preserved by the ordinary turns, even though those turns were never assumed executable on the actual states. Each turn is an involution. This step bridges the mixed dynamics and the all-turn argument of P21.

**3. A single collapsed pair spreads.** Let G be the group generated by the ordinary turns. Each preserves B by expansion. Connectivity is transitivity of G on X. For g in G, gTₐg⁻¹=T_{ga}, so every ordinary turn belongs to G. The relation ≡ contains a positive pair a,x. It then contains every ordered positive pair. For completeness, carry its first member to any desired u. To move the second member v to another partner w of u while fixing u, use the turn about v+w if B(v,w)=1. If v and w differ and are silent to each other, u,v,w are independent (w=u+v would see v). Choose z with B(u,z)=B(v,z)=B(w,z)=1 by nondegeneracy, and go via z in two such turns. Every two distinct silent vectors have a common positive partner by the same linear argument. So all states are equivalent, contradicting nonconstant h.

With pure XOR, the same argument gives singleton future classes for any nonconstant h. If the merged pair were silent, apply a turn fixing one member and changing the other, then use transitivity of equivalence to obtain a merged positive pair. Such a turn exists by independence. Hence every two states admit a separating word. Exact classical preparations must all differ. Exact quantum preparations must have orthogonal supports pairwise, since for each pair the same word and effect distinguish them with certainty. Pulling back the effect puts one support in its eigenvalue-one space and the other in its kernel. The permutation representation on the basis indexed by X attains both bounds. This dimension claim concerns exact answers.

**4. Build the converse.** If the ordinary graph is disconnected and two actors a,b are positive, they lie in the same orbit via a → a+b → b. Change just fₐ(b) to a. All moves still preserve orbit membership. A one-bit indicator of that orbit works with identity commands. If all actors are pairwise silent, their span W is totally isotropic and has dimension at most d/2. Every ordinary turn preserves cosets of W. Pick any actor a and a positive target x. Change just fₐ(x) to a. Merge the cosets W and x+W. At least four cosets existed, so a nonconstant indicator survives this merger. Identity commands again suffice. This proves the equivalence, including menus with one command.

**5. Count the interventions.** A connected menu must span V, since each turn preserves every coset of its span. If d actors span, they are a basis. There is then a quadratic function q polarizing to B with q(a)=1 on every basis actor. Explicitly in this basis use the sum of the coordinates plus the sum over i<j of B(aᵢ,aⱼ)xᵢxⱼ. Each turn preserves q since q(x+a)+q(x)=1+B(a,x). The value 1 occurs. If q were 1 on every nonzero vector, two independent silent vectors would have sum of value 0, a contradiction. So d commands cannot connect X.

For attainment, use the even subsets of d+1 positions with XOR as addition and intersection parity as B. The restricted dot product is alternating, and its radical is zero since the full all-ones vector has odd weight. This model covers every nondegenerate alternating binary space of dimension d by successively splitting off positive pairs and their perpendicular complements. The d adjacent two-element subsets act as adjacent swaps, connecting each weight layer. Add one four-element subset. For every even weight k from 2 through d−2, a k-set can meet it once since k−1 ≤ d−3. The extra turn then raises the weight by two. All layers connect. This proves sharpness. In dimension two the three nonzero vectors already connect using two axes, and even the equivalence can fail. With a single actor in dimension two, the graph is disconnected but copying either partner forces both partners equivalent to the actor. Keeping the zero state in higher dimension would also allow a trivial nonconstant stationary detector of zero for every policy.

## The four-dimensional witness

Use five positions, with subset masks in decimal. The four commands 3,6,12,24 preserve the bit “weight two”. Copy 3 onto 6, retaining XOR elsewhere. The bit is still exact forever with two stationary states. Add command 15 and leave that single copy in place. A future test now detects the difference. From 3 and 6, apply 12, then 24, then 15. The two results are 3 and 29, with opposite detector bits. Breadth-first search gives no shorter separator. The proof does not depend on a prescribed schedule, only on these words being available.

Knowing the fixed actor and output for a positive write under the first four commands recovers the original pair's region in the D49 sense even at the copy site for this policy, since only one target copies. Adding the fifth keeps that local property. **Local recovery of the encounter and reversible implementation of a future bit are different tests.**

In [the census](census.json) each row gives [disconnected, connected]. All 4,943 nonempty menus of sizes one through five were checked on fifteen labels. Exactly 1,296 of 3,003 five-command menus work. For each connected menu all 40 possible single-copy positions were checked by propagating the forced pair, giving 51,840 checks. For each failing menu the program constructs a hidden copy and a verified nontrivial permutation quotient. The proof covers arbitrary mixtures without sampling the 2⁴⁰ policies of a five-command menu.

[Native comparison](receipts/symplectic.json) verifies the four-dimensional table. [Native finite](receipts/detector.json) gives 2, 15 and 15 future classes for the four-command mixed rule, five-command mixed rule and five-command pure rule. Only the middle case has a noninjective induced command. This distinguishes the size of a forward memory from reversible feasibility. [The 40 collapse trees](trials.json) supply equality constraints to [native SAT](receipts/collapse.json), which counts exactly two assignments per tree, the two constant bits. The full tree with the detector pinned to opposite values on 3 and 15 has [zero assignments](receipts/no-bit-sat.json). The general graph solver hit its work limit on the full CNF and on the two-edge path. The path 3 ≡ 17 ≡ 15 in the tree permits substitution of the middle variable. [Force graph and phase fold](receipts/no-bit.json) both check the resulting one-implication contradiction. The reduction and propagation are supplied by the proof and Python. Neither solver interprets conversation text.

The result places no obligation on a system to furnish a nonconstant detector, all preparations, an unbounded trial length, a reversible implementation, or this particular intervention menu. In particular this does not select a scheduler, enforce survival, or derive the quaternion return group.

## Why exactly 1,296?

The four-dimensional case admits a complete description. Take even subsets of six positions modulo complementation. The all-ones vector spans the radical before quotienting. Dot product descends to the nondegenerate four-dimensional pairing. Every nonzero class has exactly one representative of size two, giving the fifteen edges of a six-vertex complete graph. To convert the five-position masks above, leave a two-set unchanged and replace a four-set by its complement in six positions. This preserves the pairing.

The turn about an edge swaps its endpoints on every two-set. For an actor menu draw just its edges on the six positions. A connected graph generates every swap, since conjugating successive swaps along a path gives the swap of its endpoints. It therefore acts transitively on two-sets. If disconnected, every two-set retains its counts in each component, so transitivity fails. **The successful five-command menus are precisely the labelled trees on six vertices.** To count them, repeatedly remove the lowest numbered leaf and record its neighbor until two vertices remain. Conversely, from any four symbols in {1,…,6}, repeatedly join the smallest remaining vertex absent from the residual list to the first symbol, delete that vertex and pop that symbol. Join the last two vertices. The lists are inverse because each remaining vertex occurs once fewer times than its residual degree. This gives 6⁴ = 1,296.

For the displayed example the four original edges form the path 1–2–3–4–5 with vertex 6 isolated. Mask 15 adds the edge 5–6. The detector asks whether the current edge avoids vertex 6. The copy maps edge 2–3 to 1–2. Swapping 3–4, then 4–5, then 5–6 takes the unmodified 2–3 to 2–6 while leaving 1–2 fixed. Before those swaps the detector could not see the loss. Two swaps cannot move a member of either starting edge to 6, and the copy can only move it back toward the start. That proves the three-command separator is shortest.

### Connecting the counts to K19

K19 found **six** optimal five-direction sets when one also minimizes the worst number of ordinary flips needed to expose an arbitrary pair to an arbitrary nonconstant question. The 1,296 above allow unlimited words. [Independent enumeration](trees.py) partitions these labelled trees by all vertex permutations and recomputes that depth on one representative per shape. Starting with a pair, unite its endpoints and repeatedly add the images of the connecting edges under every turn. Discard edges already spanned by a path, since their images are also spanned by the path images. The first connected round gives the exact universal depth for the pair by the common cut argument. Take the worst over all 105 pairs.

| Ordinary depth | Trees | Description |
|---:|---:|---|
| 4 | 6 | The six stars, one per center |
| 5 | 210 | 120 with maximum degree four and 90 with two vertices of degree three |
| 6 | 720 | Two shapes with the same degree sequence 3,2,2,1,1,1 |
| 7 | 360 | Paths |

The particular separator above takes three steps. The universal worst-case depth for its **ordinary** path menu is seven. These are distinct questions.

## The exact quotient for any fixed policy

Generate an equivalence E by joining each copied pair x,a and all their images under the group of ordinary turns. Step 2 implies that every reversibly readable bit is constant on E. Conversely every ordinary turn is a permutation on X/E, and the true fₐ induces that same permutation. For a copied pair this holds because Tₐ sends the joined pair x,a to x+a,a. So a detector is reversible exactly when it is constant on E. This gives the **finest common reversible record** before choosing a detector. For a particular detector its minimum implementation can be smaller.

For the four-command path, the group acts as the full permutation group on positions 1–5 and fixes 6. With no copy there are 15 classes. If at least one internal edge copies onto another internal edge, and nothing incident on 6 copies, the orbit of that merger joins every pair of incident internal edges. All ten internal edges collapse together, and the five edges to 6 remain distinct. This gives six classes. A single copy whose target edge contains 6 joins every edge i–6 to every internal edge i–j by permutation. The incidence graph is connected. Only one class remains. Thus **the very same four commands admit 15, 6 or 1 classes**, depending on what is copied. The two-state stationary detector in the example is one coarsening of the six-class quotient.
