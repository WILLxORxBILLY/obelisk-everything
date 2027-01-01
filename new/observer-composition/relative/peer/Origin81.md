# 81 · How a transported relation can itself work

[80 · What survives](REPORT-80.md) · [Experiment](residual.html) · [Ledger and replay](RESIDUAL.md) · [Lean](residual/Factor.lean)

**Yes, in a specific operational sense.** The relationship can be the two current operands of an ordered product. One of them is literally the required actor. Each effective call changes only one operand. The comparison selects which one. There is no third destination, step counter, record of past commands or separate store of the transported location. The transition is expressible and there are explicit positive routes into this representation on both banks.

**The primitives do not commission that transition.** It matters which two existing roles may change, whether their present contacts are available, and which service the caller accepts. Demanding a bare X at every cut or a self-starting response to an arbitrary offer changes the result.

## Factor theorem · independent of the clique

Use F8 grades and F18. Where signs matter, assume the associative ordered lift of [73](REPORT-73.md) in which silent factors commute, comparison adds over products, and a positive call by a on y sends y to $ya$. Write L for the required transported actor. Replace the two operands $(L,X)$ by

$$ (L,R),\qquad R=L^{-1}X,\qquad X=LR.$$

On grades R is the fusion of L and X. This formula specifies an endpoint. It is **not** permission to write a silent product. The installation below uses actual positive hits. Silence of L against X is equivalent to silence against R.

Given a genuinely available effective request a on logical X, compare it against the factors. Write $l=B(a,L)$ and $r=B(a,R)$. Then $l\oplus r=1$. Write only the positive side. If it is R the new product is $L(Ra)$. If it is L, a commutes with R, so $(La)R=(LR)a$. The other factor is already fixed by its grade turn. Thus one positive write implements **both** the requested product and the common transport, with their signed orientations. Mutual silence survives. At every completed call the recipient states alone suffice to repeat the argument. The same actor undoes it for the installed involutions, since its two replies are unchanged. More general lifts require the appropriate inverse at a hit. [Lean induction](residual/Factor.lean) proves the factor law and iteration over arbitrary effective lists.

In this interface one write is minimal since X changes. If X and L must instead remain separate literal residents, a hit changing both needs two writes. A serial intermediate state then breaches the old silence by [78](REPORT-78.md). The product representation changes the **service interface**. A reader can compare with logical X by XOR of two actual replies. A caller demanding X itself as an actor must pay to expose it. The former fixed Q slot now holds L and cannot also promise the old Q. A request for a literal old wire trace cannot be satisfied by this compilation.

## Why these factors are forced in a minimal grade representation

Take the interior clique orbit of [80](REPORT-80.md). Allow any finite number of writable positions, called rails, each with a grade that is a single-valued function of the unsigned state $(P,k)$. No assumption of linear encoding. For every effective logical offer require exactly one positive rail, one write to it, and all others held. Require the resulting grades to distinguish k at fixed P. Ignore fixed offsets perpendicular to the actors, which never change. Under these hypotheses the only nonconstant rails are precisely the projections of **L and R**, once each, up to order.

Proof. Every rail follows the common turn because all nonrecipients are silent. Its subset must be invariant under closed words fixing P and k. The stabilizer from 80 acts transitively separately on the b occupied and the $c-1$ unmarked vacant positions. Indeed, any transposition in one block can be paired with a transposition in the other. Thus each subset is constant on those blocks and the singleton k. The four even choices are empty, P, all except k, and the other vacancies F. They are respectively zero, X, L, R in projection. Transport determines each throughout the orbit. On a crossing of an occupied token with the mark only X and L among these types hit. With another vacancy only X and R hit. Both kinds occur. Hence the multiplicities satisfy $n_X+n_L=n_X+n_R=1$. Using X alone forgets k. The other solution is exactly one L and one R. ∎

This is uniqueness of responses to the held actors. A purely perpendicular offset can change behavior against other probes. The actual construction fixes that ambiguity by using the literal signed L and the product equation. [Exact search](residual/verify.py) extends all 16 potential base projections on the four-actor chart, finding only 0, 5, 10 and 15. The two complementary pairs are (0,5) and (10,15). Only the latter remembers.

## A price for memory even with arbitrary signed encodings

Drop single-valuedness on $(P,k)$. Initial rails can be arbitrary signed residents. Allow redundant encodings, arbitrarily many positions and dependence on the entire path through their updates. The only changing state consists of these rails. An effective logical step must hit exactly one of them and change it by the positive right product, holding all others fixed. Demand recovery of k from current data, even if ordinary X is also supplied. A **conflict** is a logical miss that would hit at least one rail if left ungated. Count offers, regardless of whether they are issued.

**Sharp theorem.** Write c for the number of vacancies. Among the $\binom c2$ pairs of vacancy tokens at least $c-1$ pairs cause conflicts when brought together at the hub and a leaf. Each such offer actually hits two rails. At some reachable cut at least

$$\max(\lceil c/2\rceil,c-2)$$

distinct miss offers conflict. The first bound is attained by the literal L,R pair. The peak bound is attained for a decodable signed representation with a specified initial orientation. Those attainments need not coincide. With unsigned payloads alone the minimum peak is $c-1$. For the gate, $c=3$, both minima are two. **No amount of passive storage makes every logical miss physically silent.**

**Proof.** At a fixed initial vacant hub, label every position by the column of its bits across the projected rail subsets. All columns travel as tokens on effective calls, including when a given rail sees two equal bits. Any vacancy token can be brought to the hub by a six-step exchange in 80. All occupied tokens are then on leaves. Each occupied column must differ from every vacant column in exactly one bit. Thus any two different vacant columns differ in exactly two bits, by comparison with one common occupied neighbor. The same holds with the colors interchanged. A same-color offer conflicts exactly when its columns differ.

The marked column can occur on **at most two** vacancies. Otherwise choose two more identical vacancies j and t and occupied leaves i and s. Use

$$ (i\,j\,s)^2 (i\,t\,s)^2 .$$

Each block restores all rail grades. It swaps the same two occupied labels and two vacancies with identical columns. For a given rail the positive subwords of the two blocks are identical after relabeling j as t. Each subword has even letter counts because its grade returns and the clique is independent. Its central sign is unchanged by renaming involutive anticommuting letters. Hence the signs of the two blocks cancel on **every** rail. The logical signed X returns as well. The initial hub mark moved to j. This contradicts recoverability. [Lean](residual/Factor.lean) also directly checks all four possible hit patterns of i and s with both other hits zero, the signed normal form and the moved location.

At least two vacancy classes therefore occur. The fewest unequal unordered pairs is $1(c-1)$ by merging parts and then minimizing the two-part product. A smallest class has size at most $\lfloor c/2\rfloor$ and at most two. Put a token of that class at the hub. Every vacancy outside that class is a conflicting leaf. This proves the two lower bounds. In the unsigned version, if every class has size at least two, swap the mark with a classmate and also swap two members of another class. This even vacancy permutation with occupied identity is possible by 80. All columns and the signed logical X return and the mark differs. Thus some singleton is necessary, giving peak $c-1$. The literal factor pair splits vacancies as $1+(c-1)$, and all occupied columns coincide. It attains both unsigned bounds.

**Why signs can reduce the peak.** Choose a second initial vacancy v distinct from the mark u. In the signed actor algebra set $a_0=1$ and

$$D(u,v)=(-1)^{[u\ne0]}a_u a_v,\qquad S=D^{-1} X.$$

Its grade selects exactly the pair. $D(v,u)=-D(u,v)$. In a hit the hub and a leaf of opposite colors exchange, moving at most one selected vacancy. If the first moves between 0 and i, right multiplication by $a_i$ anticommutes past the other leaf and flips the prefactor. If the second moves, it simply appends or cancels $a_i$. If neither moves, D is silent. Thus the **signed** factor tracks the ordered pair exactly. Its two places are read from the grade and their order from the sign relative to the fixed actors. With $(D,S)$ the same one-write theorem applies. Vacancy classes have sizes 2 and $c-2$, giving peak $\max(c-2,2)$, equal to the lower bound for the odd c here. This proves sharpness in the stated initialized model. It uses an initial companion choice and signed access. D need not be the acting L. In particular S has subset size $b+2$, so the fixed clique cannot install it by turning the original X alone. This example is a resource separation, **not an extra port for the gate**. [Checks through ten leaves](evidence/rs-pressure.txt) cover the two-exchange obstruction and the signed ordered-pair update.

## Arbitrary offers need a decision

For the actual two factors, a miss may give 00 or 11. Under the contract “reject a miss without changing either operand”, the necessary enables are

$$ d=l r,\qquad e_L=l\oplus d,\qquad e_R=r\oplus d.$$

All four rows occur for each actor in the orbit. One shared `change` plus `other` suffices. Zero multiplications in an XOR and constant circuit give only affine outputs. The first enable has odd parity across the four rows, proving the matching bound. This is a Boolean circuit price assuming the two current comparisons can be jointly used. An executor, an atomic read or stable contacts, and rights to route the result remain additional. A promised effective offer needs no such guard. A different contract insisting on transport by **every** offered turn including logical misses would move both factors on 11 at grade level. That service cannot be performed by one serial positive write on those factors. The sign actually fails on the installed involutions. Since $aR=-Ra$, the unguarded product is $(La)(Ra)=-LRa^2=-X$. At the packed mirror offer A, both native fixtures verify unchanged product grade and **opposite** sign. No missed request here produces a receipt by itself.

## Enter and leave without a silent assignment

Use the installed fixed actors. With k held by L, X and R occupy disjoint subsets P and $F=P^c\setminus\{k\}$ of sizes b and $m-b$. Their perpendicular parts agree. One can change the X position to R, or back, by positive calls from the clique **iff $b=m/2$**. Necessity is preservation of weight. For sufficiency exchange the two colors on every position except k by visiting each differing leaf once, alternating colors starting opposite the hub. With a marked hub there are equal numbers of both kinds of leaves. With a marked leaf there is one more opposite the hub. This yields exactly $m-[k\ne0]$ writes, minimal since every differing leaf must change. The even b in this case is at least two. Swapping the first and third choices, which have the same color, toggles sign while retaining every hit. Selecting one order uses the specified actor menu and signed convention. The theorem for a general clique presupposes knowledge of the desired central orientation.

At four actors the actual signed relation is $a_1a_2a_3a_4=-Q$ on **all 256** original representative assignments for each bank. For exposure the required right factor is L. In the product omitting leaf k, moving $a_k$ through the later letters to cancel it gives required inversion parity $1\oplus(k\bmod 2)$ with k numbered 0 through 4. For packing use the inverse order, reversing that parity when k is a leaf, since $(Q a_k)^2=-1$. This needs no fresh sign reading. The choice of route among allowed actors remains a supplied operation.

![Paid entry, four effective calls and exposure](evidence/rs-route.svg)

### The actual mirror and the lower bound with every role usable

On E with positive starting representatives, `ABCD[Q]` leaves $X=+228,L=-100$. Pay `DABC` into the old X role, making $R=-128$. Then

| Offered | Recipient | L | R | Ordered logical X |
|---|---|---:|---:|---:|
| D | L | −7 | −128 | −135 |
| C | R | −7 | +195 | −196 |
| B | R | −7 | −163 | +164 |
| A | R | −7 | −135 | +128 |

At this point L is an actual working value at the old Q role. The fixture can use it on D and restore D by four forward hits. `CBA` into R exposes +128 while retaining −7. A separate D hit into L resets it to −100. This last step relinquishes the continuing actor. It is reversible with the specified command and cannot silently erase the trit under one common bijection. Reverse the actual route before reset to undo the excursion.

Even allowing every positive write between the ten residents of 73 with spectators restored at each interface, **pack costs four, exposure costs three for a leaf or four for the hub, exposure with reset costs four** on the gate. Here is a lower bound. The old and desired X-position grades are distinct and mutually silent. A single positive write makes the old and new positive, so at least two writes into that position are needed. In at most three steps no other role could both change and return. Lift grades to $(v,1+q(v))$ for a quadratic refinement as in [75](REPORT-75.md). Positive writes add lifts. The nine other lifted columns are independent at the entry and packed terminal cuts, verified by exhaustive subset sums. The attaining paths therefore give the unique required combination, namely all four actors or all except k. This rules out any shorter spectator-restoring path.

If k is a leaf and reset is also required, a three-step proposal must write twice into R and once into L. The sole change in L adds the lift of actor k, by its known direct hit. Each addition into R thus uses a fixed other column, the old L column, or that column plus k. Independence requires cancellation of the L coefficient. With two such additions we obtain at most two fixed columns or k alone, never the required three. This also rules out interleaving. [Independent search](evidence/rs-verify.txt) exhausts all alternatives of length at most three by meeting the reachable sets from both ends. Removing W cannot improve the lower bounds and the paths do not use W.

The four-call suffix costs twelve writes including both conversions and reset. Directly tracking both literal operands instead takes four plus one to three extra writes before resetting L, if the intermediate breaches are allowed. The construction earns its keep when the continuing relationship is the service, with one write at every effective call and no breach between serialized updates. It is not a shorter way to reproduce the original gate. During conversion the intermediate products are **not** advertised as finished services. An uninterrupted literal-target or always-callable requirement would need further protection.

## Exact scope of availability

For a fixed bank, specified contacts and admissible conversions, a necessary and sufficient condition for this **literal two-factor** protocol is reachability of the required pair with the agreed spectators, followed at each reachable service cut by access to the unique positive recipient of each admissible effective actor and permission to perform that write. Include the two-input decision for arbitrary offers under the rejection contract and actual outgoing use of L where requested. Necessity follows from the factor equation with literal L and the only allowed effective update. Sufficiency follows by induction. The clique criterion and ten-role prices above make reachability concrete. Other encodings and observation contracts can differ.

Consequently the continuing expression **can be the relationship itself**. Its identity is the distinction made by lawful continuations, and the moving actor can be the operand doing the work. The countermodel and closed loops in 80 exclude deriving the working incidence from the ordinary target, the old zero, or all the static words. Supplying permission still leaves the distinction between a defined response, its conditional necessity if served, and an actual act.
