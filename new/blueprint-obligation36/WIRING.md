# 5. Actively distinguishing and reconstructing a placement

The negative example is a statement about what must happen. A different question has a constructive answer. If a program gets to order its own turns on fixed handles, can it force any independent block to reveal itself?

## 5.1. One common resident versus any split

In the hub model of §2 let there be $m\ge2$ mobile names with an unknown fixed partition. The first move is $A$ acting on name 1. Its whole block moves from $x$ to $y$. Use the current name 1 as actor on each other name in order. The hit at $j$ is exactly the bit “different block from 1”. Its own block remains at $y$. Any outside block starts at $x$ and alternates between $x$ and $a$ whenever visited. Both compare positively with $y$. Duplicate references to the same outside block therefore cause no error.

This takes exactly **$m$ attempts**, including the first turn, and $m-1$ decisive contact bits. It recovers the full centre block. Reverse the order of the same requests using inverse directions for the signed lift. The first actor is held independently. This test does not read a supplied alias flag.

**Sharp even for the weaker yes/no question.** Assume the receiver gets the actual hit bit only at each requested pair and may adapt. Follow the all-shared trace of fewer than $m$ calls. Connect the endpoints of all mobile-to-mobile commands in an auxiliary graph. Also identify all names ever paired with the hub. If there were $h>0$ hub calls this uses at most $h-1$ further connections, leaving fewer than $m-1$ total. Placing each component on a separate resident lets every hub call see exactly its expected mobile and every other call be self-silent. With no hub calls all are silent initially on every placement. The resulting nontrivial split mimics the whole adaptive branch. Thus fewer attempts cannot certify the shared case.

With **full touched old values**, the exact minimum drops to $1+\lceil(m-1)/2\rceil$. The first departure can bind only one name. Each further joint touch can introduce two more. In the excursion graph at least $m-1$ independent links are necessary. After one departure pair up untouched names for joint tests, using the initial name as partner for a leftover one. On the all-shared trace each pair must show $y,y$. This joins both names to the active block and attains the bound. Any observed discrepancy already suffices. The stronger receiver need not be physically available.

[StarE.obl](native/StarE.obl) and [StarU.obl](native/StarU.obl) run all 203 six-name placements, check both grade coordinates after undo and recover 32 possible centre masks. Core finds all five selected hit columns necessary in this bank. Rust separately tests all 46,656 placements using six labelled blocks, including unused block names.

## 5.2. Full partition without intermediate decisions

Knowing the first block leaves the other memberships unresolved. Repeating the star for each new block can cost quadratic work. A different use of the contact operation recovers every block in $O(m\log m)$ turns with no data-dependent invocation order.

The program requires a fixed route to each handle, a known common initial grade, charged writable tags held separately, matched version updates and receipt readout. The program knows the handle order, never the sharing partition. In particular the mechanism is not an answer to a world that mirrors every separate intervention.

### Two ordinary turns write a predecessor

Let $v$ be the chosen resident's current grade and $u$ the supplied tag. Both belong to one set of pairwise hot charged grades. Execute
$$r=T_v u,\qquad v'=T_r v.$$
The tag slot now holds $r$ and the resident holds $u$. When $u=v$ both turns are silent. Otherwise $r=u+v$ is hot with each, and the second turn writes $u$. The previous grade satisfies $T_u r=v$. Thus the receipt is the *actual first output*, not an interpreted name assigned afterwards.

The generator searches the two possible directions on the recovered three-grade native table. This is the unique shortest word for leaving the resident at the tag in the two-register, straight-line, fixed-direction model. A single operation either leaves the resident untouched or permutes it for a fixed tag. A third turn would swap the two grades completely. Instead a calibrated probe $t$ reads the old bit directly since
$$B(t,v)=B(T_u t,r).$$
The probe transform is known before the run. It can be implemented by XOR with the tag grade when the known comparison is positive. The program has no hidden branch on $v$. Undo uses the resident and actual written slot in reverse order. The two signed operations need inverse directions, and initial signs are then restored even though the decision used only grades.

### Eight labels and their actual price

From the supplied eight roots, [partition.py](partition.py) constructs every positive product needed for discovery, compares each candidate against the roots in the unchanged interpreter and searches those signatures for an eight-clique starting at $p_0$. There are 112 generated declarations after the initial eight and 960 scalar comparison results per chart for this discovery panel.

| Bank | Codes 0 through 7 in E coordinates | Distinct positive products held for the chosen preparations |
|---|---|---:|
| E | 1, 2, 5, 34, 69, 176, 216, 94 | 12 |
| U | 14, 11, 32, 128, 10, 29, 124, 232 | 11 |

Eight is maximal here. Nine pairwise hot vectors have Gram matrix with zero diagonal and ones elsewhere, of rank eight with only the all-ones dependency possible in eight dimensions. But the charge of the sum would be $9+\binom92=1\bmod2$, impossible for zero. The eight displayed vertices are independent by the nonsingular eight-by-eight Gram matrix. No optimality claim is made for their preparation counts.

For each binary digit of a code take the XOR of the four clique grades where that digit is one. Call this probe $t$. Its pairing with any member of the clique gives that member's digit, since the four selected grades each contribute one except a possible self-comparison. The three masks take nine binary profile XORs with a direct computation. A mask $T_u t$ is obtained by a further XOR exactly on the set digits of the public tag label. These are comparison profiles, never generated named ports. The measured charge budget for physical tags is separate from the number of algebraic products in the fixed preparation.

### The all-size algorithm and converse

Use digits of radix eight and $p=\lceil\log_8 m\rceil$ passes. Number names $1,\ldots,m$ and use public labels $1,\ldots,m-1,0$ in this order. Each pass starts every resident at code zero and brings one fresh tag carrying the current digit for each visit. In that pass execute the two-turn operation once per name, in order. Read the receipts, undo the entire pass, then use the next digit. The last public label is zero since it never has to identify a predecessor. A single name needs no interrogation.

By induction each physical resident holds the digit of its most recent visit, or zero if unvisited. The new receipt therefore returns that predecessor digit. Across the passes each name obtains the position of the previous visit to its block, or 0 for the first. Join each positive index to its predecessor. The components are exactly the physical blocks. [Receipt.lean](lean/Receipt.lean) proves the two-turn identities under the hot-line conditions, registers carrying the latest code, sound and maximal previous occurrences and equality of the induced relation from equality of all predecessors. Passing from one digit to a complete position uses uniqueness of the ordinary positional expansion.

In the fixed visit model with one resident symbol from an alphabet of size $K$ carried between visits, no side channel, public schedule, independent receipts collected before passive cleanup and one pass in the same name order per digit, $K^p\ge m$ is necessary. Compare the $m$ possibilities where the first $m-1$ names are distinct and the last is fresh or repeats one of them. Earlier receipts are the same. The vector of symbols first encountered on the last visit must distinguish the $m$ possibilities. Restoration conveys no new readings in this contract. The construction attains the bound with $K=8$. A different mechanism allowing larger resident alphabets, extra live links or observations during reversal changes the bound.

The total forward work is $2mp$ turn attempts and at most $3mp$ scalar readings. Exact cleanup takes another $2mp$ inverse attempts. Up to $m$ writable carriers are held during a pass, plus the actual occupied residents, roots, prepared actors, probe masks and output space. The public order and the reverse sequence can be regenerated from an index and direction. A signed grade takes nine bits in the original chart. The current test supplies the fresh tag values as distinct writable initial resources even if they are equal as grades. It makes no claim that native `produce` creates independently routed bound slots. If each fresh tag must be prepared from roots, a conservative construction additionally reproduces the chosen preparation graph separately for each tag, retaining or accounting for those products and all provisioning. The hardware bill depends on installation. Resetting a grade does not erase an independently saved report.

The predecessor list takes at most $m\lceil\log_2 m\rceil$ bits. The total work is optimal in order for any protocol with bounded reply alphabet per operation and no free side channel. The number of possible partitions is the Bell number $B_m$, and $\log_2 B_m=\Theta(m\log m)$. For the lower bound, pair each of the first $\lfloor m/2\rfloor$ elements with a different member of a second equally sized set. There are already $\lfloor m/2\rfloor!$ choices. A decision tree with fixed finite branching must distinguish all leaves. The bound is for fixed rank and a complete partition as output.

### Six names, three different word lengths for the answer

The native [E](native/PartitionE.obl) and [U](native/PartitionU.obl) panels execute all 203 unlabelled placements with 12 forward and 12 inverse turns per trial. The calibrated grades, first temporal outputs and all recovered inputs are checked. The native code samples all 18 binary coordinates for the positive trial, several redundant. The following are distinct output contracts.

* **11 individual bits.** At position $i$ the possible predecessors are 0 through $i-1$. Use the low $\lceil\log_2 i\rceil$ digits. For every included digit, a first visit versus a link to a singleton at that power of two can change just that digit while all other visits stay distinct. Every such coordinate is necessary. Swift repair gives 11.
* **10 affine bits.** Pack the 11 coordinates from low to high in visit order, low digit first. Their attained XOR difference set omits 167 vectors. No two omitted vectors have an omitted XOR. The kernel of an injective-on-support linear map cannot contain a nonzero attained difference, hence can have dimension at most one. Vector 47 is omitted. XOR it into words with low bit one and drop that bit. This is linear, using four two-input XORs beyond the acquired digits. It attains 10. The native programs execute the projection and Core compiles a decoder on its record classes. Rust independently checks all pair differences. Embedding those classes in a full external address decoder is a separate storage cost.
* **8 packed bits.** There are 203 possibilities. A rank table or canonical enumeration can pack them in eight bits. This cardinality result does not make the lookup free. None of these answer lengths substitutes for the live receipts needed to undo the pass.

With the first two tag symbols intentionally equal, placements `010111` and `011000` produce identical actual returned grade expressions although their predecessor chains differ. One may see additional evidence by inspecting final physical registers through a stronger interface. These commands are a concrete negative control for the declared receiver.

Rust executes both banks for all 26,442 partitions over sizes one through nine, at both common launch signs. Larger deterministic probes through 32,769 names check that multiple digits and inverse reuse work. The pure runtime passes the placement only to the physical addressing routine. The native replay instantiates those addressing choices as versioned data paths in source. The original grammar has no runtime instruction to translate a hidden placement or a generated profile into a named port.
