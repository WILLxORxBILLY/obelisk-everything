# Native controls · Ordered calls and a live exterior code

[Plane](Plane.obl) · [Rank four](RankFour.obl) · [Complete products](Products.obl) · [Replay](check.py) · [Receipt](check.log)

## 1. Exact minimum on an effective plane

Use $a=(1,0),b=(0,1),c=(1,1)$ with alternating form $B(a,b)=1$. On a hit, native `produce` applies the XOR of actor and target. On a miss it returns zero, which absorbs the rest of a word. A complete effect includes every failure. Actor sequences are chronological. Start at $c$ and require exactly three effective calls. This supplied start makes two choices legal at each step. The actual call bit 0 goes around $a\to b\to c\to a$, and 1 uses the opposite direction. Each edge uniquely determines its actor, given by the difference. No historical actor is supplied again.

Each stage in [Plane.obl](Plane.obl) consumes only the preceding packed state, a public constant and its own new call. The three external bits `u,v,w` vary independently. There is one column per bit across the eight test rows. Every register, hit and output is computed within the native expression network. No additional case column contains a label for the history. The independent literal `produce` calls below the postconditions test the operation on every start, including failed paths. They have no outgoing wire to the deployed code.

| Input | Actors | After 1 | After 2 | After 3 | Images of $(a,b,c)$ |
|---|---|---|---|---|---|
| 000 | bca | 1 | 01 | 110 | $0,0,c$ |
| 001 | bcc | 1 | 01 | 101 | $0,0,a$ |
| 010 | bbb | 1 | 10 | 001 | $c,0,a$ |
| 011 | bba | 1 | 10 | 011 | $0,0,b$ |
| 100 | aab | 0 | 11 | 100 | $0,0,a$ |
| 101 | aaa | 0 | 11 | 000 | $0,c,b$ |
| 110 | acc | 0 | 00 | 010 | $0,0,b$ |
| 111 | acb | 0 | 00 | 111 | $0,0,c$ |

This realizes the [Relational Origin 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) collision $aab\sim bcc$. In this plane lengths one and two have distinct full effects within the effective menu. At three the two words have exactly the same domain, successes and displacement. Even arbitrary before-and-after feasibility probes of [Observer 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef/new/observer-composition/REPORT-18.md) cannot recover the spelling. The claim that three is first is specific to this menu. In rank four a silent pair already permits a swap.

**Construction.** Let $X_i$ be the current target and $\pi(x,y)=x+y$ mod 2. After the first operation the one-bit code is $r_1=1+u=u+\pi(X_1)$. On later steps add the parity of the actual actor. Thus $r_i=u+\pi(X_i)$ throughout. This identity proves an invariant. It does not make the old input $u$ accessible. The code must implement the recurrence.

* After two steps `q2` signals that the target returned to $c$, exactly when the first two actors agree. Otherwise the pair of coordinates is $(1+r_2,r_2)$. Therefore `q2,r2` suffice to run the third step.
* At three, `q3` detects a pure spelling by requiring a repeated pair and the same final actor. For a mixed triple store the target with `r3`. The otherwise unused target code 00 marks a pure spelling. In that case the target is $(r_3,1+r_3)$. The final packed state is `s,t,r3`. It determines the complete graph. A pure spelling adds its non-$c$ image as another admitted start and sends it to $c$.
* The decoder reads that packed state alone and reconstructs all three supplied bits, the two preceding packed states, and all six ordered actor coordinates. Its formulas use `other`, `change` and `branch`. The printed chart is an audit of this decoder. There is no live table lookup by row number.

**Optimality.** At a known layer $i$ there are $2^i$ distinct ordered prefixes. All are extendible, so merging two distinct prefixes would lose their distinction after a common suffix of directions. The packed sizes 0, 1, 2, 3 bits attain the bounds. The final eight histories occupy five effects, of sizes $2,2,2,1,1$. Given the full effect and length, a one-bit exterior register is necessary and sufficient. Storing a separate three-bit effect label plus that one bit would cost four bits. The joint encoding saves precisely one. No input log or side digit is used for undo. The phase is supplied by straight-line placement. A single code with unknown depth and an obligation to recover depth would require $1+2+4+8=15$ distinct states, or four packed bits.

The forward section has 24 `other`, 14 `change` and 6 `branch` tokens. The inverse section through the recovered actors has 15, 1 and 8 respectively. These source counts include checks performed during the step, and exclude postconditions and audit calls. They are not gate-minimality claims. Since the native evaluator evaluates named readings on a declared finite domain, it may retain diagnostic columns throughout a run. The width claims measure the live cut of a straight-line circuit under the stated input and observation contract. They do not measure evaluator heap or prove that the dictionary provides a mutable session or an autonomous selector.

## 2. A full-rank example with four calls

[RankFour.obl](RankFour.obl) uses matched basis pairs $(a,b),(d,e)$ represented by $1,2,4,8$ and the schedule
$$
 (a+u b),\ b,\ (a+d+w b),\ e.
$$
The first and third actual actors are supplied through profile cases. Native comparisons read $u,w$ at their respective steps. The fixed $b,e$ positions are public, and the constant is read from a separate fixed public case. All four words span rank four. On this interface a word is effective if **some** initial profile survives. No common valid starting profile for all four words is assumed.

The first two boundaries store $u$ and then $1+u$. The third computes $g=u+w$ and $r_3=1+w$ from that boundary and the new actor. The fourth consumes those two bits to yield $(g,h)$ with $h=w$. The native inverse recovers the previous bits and both varying actor readings. On all 15 possible starts [Products.obl](Products.obl) directly applies four nested `produce` operations per word, then compares against a separating basis. Equal choices give just $10\mapsto4$, opposite choices just $2\mapsto14$. Every other target fails. The equality within each pair, and the failure of equality across the pairs, therefore hold for the full partial maps.

Widths 1, 1, 2, 2 attain the known-phase prefix minima. Each final effect has two preimages in this menu, so one extra bit conditional on the supplied effect is sharp. The full rank-four unrestricted alphabet admits other preimages. If the actual target is fixed initially to 10 and misses are disallowed, restrict to the matching pair. Both histories are still possible, require one bit, and have the same final effect. The crossed pair addresses a separate start at 2. No operation can use an incompatible path as a legal continuation of an already fixed target. Returning the initial target for either of these complete four-call paths needs no extra bit because the effect isolates it.

## 3. Verification

Run `python3 -B check.py /path/to/dec21-replay` here. The argument contains `target/debug/obelisk-lang` and `olean/ForceDictionary.olean`. Use Lean 4.36 on PATH. Individual programs run with `obelisk-lang run Plane.obl` and analogously for the others. The checker regenerates all three JSON receipts and independently audits all eight plane histories and sixty rank-four start-word pairs. It checks source dependencies at the cuts. It then overwrites the incoming register in two **temporary test copies** with a constant and requires the native positive checks to fail. All production and decoding operations are already executable in the saved `.obl` files.

The original recovered compiler asks for a missing `StandardComplexity` module. [cert](cert) includes its byte-exact raw sources, stderr, adjusted Lean files with only the unused import removed, and the resulting axiom logs. The replay checks the common diagnostic prefix because local search paths vary. There are 53 native judgments including eight refutations. The 64 adjusted Lean axiom checks include model and profile declarations. Many judgments certify the finite computed tables. These are not machine proofs of the compiler or general allocation theorem.
