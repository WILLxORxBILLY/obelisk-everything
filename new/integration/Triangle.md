# Three positive histories recover their own common order

## 1. What is forced

**The positive product of two targets supplies exactly the third history needed to align their separate records.** This first assertion holds on any binary alternating table. The lower bound below concerns a particular family.

Let x and y compare positively. Prepare x, y and their product x+y. Let the same unknown chronological word of named turns act on each. Retain three lists, each containing only the actor names that fired on that target, in order. No entry tells whether it coincided with any other. Recover the joint list of all commands firing on x or y, counting a shared occurrence once.

**Decoder.** Take the name at the head of at least two nonempty lists. Emit it once and remove one copy from each list headed by it. Repeat until empty.

**Proof.** Every turn is linear, so the third current target remains the sum of the first two. A command has firing pattern 000, 101, 011 or 110. Zero leaves all three fixed. The first reported command therefore heads exactly two lists. In fact the third cannot also start with that name. Until its own first firing, its state stays fixed and the missed actor remains silent to it. Delete the two heads and repeat. The argument includes consecutive repetitions of a name. It assumes neither time stamps nor a bound on silent gaps.

[Triangle.lean](Triangle.lean) proves uniqueness by a more general local overlap condition. Whenever two candidate next reported commands are possible in the same state, some one list reports both candidates. Equality of that list forces the names to agree. The all-silent case must fix the relevant state. The Lean specialization assumes the third firing test is the XOR of the first two. Linearity supplies this premise here.

**Application.** Use the [duplicated tree](Listening.md) on m sites, m divisible by four and at least eight. Over all finite seed words, conditional on the same one-probe answers, the minimum number of fixed old positive targets needed for full response equality is

| Retained information | Minimum |
|---|---:|
| One ordered actor name per joint positive event | 2 |
| A separate list of fired names per target, without matching events | 3 |
| Only old profile readings, even after every command | Impossible in the eight-site example |

Choose any adjacent seed edges x,y. Their shared site is an odd membership class. One positive product prepares the third target. Decode and apply the one-site monitor in [Listening](Listening.md). No arbitrary new comparison column has been inserted. This proves the upper bound, with a decoder that works for any length.

## 2. What is supplied

The cases are words on a fixed table. The desired answer is Z, with equality under every one-probe test as a promise on compared histories. The program recovering the extra bit needs no such tests to run. Each list can be read from a retained ordered positive construction when its original target, actor role and successive products can be identified. A record of everything that *could* be made need not say which tree was used. The common word is a hypothesis. Three independently chosen words need not satisfy the head rule. Distinct names with equal profiles remain distinct here.

For the eight-name menu A through H of [Listening](Listening.md), the following two cases have identical command counts.

| word | A fires | E fires | produce(A,E) fires | site 1 bit |
|---|---|---|---|---:|
| ABEFGHEFHGCDGHEFHGDC | EFGGGG | AB | ABEFGGGG | 0 |
| EFABGHEEHGCDGHFFHGDC | EFGGGG | AB | EFABGGGG | 1 |

Their difference on all 256 columns is the nonzero wedge. In particular appending any common suffix leaves the gap unchanged and preserves equality of the two separate lists. On these cases even the full ordered positive trees of A and E alone collide. For the third target the **first positive product**, compared with E, gives 0 and 1 respectively. Its endpoint again fails.

[Native execution](Triangle.obl) builds the positive products and checks all 24 endpoint readings. The constant record leaves both answers with least false 0 and least true 1. The first reading alone forces the answer at both values with no paid Boolean product. [Generator and checker](triangle.py) verifies the word-to-list step, equality of multisets, all columns, and the transferred counterexample on all 672 intersecting pairs of attainable formal lifts. [Receipt](logs/triangle.json) · [individual reversals](logs/triangle.txt).

## 3. The minimum repair

Here is the general lower bound for separate records. With at most two targets, identical or disjoint pairs fail even with joint observation by the even-class argument. It remains to defeat **every** intersecting pair, on **every** tree in the family.

Extend the duplicate edge to a connected subtree on four sites. Relabel it so E=F=13, A=12. Its remaining edge B has only the three possibilities below, up to relabelling. For targets A and E the two words u,v have equal separate lists. Let h=E+F. Write d for the tree lift of the four sites. The response of u followed by reversed v is d∧h.

| B | u | v | A list | E list | d |
|---|---|---|---|---|---|
| 34 | ABEF | EFAB | EF | AB | A+B |
| 14 | AEBFE | EFAEB | EFE | AEB | A+B+E |
| 24 | ABEFA | BEFABEF | BEFA | ABEF | B+E |

[Four.lean](Four.lean) checks both list equalities and every local input column by kernel reduction. [Independent arithmetic](localfour.py) computes the rows and tree lifts from the edge sets. These equalities apply in the whole tree since the commands inspect only the four named coordinates. The four-site d need not be globally silent.

Append reversed v to both u and v. The two histories now act respectively by d∧h and zero. Their separate lists still coincide because the two target profiles at the join were equal. Both target profiles are restored. Pair up the remaining m−4 sites. For each pair apply the routed EF versus EE construction from [Listening](Listening.md). The central steps miss both targets since both members of the matched pair are outside them. The resulting words still have identical separate lists.

The new terms sum to (r+d)∧h, where r lifts all sites. The diagonal contributions cancel because (m−4)/2 is even. Cross terms with d∧h vanish by disjointness and silence of h. Hence the two final responses are r∧h and zero. This gives precisely the nonzero invisible difference. Finally prepend a common tree word carrying any given intersecting target pair to 12,13 in projection. The wedge is central and unaffected. Any changes of lift by h leave all old firing decisions unchanged. This concludes the lower bound.

Thus a single extra positive **target history** repairs two intersecting histories in this cost model. The proof does not require the three moving targets to be compared to one another during the run. It gives no incentive or mechanism compelling the word to be performed.

## 4. The next irreducible reduction

Remove the one-probe promise. How many fixed positive histories, read separately, determine **all** of Z on every seed word? The triangle recovers events touching its three sites. A command disjoint from the triple may still alter the full response. Inserting such a command after a routing prefix defeats this triangle for the unconditional question. For the conditional question with many duplicated edges, determine whether one can also recover the wedges between independent twin differences.

### Bounds without the promise

On eight sites the least number for the unconditional problem is **six or seven**. Here the complete independent lists are available and the targets can be any fixed positive lifts. Each list records the named seed that fired, with its multiplicity and order.

**Five always fail.** Make a simple graph with one edge per distinct target pair. If two sites have the same incidence vector, a common permutation can bring them to the ends of a seed edge. Inserting that command changes the response (it is a nonidentity invertible turn following an invertible prefix) and misses every target. Thus there is at most one isolated vertex and no component of size two. With at most five edges there must be at least three components. The only possibility is a singleton, a three-site path and a four-site tree. Route the path and the singleton onto the four-site neighborhood above, with the two path edges going to A,E. The two local words u,v collide on the path. The entire remaining tree is disjoint and sees neither word. Their nonzero local relative response already suffices because the one-probe promise has been dropped.

**Seven suffice.** Take all pairs through one site. After any prefix the bank remains a star. Every actor fires somewhere. Any two actors meeting in one site fire together on some target. Indeed for edges ij,ik the star either contains jk (if centered at j or k) or has an edge from i to a site outside the triple (if centered at i or outside).

Suppose nonempty words have identical separate lists and the first starts with a. In the second word locate the first a, which must exist. All preceding letters must be silent on every initial target seeing a, since each of those lists begins with a. Those targets are consequently still in their initial states throughout that prefix. No preceding letter can meet a positively, by the star property at the start. Thus a commutes with the entire prefix, including on arbitrary extensions. Moving it to the front preserves the separate lists. On targets seeing a, the preceding letters remain silent since their comparisons with a vanish. On all other targets a stays silent throughout the prefix. Strip the common initial a and repeat on the transported star. The empty case is unique since no letter is globally silent. Hence the words agree up to silent commutations, which suffices for equality of Z. The upper proof works for any such tree size.

The remaining six-target case is a finite choice of graphs with unbounded word lengths. A size-three path component and an isolated vertex already rule out a candidate by the same local test.
