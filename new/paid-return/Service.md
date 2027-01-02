# What the repaired receiver can keep alive

## 1 · What is forced

An all-history threshold for a specific asynchronous receiver. Work is counted in serialized transactions, with worst log radius loss λ≥0 per transaction. A request can bring **any** nonzero replacement x for the damaged resident. The signal is on an addressed Entropy48 ray, with alternating parity i = 0,1. Write hᵢ and lᵢ for the minimum effective high and low radius gains (including independent contact errors but before work loss), and Hᵢ for the maximum high. The exact squared values are in [service.json](data/service.json), in order h²,H²,l²,maximum low². Both parities have the same log ratio D = log(hᵢ/lᵢ).

Let S,M be background exposure as in [Windows](../observable-loop/WINDOWS.md), or both zero locally. High availability can fail at most once per K consecutive requests, i.e. failure indices are separated by at least K. There is no restriction on ordinary cap refusals. Define

    G = (log(h₀h₁) − 97λ)/2 − S
    b₀ = D + λ                  b₁ = D + 2λ
    P = 0                                      no unavailable highs
      = b₁/K                                   K even
      = max( b₁/(K+1), (b₀+b₁)/(2K) )           K odd.

**A common strictly positive radius at every cut of every legal execution exists exactly when M is finite and G ≥ P.** Initial radius is fixed in (0,1]. Equality is sustainable. The criterion is for a positive floor, not necessarily 1/8. It includes every prefix, independent gain errors and arbitrarily many damage episodes, while references remain protected. Without a progress supply it implies no service count.

For zero background the critical retentions per work unit (radius, not power) are bracketed at one part per million by exact rational powers. Greater retention helps.

| Fault spacing | Critical retention | Meaning |
|---|---:|---|
| Never | 0.988451–0.988452 | 97 paid units per worst pair of high successes |
| 2 | 1.000356–1.000357 | impossible even without decay |
| 4 | 0.994447–0.994448 | 196 units on the limiting four requests |
| 6 | 0.992458–0.992459 | 293 units on the limiting six requests |

The fault with largest repeated price can be the **less frequent** one. For odd K compare the two terms. Skipping to the next odd role wins exactly when (K−3)λ > 2D (by expanding 2K b₁ > (K+1)(b₀+b₁)). A count-only fault budget misses that alignment.

## 2 · What is supplied

### Fixed pipeline, no round counter

An installed request latch advances only on an acknowledgment from its current operation. A completion supplies the next stage, never an externally chosen instruction. Use a serial scan token at positions 0…7, decode, productive repair if indicated, and rescan. Save the original x label and q(x) on the first decode. A zero observation raises a terminal alarm outside service. The idle label at t transfers to the gain apparatus. A matching right role is two phases behind the payload, determined by a retained six-state address decremented mod six at a successful product. Initially aligned. Remake the high reference on odd roles. Try high. On absence or overflow, remake low if odd and try low. Let j record high success. Address A by original q(x), R by j. Execute A→R, R→T, A→R, read the bit by comparison to port 2 (grade 2, the second basis vector), append (x,j,new bit) and release. T maintains the previous parity. The original [Loop gate](../observable-loop/GATE.md) gives

    k' = k XOR (q(x) AND j).

Both controls and the addressed scratch return intact. The turn attempts include misses. For j=0 all three miss. A pending miss and an executed miss are grade-identical. Therefore **no next-stage function of these grades alone can enforce this trace**. We explicitly supply a one-place acknowledgment path coupling stage transition to each transaction, including refusals. No wall clock or infinite scratch schedule is read. A latch without grant can remain still forever. Progress means opportunities continue, the current operation finishes and a fresh request may be accepted. The prior seed site can request service on its root event under serialization. Exhausting the archive or stopping submission also stops the claim.

### Work ledger

One unit is an acknowledged port test, a fixed lookup, a resident turn attempt, an addressed reference product, a payload product attempt including cap and absence indication, a register selection, a 10-bit journal append, or release. Debit immediately before each operation. A successful product instantaneously multiplies the live value after that debit. All other work multiplies the live radius by a factor in [exp(−λ),1]. The high attempt on absence still spends its whole allotment. Transactions include local token transfer. No claim that their durations or physical energies agree. Background acts may attenuate between transactions, never inside an atomic cap and commit.

| Operation | Work |
|---|---:|
| d productive repairs and d+1 scans including decode | 10d+9 |
| high, then low only if needed | (1+i)(2−j) |
| two addressed controls, three attempts, output tap, append, release | 8 |
| total | 10d+17+(1+i)(2−j) |

Thus 18…51 units. The four distances have populations 1,64,134,56. Worst mandatory work before and including high plus the fixed tail is 48 or 49. A low adds 1 or 2. These costs are tight for the named serial interface. Each fresh stateless selector invocation must distinguish its full domain with a fixed linear panel before dispatch. [Selector](Selector.md) forces eight independent taps. We require a terminal invocation, one dispatch per invocation, and a distinct productive action transaction. The distance lower bound forces three such actions for some faults. The prior gate enumerates all shorter words on the fixed three-role chain for all eight inputs. Readout must distinguish the two possible T grades. The remaining fees follow from the declared interface. A cached route, direct clocked RAM write to home, changed gate encoding, fused operations, adaptive queries or parallel hardware changes this price. The arms are a logic realization of the dispatch function, not an additional scan charged again. A direct ROM equivalent can store 256 rows of actor byte, original charge and an alarm bit, 2,560 bits. Eight tap results recover x by a fixed linear map, or wire the journal to store those eight bits equivalently.

Preparation uses eight basis grades and 112 new charged grades by positive sums, one exceptional grade 6 (available algebraically as other(2,4), separately installed as an actuator), local arity witnesses as in the selector, and the retained control and comparison wiring. If a positive sum is made by a turn on a copied operand, budget a copy and a turn per new grade plus installation. A triangle for a=t can require an additional singular **passive** grade. It gets no actuator port. Retain the charged library, up to eight active register bytes for resident, controls, meter, scan, saved label, actor, and flags plus the finite token and ray addresses. For example five bits address the scan, dispatch, turn, remake and gate stages and three the phase. A journal of N slots needs 10N bits plus an append index or an external sink. Preparation and storage of real-valued rails are separate.

### Reference formation and errors

[rail.py](rail.py) is the byte-preserved peer evaluator. It uses the actual ordered signed product K on triples, with squared radius r and ideal wall. [service.py](service.py) checks all 36 phase combinations via its import, the matching output i−1 and squared gain constants 108/7 and 112/27. Use the supplied P,Q and rotations (six raw triples), 39 exact successful preparatory products, 12 further attempts including three refusals for the odd packets, and three low-reference hits. This is 54 attempts, with at most 57 distinct stored triples including inputs if every success is kept until pruning. Keep exactly six even references. Start with a supplied payload or retain a separate prepared matching stock item. Odd high and low references are products of two protected operands on demand. After setup each such fresh product and each live contact may independently have any gain factor in [199/200,201/200]. They preserve direction. Reference scratch is protected until consumed. Only the live signal pays work decay. In particular it cannot be replaced by an archived copy.

On parity i the squared multiplier at endpoint e equals the right nominal squared radius times its phase constant times e^(2+2i). The high/low ratio cancels the extra odd common nominal right factor. All low gains are below 1, and lᵢ/Hᵢ > 1/8. Successful caps and positive low fallback are exact under the stipulated model. The original 1/8 wall margin does not survive all service costs. Held references, exact phases, nondestructive refusal, reliable storage, atomic commit and exact cap tests are explicit supplies. Entropy48's moving-grid argument rules out retiring every operand under its pure product law with persistent adversarial error. For our allowed interval choose zero work loss, no background and no blocked highs to recover that obstruction. It gives no proof that six references are minimal.

## 3 · Minimum sustainable budget

Consider a consecutive block without a successful low forced by **overflow**. Its worst log increment before background is the alternating sum of log hᵢ minus 48λ or 49λ, less bᵢ for each unavailable high. These are lower bounds, and upper bounds under maximal work damage, maximal attenuation and minimal gains even if caps also force low. The log baseline differs from its length times the mean by a bounded endpoint term. Each gap between failures has at least K steps. When K is even the largest reward per step is b₁/K, attained by repeating odd failures. When K is odd, like parities require at least K+1 and unlike at least K. Split the sequence into loops on two vertices, pairing opposite crossings and leaving at most one unpaired crossing. Loops and pairs attain precisely the two displayed ratios. Thus every finite fault bill is at most length times P plus a constant, and a periodic witness attains P up to a boundary constant.

The background costs of n complete services with partial end gaps are bounded above by nS+M up to a fixed endpoint allowance by Windows. Its sharp windows simultaneously realize exposure on any finite set of sites. Assume service inputs, gains and availability can be aligned independently with those legal windows. Thus when G ≥ P and M finite, no block without overflow can lose unbounded log radius. A genuine overflow means the radius just before the test exceeds 1/Hᵢ. With no background in the fallback tail it ends above (lᵢ/Hᵢ) exp(−(9+i)λ). With background include that tail's losses in the same window as the subsequent block. Start the estimate at the last overflow or the initial radius. Partial service costs are bounded by 51λ plus bounded negative log gains and an endpoint window allowance. This proves a positive all-cut floor even at equality. An unavailable high is **not** such a reset.

Conversely, if M diverges, unbounded legal interservice exposure alone defeats a uniform floor. If G<P, choose a finite truncation of the background still violating the inequality. Align an arbitrarily long extremal block, distance-three damage on every request, minimal gains, maximum permitted loss and the extremal fault pattern. Every high yields at most the budgeted gain and a cap fallback only decreases it. The block starts at radius at most one. Its end tends to zero. This is a finite-witness obstruction. For a dense ray with per-act log toll c d^(−p), c>0, M is finite exactly for p>2. The remaining mean condition still applies.

## 4 · History and the remaining reduction

Fix N completed requests, initial bit, retained high string with r ones, and final meter, hiding intermediate receipts, damage, elapsed work and journal. For any realizable high string under zero work loss the radii can be identical for **every** damage string (fix gains, background zero and the same absence pattern). Those moves depend only on the live signal. At each selected position the difference of grade multiplicities is 135−120=15. Expanding the even and odd counts gives the **exact worst supplementary alphabet** for recovery of the original grade string at fixed high string

    (255^N + 255^(N−r) 15^r) / 2.

Indeed adding the parity counts gives 255^N and subtracting them gives the product of the imbalances. Enumerative indexing within a parity class attains the bound, with no promise of constant-time encoding. For a fixed observed opposite parity take the minus sign. The physical journal buys direct replay of discrete damage, branch and parity, not hidden continuous gain errors, unavailable versus overflow causes, physical identity or proof that a reported actuator actually executed. Authentication and crash recovery are outside this receiver. The two control paths with a skipped and a completed miss show why actual causal acknowledgment, including silent outcomes, is the remaining obligation. Removing storage stability, substituting elapsed-time loss during unrestricted waiting, or allowing corrupted references also invalidates the theorem.

### Sharp price of a silent cut

Require the exact next instruction (first, middle, last, release) from the current three grades and a supplementary record, over **all** gate prefixes and both possible initial meter bits. A bit giving only the truth of the measured conjunction does not suffice.

* With j=0, even one fixed input has the identical triple at all four cuts. Four distinct additional labels are necessary and a two-bit stage field suffices.
* With j=1, exactly two labels suffice. Entry and exit have the original R=41, internal cuts have R=46 or 218. Each half (cuts 0 and 1 versus 2 and 3) is separated internally by this R comparison. Keep the half bit. One label fails since the internal cuts agree when the first input is zero.

The lower bounds are conditional on the exact attempted word, even on misses. They are not lower bounds for obtaining only its final truth value. [controls.py](controls.py) builds all cuts and calls Swift Core and native covers with reversed controls. Counting labels assumes atomic updates of the label with acknowledgments. A fabricated advance and a faithfully acknowledged miss can have identical final grades and identical self-reported labels. No such label proves physical provenance on its own.
