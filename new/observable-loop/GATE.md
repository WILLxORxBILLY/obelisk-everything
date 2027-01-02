# 3 · Make the expansion test inside the original eight

## What is forced

One input i says the expansion is available. Independently j says the live radius fits the expansion. At the next public cut restore both controls and replace a persistent bit k by k XOR ij. The act of expansion is requested by the **actual middle hit**. This is a grade contract. A separate mechanism accepts the request and supplies the return products.

Start at the eight unit coordinates with [the original alternating form](../observable-act/Atlas/src/contract.json). Repeatedly adjoining positive pair sums gives sizes 8,20,68,120. Use F18 turns Tₐx=x+B(a,x)a. Allow only the two directions on each edge A—R—T, one receiver per call, no externally evaluated product or branch inside the fixed word. Controls are loaded independently of k. The target code depends on k alone.

[Core collision and repair](data/joint.core.json) starts from k. Neither local input suffices, and both do. Instead of assembling those readings at a central decider, allow temporary contact as in [Origin 84](https://github.com/WILLxORxBILLY/obelisk-everything/blob/367df332e3/new/relational-origin/REPORT-84.md). The middle actor must deliver one fixed difference v=T₀+T₁ in the 11 cell and be silent on both possible target grades in the other three. The first attempt, A=(61,134), R=(16,199), T=(2,197) in the grade encoding, fails. For 01, R becomes 250. It is silent on 2 and hot on 197. Testing one initial target would have hidden the failure. An even simpler failed trial with A₀=63, R₁=217 and T₁=197 is retained in Lean. The issue is the same missing cross condition B(R',v)=0 on refusals.

For a word A→R, R→T, A→R, solve for the *intermediate* actor first. Make R₀ cold to both A's and both T's. Make R₁ hot to both A's, with R₁+A₁=v. Require B(R₁+A₀,T₀)=B(R₁+A₀,v)=0 and B(v,T₀)=1. Search the generated bank with separation constraints on the symbol sets at each cut. [Generator](gate.py) obtains

| Role | 0 | 1 |
|---|---:|---:|
| A | 7 | 243 |
| R | 197 | 41 |
| T | 11 | 209 |

The post-first-call R is 197 for j=0, 46 for 01 and 218 for 11. The hit strings are 000, 101 and 111 respectively, for either starting parity. The last call undoes the first. This proves persistent accumulation by induction. [Lean all lengths](Loop.lean) · [Native turns and comparison certificates](data/Loop.obl). The proof uses grades only. Signed phases require separately specified operations and restoration.

**Three is sharp** for independent nonconstant inputs with this adjacency, separate target and restored controls. A call on T is needed. For dependence on i some call from A must affect R before a call to T. In two calls that would be the whole word. Restoration then forces the first call to leave R unchanged on every input. Contradiction. All 85 words of lengths zero through three were tested for the selected code. Exactly one implements the interface. The shorter count than the five-call one-control transport of Origin 84 is explained by delivering the *mixed* direction v instead of a prescribed remote actor. This command alone needs no reverse R→A arrow. Universal gate libraries have a different lower bound.

## What is supplied

The three resident roles, authentic inputs at the entry cut, the three sequential calls, reliable observation of their hits, and the link to the gain are given. Each renewal loads two separate inputs, not a free table. One can use the [repair routes](#minimum-repair) also to change either clean input within the bank, by at most two charged turns per input. This costs up to four extra calls, plus the two external input readings. No phase-preserving signed lift is assumed. The service model groups the gate and analog command into one serialized local transaction. A stopped intermediate remains possible.

## Minimum repair

**General diameter theorem.** Let q refine a nondegenerate alternating B over the binary field in even dimension ≥6. Install every q=1 actor. Among nonzero residents the two q levels are separate and have within-level distance at most two. Add **any one nonzero singular actor w**. The productive directed diameter becomes exactly three. One extra actor is necessary and sufficient.

A hot step x→y has unique actor x+y of charge q(x)+q(y)+1. Distinct same-charge hot endpoints are adjacent. For a cold pair choose z of that charge with B(x,z)=B(y,z)=1. The constraints are independent. On the affine solution space q is nonconstant since its translation space has dimension dim V−2 greater than half and cannot be totally isotropic. This proves the two-step statement. Nonzero singular and nonsingular vectors exist, for instance by taking a symplectic basis and sums on independent planes.

For opposite charges, if either endpoint sees w, first change its charge with w and use the same-charge result (reverse as needed). Otherwise x,y are both cold to w. Seek t of charge q(x) hot to x,y,w. The three linear tests are consistent. Repetitions impose the same bit and x+y=w is impossible since that would give q(w)=1 when B(x,w)=0. Translating a solution by w keeps the tests and flips its charge. Now x→t→t+w→y works, with charged outer actors. There exist opposite-charge endpoints in the perpendicular of w, e.g. w and a nonsingular vector from a complementary symplectic plane. Neither can use w first, ruling out distance two by reversal. The zero resident remains isolated with every menu.

In the eight coordinates q(x)=weight(x)+Σ_{i<j}B(eᵢ,eⱼ)xᵢxⱼ modulo two. [Exhaustion](diameter.py) checks all 135 choices against all 255² ordered nonzero pairs, including zero-distance pairs. [Counts](data/distances.json). Actor 6 is one example obtained by XOR, outside the charged production closure. Turn distance assumes access to actors. Computing them, diagnosing the fault and committing the sequence have separate costs. The general proof needs no enumeration. Solve at most three linear equations, then find the desired charge by testing the affine origin, single basis shifts and pair shifts since q is quadratic. This is polynomial in dimension, e.g. O(d⁴) bit operations by direct evaluation.

**Fault contract.** For A, R at rest, T, and R between the first and last calls, the four possible alphabets are {7,243}, {197,41}, {11,209} and {197,46,218}. Within each alphabet the minimum Hamming distance is five. Every center has weight at least three. Any two flipped coordinates per resident at a designated cut therefore yield a unique center and a nonzero grade. The original Core finds 7,7,7,8 of the eight installed comparisons sufficient and minimal respectively. The intermediate three-way alphabet cannot correct three flips in eight coordinates under a role-only decoder. Three pair distances would total at least 21, while each coordinate contributes at most two, giving 16. [Every repair word](data/gate.json) and [native intermediate panel](data/Repair3.obl) use at most three productive turns. Native panels use preselected per-case routes after diagnosis. They do not implement the physical sensor or decoder. A repair needs a reliable interval to run. In particular two flips on these grades are distinct from the **one** flip per resident in the seed controller.

## Next irreducible reduction

Erase role binding. Even one flip per resident can now make (7,197,11) and the reordered (7,209,41) look identical as (7,193,9). Their accumulator bits differ. A port tag for T resolves this particular question, without proving material continuity. Erase the stage instead. On 11, just before the middle contact with initial k=0 and just after it with initial k=1 the three current grades coincide. Their legal remaining work differs. An authenticated before/after bit suffices for this two-case cut and is necessary there. Neither the persistent parity nor the root count supplies a crash-safe journal inside a visit. No claim of atomic physical execution follows.
