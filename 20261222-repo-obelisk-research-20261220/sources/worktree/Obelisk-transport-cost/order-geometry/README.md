# What survives a reversible encounter?

[Interactive 3D experiments](Index.html) · [Exhaustive audit](audit.json) · [Results](results.log) · [Previous silent witnesses](../forced-third/README.md)

There are three distinct questions. Can I tell two states apart after a change? Can I still tell whether an actor changes a target? Can I tell two orders of execution apart? The first alone gives no guarantee about the other two.

## The Reversible Distortion Theorem

Work with the nonzero vectors of a binary space of even dimension d with nondegenerate alternating comparison B. A target x is eligible for actor y if B(x,y)=1. Impose exact activity, meaning that y changes precisely its eligible targets. This strengthens the previous requirement of activity somewhere. Let actions be permutations so all input distinctions survive every finite word and every initial state can be recovered.

Even involutions with exact activity can damage comparisons. In four dimensions use integer labels with adjacent bits paired. For actor 1 swap

    2 ↔ 3     6 ↔ 7     10 ↔ 15     11 ↔ 14

and fix everything else. Actor 8 is fixed and compares positively with 15 but negatively with 10. Thus the same action on 8 and 10 changes their comparison. The second pass undoes all damage. Other actors can take the usual actions x ↦ x+B(x,y)y. Every pair of different states has different eligibility profiles by nondegeneracy, and every pair of actors has different support. Even these stronger notions of distinguishability survive.

There are 8 eligible targets. An involution changing every one pairs them in 7 × 5 × 3 × 1 = 105 ways. Direct enumeration gives the following distribution over unordered target pairs whose comparison changes.

| Changed pairs | 0 | 16 | 30 | 32 | 38 | 40 | 48 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Actions | 1 | 6 | 8 | 12 | 24 | 24 | 30 |

This counts choices at one actor. The uniform fraction is a counting statement, with no sampling law assumed. [3D example](damage.svg) · [16K](damage.png)

## The Silent Order Theorem

Replace comparison preservation by a test on histories. Whenever actors y and w are mutually silent, applying them in either order to the same target has the same result. Assume injective actions and exact activity. For every such pair,

$$F_w(F_y(x))=F_y(F_w(x)).$$

The left side equals $F_y(x)$ exactly when the right side does. By injectivity of $F_y$ this occurs exactly when $F_w(x)=x$. Thus whether w detects a change on x survives y. We have derived one comparison at a time from a two-step experiment without assuming general comparison preservation.

On the full binary space let w range over all nonzero vectors perpendicular to y. The displacement $F_y(x)+x$ is perpendicular to every such w, hence lies on the binary line spanned by y. Exact activity now forces

$$F_y(x)=x+B(x,y)y.$$

These actions exist. The formula is an involution and two perpendicular actors commute by substitution. For any targets x,u, expansion of the transformed comparison adds two copies of $B(x,y)B(u,y)$ and a zero diagonal term. Therefore every action and every finite sequence applied to both targets preserves their entire comparison geometry, including the initially untested comparisons.

The use of injectivity can be localized to distinguishing x from the changed result of any silent probe w on x. Full invertibility is unnecessary for that inference. Exact activity is doing separate work by identifying eligibility with actual change.

A smaller test suffices on a full space. The actor y already keeps its eligible set invariant by injectivity and silence. Select d−2 actors independent modulo y spanning the remaining directions in its perpendicular hyperplane. It suffices to check whether each of these actors changes a target before and after y. The same displacement proof applies. This is optimal for these fixed binary change tests. With k independent tests modulo y the eligible targets split into $2^k$ classes of size $2^{d-1-k}$ by linear independence. If k is smaller than d−2, at least four targets share each signature. Pairing within classes admits multiple involutions with the same test results. This lower bound concerns change verdicts, not all information obtainable from ordered histories.

For d=4, actors 4 and 8 yield **105 → 9 → 1**. A single probe partitions the targets into two groups of four. Each group admits three pairings. The second probe leaves four pairs. The exhaustive checker also verifies the unique survivor using actual two-step equality with the six other silent actors taking the derived actions. [Filter](filter.svg) · [16K](filter.png)

## The Returning Geometry Theorem

For a partially populated binary space, distinguish a fixed rule from one that changes between rounds. Within a generation assume persistent injective actions defined on the states reachable from the starting repertoire S, exact activity there and commuting silent actors there. This allows two-step tests on actual outcomes. Each round adds the outcomes on current targets of all currently available actors. No unavailable actor is used to generate a state.

Where the available silent witnesses for y span its perpendicular hyperplane, the preceding proof forces its action on all current targets. If fewer than 3M/8 nonzero states are missing in a space of size M, at most one actor is deficient. Indeed a deficient y costs an entire missing affine flat B(y,w)=0, B(v,w)=1 with v independent of y. Each flat contains M/4 points and identifies y as the unique nonzero functional direction vanishing on it. Two different flats intersect in at most M/8 points. Thus each eligible pair has a direction that produces its third state.

In the previous [minimum expansion setup](../interaction-expansion/README.md#the-minimum-expansion-theorem) for full input d ≥ 6, minimum output dimension is 2d−2 and at most 11M/32 nonzero states are missing. The preceding argument supplies every eligible sum as an actual response. The [two-round bound](../interaction-expansion/README.md#the-two-rounds-theorem) therefore fills the space. Briefly, if h states are missing, each z still missing after one round has at least M/4 missing neighbors by pairing u with u+z. The sum of the signs $(-1)^{B(z,u)}$ over missing u is then at most h−M/2. The sum of squares over all z is Mh by cancellation. Thus at most $Mh/(M/2-h)^2$ states remain missing, at most 14 here. A second round fills all since M/4 ≥ 256.

Once the space fills, every actor has all its witnesses. Persistence forces even the potential exception to have respected the geometry from the start. This recovers the previous growth recurrence under the modified hypotheses. The invariant concerns a common action on targets within a generation. It gives no isometry between spaces of different dimension.

The sparse six-tip cycle still passes silent commutation vacuously since every distinct pair is eligible. It stays bounded. With the separate permutation symmetry of the [Symmetric Tip Theorem](../forced-third/README.md#the-symmetric-tip-theorem) and the same minimum realization, injectivity replaces the earlier use of preservation to exclude a constant partner response. Exact activity and injectivity keep the response eligible for its actor if the action is defined on the full ambient space with every nonpartner fixed. With those additional assumptions the earlier tip argument goes through.

## The Eight State Obstruction Theorem

The binary geometry matters. Take two universal vertices 0,1 and two disjoint triangles 2,3,4 and 5,6,7. Universal vertices see each other and both triangles. Every open neighborhood is distinct. Each triangle actor swaps 0 with 1 and swaps its other two triangle members. Each universal actor cycles its seven neighbors in ascending order. All actions are permutations with exact activity. The only distinct silent pairs are across triangles. Their actions commute because they share the same swap of 0 and 1 with otherwise disjoint supports. Yet actor 0 takes the eligible pair (1,4) to the ineligible pair (2,5). Consequently silent commutation and distinct profiles alone do not suffice on arbitrary comparison graphs.

## The Order Geometry Theorem

There is a second path that starts without a binary space. Take reversible operations on a set of distinguishable preparations. Identify operations that act identically on all preparations. Use a family closed under changes of context by its generated group, or take the whole group. Declare two operations adjacent when some preparation distinguishes their two orders. This defines an undirected comparison by noncommutation.

Transport an operation a through a reversible change g by requiring that applying a then g agrees on every preparation with applying g then the transported operation. With rightmost operation first, the unique solution is $a'=gag^{-1}$. If x separates ab and ba, then gx separates the two transported orders, since their results are g applied to the two old results. The inverse change gives the converse. Arbitrarily many such changes therefore preserve the derived comparison.

In particular if actors themselves are these operations and act on one another by transport, actor a changes b exactly when their orders are distinguishable. No vector coordinates or comparison matrix entered this argument. The transport rule is an additional operational identification. It does not follow from bare injectivity. The resulting graph need not be a binary symplectic geometry. For example the six transpositions of four marks interact exactly when their pairs share one mark. Conjugating (2 3) by (1 2) produces (1 3). This is a third operation in an elementary model. A full nonzero binary space cannot have six states.

## Reproduction

Run `python3 check.py` with standard Python 3.9 or later. It generates audit.json and the offline viewer from view.in. Compare output to results.log. Run `node browser.cjs` with Playwright and Chrome to inspect both scenes at desktop and phone widths, exercise all 108 slider settings at each width and export the SVG and 16K figures. The universal arguments are written proofs. These calculations check finite cases only. The dense growth deduction uses the earlier counting theorems. The visual coordinates are diagram layouts, with no physical metric or physical time inferred. No scientific priority claim is made.
