# The last two probes

### What a lost history can force, and what it cannot start

**Main result.** Two perfect-combination histories of heights 13 and 25 define the same function of all 8,192 leaf inputs in their cyclic matching family. Their difference is inaccessible through that function, even to repeated active experiments. Retaining the alignment of the incoming ports changes the answer. In the pair-contact model below, exact height recovery costs 4,096 contacts in the worst case, even adaptively. At one reachable transcript only one final pair can settle the question on the next contact. The very same transcript admits indefinite rest if no correct answer is due.

[Interactive experiment](index.html) · [Lean](Passage.lean) · [Checks](checks.txt)

## The recovery law

All collision, necessity and minimum repair results use [Obelisk.recovery_iff_constant_on_fibres](../Obelisk/Recovery.lean). A target T can be recovered exactly from reading r iff

    r(x)=r(y)  implies  T(x)=T(y).

This is a statement about a decoder on reachable readings. With a pre-erasure label s the same theorem applies to (r,s). A fibre bearing k different targets needs at least k different label values. Numbering the targets separately within each fibre attains the largest such k for a fixed codebook. Producing s from r alone cannot separate anything on that fibre. Query complexity is a different price. It asks how many permitted contacts it takes to make this same fibre condition true.

## 1. The blind continuation theorem

Suppose a subsystem has state r(x) and is asked for a target T(x) that is not constant on its fibres. Let it retain unlimited private work space initialized independently of x. Permit it to ask new questions as a function of all previous answers, inspect itself and choose when to stop. Suppose the answer service and the updates factor through r and this work space. Pick x,y with r(x)=r(y) but T(x)≠T(y).

Induct on the number of calls. Identical states ask the same question and receive identical answers. They make the same update and stopping decision. Thus even the entire sequence agrees. By Obelisk.recovery_iff_constant_on_fibres no such transcript, finite or infinite, recovers T. Independent random choices can be coupled identically on x,y, giving identical transcript distributions, so zero-error recovery is still impossible. A correlated environment changes the hypothesis.

There is also a limit on self-inspection. If a proposed answer g(r(x)) is right on x and wrong on y in that same fibre, the truth of “my current answer is correct” is itself unrecoverable by the same theorem. The subsystem may nevertheless know the fibre is ambiguous. Knowing a question is unresolved does not select its true answer or initiate an action.

## 2. The identical root theorem

Take 90 occurrences eₓ,oₓ, indexed modulo 45. Let Rᵢ pair eₓ with oₓ₋ᵢ. Choose A=R₋₈, B=R₈. Their alternating overlay is a single cycle because 16 is invertible. Comparison ★ pairs opposite points in each alternating component. In two steps the even indices shift by j−i. Since m=45/gcd(45,j−i) is odd, the opposite partner has index i−(m−1)(j−i)/2 = (i+j)/2 modulo 45. Thus ★ is the modular midpoint. All indices are proof coordinates. The port test will use only equality and ★.

Compare two full binary expression shapes on the same 8,192 addressable leaves, with hidden wiring.

| History | Leaves at depth 1 | At depth 13 | At depth 25 | Root split sizes |
|---|---:|---:|---:|---|
| Balanced | 0 | 8,192 | 0 | 4,096 and 4,096 |
| Uneven | 1 | 4,095 | 4,096 | 1 and 8,191 |

For the second shape, leave one child of the root unexpanded. Expand the other for twelve further levels, then expand one of its 4,096 slots for twelve more. The prior [height result](../Present/Proof.md) proves why this is the first such ambiguity against a balanced histogram. The present argument only needs the two concrete shapes.

By induction a leaf at depth k contributes 2^(−k) times its assigned index to the root. Since 2^12=1 modulo 45, all three depths give the same coefficient 1/2 = 23. Therefore, for every vector of leaf assignments in this 45-matching family, independently of how the addresses are attached,

    root(x₁,…,x₈₁₉₂) = R_(23 Σ xᵢ mod 45).

This is pointwise equality. It includes correlated assignments, replacements, interventions at any chosen leaves and arbitrary repetitions. A probe with k copies of B and all other inputs A returns R_(37+8k mod 45) for either history. In particular switching a single input gives the midpoint C=R₀.

Treat the entire function as r and the height as T. Against Obelisk.recovery_iff_constant_on_fibres, this fibre contains the two targets 13 and 25. One bit saved before the split was forgotten is necessary and sufficient. No number of new root calls can replace it by §1. Arbitrary perfect matchings outside the specified family or interventions inside a branch are outside this equality claim.

## 3. The aligned ports theorem

Here the architecture changes. A trial at address i assigns B there and A everywhere else. At each of the two root inputs the relative depths are 0, 12 or 24. All coefficients at these depths are 1 modulo 45. With all leaves A every subtree returns A. Changing one leaf adds the full difference B−A at its own branch. Thus the pair of port readings is (A,B) or (B,A), depending solely on branch membership.

Reading each trial only as an unordered pair always gives {A,B}. By Obelisk.recovery_iff_constant_on_fibres this remains a two-height fibre. But if the same ports can interact across trials, apply ★ between corresponding ports and discard output order.

| Addresses i and j | Output multiset | Contact bit |
|---|---|---:|
| Same branch | {A,B} | 0 |
| Different branches | {C,C} | 1 |

Even a common reversal of both port names leaves the answers unchanged. Independently forgetting the alignment between trials would destroy this observable. One contact means this binary same-branch query, implemented above by two parallel ★ comparisons and an equality test. The observer cannot inspect individual oriented port values, the unqueried assignment of addresses, or the internal wiring. Trials are repeatable. The counts below are numbers of such pair queries, not primitive gate counts, physical duration or bits of output memory. Nothing in bare pairing requires this interface to survive.

One can regard the trial as a response attached to a particular generator change. No answer is labelled “height”. The history is read through the relative placement of those responses.

## 4. The perfect interrogation theorem

Let the number of probes be 2m with m even and at least four. The unknown root cut is promised to have sides of size m,m or 1,2m−1. The actual example has m=4,096. Every such cut can be obtained by assigning leaf addresses. Let bᵢ denote membership in either chosen side. A contact returns bᵢ XOR bⱼ.

Choose any perfect pairing P of the addresses. Then

    XOR over {i,j} in P of (bᵢ XOR bⱼ) = XOR over all i of bᵢ.

Every address occurs once. The right side is zero on the balanced cut and one on the singleton cut. Changing the side convention flips an even number of bits. By Obelisk.recovery_iff_constant_on_fibres the parity reading separates all different heights. One accumulated bit suffices. This is an exact upper bound of m contacts without adaptivity.

**Sharp lower bound.** Answer every successive question “same”. After q<m questions, the graph of queried pairs has at least 2m−q>m components. A cut consistent with this transcript is a union of components against the rest.

The component sizes are positive integers totaling 2m. Sort them and suppose that the sizes already processed sum to s and realize every subset sum from 0 to s. This holds at s=0. If s<m, there remain at least m+1−s components. If the next size exceeded s+1, the total would be at least

    s+(m+1−s)(s+2) = 2m+2+s(m−s) > 2m.

So the next size is at most s+1, and the intervals of old and new subset sums touch or overlap. Continue until s≥m. Both 1 and m are realizable subset sums. Thus there is a singleton cut and a balanced cut consistent with every answer so far. This argument includes repeated contacts and adaptive question choice. Either cut produces that same adaptive transcript from the beginning.

By Obelisk.recovery_iff_constant_on_fibres no shorter worst-case transcript suffices. This proves the exact price m. More strongly, at every all-same prefix shorter than m an exact protocol obliged to terminate correctly cannot announce a height yet. It can still wait.

**Rigidity of the parity schedule.** If a fixed list of m contacts uses only their XOR, the output on a singleton at i is the parity of its query degree. A successful binary answer must have a common value on all singleton cuts and the opposite value on every balanced cut, by the same fibre test. All degrees must therefore have the same parity. All even would give a constant answer. All odd uses at least one incidence per address and there are exactly 2m incidences, so every degree is one. A perfect matching is necessary in this minimum-length XOR model. This does not classify unrestricted decoders.

## 5. The last two probes theorem

Suppose m−1 disjoint pairs have all answered “same”. Exactly two addresses u,v remain untouched. Each old pair must stay together. On a balanced cut the two untouched addresses must stay together because a side of even size cannot contain exactly one of them. On a singleton cut they must separate because the singleton cannot be in any old pair. Thus the contact {u,v} identifies the height.

For any other proposed contact, a “same” answer is consistent with both heights. For two old addresses, choose a balanced side containing their old pairs and fill up to m/2 pairs. A singleton at u works for the other history. For an old address and u, choose a balanced side containing both untouched addresses and the indicated old pair, filling with other pairs to size m. A singleton at v gives the same response. Repeated contacts cannot help. These constructions use m≥4.

By Obelisk.recovery_iff_constant_on_fibres exactly one final query suffices. The uncertainty before it needs a two-value label to repair without further contact. The query supplies that label. This is a uniqueness theorem with a one-contact budget. It is not an assertion that the contact occurs. In fact the entire optimal schedule could run in parallel.

## 6. The complete continuation theorem

Eliminate the request for height and instead require the ability to answer every future port comparison after the interface closes. Consider a fixed query plan. Its graph has the addresses as vertices. Equality of the transcripts of two cuts means their two membership vectors differ by a flip constant on each connected component. All possible future answers agree iff the flip is empty or global. This is exactly Obelisk.recovery_iff_constant_on_fibres with the vector of all relative answers as target.

An intermediate flip set S, neither empty nor full, violates the test precisely when its size is one of

    2,4,…,2m−2   or   m−1,m+1.

Every even intermediate size can be the symmetric difference of two balanced sides by taking half the vertices in S and half outside in the original side. A singleton and a balanced side differ in m−1 or m+1 positions, both attainable for any such S by adjoining or removing one address. Two singleton sides differ in two positions if distinct. Complementing a side adds no other sizes.

Consequently a fixed plan succeeds precisely when it is connected or has two odd components neither of size m−1 or m+1. With at least three components there is either an even component or a proper union of two odd ones. With two odd components the only nontrivial flips have their two sizes. This proves necessity and sufficiency. The exact minimum is 2m−2 contacts. Isolate one address and connect the other 2m−1 addresses by a tree. Conversely fewer contacts would leave at least three components.

For 8,192 probes the price is **8,190 fixed contacts**. This removes the explicit demand to read the past. It retains a service premise, exact readiness for every future comparison. With the ports still available on demand, this advance purchase need not occur. No adaptive optimum for this second task is claimed.

## 7. The stationary ambiguity theorem

Let an ambiguous transcript be the subsystem's entire visible state. Its two compatible histories can be represented by two different worlds with the same state. The identity update preserves that state, every completed comparison and the availability of every still-wired contact. It also preserves the failure of recovery. This is an explicit stationary realization even at the unique-last-contact position.

An autonomous update can branch on a detectable ambiguity, but a rule commanding it to act on ambiguity is additional structure. Even obliging eventual correct termination fixes no waiting time, since inserting any finite number of identity steps preserves eventual correctness. To compel the next contact now one must exclude waiting or count it against a deadline.

If the answer is due after at most one action, and holding counts as that action, Obelisk.recovery_iff_constant_on_fibres excludes holding and all contacts except {u,v}. If no deadline or other liveness requirement exists, the same theorem only rules out a correct answer from the present transcript. Both worlds may remain still. Recording the contact can enlarge the accessible information without losing any prior transcript. Thus this necessity under a task supplies neither an unconditional passage of time nor an irreversible arrow.

## Evidence and limits

[Passage.lean](Passage.lean) proves the adaptive trace invariant, failure of self-checking on a mixed correctness fibre, stationary witness, native arithmetic of aligned ports in canonical coordinates, perfect-pair parity, exact one-bit repair in the reduced model, the complete component subset-sum lemma and the final query theorem for the four reduced response relations. The matching-to-coordinate identification, graph reduction, final realizability constructions, parity-schedule rigidity and complete continuation classification are written proofs. They have not all been formalized.

[verify.py](verify.py) traverses each of 2,025 matching overlays, checks coefficient identities, evaluates 100 independent full test assignments on both trees, checks 540 origins and four port combinations each, enumerates small component types and terminal cuts, and checks 200 full-scale partitions. The equal-function proof is algebraic, not inferred from the samples. [test.js](test.js) checks the visualization controls with a mock DOM. Run `sh check.sh`, `python3 verify.py` and `node test.js` in this directory. The [viewer](index.html) works offline. Lean uses 4.36.0, a single job, and warnings as errors.
