# One bank, two ways to store a sign

## Address and operation contract

Represent the actual eight coordinates by little-endian bytes. Write $b$ for the alternating form with row masks $(22,41,73,134,97,146,148,104)$. F8 supplies a comparison. An addressed F18 turn by $a$ gives $T_a x=x+b(a,x)a$. A zero comparison at a gate request is recorded as refusal. An adjacent F19 letter on an ordered pair is $(a,x)\mapsto(T_a x,a)$. A silent crossing exchanges the entries. This is different from leaving a refused request in place.

We use the gate's addressed turns, plus F19 on explicit ordered subtuples of named roles. Letter 0 acts on the first two entries, 1 on the last two, chronologically left to right. Feeding the first F19 output to the target and the second to the actor implements an addressed turn with role routing. This routing is supplied by the address contract. The scripts assume the indicated calls occur, never derive when they occur. A line with fixed output sockets and no routing has a real obstruction. Every F19 letter preserves the ordered product of transvections since $T_{T_a x}T_a=T_aT_x$. A lone successful update at a fixed socket with every other socket fixed changes this product by cancellation and injectivity of $v\mapsto T_v$ on this nondegenerate space. Neither a hardwired line nor a menu banning silent F19 letters inherits our implementation.

Use the supplied E and U bases $(1,2,4,8,16,32,64,128)$ and $(14,13,11,7,16,32,64,128)$ plus one admitted seed at address 8. At seed 96 the actual installation turns (actor, target) and bank are

```text
E  10 80 82 05 26   [99, 2,  100,  8,16,67,36,128,96]
U  10 80 03 05 36   [99,13,   11,100,16,67,36,128,96]
```

The [other eight and all 270 paths](models.py) use their own pinned addresses. In the ten, write $A,B,C,D,E=36,96,67,99,100$ and $x=128$. The five actors pairwise hit, sum to zero and span a nondegenerate four-space $W$. Four outsiders are necessary for rank eight. Thus nine roles are necessary even before adding a detector. The ten use five installation hits, eight service hits with one attempted E refusal after four, then five inverse installation hits. On the 270 use the selected two-hit outsider and permute names to place the hits at A,C. In the three exceptional E layouts 191,248,255 first send 1 to 37 by 36 and reverse that after service. The original service bill is 18–28 successful writes. All counts below are incremental.

The common prefix ABCD, refusal, D gives grades $128,164,196,135,228,228,135$. Appending ABC gives $163,195,128$ and CBA gives $196,164,128$. The sign relative to grouped squares is inversion parity since distinct actors anticommute. The respective bits are 1 and 0. These are different intermediate traces. In any closed H word the actor parities must agree by the sole H dependence. If all odd, summing hit equations gives 0 from initial pairings and ten cross pairs, contradicting odd length. Hence each count is even and eight successes are necessary with four distinct initial actors.

## Why the original six places cannot be reused

Let $q(v)=|v|+\sum_{i<j}v_i v_j b(e_i,e_j)$ mod two, and $u(v)=(v,1+q(v))$. This is the positive-turn lift, not the physical sign. On a hit $u(v+w)=u(v)+u(w)$. Hence the span of the occupied lifts is unchanged by every turn or crossing, including silent swaps. Both bases have $q=1$ on each entry and the admitted nonzero seed has $q=0$. Initial lift rank is nine. Even if all nine roles are temporarily released for use, there is no dependence among them.

In the [11 carrier](../11/Crossing.md) each of six profiles is one of $a,c,a+c$ for a hitting pair. The six lifts together span at most two dimensions. With $n$ places and lift rank at least nine this forces $9\le n-6+2$, or **13**. More generally a simultaneous sublist of size $m$ and lift rank $d$ costs at least $m-d$ places above conserved rank. For independent blocks sum the deficits when the slot sets are disjoint. This reasoning covers arbitrary interleaving before the required simultaneous configuration. A pure plane action cannot be obtained by renaming six of the nine, even at a single instant.

The bound is attained with licensed initialization. Borrow two hitting outsiders $a,c$ (2,8 in E and 13,16 in U, or the first and guard after the setup below). Add two copies of each. Order the six physical roles as $a,a,c,c,c,a$. The central flip uses `011011344344` and comparison (0,5) changes from 0 to 1. Repeating restores the profiles. The full generators are those of 11. The other seven roles include the entire H gate and target. [closure.py](closure.py) checks the flip, inverse and ranks on every selected bank. This pays for the representation, with no claim of a native coupling of a physical phase into that flip. Empty zero entries alone merely move under these operations and cannot supply the copies. A signed physical realization of the colour representation is a further requirement.

## A fixed pulse for the selected observable

After each hit all the other H comparisons toggle. With four distinct first successes, two uses each of A through D and the specified refusal, the allowed positions are

```text
       1 3    2 4      5 7    6 8
base   A C    B D      B D    A C
swap    u      v        w      z
```

The second half has four remaining distinct calls. Legality follows by the same toggle rule. All four choices are free. The base word ABCDBADC has even parity and each exchange changes inversion parity once. For $d_1=A+C,d_2=B+D,p=x+A+B$ the grades at accepted cuts 2 and 6 are
$$p+u d_1+v d_2,\qquad p+d_1+d_2+z d_1+w d_2.$$
The two readings by a profile with row $(b(r,d_1),b(r,d_2))=(1,1)$ therefore XOR to the sign. This read theorem is inherited from the joint history supplement. The new question is where the answer persists.

Choose two different outsiders $r,s$ with row $(1,1)$, $b(r,s)=0$ and $b(r+s,p)=0$. They give equal readings throughout both cuts. In E turn slot 1 by 67 to make 65. In U turn slot 2 by 36 to make 47. In both use 16 at slot 4 as $s$. In grade order 160,163,196,199 the common answers are 1,0,1,0. Use exactly the same ordered socket triple **[left outsider, current target, right outsider]** twice, at 2 and 6. Each time apply

```text
000111000
```

If the answer is 0, all three pairs are silent and the three cubes exchange the ends while restoring the centre. If 1, a hit pair cycles in three crossings because $a,x,a+x$ pairwise hit. Each cube fixes its pair in grade. These cases apply in either order of the ends. Two pulses leave the ends exchanged exactly for sign 1. No branch label, sign bit, dynamic index or pre-read controls either pulse. [Sign.md](Sign.md) gives the required fixed signed repairs. On the pinned paths both pulses idle in grade for CBA, while the second exchanges for ABC.

![The pulse and its signed defect](meter.svg)

Read the left entry against a held marker $m$ with $b(m,r+s)=1$, subtracting the calibrated $b(m,r)$ by XOR. Such a marker exists by spanning and nondegeneracy and cannot be one of the ends. If it is the target, use it at its closed grade. At seed 96 use 67 in E and 13 in U. The output requires at least two distinguishable records before release, attained by the two orders. One final binary comparison suffices given calibration, and zero cannot report a nonconstant result via that interface. If the baseline is acquired rather than known, add a comparison. This is an order bit in two occupied places. The probe, control evaluation and reported output have their own costs. It does not reconstruct history.

[plan.py](plan.py) breadth-first searches ordered values of the three writable outsiders, using any current actor, retaining H and target. First discovery is minimum in this setup menu because each edge is one successful turn, and admissibility depends only on this triple and the fixed six. For the 270 banks, setup depths 1 through 5 occur **126,61,74,5,4** times. Each ten-bank example takes one. [plans.json](plans.json) includes the exact wires and echoes. [audit.py](audit.py) searches the simultaneous action on both orientations at 196 and 163, starting at the four input tuples and closing under both letters. A solution must meet these four constraints. First success at depth nine proves shortest length within fixed positive adjacent words on this triple. The exhibited pulse works for the entire fibre.

Charge two setups of length $d$ counting reversal, 18 crossings, two fixed echo sequences, final comparison and release. After delivery one conditional silent exchange of the two ends restores them if needed. For a fixed length reset on the ten, borrow D=99 temporarily on [left,right,D]. Use `0000100010001` for bit 0 and thirteen zeros for bit 1. Thus only the three 1 positions take index $1\oplus\text{output}$. The first word fixes the original ordering and the second undoes an exchange. The exact signed test covers all eight input orientations of the signs. This is paid feedback from the reported bit. If feedback is forbidden, retain the answer or invert the whole computation with its history. An invertible fixed suffix cannot collapse the two orders to one after all other values have merged. Signed service correction is separate.

## Live actor construction

Removing distinctness leaves 44 words at the same counts and refusal. Write $P$ for the current attempted actor, $y$ for the pre-turn target, $h_0,\ldots,h_4=A,\ldots,E$. If $n_j$ is the parity of earlier successful calls of type $j<4$, then
$$n_j=b(y,h_j)+b(x,h_j)+b(y,E).$$
Indeed the E term gives the parity of total successes, and comparison to $h_j$ changes for all successes except its own. For a known H request the actor indicator is $1+b(P,h_i)$. Feed
$$d=b(P,y)\sum_{i=0}^2(1+b(P,h_i))\sum_{i<j<4}n_j$$
to the meter. This is exactly the new inversions mod two. Refusal contributes zero. The formula needs no stored counts and no chronological index. It assumes the initial two-hit pattern and no successful E. Coincident actor values from another source remain indistinguishable.

Set up three outsiders $r,s,g$ of square exponent one with $b(r,s)=0$ and $b(r,g)=b(s,g)=1$. On their ordered sockets, execute three letters all of index $1+d$ mod two for **each** attempt. A zero increment gives `111`, signed identity on a hitting pair of negative squares. A unit increment gives `000`, swapping the silent pair. Either order works and the guard returns. Read by a marker as before and repeat the pulse with the reported bit to clear. There are 27 crossings including the refusal and three to clear. The dynamic control is ordinary F8, XOR and binary product on comparison bits (`compare`, `other`, `change`), then a computed `braid` index. [live.py](live.py) spells out nine comparisons per attempt including one unused target comparison, plus common one, marker and output control. This uses the live actor, a strictly different feed from cut-only observation.

All ten U/E instances use respectively zero/two setup hits on each side. At seed 96 U uses [13,11,16] at [1,2,4]. E turns slot 4 by 99 then 100, giving [8,23,2] at [3,4,1]. [online.py](online.py) verifies **113,56,101** of the 270 at minimum setup depths 0,1,2 by the same exhaustive search with this guard predicate. It checks all 44 words, inverse setup and signed equality. The equal-length code needs three letters on this triple. At lengths 0,1,2 the sets of possible actions on its initial values never contain both identity and the exchange (enumerated on every layout). Two sockets give just one letter, hence no choice at equal length. These are local minima, with no global circuit-size claim.

## Limits of a cut-only feed

For a reversible two-state memory with fixed initiation and only time and current target grade, every update is XOR by a function of that cut and grade. This remains true for arbitrarily many reads at a cut. Consider

```text
AACBBDDC   AACDDBBC   ABCABDDC   ABCDBADC   ADCADBBC   ADCBBADC
```

At each cut every grade has even multiplicity across the six. Their signs sum to one mod two. Thus **even full instantaneous grade revelation** cannot implement the 44-way sign with this two-state reversible streaming rule. Any nonconstant binary report of two states is itself a permutation. This explains the live-actor requirement for the one-bit construction above without excluding richer memories, transcript processing or interactions carrying more state. [audit.txt](audit.txt) gives the complete witness.

[decision.py](decision.py) independently confirms Entropy's cut-read values for the ten banks (same unchanged set within each tag). Split the surviving words on every available nonconstant comparison at a nondecreasing cut and require both children solvable one level lower. A pure answer leaf succeeds. For fixed panels hit every opposite-answer pair's difference set, branching exhaustively on one unmet set. These recurrences exhaust the respective strategies by their first decision. [decision.txt](decision.txt) gives witnesses. Adaptive/fixed costs for sign and chronology are 2/2 and 4/4 on the 16, then 5/6 and 6/8 on the 44. A complete fixed-length history record needs 4 or 6 bits respectively. Prediction, retention and the physical read below are distinct obligations.
