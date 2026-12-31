# 52 · Three audits at the same recipient

[Contact law](REPORT-50.md) · [Causal adversaries](REPORT-51.md) · [Native compiler](pulse/calls.py) · [Peer verification](pulse/cross.py) · [Source heads](heads-51.tsv)

There are three different questions even when every number is exact. Is the product a frame product? Is it the product of this frame? Did this call use these particular roots? The experiments below distinguish all three. A fourth question, whether a specified unobservable instruction ran, is unsolvable when it can be omitted with no change of any admitted continuation.

## 1 · The actual rooted body

[Root6.obl](pulse/Root6.obl) and [Root8.obl](pulse/Root8.obl) evaluate two address banks for each of the two peer frames. The second bank has the same data as the first and represents replaceable positions. The public axes are separate. The code implements the input table in 50 locally by extracting each bit of the occupied operand. A bit is represented by zero or $u=J^{-1}\mathbf1$. In particular $\delta_u\delta_a(J^{-1}e_k)=a_k u$ on an odd resident or zero. For a public $q$ hitting $u$, $\delta_{s u}(\delta_q(tu))=st u$. Thus basis expansion and the four public triple corrections need no oracle naming the unknown frame. The public chart, programs, version access, address binding and physical issuance still cost resources.

Each test launches a change at every requested root, restores it, routes the actor from the change of a dirty wire, holds the actual difference at each receiving position, reverses the routed writes and tests restoration on the entire public basis. The change at a destination supplies the actual operand. The operational acceptance bit is the conjunction of launch, expected-difference and restoration tests. Only afterward does the harness compare that bit to its scenario annotations `admissible`, `authentic` and `exact`. No decision reads these annotations. Individual native assertions are also reversed one at a time. [Results](evidence/pu-calls.txt).

**A simultaneous type test.** From the very same captured operands $r_j$ the optional read computes

$$\tau=g\left(\sum_j\delta_{\delta_{r_j}(J^{-1}1)}(J^{-1}2),4\right).$$

Masks 1, 2, 4 here are the first three coordinate vectors. The two nested differences per operand and one final scalar read give $\tau=0$ on $E$ and $1$ on $U$ in both ranks. In $U$ just one triple contains all three positions. This costs $2n$ more turns, plus combination and readout, with **no further root contact**. Both possible gated acceptances are produced. An external choice of the commissioned type still needs a real reference. The test attests a type among two candidates, not an individual machine. At $x=y=0$ the product alone requires one common symbol for both types, so one extra bit is sharp for identification at that cut.

| Intervention | Observed outcome on both ranks |
|---|---|
| Honest $(17,2)$ and honest second use | 0 then 0 on E, 12 then 12 on U. The first computed result drives the second normalized through-input. |
| Zero product and deletion of a source or a return | Honest zero passes. Either omission fails despite identical zero data. |
| Deletion of the silent local product calculation on one lane | Passes. All required root contacts occurred. Literal execution of that arithmetic expression is unobservable. |
| Swap of two mutually hitting words | Every root changes and the product stays right. Full differences reject. |
| Alias, decoy destination, early reversal | Rejected even where the product alone is right. |
| Replay while the settings differ | Every root still changes, yet equality rejects. |
| Earlier pulse when the setting repeats, or current word synthesized elsewhere | Passes. A replay or fabrication allowed at this point breaks provenance. |
| Three identical writes, or moving both the roots and their readers | Passes. Multiplicity and external identity are outside the observation. |

For example the six-root $E$ call expects $35,54,21,44,26,57$. Swap 35 and 57. Both new contacts are effective and all six original operands are recovered. Only the two observed changes at those positions expose the wrong assignment. For the aged control the first position expects 23 but gets an earlier 3. Both are odd, so both hit root 1. Returning to the old setting hides the substitution. The native wrap control directly reuses the older setting to model the collision. The [complete schedule check](evidence/pu-cross.txt) separately verifies all disjoint rows and the first wrap at calls 11 and 32 for the maximal full-rank schedules.

These are 34 scenarios at each rank. Including positive controls, negative controls, reversals and the type query, the generated harnesses have 13,836 and 19,168 occurrences of `turn`. Those are source counts for whole test files. The compiler uses total F18, including zero and generated actors, with no positive-only restriction. It evaluates expressions with shared register versions. It neither monitors an independent machine nor executes an autonomous scheduler. The [formal reductions](pulse/Root.lean) prove the turn differences, recovery, product, undo and silent-letter obstruction. [Pulse.lean](pulse/Pulse.lean) proves singleton selection including old and absent alternatives, static-offset cancellation and the finite averaging lemmas. The reduction by coverage, matching, pricing and causal assumptions remains explicit mathematics.

## 2 · Peer checks

### Observer 40

[The original rooted write](https://github.com/WILLxORxBILLY/obelisk-everything/blob/225f074c895d445101ffad6134aeb665300441fb/new/observer-composition/REPORT-40.md) gives $F D_a H b$. Its pooled signature prices assume one route through the panel. For each original input separately we exchange two sources with equal bits in $b$. Then $Hb=b$ exactly. Recalculation gives each of the published three and four answers in both frames. An adaptive choice per call defeats reuse of the old path certificate. This is consistent with that theorem's fixed-path hypothesis. Our change costs an expanded read at the same occupied roots and avoids using a single unknown route on two different calls.

### Blueprint 18

The [indexed snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/tree/02842cd1628581b524b43c5e41eeb333a73cd187/new/blueprint-quadratic) has no `REPORT-18.md` at that path despite the README link. The [completed release and paired calls](REPORT-53.md) are audited separately. The cross-check here uses its [service](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02842cd1628581b524b43c5e41eeb333a73cd187/new/blueprint-quadratic/service.py), [rack](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02842cd1628581b524b43c5e41eeb333a73cd187/new/blueprint-quadratic/rack.py), [conditional-noise proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02842cd1628581b524b43c5e41eeb333a73cd187/new/blueprint-quadratic/noise/README.md) and original [two logs](pulse/peer).

We reissue all **218** clean and noisy twin requests with a newly evaluated rooted transaction for each scalar. The diagnostic reader sees the computed product. The acquisition interface would receive only admission and the gated scalar $z^t\widehat M_xy$. No hidden factor is a query input. [Ledger](pulse/bridge.jsonl) fields in order are the Blueprint source digest, our program digest, fixture, $x,y,z$, raw scalar, recorded downstream bit and number of turn expressions. The original downstream errors are compared after reconstructing the underlying truth. This checks the transcript response by response. It does not rerun the adaptive decoder. The other 1,080 walk and 433 stochastic answers are independently checked numerically against the occupied frame with no claim of native reissue.

| Per frame | Clean requests | Coded requests | Recorded coded flips | Rooted turn expressions per scalar |
|---|---:|---:|---:|---:|
| 6 | 6 | 21 | 3 | 624 |
| 8 | 17 | 65 | 9 | 848 |

These counts include the rooted body, its held references and explicit reverse turns, excluding the optional type check. They omit mounting, charge for storing versions, code generation, issuing the operation, scalar comparisons and combining expressions. [E6](pulse/E6Call.obl) · [U6](pulse/U6Call.obl) · [E8](pulse/E8Call.obl) · [U8](pulse/U8Call.obl).

Blueprint's expected $O((n^2+\log(1/\delta))/(1-2p)^2)$ scalar count assumes one installed frame and a conditional error bound on every requested scalar. A physical refusal is not one of those noisy bits. In a machine that always returns a bit with conditional false value probability bounded by $\epsilon_{\rm path}$ before an independent or conditionally bounded downstream error $p$, a safe upper bound is $\epsilon_{\rm path}+(1-\epsilon_{\rm path})p$. This follows by splitting on correctness before readout. Only if this is below one half and the other hypotheses hold can one substitute it in that result. Under full-word checking a physically wrong but identical pulse leaves the value correct, so even a zero numerical error rate need not certify a single physical source. No noise theorem guarantees that a rejected or withheld call will be retried successfully.

### OBL 17.5

[The sharp audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc/new/fork-beal/after/reuse/SHARP.md) concerns a stable symmetric calibrated cubic with unit. The quotient count bounds the good selector fraction by $7/16$. A bad selector has alternating defect of rank at least two, so at least $3/4$ of uniformly independent targets expose it. The product is $27/64$. Independently, we enumerate all 1,024 rank-six tensors and all 4,096 input pairs each. The direct count equals the rank formula $\sum_x(64-2^{6-\operatorname{rank}D_x})$ in every instance.

| Ordered discrepancies | 0 | 1,728 | 2,208 | 3,120 |
|---|---:|---:|---:|---:|
| Number of forms | 32 | 320 | 480 | 192 |

This reproduces the sharp minimum at six. The all-rank centre decomposition and collision bound are the peer result. Historical substitution is a different fault. Even a correct Boolean product can accept a forged delivery with probability one under responsive copying. Conversely, the rooted construction derives the correct frame product on accepted calls within its installation contract without random algebra tests.

## 3 · Combined guarantee

For a promised frame on held roots with admissible transfers, each accepted scalar is exactly the scalar of that frame. If the frame may change between calls, the optional type check plus a fixed commissioning bit excludes the other twin on the current use. This composes with stable-frame scalar learning on a stream of accepted calls when service and the downstream error bounds also hold. If the commissioning bit is inferred only on the first call, the conclusion is relative to that call. For an adaptive sequence of at most $N$ calls under the private-setting contract in 51, the chance of any falsely accepted substitution is at most $1-(1-\epsilon_d)^N$ by conditioning on the prefix. For a random finite number with conditional protection on every attempted call the bound $\epsilon_d\,\mathbb E N$ follows by summing over attempted calls. Neither converts an exact value into an absolute physical receipt.

The source obligations are unchanged from the [full premise ledger](APERTURE-LEDGER.md). F12 prices access, F14–17 determine which distinctions survive the chosen observation, F18 implements the word and F19–22 allow rewrites and continuations. A continuation test earns evidence only on that actual cut. At a finite interface, a terminal service claim still needs the exclusion of every reachable unpaid cycle and dead end from [49](REPORT-49.md). Successful evaluation of any of the files supplies no such environmental guarantee.
