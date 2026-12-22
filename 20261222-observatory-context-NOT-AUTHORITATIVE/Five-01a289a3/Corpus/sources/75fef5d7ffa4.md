# Can a charge absorb another?

No absorption means F(q,x) ≠ q whenever x ≠ q. This concerns a target output. It does not say what happened to the other participant.

## The obstruction and the shortest positive result

Even grant a symmetric, irreflexive comparison B with unique rows and the [operational reading](Collision.md) that F(q,x) differs from x exactly when B(q,x)=1. On positives let W(q,x)=q, otherwise W(q,x)=x. This respects every relabeling, uses only its inputs and changes exactly the required targets. Its controllers are identifiable from their different sets of moved targets. Yet it absorbs every positive target. The completed binary model has this rule as well as exchange, with identical comparison data.

There is a purely combinatorial alternative. Suppose a positive interaction has **one shared result**, so that F(q,x)=F(x,q) on positive pairs. If q absorbs a different x, then x changed, so by symmetry q must change in the reversed experiment. But the shared result is q, a contradiction. No vector space, reversibility or preservation is needed. Symmetry of the question “do these interact?” does not imply symmetry of the returned charge. W distinguishes those premises. The [local pair study](../Otherness-Departure/LocalPair.lean) likewise explicitly assumes symmetric outputs on edges.

## Where the distinction can go

For a directed update keeping q, write H_F(q,x)=(q,F(q,x)). If exact recovery is required from this record alone, absorption is impossible since (q,q) already gives (q,q). Even the single question “were the inputs equal?” is recoverable from this record exactly when there is no absorption. In the completed model with the operational reading and no new witness, the [span argument](Collision.md) then forces exchange E(q,x)=x+B(x,q)q. This is an extra recovery demand.

For simultaneous updates using the original inputs, write J_F(q,x)=(F(x,q),F(q,x)). For any symmetric comparison, J_W swaps positive pairs and fixes silent pairs. It undoes itself. Therefore even **complete recovery of both inputs** permits local absorption. Conversely if F fixes equal inputs, any shared output r on distinct inputs gives J_F(q,x)=(r,r)=J_F(r,r). No such J_F is injective. In the completed model under the operational reading and confinement, at least one direction of every positive pair must absorb for J_F to be injective. Otherwise both directions return q+x.

## Equal cost of two different losses

Assume the nondegenerate alternating binary space has N elements including zero. Allow all ordered active input pairs, including equal pairs. Count the smallest number of side-record states needed to reconstruct the ordered inputs given the entire output. By the [recovery criterion](../codex-composition-audit/README.md) this is the largest number of inputs with the same output. They require different side labels and indexing separately within each output suffices.

| Local rule | Fixed controller H | Simultaneous J |
|---|---:|---:|
| Overwrite W | N/2 + 1 | 1 |
| Exchange E | 1 | N/2 + 1 |

H_E and J_W are involutions. For H_W every diagonal output (q,q) has the equal pair and all N/2 positive targets of q as preimages. A nonzero comparison row takes each bit equally often. Off the diagonal there is at most one preimage.

In fact the lossy maps differ only by a reversible change of inputs. Define R(q,x)=(E(x,q),x). Then

    J_E = H_W ∘ R,          R² = identity.

A silent pair stays fixed. On a positive pair R gives (q+x,x), still positive, and H_W returns (q+x,q+x). Thus the two maps have exactly the same preimage sizes. For N=16 both require nine side states, or four fixed-length bits. Restricting the input promise to positive pairs removes the equal input and reduces nine to eight. These counts apply to complete ordered recovery, with no other retained information.

[Lean lemmas](Absorption.lean) cover the common-result argument, fixed-controller recovery, simultaneous collision, reversible swap and factorization under the stated response properties. The counting argument is written. [Enumeration](absorption.py) checks all ordered active inputs in dimensions 2, 4, 6 and 8. Run `bash verify-probe.sh` and `python3 absorption.py`. [Lean log](probe.log) and [counts](absorption.log).
