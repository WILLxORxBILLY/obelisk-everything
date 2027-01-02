# How much extra work can hide the opening?

[Local checker](triple.py) · [Lean](formal/Triple.lean) · [All 24 identities](evidence/triples.log) · [Native programs](controls) · [Graph histories](shortest.py) · [Output](evidence/shortest.log)

## The ordered-grade theorem

Use any finite independent roster over the binary field, with a fixed alternating bilinear comparison. An effective hit on positive ij adds grade i into position j. The **candidate explanations** of a terminal roster are all finite strings of such hits from a fixed initial roster. This is an upper envelope over possible laws. It gives the criterion for inference when a recipient cannot rely on any further restriction. Each individual finite word can occur under some refinement allowing its prefixes. We make no claim that every history is feasible together.

Let the terminal ordered grades differ from the launch. Let d be their minimum hit count. Test whether the **unordered pair of the first effective hit** is constant over explanations of length at most $d+s$. Count actual effective writes including any later undone. Suppose there are at least two distinct positive unordered pairs at launch. The following are the exact first values of s at which that test fails.

| Endpoint | First failure |
|---|---:|
| Two shortest histories already disagree on their opening pair | 0 |
| All shortest histories agree, and a shortest history uses more than one pair | 1 |
| A shortest history stays on one pair | 2 |

The last row covers exactly the five nonidentity transformations of a live pair. With just one positive launch pair its component stays isolated, so no other first pair can ever appear. If all comparisons vanish no changed endpoint is possible. The theorem is symmetric for identifying the last pair, by reversing from the terminal roster with the corresponding condition on positive pairs there.

**Proof for mixed words.** In a shortest word no immediate repetition can occur. Its initial run on one pair alternates directions. The two live directions on grades a, b traverse a hexagon. Three alternating hits exchange the two grades. Four can be replaced by two, five by one and six by none. Thus the run has length r between one and three. Call the first arrow 01. If the first outside hit has no endpoint in common with this run it may move to the front without any loss of positivity or effect.

Otherwise name the third position 2. Write $B_{01}=1$, $B_{02}=u$, $B_{12}=v$ on the initial triple. This is the entire information needed to check every step within it. There are four charts, three run lengths and four possible final arrows 02, 20, 12 and 21. Of the 48 inputs exactly 24 give a positive final arrow. For each there is a live replacement of length at most $r+2$ starting with an arrow incident to 2 and ending at the exact same **ordered** triple. For example, when $(u,v)=(0,1)$,

~~~text
01 12         (a,b,c)  ->  (a,a+b,a+b+c)
12 01 02      (a,b,c)  ->  (a,a+b,a+b+c)
~~~

[The table](evidence/triples.log) lists u, v, the original word, its replacement and the common terminal coefficient masks in basis order 1,2,4. The proof uses finite cases. The four kernel decisions check *all* 12 inputs of each chart against positive witnesses. In coefficient coordinates x, y the pairing is

$$B(x,y)=(x_0y_1+x_1y_0)+u(x_0y_2+x_2y_0)+v(x_1y_2+x_2y_1).$$

A hit adds masks by binary disagreement. Lean checks positivity, length, changed first pair and equality of all three masks. Bilinearity transports this calculation to any surrounding roster. The other residents are never addressed. Append the original suffix, which therefore remains positive. This proves the upper bound. If all shortest words agree, the rival costs exactly one additional hit. It cannot even contain an adjacent cancellation, which would give a word shorter than d.

**Proof for a pure pair.** A single hit changes one grade. Two alternating hits change both, and three exchange them. They require at least one, two and three writes to those two positions respectively, even if other residents help. For the exchange the first changed position cannot already equal its desired output while the other still has that value. Every elementary hit preserves independence. These lower bounds attain the indicated d.

In any realization of length at most $d+1$, at most one write can go outside the pair. A single such positive write cannot be restored. So all outside grades remain fixed. Project the two changing grades to the span of their original coordinates, killing the other original grades. An outside actor now has no effect. At least d internal operations are needed even in this projection, since internal operations preserve independence of the two projected vectors. One outside actor use cannot disappear. It would introduce a nonzero outside coefficient vector in the two positions and subsequent internal operations act invertibly on this vector. This excludes even a single outside contact. Conversely an opening on any other positive pair followed by its inverse and the original word costs $d+2$. This proves the last row for **actual** first hits. The extra two-hit witness cancels, so this row makes no such assertion about the first letter remaining after cancellation.

**Sharp examples.** At E, 01 23 and 23 01 give failure at zero. At U the [seven-hit tree](controls/Seven.obl) and [eight-hit rival](controls/Rival.obl) give failure at one by the independent [diameter proof](distance/README.md). A lone E 01 and E 23 23 01 give failure at two. A readout of the complete endpoint, including any common future determined by that endpoint, cannot repair any of these collisions. An implementation can separate them by an additional retained distinction or different actual possibilities.

## Anonymous comparisons and the unique shortest explanation

Now retain just the present comparison graph with residents individually pointable but no fixed names. Both launch types are candidates. A history is written in the **terminal** drawing. Count distinct directed strings and launch type. Do not count the number of ways to align unused launch coordinates. Shortest length is a logical lower bound. An upper bound on the actual work must come from elsewhere.

**Universal loss at one extra hit.** For any nonempty shortest anonymous history replace its last hit ij by ji then ij. On the two actual grades the single hit gives $(a,a+b)$ and the replacement gives $(a+b,a)$. Every comparison with the exterior agrees after swapping the two positions. This produces a different length with exactly the same anonymous graph, even the same unordered grades. The replacement is reduced. Otherwise cancelling a repetition gives an explanation strictly shorter than the minimum. The identity applies without requiring that a physical system exchange the residents. It uses only the stipulated absence of an alignment in the evidence. It concerns the full directed history. The unordered first pair can require the different ordered-grade argument above.

**Exact domain.** For each shape v let $d(v)$ be the fewest hits needed to get there from the launch set. Count $c(v)$ by giving each root one explanation and summing $c(u)$ over every actual directed mark at v whose algebraic inverse leads to a shape u one level closer to launch. Count different marks separately even if they lead to the same shape. Each possible final hit fixes the preceding drawing, so this recurrence counts every shortest word exactly once. Every shape with $c=1$ has a unique preceding mark and a predecessor with $c=1$, except for the roots. These shapes and their forced parent edges are the **greatest** domain of shortest histories with a unique explanation against *all* minimum-length competitors. Its reversals give a reversible service retaining the reduced stack. This extremal statement allows no appeal to a private permission convention to eliminate a competing shortest word. It describes a mathematical domain, with no claim that only such histories can occur.

| Hits | Shapes | Unique | Ordered histories at unique shapes |
|---:|---:|---:|---:|
| 0 | 2 | 2 | 2 |
| 1 | 3 | 3 | 64 |
| 2 | 31 | 8 | 416 |
| 3 | 139 | 17 | 928 |
| 4 | 372 | 21 | 1,536 |
| 5 | 397 | 9 | 672 |
| 6 | 224 | 6 | 576 |
| 7 | 71 | 1 | 128 |
| 8 | 3 | 0 | 0 |
| Total | 1,242 | 67 | 4,322 |

The last column counts all labelled lifts from one ordered installation of each launch. Multiply along a unique parent path by the number of equivalent outgoing choices at each source, as in the [forest proof](Forests.md). If E alone is disclosed there are 40 unique shapes. U alone gives 53. Disclosure is real information.

**Independent recurrence.** Let $H_j(v)$ count all strings of length j to a fixed drawing with no repeated adjacent directed mark. Let A sum over all positive marks at v, evaluating its argument at the resulting shape, and let D be diagonal with the number of those marks. Start with the root indicator $H_0$. Then

$$H_1=AH_0,\qquad H_2=AH_1-DH_0,\qquad
 H_{j+1}=AH_j-(D-I)H_{j-1}\quad(j\ge2).$$

Extending a reduced word at the end overcounts the forbidden last repetition. For each shorter prefix at v every possible mark except its own last would produce such an overcount by appending that mark twice. At the empty prefix all marks count. This proof includes marks fixing the drawing. The [checker](shortest.py) agrees with the shortest recurrence on all shapes. At the seven-hit tree there is one reduced word of length seven and **150** of length eight in the same terminal frame. The [eight-hit optimization](Route.md) asks a different question. It makes the widely separated residents themselves be the opening pair and tests preservation of prior information. Neither optimization proves what actually occurred.
