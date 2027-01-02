# One bit separates remembering from resuming

## What is forced

Use a binary nondegenerate alternating comparison B in dimension d=2m≥8 with either quadratic refinement q. Fix a nonzero singular home t. The actuators are every q=1 grade and t. A successful contact changes **one** of two named grades z to z+a on B(a,z)=1. All fixed linear probes of the two grades are allowed, including XORs of two comparisons. No resident scratch, receipt, copy primitive, simultaneous write or clock. Starting with (x,t), end at (t,x), for every nonzero grade x. The t case is already finished.

At every cut, including endpoints, require the retained answer to identify the original x. Call this **source**. For **resume** require in addition the unique next contact (side and actuator), or release. A source-only reader can be weaker than the controller doing the work. We require actual reachable cuts to be distinguished as needed, not an arbitrary extension on unreachable pairs. All our controllers are stationary and injective on the union of their nonterminal cuts. Prices count independent fixed binary readings and total productive single writes, summed once per input. Let N=2^d, n=N/4 and ε be +1 for plus type and −1 for minus type. Put

    W = 4N − ε·2^m − 8.

| Fixed panel | Source minimum writes | Resume minimum writes | Original eight |
|---|---:|---:|---|
| 2d | W | W | 1,000 either way |
| 2d−1 | W+1 | W+2n | 1,001 versus 1,128 |
| ≤2d−2 | impossible | impossible | ≤14 bits |

All finite optima retain worst delay six. With 2d−1 readings the **extra work for autonomous resumption versus merely retaining the grade grows exponentially in d, even though the worst delay is identical**. This is aggregate work over the full input domain. The mean gap is (2n−1)/(N−1), below half a turn. It is not an exponential runtime advantage.

## What is supplied

One clean second resident, fixed charged library, the distinguished actuator, calibrated probes and grade-only guard selection with atomic contact on stable inputs. Zero is excluded because no hit can move it. If t is removed from the library, no action changes charge. This is an addressed transfer protocol. The stored label x is information about the starting grade. No claim of physical identity, signed phase, microscopic conservation or occurrence is built into that label.

## The minimum repair

### A. From allowed contacts to a lower bound

This is the [prior one-resident calculation](../paid-return/Selector.md) applied twice. Hot means B(t,x)=1. Call the remaining inputs cold. On hits, q changes by 1+q(a). Each hot singular s is one move from t, uniquely by s+t. A hot charged x=s+t needs two moves via s, uniquely. Each cold y outside {0,t} needs two moves if singular, three if charged. It can first move to a hot grade of the same charge hitting y. Existence is also explicit below. The left and right distances add, since each act touches one grade. Pairing by t gives n hot grades of each charge. There are n+ε·2^(m−1)−2 cold singular tasks and n−ε·2^(m−1) cold charged ones, by the quadratic character sum. Summing twice the distances gives W.

With both grades visible choose any shortest parent tree rooted at t. From (x,t) build the right grade along the reversed parent path to x. Only then change the left grade along that same path to t. At each strict inequality of depths the deeper grade is the source. Equality occurs at (x,x), where transfer changes direction. Thus different sources never meet. The next move is a function of the pair. This proves the first row without assuming a stage counter.

### B. Strip a linear direction

Write K for the common blind subspace of a retained linear panel. Every nonzero (a,b) in K must pass all of these tests.

1. Neither component is zero. Otherwise two starts or two exits with different sources agree. If both components differ from t, comparing (t+a,t) and (t,t+b) forces a=b.
2. For b≠t take source x=t+b. Its penultimate cut must be (z,x) with z hot singular. Indeed an earlier (t,w) belongs to the terminal slab of source w, and a repeated final cut can be truncated. All acts preserve nonzero grades. Shifting by (a,b) produces (z+a,t), an actual starting cut unless z=a. Hence z=a or z+a=x. The first cut after the start gives the exchanged condition by reversing histories and swapping sides.
3. Therefore the only possible nonzero directions for source are (t,t), (s,s), (s,t), (t,s) for s hot singular. For instance if a=b≠t then z+a=t+a would require z=t. If a=t and b≠t we need z=b. No two distinct elements of this list sum to another listed nonzero element. For different hot singulars their sum is cold and cannot equal t since adding t changes their charge. For the same hot singular the crossed sum gives a charged diagonal or a forbidden component. Thus dim K≤1.
4. For resume, (s,s) equates entry and release of x=t+s. With (t,s), the penultimate cut must agree with entry of that same x. Their actions have different sides. The exchanged case equates the first successor with release. Only (t,t) survives.

The boundary argument uses just the start and exit fibres and one incident step. Arbitrary detours do not evade it. On a distance-optimal schedule the hot singular transfer must go through (s,s). For x=s+t the unique individual paths through s force first (x,s) and last (s,x) internally. Between them one visits (x,x) or (s,s). The latter already belongs to s. Thus **every hot diagonal is occupied**. This rules out (t,t) by the two diagonals. It rules out (s,s) by the diagonal of x and (t,t) as actual states, and (t,s) by the diagonal of x and the start (s,t), likewise (s,t) by exchange. Consequently W+1 is a lower bound even for source when a bit is dropped.

### C. The extra two writes per hot pair

For resume with kernel generated by (t,t), consider s and x=s+t. If s costs at most three writes, one side moves just once. That move must depart from or arrive at the diagonal (s,s), because an early completed left or late unchanged right lies on another source's terminal or initial slab. Hence (x,x) is forbidden. If s costs four or more the pair already pays two extra.

Suppose then that x costs four or five. By exchanging sides and reversing the path if needed, the left moves twice via s. This reasoning uses injectivity of observations **along the path**. Indeed if two different cuts of one minimal deterministic trajectory have the same reading, equality of next actions makes subsequent readings identical by linearity of the panel and the additive hit, until release contradicts a further act. A repeated reading is therefore impossible. This property is invariant under reversal and exchange.

The right path ends via a penultimate h. If h=s, the state (s,s) is forbidden and the right cannot finish at (x,x). Hence no ordering can cross from left x to s and right s to x (at the penultimate right cut only left x or s is possible). If h≠s the right path must be t,g,h,x with g singular hot and h=g+t charged. This follows because the only charge-changing actuator is t and changing on the final step would force h=s. The first joint successor is (x,g). Before the right completes, the left must have moved to s, so (s,h) occurs. These two readings coincide modulo (t,t). Contradiction. The four-write case also has the direct collision (x,s) versus (s,x). This proves W+2n.

### D. Construct the matching cut families

Pick hot singular a, let c=a+t and take the common orthogonal complement U of t,a. For each index v in U let

    S(v) = a+v+q(v)t,    C(v) = S(v)+t.

They are the singular and charged hot grades. S(v) hits S(w) iff q(v+w)=1, likewise for C. Pick distinct charged α,β in U. All singular hot inputs use their direct diagonal. Unlisted transitions below are successive differences of one column. Every displayed change is a hit by the indicated library.

**Source-only panel.** Hide (t,a). Each charged hot x=C(v), v≠0, uses (x,t), (x,S(v)), (x,x), (S(v),x), (t,x). For c use instead

    (c,t) → (c,S(α)) → (c,C(α)) → (a,C(α)) → (a,c) → (t,c).

Here the penultimate cut and the start agree under the proposed panel. This is allowed precisely for source. Use full grade selection for the actuator on this path.

**Resume panel.** Hide (t,t). For every x=C(v) set g=S(v+α), h=g+t, l=S(v+β), k=l+t. Use

    (x,t) → (x,g) → (x,h) → (k,h) → (k,x) → (l,x) → (t,x).

The three distinct ordered index differences α, α+β, β each occur once per v among the hot pairs, disregarding simultaneous toggles by t. Within a difference the first index recovers v. In particular (x,g) and (x,h) differ on the right alone, as do the corresponding two choices on the left at the far end. Hence all hot pairs remain distinct modulo the kernel. Singular diagonals have difference zero.

**Cold routing.** Cold inputs are y=v+bt with v≠0 in U. For each B-value 0 and 1 separately, draw the corresponding undirected graph on the n−1 nonzero indices, excluding self loops. The degrees are n/2−2 and n/2 respectively. Orient each by closed Euler tours. At v take two distinct outneighbors u,w of color 1+b. Let g,s be the hot grades of charge q(y) on u,w respectively. Both hit y. Use

    (y,t) → [(y,s+t)] → (y,s) → (g,s) → (g,y) → [(g+t,y)] → (t,y)

with bracketed states only for charged y. This is shortest. The two b choices have disjoint neighbor menus. Select distinct ordered pairs (u,w) across all tasks as follows.

* Resume excludes u+w in {α,β,α+β}. There are at least (n/4−1)(n/4−5)>2(n−1) options per task for n≥64, so greedy works. Mixed hot/cold pairs cannot collide after shifting by (t,t) because toggling the cold column switches to the other b menu. Central hot pairs avoid every reserved difference.
* Source excludes the directed edge w→u. At least half the ordered pairs survive. For n=64 the crude half bound is only 105. However a fixed ordered pair can occur in at most n/2−1 menus, because v must be orthogonal to u+w, and at most one b then qualifies. Counting edges gives Hall's condition with room to spare for every n≥64. Use augmenting paths if greedy fails. The eight-port certificate succeeds greedily. A shift by (t,a) takes a hot-hot state of indices (u,w) to a hot-cold state of the same indices. Such a mixed state requires w→u. Hot diagonal indices would require a loop. Exceptional c states have first index zero, unavailable to cold routing. The only nontrivial boundary coincidence is the allowed pair (a,c),(c,t). Cold-hot states shift to cold-cold, absent except for (t,t), which has first coordinate t and cannot arise this way. A shifted terminal has first coordinate zero.

In both cases unshifted cold mixed states determine their input, their central pairs are unique and endpoints cannot intrude. These disjoint paths therefore define stationary controllers by a finite decoder. A linear panel realizing a prescribed one-dimensional kernel is any basis of its annihilator. This completes the bounds.

## What remains

There is no supplied transition counter and no step that simultaneously changes both grades. Two simultaneous, calibrated raw reads or a stable snapshot across serial acquisition are still an operational contract. Bare grades do not compel a grant. Stopping or substituting another bearer of the same grade defeats an unconditional claim about occurrence or identity. Fixed linear information, adaptive readings, nonlinear compression and stored hardware are separate resources.
