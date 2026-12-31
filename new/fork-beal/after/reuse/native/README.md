# A route challenge, an adaptive compiler and a false certificate

[Report 17](../REPORT.md) · [N1–N4, model and proof](ROUTING.md) · [Route checks](route.log) · [Adaptive attack](scalar.log) · [Port proof](verify.log)

**Result.** One fixed panel of four full-vector challenges works without knowing the installed frame in either peer example. It certifies same-resident returns under the precise partial-function contract in [N1](ROUTING.md#n1-operational-hypothesis). For the two promised pairs the respective sharp costs are two and three. After that test, the report's scalar compiler uses only the requested bit and reconstructs the actual unordered frame in seven and eighteen requests on these examples. A single wiring change between test and use can produce a different lawful frame as the compiler's unique answer, passing even the additional joint probe and its repeat. Three altered destinations suffice in either example, with fewer impossible for this particular imitation task.

## 1. What runs where

[Echo6](Echo6.obl) · [Echo8](Echo8.obl) · [One scalar request](Query.obl) · [Emitter](emit.py) · [Public arithmetic](routing.py) · [Fixture driver](run.py) · [Adaptive driver](scalar.py)

The reference matrix and two installations come from [Dynamics, Action §§2–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md). E is the bit basis, U replaces its first four vectors by 14,13,11,7. Both have $g=I$ and $L=B$. [Aperture §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md) fixes the cubic comparison convention. [Reuse-rigidity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md) concerns a **single** calibrated trilinear candidate. A few agreeing replies cannot by themselves prove that the physical plant realizes that candidate on every continuation.

A privileged harness installs literal named Ports and their comparison table. The public policy sees the calibrated aggregate and the declared responses. It sees neither the source header, the names of individual factors, the choice of wiring, the per-lane results nor the evaluator log. This restriction is on data flow. Anyone reading the model or the full trace has additional information. In Echo the first actors are v0 through v(n−1). Bindings w configure returns on the challenges, bindings r on the two subsequent probes. These are aliases to literal Ports. In honest runs both are the initial actors. Zero simulates the effect of an omitted visit. The generated expression still executes an ineffective turn there. Each through-signal meets its first actor, the common actor and its return actor before any reduction. Undo applies all three in reverse after saving the difference. The host checks each restored vector against a basis. The experiment concerns effective transformations. Success does not establish that an otherwise silent attempted visit occurred.

Echo executes the all-frame and pair panels in the same run. For each output it subtracts the public expected profile from [N2](ROUTING.md#n2-exact-criterion-for-the-fixed-all-hit-challenge), compares the residual to a basis with a zero anchor and asks whether a constant record covers those bits. This says all entries are equal, hence all zero. Native change conjoins the checks. No factor-specific answer is supplied. The extra pair panel is a control. The all-frame result and single reuse check guard release. Computation is eager even on refusal.

The first joint probe uses $(a,y)=(16,32)$. For each of the two probes the body removes the known terms using the three turn differences for $a,La,a+La$ at the same launch. Denote the corrected vector by $J$. To form $L^{-1}J$ natively, compute $B(e_i,J)e_i$ by a turn difference at each public axis $e_i$. Since $L=B$ here, the needed transformed axis is $L^{-2}e_i$. Transport a nonzero axis $e$ to $v$ via $T_{e+v}$ when they pair to one. For distinct orthogonal axes use an intermediate $w$ with $B(w,e)=B(w,v)=1$. Those equations are independent. Sum the transported terms. The resulting launch feeds another three-turn joint call under the same r connections. Demand correction to the same $J$. Compare $J$ with public reader 1 in rank six or 64 in rank eight. For genuine E/U this yields respectively 0/1. The high pin in rank eight is common. The rank-six axis is an ambient profile only.

In [route.json](route.json) the four profile entries are raw echo, corrected $J$, $L^{-1}J$, and repeated correction. The six verdict bits are all-frame pass, pair pass, reuse pass, cubic bit, validity, gated bit. For each rank and frame, control histories include honest, transposed 2 and 3, duplicate 2 at 3, omission at 3, total omission, equal copy at 3, and a switch to the transposition after the challenge. Both stable transpositions on U yield a false corrected zero and pass the individual reuse check. Both panels reject them. Both post-test transpositions also yield zero but pass the whole verdict. An equal copy with matching profile changes the raw input and trace, while leaving the designated profile and verdict channels equal. The distinction tests explicitly expose the limits of calibration. Recurrence of an installed route is a separate assumption.

## 2. A complete false frame from a route change

[Exact script](scalar.py) · [75 scalar receipts and 6 additional diagnostic runs](scalar.json) · [Counts](scalar.log)

The host calls [recover](../acquire.py) with just the dimension and a function that returns one bit. For each actual adaptive request $(X,Y,Z)$, the harness installs $a=L^{-1}X,b=L^{-1}Y,d=X$ and reader $L^{-1}Z$. The same native body launches $b$ through the unresolved lanes, subtracts the three known differences, and responds with one comparison. By $g=I$ this gives $Z\cdot (X*Y)$ under identity routing. The decoder is given neither a proposed answer nor a witness or a comparison row. Each challenge, each fixed probe, and every adaptive call uses the indicated plant configuration. It is a freshly issued immutable evaluation. Real continuity between them remains an obligation.

Keep the actual frame and correct wiring until the all-hit challenges have passed. Then replace its return map **once** by a fixed partial map, used on all remaining probes. Require all scalar requests to imitate the other twin. Also test the stronger demand that both full corrected probes above agree with that twin. The raw comparison header and the privileged log are excluded. Both adversarial examples executed in the native evaluator give the entire E transcript on U and decode to E.

| Rank | Actual → imitated | All maps | Scalar only | Of these, permutations | Also both corrected probes | Of these, permutations |
|---:|---|---:|---:|---:|---:|---:|
| 6 | E → U | 117,649 | 4,024 | 28 | 0 | 0 |
| 6 | U → E | 117,649 | 914 | 38 | 40 | 14 |
| 8 | E → U | 43,046,721 | 154,718 | 338 | 0 | 0 |
| 8 | U → E | 43,046,721 | 8,450 | 484 | 160 | 0 |

**Exact finite proof.** On a match, induction on the deterministic requests fixes every scalar question to that asked in the genuine target run. The second full launch is fixed by matching the first. Expand each full vector in its $n$ bits. For each first actor and possible return compute its bit string of raw contributions to all these questions. The XOR of the chosen strings must equal the target string with the public corrections removed. Enumerate the $(n+1)^{n/2}$ assignments to each half. Retain every left assignment at each XOR word. For each right assignment take exactly those left assignments at the complementary word. This counts every successful partial map once, with no independence assumption on requests. The histogram by number of changed returns has first occupied bin three for the joint U → E task, containing two and seven maps respectively. The census is exponential and is used only for these finite adversaries. It does not choose the challenges or supply the honest answers.

The executed U → E joint witnesses are $(2,3,0,1,4,5)$ at rank six, a four-change permutation, and $(-1,1,-1,0,4,5,6,7)$ at rank eight, three changes with $-1$ meaning no effective return. Each would fail both challenges if used throughout. A successful **post-test** imitation establishes that even uniqueness of a coherent mathematical extension can certify the wrong installation. No inconsistency with [N2](ROUTING.md#n2-exact-criterion-for-the-fixed-all-hit-challenge) follows.

## 3. Named identity as a separate side channel

[Gate.obl](Gate.obl) · [Executed values](Gate.json) · [Lean export](Gate.raw.lean) · [Isolated check](Gate.cert.lean) · [Dependencies](Gate.lean.log)

This control builds on [Dynamics, Contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Contract.md) and [Blueprint's indexed-read audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ebb042b4303d85f4844d60bca62f845ef3e2ec1/new/blueprint-aperture/audit/README.md). A different interface admits lines on real Port names. A and its shadow have identical profiles. Starting from A, the first braid by A is silent. The middle braid by P gives A+P. The final braid by A or its shadow changes this to P. In each arm the same indexed Port drives the return and the comparison against three declared lines. Its signatures are 101 and 011. The common terminal bit anchors the equality check. An effective change and a signature match together cause an issued follow-up braid to fire. No casting of a profile to a Port occurs. Undo recovers A in both arms as tested at P.

The coupled two-row fibre has a correct Force verdict. Adding a split monitor and a latent joint relocation yields payment bits 1011 with actual target 1000. In the third row we combine the original line reading with the decoy's effective turn. In the fourth we reinterpret the original run with changed external association. These are explicit countermodels. The truth bits appear only as audit targets. Force is free at payment one. No hidden frame information from this identity experiment enters either compiler. The sole extra measured distinction between the first two cases is one named-identity bit, necessary by equal profiles, and sufficient for the coupled promise. An externally faithful binding is still required.

## 4. Budget and replay

| Body | Ports | Header comparisons | Body bytes | turn | other | compare | covers | change |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Echo 6 | 14 | 196 | 12,354 | 312 | 204 | 20 | 7 | 6 |
| Echo 8 | 18 | 324 | 17,414 | 446 | 283 | 25 | 8 | 7 |
| Query 6 | 11 | 121 | 1,386 | 39 | 24 | 7 | 0 | 0 |
| Query 8 | 13 | 169 | 1,784 | 51 | 30 | 9 | 0 | 0 |

Counts include diagnostics and every undo. Per Echo body there are $m=t_*+t_{\rm pair}$ challenges. Each of $m+2$ calls makes $3n$ forward and $3n$ reverse lane turns. Remaining turns implement the corrections and inverse map. Vector comparisons read $(m+1)(n+1)+1+4n+n^2(m+2)$ incidences. A scalar Query uses $6n+3$ turns and $1+n^2$ incidences. The harness charges a fresh installation and invocation each time. The header includes one alias per return in Query and two in Echo. The exact total source bytes and input and reply hashes per trial are in the JSON records. Gate has three names, nine table entries, three lines, four indexed reads, twelve braids, fourteen comparisons, four other, three change and two covers before its twelve proof judgments. These are expression counts before evaluator consistency replay and negative controls. The body is immutable and retains intermediates. A reversible physical implementation, trusted links, issuance, fitting all ports into a real machine and clearing workspace have no price claimed here. The finite CLI is not an unbounded-dimension device.

Use [Report 17's environment](../README.md) with pinned BIN, KERNEL, StandardReplay, mathlib and Lean 4.36.0.

~~~sh
set -eo pipefail
lean -j2 -DwarningAsError=true Route.lean | diff -u Route.log -
python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -
python3 -IB run.py "$BIN" | diff -u route.log -
python3 -IB scalar.py "$BIN" | diff -u scalar.log -
~~~

* [Route.lean](Route.lean) and [log](Route.log) check the return coefficient, full coverage and exact routing criterion in N2 given the row equations. The step from those equations to the clique formulation uses the two values of the symmetric contact bit. N3 and the implementation argument are written proofs. The exhaustive tests include all 28 invertible alternating matrices in rank four.
* [verify.py](verify.py) reruns Gate, reverses all twelve judgments individually, checks the independent export with the unused import removed, then certifies the unmodified source with StandardReplay. The fifteen exported checks concern the comparison table, two scalar comparisons and the evaluated finite judgments. They do not prove interpreter correctness or the physical meaning of the issuer. The long Echo and Query expressions are native executions checked against separate bit arithmetic. No Lean export for those entire circuits is claimed.
* Original dictionary pin and module provenance are in [the earlier replay](../../../native/replay.py). [Receipt](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md) assumes an isometric apparatus and protected reference. The binary diagnostics here supply neither that apparatus nor its leakage guarantee.
