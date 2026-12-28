# Can the encounter supply its own phase reference?

17 December 2026 · [Exact checker](phase.py) · [Run log](phase.txt)

**Keep this thread on the origin of the relation between the constituents.** The [earlier result](/Users/will/Developer/obelisk-v6-wt/witness-independence/REPORT.md) found 72 possible alignments. This small study asks how to obtain one from unlabeled comparisons and how much a later experiment can recover. The two sides remain distinct roles. Names can be permuted independently within them.

Three adjacent results narrow the question.

- The [overlap proof](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Orientation.md) recovers a common element from incidence. Forgetting membership after closure can restore symmetry.
- The [relative flags](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/lifting/RELATIVE-PREPARATION.md) distinguish agreement from disagreement without picking an absolute sign. A mechanism must still prepare the correlation.
- The [v7 synthesis](/Users/will/Developer/obelisk-v7/research/v7/convergence/README.md#L49) and [audit](/Users/will/Developer/obelisk-v7/research/v7/convergence/audit/README.md#L5) ask which mathematically defined operations can actually be used again. The [internal observer](/Users/will/Developer/obelisk-v6-wt/charge-observer/README.md) separates a common change of frame from acting on one participant.

## The Matching and Square Theorem

Consider two copies of the four-name inequality table. Witnesses are the eight odd subsets of the four names. The partner J complements all four bits. Each quarter-turn I has square J. A shared alignment is a pair of turns (I,K) up to simultaneous inversion. It groups the 64 pairs into 16 orbits under (I,K⁻¹).

A binary table M between the names gives the question F(x,y) = xᵀMy modulo two, by the [disagreement law](/Users/will/Developer/obelisk-v6-wt/witness-observation/input/minimum-recovery/identity/Identity.lean#L55). Call the alignment compatible if F(Ix,y) = F(x,Ky) on all witnesses. This says F is constant on each orbit. It does not require different orbits to give different answers.

**No single such table has exactly one compatible alignment.** The exhaustive distribution is below. For each of 72 candidates the checker solves 64 linear equations for the 16 entries of M and tests each solution directly. Each candidate accepts 64 tables.

| Alignments | 0 | 4 | 6 | 8 | 24 | 40 | 72 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Tables | 64,880 | 288 | 192 | 144 | 12 | 18 | 2 |

Now let the graph be the union of a perfect matching P and a two-by-two square S meeting in exactly one edge. Each such union has a unique perfect matching and a unique square. In the representative below, P is the diagonal and S occupies rows 1,2 and columns 1,3. The entries are ordinary incidence bits.

    1 0 1 0
    1 1 1 0
    0 0 1 0
    0 0 0 1

Rows 3 and 4 force their own matches, then row 1 and finally row 2. Only rows 1 and 2 have two common neighbors. Every one-edge overlap is a relabeling of this example. The union as a single table admits zero alignments. Reading its two uniquely determined parts separately admits six and eight, with exactly **one** in common. The checker tests all 24 × 36 matching/square pairs. Overlap sizes zero and two have no common alignment. Exactly 576 labeled pairs have overlap one.

![Two readings of the same seven edges](overlap.png)

There is also a direct formula. Use the matching to identify the two name sets. Let a,b be the row and column supports of S and d the all-ones vector. Then P reads x·y and S reads (a·x)(b·y). Define

    Ix = x + a + (b·x)d
    Ky = y + b + (a·y)d

All arithmetic here is binary. The supports are even and a·b = 1, so both squares add d. In the matching test either turn introduces a·y + b·x. In the square test neither changes its corresponding factor. Uniqueness follows from the finite check. Equivalently all twelve roots are of this form on one side. There are six choices of a, four choices of b intersecting it once, and simultaneously complementing a,b gives the same map. These are the only coincidences, since equal maps give the same displacement modulo d and the remaining linear functional is fixed by its values on singletons. Matching forces the transpose turn. Square compatibility forces the first displacement perpendicular to a and the second perpendicular to b. Among two-element subsets these are precisely the given supports or their complements. Complementing just one reverses both turns, leaving one alignment.

## The Three-Round Theorem

In the seven-link family, three rounds of the following local comparison rule suffice to label the swap pairs, matching and square. Two rounds cannot label the swap pairs under this rule. The bound is specific to the available messages.

Start each name with the same bit 1. At every step return the parity of the bits received from adjacent names at the previous step. With G the incidence table, this is simultaneous multiplication by G and its transpose over the binary field. Each vertex needs only its incoming bits. The initial constant is a broadcast bit at each vertex, **not** an odd witness. Neither this initialization nor a channel that can feed answers back has been derived from otherness.

![Three rounds of neighbor parity](rounds.png)

In the displayed example the answers on the left are 0111, 1011, 1001 in successive rounds, with one digit per name. On the right they are 0111, 1101, 1001. After two rounds the third and fourth left names have identical histories 11. Interchanging them preserves those records and changes which one must pair with the first name. Thus even a reader of the complete list of local histories on that side cannot identify the pairing yet, absent further data. At round three the final bit alone partitions each side into the two desired pairs. Every relabeling commutes with the update.

More precisely, let u,v,w be a name's three answers. Its membership on its own side of the square is u XOR v. Its matched partner's membership is u XOR v XOR 1 XOR w. This follows by substitution in the displayed masks. Each side has all four two-bit codes once. Matching reverses the order of the two bits between sides. Within each side, exchanging the two names with equal w complements both membership bits. Thus the comparison histories specify all three relations without giving any vertex a map of the graph. Actual routing, access to a partner and execution of a swap remain separate questions.

## The Independent Swap Theorem

**Repeated readings of P and S after independent use of a single local swap distinguish exactly the selected 16 orbits.**

Each name is identified by its two membership bits in a,b after matching. The unique permutation W reversing both bits is (1 4)(2 3) in the example. This definition uses no preferred label. It preserves each local comparison and commutes with its turn because Wa = a+d, Wb = b+d, and each input is odd. It is the product of the two local comparison flips about a+b and d+a+b. Each flip at a two-name subset exchanges those names. This is a construction of the operation as a map. Executing those flips separately on either side is the hypothesis being tested.

Let A = a·x and B = b·y. The original square reads AB. With W on the first side it reads (1+A)B and on the second A(1+B). Taking disagreements recovers B and A. For the matching write P′ = P(Wx,y). The four bits

    P, P′, A, B

are constant on the quarter-turn orbits. They separate all 16 by direct check. To see surjectivity, A and B are freely specifiable. Since W exchanges the elements in each of two pairs and x is odd, x+Wx is either a+b or d+a+b. Therefore P+P′ depends on (a+b)·y and a bit fixed by x. Varying y with B fixed can toggle this reading because d,b,a+b are independent. Finally replacing x by x+d toggles P and P′ together while keeping A and B. All 16 patterns occur.

| Available contexts, including doing nothing | Distinct answer profiles |
|---|---:|
| Original two readings | 4 |
| W only on both sides together | 6 |
| W only on one designated side | 12 |
| W independently on either side | 16 |

Six distinct binary questions occur across the four contexts. Five fixed readings are necessary and sufficient for full separation within this menu. Four stored bits suffice after processing. The exact checker also verifies that the entire group of componentwise permutations preserving both answers has eight elements and is dihedral. Its two order-four elements generate the same cyclic subgroup. Their orbits give the 16 classes, while the full group gives eight.

## What to pursue next

Can an interaction realize W separately using only locally retained comparisons and the operations already licensed by the model? Before the encounter each system can distinguish its four names, but none has a preferred role. The three-round protocol removes the need to supply the decomposition. It still uses feedback along the links, a common start, and retention. Test whether actual permitted comparisons can supply those resources. Even knowing the two swap pairs need not permit independently exchanging their members. Compare identical protocols with joint access, local access and simultaneous-only updates. The exact target is the coarsest record preserving all later permitted answers. A 16-class result must reproduce the partition, beyond getting its size right.

This is a finite calculation for one class of incidence patterns. No law forcing the seven links, the two readings, repeated preparations or independent execution has been derived. It does not establish quantum or physical realizability. The checker uses Python 3 with assertions enabled. Run **python3 -B phase.py**. The proofs here are written and computational, without a Lean replay of these new statements.
