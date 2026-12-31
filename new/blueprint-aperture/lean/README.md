# Blueprint 16 · Checked aperture lemmas

Run `bash verify.sh` here with Lean 4.36.0 and Python 3 on PATH. The script checks two explicit lists of hitting pairs, compiles all six modules from scratch with warnings treated as errors and compares 35 theorem dependency lines with [axioms.txt](axioms.txt). The proofs use Lean core, including kernel computation. There is no external arithmetic oracle. Names below are in namespace `Aperture`.

## 1 · What the two frames have in common

[Cube](Cube.lean) defines $B$ by the 12 edges of the three-dimensional cube on the eight basis positions. A charge is parity of occupied vertices plus parity of occupied edges. `quadratic` identifies $B$ as its polarization. `delta_gate` proves the effect of an actual elementary turn on a fresh launch. `flag` proves that comparing the launch with its active version detects that effect, and that comparing it after restoration gives zero.

`E` and `U` denote the first four site vectors. Both full frames include the four common `pins`. `identical` proves pointwise equality of the two full operators by expanding the four differing contributions. `graph` counts 12 versus 20 edges. [Closure](Closure.lean) checks nonzero binary combinations, separation by comparisons, the charge-one population of 120, and equality of this set with the positive closure of either frame. Its certificates contain 112 pairs apiece. Each new sum must use two already available operands which hit. `sound` proves that accepted additions really lie in the generated population. [certify.py](certify.py) reproduces the lists. Lean checks the mathematical claims directly.

## 2 · The scalar experiment and its exact limits

[Read](Read.lean) assumes membership is physically tied to the first four site contributions. For one fixed mask $m$ and arbitrary ambient launch $x$ and reader $y$, `product` proves

$$B\left(\sum_{i\in m}(T_{v_i}x+x),y\right)=\bigoplus_{i\in m} B(v_i,x) B(v_i,y).$$

The answers available for the query bounds consist of these scalar bits alone. Releasing an ID, a hit flag, a hidden membership test or a whole returned profile changes that problem.

* `two` proves the supplied two pin comparisons work for every proper nonempty mask of known size. `sameBit` gives a tie between possibly different hidden masks of the **same** size for every single scalar query. With one or three selected positions, opposite constant answers would require one frame's four coefficient products to be all ones. Both evaluation vectors would then be all ones, unchanged by the twin transformation. No pair sum of four bits can be identically one across all six pairs either.
* `three` works without knowing the size, using $(16,32),(16,64),(32,64)$. `adaptive_zero` shows that even two adaptive queries then have a feasible all-zero branch on each frame. The masks may differ between frames. Each stays fixed between that frame's queries.
* `switchable` in [Boundary](Boundary.lean) permits a new mask at **each query**, preserving only the cardinality. Every finite adaptive strategy has at least one common transcript and verdict. This is why an association across repeated calls matters.

## 3 · Requiring effective service

[Service](Service.lean) checks the improved two-query programs. `effective` shows each possible site responds to exactly one of launches 48 and 192 and to launch 240. `service` proves the frame decision on every required mask. For the two-site case, the first answer selects the reader of the second query.

`no_static_pair` establishes a strict obstruction at size two. Require every selected site to change a launch at least once in the two paired launch/read calls, for both frames. Suppose the returned two-bit words always distinguish. Label each site with its two contribution bits. A pair returns their bitwise XOR. One frame's four labels must all differ, since repeated labels in both would yield a common 00. The distinct side realizes every nonzero word and has balanced label coordinates. Hence the opposite side has constant labels. On that constant side, let $a,b$ be the four launch and four reader comparisons for one call. If the product is constant and the transformed product is balanced, then $a$ has at most two ones. At weight two it equals the transformed product. The helper `sparse` checks this on the four-bit variables. Covering all sites with the two launches forces complementary weight-two supports. Thus their transformed products also give complementary coordinates, contradicting distinctness. This proof uses no restriction to pin launches.

The lower bound counts fixed ordered pairs of launches and scalar readers. A different contract might read the same returned profile twice and provide additional service on a separate unread launch. A changing release, an extra observable or a different definition of service needs its own bound.

## 4 · Placement and advancement

[Boundary](Boundary.lean) handles arbitrary finite adaptive plans. `coupled` assumes matching answers and related successor states for each command. It proves equality of the complete answer trace and decision. This includes any visible named Port distinctions in the answers. `ambient` applies to any common handler parameterized only by the full operator. `noHiddenDecision` allows an arbitrary handler and changes only a hidden designation never consulted by that handler. `bitCriterion` checks the exact condition for a single additional bit to separate a given tied pair.

`Advances` is an explicit abstraction of issued top-level commands. Each handler is arbitrary, so it may include indexed Port reads, internal feedback and many elementary actions. `noIssue`, `scheduled` and `suffixHidden` show that a returned state common to the stopped and extended programs cannot determine the existence of the next scheduled command. `immediateCost` characterizes the availability of one issued command realizing a requested state change. The transition relation assumes an external issue list. The [interpreter audit](../audit/README.md) supplies the connection to the archived command semantics. The Lean checks do not certify the parser, interpreter, physical wiring or a real-time progress premise.
## 5 · Minimal service and feedback

[Minimal](Minimal.lean) proves the two-bit result for the shared first launch at 240 in both frames. For a two-site command the full second displacement equals the smaller selected actor and that actor is effective. Only this actor needs a second call. The other sizes reuse the aggregate directly. The universal three-hit converse at size two is a written proof and an independent Rust minimax check. `transmit` proves both data values, suppression, effective change and undo on all four possible tap profiles. `returned` checks the private bit and `carry` checks a full-adder step. `ordered_lead` checks the stronger ordered installation with a lead before aggregation. The wire-by-wire feedback application is tested by both interpreters.
