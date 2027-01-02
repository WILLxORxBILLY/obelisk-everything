# 1 · Exactly what is a marked central sector?

There are four logically different tasks. Find the nappe **coset** in a multiplication table, choose one of its two lifts, find an installed port realizing it, and certify the original physical contributor. The first is intrinsic. The last requires source access. For the receiver of 09 the second is unnecessary, and much of the third can be done without names.

## From the actual signed word algebra

Write z for the quaternion central minus and t for the extra involution. Use integer codes $8a+4s+k$ where the last digit runs through $1,i,j,ij$ in that order, s records negation and a the nappe bit. In particular **4 is z**, 8 is t. In formulas 1 means the group unit, code 0. Work in $G=Q_8\times C_2$. In v6 NappeChoice and NappeSpinLift, the choice is a tangent action and the volume of four negative-square generators. These explicit earlier results already realize this G, including the difference between the two central operations on tangent vectors.

Here is a transport to the unmodified language. Take the four literal words
$$g_1=XI,\quad g_2=YI,\quad g_3=ZX,\quad g_4=ZY.$$
These are positive-square anticommuting generators by signed multiplication. Set $e_j=\mathrm i g_j$ (scalar imaginary unit), so the negative-square conventions match. Then
$$i=-g_3g_4,\quad j=-g_2g_4,\quad t=g_1g_2g_3g_4,\quad z=-I.$$
The first two square to z and anticommute. The volume commutes with every even word and squares to one by six exchanges. The eight even masks are distinct modulo phases since the four commutation rows have nonsingular off-diagonal-ones matrix over the binary field. Their two signs give exactly the 16 group words. [Nappe.obl](Nappe.obl) performs all 256 products and all 64 tangent conjugation comparisons. It also exhibits the four F8 hits of the total profile. The word and profile charts are explicitly aligned by the program author.

The new joint mixed-contact theorem gives the same anticommuting relations for four **disjoint** normalized parent contacts, under literal lift assumptions. Sending them to the four g's is an exact representation of those generator relations. It is faithful on their complex algebra since the sixteen monomials are distinct Pauli basis elements. This does not enact the sums of eight actual parents or implement their entire action on that larger chart. Four labelled words, four disjoint contacts and the tangent realization remain separately commissioned inputs.

## The marking theorem

Given a group table isomorphic to G, the commutator subgroup $D=\{1,z\}$ is also the set of squares. The centre has order four. These claims follow by testing i and j and squaring a quaternion. Thus
$$T=Z(G)\setminus D=\{t,zt\}$$
is characteristic. Its elements are exchanged by the automorphism fixing the quaternion factor and taking t to zt. No selector natural under all group isomorphisms can choose one. Even the full conjugation action on the four odd tangents cannot separate them. Changing the sign of the first generator fixes i,j, changes t to zt and leaves the underlying comparison matrix invariant. If a particular lift is requested, one bit of oriented convention suffices and is necessary **after locating this pair**. A source-bound orientation would be needed to identify an external choice. An ordered signed program does give its own literal lift.

For a resident promised to be a group word, form the vector of signs of commutation with the four odd generators. For mask A of even weight this is A itself, by moving each generator through all the others. In particular T is exactly 1111. Three individual sign probes suffice and are necessary without centrality, since the code is all even words and two positions leave a pair of untested bits flippable on the accepting path. Even arbitrary binary linear tests need three by the dimension of that fibre. With centrality promised one probe suffices and zero cannot. With only even commutator probes every central element is silent. This is a test for a bound word, not evidence that a separately named physical channel acts by it.

In the 09 pointed model with characters $x(i)=y(j)=a(t)=1$ vanishing on the other generators, use the sign representative
$$\Omega=b\,xxya+u\,xaaa+v\,yaaa.$$
Products here mean ordered cup products, sums multiply signs. For any central h, inserting it in the four positions with alternating signs yields
$$s_h\Omega=a(h)(b\,xxy+u\,xaa+v\,yaa)$$
because x,y vanish on the centre and three identical insertions equal one modulo two. A change of representative changes the slant by a coboundary. Thus **the full functional mark is T**. The invisible orientation bit cannot change the answer even at a nonzero mixed twist. If the flux sectors themselves can be multiplied and identified with these group elements, multiplication locates T independently of the twist. A copy of G *inside* one wall is not this physical identification.

## Blind installation theorem

Assume exactly the four central reductions are available, once each in unknown order with fixed resident addresses. The common marking of the quaternion graph subgroups is known across ports. Let S be the unknown two addresses of T. The query is one restored graph sign at one address. By [2](Loop.md) its bit is
$$Y_{dj}=1_{d\in S}r_j,\qquad r=(b,b+u,b+v,b+u+v).$$
At nonzero twist the whole panel recovers S and the three bits. At zero all six choices of S have the same complete response, at every adaptive depth. This is an exact indistinguishability even with genuine access to the sign panel. A different task, producing one address guaranteed in T at zero, is impossible too, since the intersection of all six pairs is empty. Uniform random selection gives minimax success 1/2 by averaging over pairs. Guessing the whole pair has minimax success 1/6. A common port permutation within each pair remains invisible for every twist.

For the task of returning the twist and, whenever possible, S, the exact query prices are as follows. The same numbers hold for the twist alone.

| Promises | Adaptive worst case | Fixed |
|---|---:|---:|
| Any twist | 8 | 8 |
| Nonzero | 7 | 8 |
| One known address in T, any twist, twist only | 3 | 3 |

A fixed solution tests columns 01, 02, 13, 23 in the four respective rows, where each digit is one column index. [Return.scan](Return.lean) proves injectivity with the zero exception in the kernel. Three independent signs at a known T address solve the last line and the eight possibilities require three.

**Why seven cannot handle zero.** Follow the zero path. The union of columns visited at any two addresses must have size at least three. Otherwise a weight-two word can hide at those two addresses. With at most seven visits, sorted counts must therefore be 1,2,2,2. If the singleton visits A, the other rows must be the three distinct pairs BC,BD,CD. Consider the very last test. If it is the singleton, a positive result is consistent with active rows singleton and BC, or singleton and BD, and different words AD or AC. If it is B of BC, active rows BC and singleton with word BD or BC and CD with word AB both give their first positive at this last test. This proves the adaptive lower bound even for the twist alone.

For the nonzero line [blind.py](blind.py) is an exhaustive finite proof. There are 42 cases. For each remaining set W and depth d return true if the output is constant, false if more than $2^d$ distinct outputs remain, else try each of sixteen nonconstant splits and require both children at depth d−1. Induction on depth proves completeness, including fully adaptive strategies. Fixed schedules enumerate all subsets by size until success since repeats are redundant. The replay checks both tasks and exports the [seven-call controller](nonzero.json) and [general controller](with-zero.json). Entry number $4d+j$ means row d column j. A leaf stores the two masks in that order, with zero in the first field at zero twist meaning indeterminate.

This is functional identification under a bijective installation contract. With arbitrary decoys, even four perfect looking responses may come from substituted residents. With independently permuted graph labels across ports, the common marked panel is unavailable. A complete scan still gives the unmarked weight in each row.
