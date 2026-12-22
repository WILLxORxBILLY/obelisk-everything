# December 17 · Can the boundary maintain itself?

The [boundary proof](Boundary.md) recovers the encounter plane from the entire anonymous graph. The next question for this thread is whether the participants can recover their own roles and maintain that plane using only local comparisons. The test below gives a positive result with one round of neighbor messages and identifies exactly where the assumptions enter.

## Why this question here

* [Static otherness](../static-otherness/README.md) and [actuality](../Otherness-Actuality/Distinguishing.md) allow no performed event even with a complete table. Trying to deduce a first event again from the same static identities has a countermodel.
* The [causal boundary thread](codex://threads/01a266e7-3e80-7882-aeef-aa69f9fac4bc) is connecting the loss of access to the past with future demands. The [composition thread](codex://threads/01a2823d-b1f8-7041-8944-644de39c94b9) is investigating compulsory memory. They need to know which local differences can be used after an encounter.
* [Continuity](../continuity/README.md) gives a repair scheme involving additional positions and graph inspection. [Witness exchange](../witness-exchange/README.md) separates reconstruction of an exchange from its execution. The [executable otherness thread](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) is investigating when answers become operands.
* [Retention](../Otherness-Actuality/Retention.md) and [hidden overlap](../hidden-overlap/README.md) distinguish a mathematical witness from access to a particular occurrence. Here the distinction is concrete. Collapsing the duplicate in the graph destroys the privileged plane.

## A local recognition theorem

Keep the previous preparation. One participant occupies each nonzero label in the nondegenerate binary space of N=2^d elements, d even and at least four. Exactly one legal encounter occurred, a acting on b with B(a,b)=1. The target now has charge c=a+b. There are two copies of c, no b, and one of every other active label. The local input is an anonymous neighbor list. Each participant can count neighbors, send one identical bit to all neighbors and count incoming ones in a synchronized round. It knows the baseline degree N/2. It cannot inspect anyone else's neighbor list.

Put k=N/8. **Send 1 if your current degree is below the baseline.** The following table recovers every participant's role. Here q is any nonzero member of the perpendicular Q of the encounter plane P. The numeric columns use N=64.

| Role | Degree | Ones received | Degree in example | Ones in example |
|---|---:|---:|---:|---:|
| Actor a | 4k | 2k+1 | 32 | 17 |
| Either copy of c | 4k−1 | 0 | 31 | 0 |
| q | 4k | k | 32 | 8 |
| a+q | 4k | k+1 | 32 | 9 |
| b+q | 4k+1 | k+1 | 33 | 9 |
| c+q | 4k−1 | k | 31 | 8 |

**Proof.** Write any charge x as p+q with p in P and q in Q. Its degree is N/2−B(x,b)+B(x,c), using integer arithmetic. The low-degree positions are exactly the coset c+Q with an additional copy of c. If q is nonzero it pairs positively with half of Q, so exactly k of the original coset and B(p,c) extra copies are neighbors. If q is zero all readings on that coset equal B(p,c). This gives the six distinct signatures. Degrees alone fail, since the actor and every pure Q member have degree 4k. Thus one bit per sender in one broadcast round is optimal for this degree-only initial interface.

There are eight choices of a binary function on the three degrees. Exactly four work. They must distinguish high from low. If these send the same bit, q and a+q receive identical counts since both see 2k neighbors of middle degree. Otherwise up to complement the rule singles out low or high. For the high class b+Q with b removed, replace the extra copy term by −B(p,b). The resulting six signatures are again distinct.

A stronger restriction fails indefinitely. If the only accessible count is parity, let A be adjacency over the binary field and s=A1 the vector of degree parities. Then s is the actor's comparison profile. Also As=s, since for each x distinct from a the original common-neighbor count with a is N/4, even, and both b and c are positive to a. For x=a the original count N/2 is also even. Consequently with uniform initial states, anonymous deterministic broadcasts and XOR-only reception, every round has at most the two classes given by s. Any outgoing bit depending on s is affine in s and A maps such bits back to that span. This obstruction does not apply when exact counts are available.

## What can the participants do next?

Assume the selected update must commute with graph relabeling and consist of one or two directed contacts, each target used at most once. The only nonempty choice in this budget is the actor acting on **both** duplicates. To see this, swapping the two copies preserves the graph. Meanwhile comparison symmetries on Q are transitive on its nonzero labels while fixing P. Thus the vertex orbits have sizes 1, 2 and four of size N/4−1. A selected edge incident to one of the large orbits needs at least N/4−1 edges. Among the remaining vertices only the actor is adjacent to the copies. A single contact breaks their symmetry and directing both toward the actor repeats a target.

The two contacts can use the local roles just computed. Each duplicate accepts the actor's update. Both c labels become b. The new configuration has the same actor and plane, with b and c interchanged. Repeating restores the original configuration. In contrast, updating just one copy restores the initial uniform population and erases the privileged split. The anonymous graphs before and after the double update are isomorphic, so the cycle is not a locally readable clock.

This is a conditional preservation result. It assumes a first encounter, the ability to count and send, the contact budget, a requirement to act and a rule for scheduling simultaneous updates. It does not force participation. It also does not identify which twin was previously the target.

## Next research target

Replace the broadcast and counting round by encounters from the original rule. Can an anonymous process with no external IDs or control marks protect the plane through a contact that changes a role outside it? Require a genuine change of the anonymous graph, so an idle step and the two-copy cycle cannot pass. Separate deterministic parallel access, single sequential access and a randomized symmetry break. For each, determine the minimum additional information and exhibit histories that collide below the threshold. A specific first test is whether a participant outside P can act or be acted on while the plane remains recoverable after every prefix.

## Checks and scope

[Checker](local_boundary.py) · [Results](local-boundary.log). Every legal directed encounter was tested at 15 and 63 participants, including the role decoder, parity identity and the first double update. The eight encodings were compared on a representative encounter in each size. The proof and scheduling argument are written, with no new Lean certificate.

[Coverage ledger](session-coverage.tsv) for December 13, 00:00 through December 17, about 03:56 Chicago time. I screened 672 local session segments including 331 compressed and 30 archived segments. All 664 indexed threads and 648 history IDs matched the segment inventory by metadata or filename including continuation suffixes. One older November file lacked a usable session header. The window contained messages in 58 indexed threads including this one and 24 with agent paths. There were 388 final-answer records and 365 distinct texts after whitespace normalization. The ledger attributes repeated texts to the first thread processed for counting only. I screened recent results and user steering, inspected selected proof files and retrieved recent turn summaries for 29 other app threads. Some were still running. These are coverage counts, not independent verification of every claim.
