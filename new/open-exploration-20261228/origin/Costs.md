# Which pairs must actually meet for the whole table to be known?

[Setting](Establish.md) · [Optimality checks](Costs.py) · [Native collision](Same.obl)

Use the same finite original items and the same direct comparisons. A positive comparison appends a fresh occurrence of the sum. Here a silent comparison appends **nothing**. All inputs persist. A produced occurrence can be used even when it has an old meaning. This last distinction matters. We count a direct original call only when *both* physical positions are from the initial list.

The only task here is a test of necessity. Take histories whose replies and named calls determine the entire initial table against all F2 tables, including the witnessed first comparison. By F8 they determine the whole present table too. Among those histories, which actual contacts are unavoidable? The task is not an instruction for an expression to acquire its table.

## Two kinds of necessity

In the actual table draw edges for positive pairs. Include the first comparison in the counts. Fix that witnessed edge throughout.

1. **Individual pairs.** Besides that witness, a particular original pair must be called directly exactly when neither endpoint has a positive neighbor outside the pair. This covers isolated edges and pairs of isolated vertices.
2. **Whole sets.** The minimum number of original calls together is one per connected component with an edge, plus one per pair of isolated vertices. Even if no particular edge in a component is singled out in advance, some edge in it must be used.

These are per-table minima over attainable certificates. A good order for one table need not be optimal for another. The replies, with no advice about their interpretation, certify the result against *all* candidate tables. One can try the specified order and on unexpected replies fall back to comparing the remaining original pairs.

**Individual necessity.** Before a direct call on the indicated pair, there can be no positive production involving either endpoint. Flipping that one bit therefore changes no other answer. The separate first witness stays true. Conversely suppose i has a positive neighbor k different from j. Call every original pair except i,j. The product i+k exists. Compare it to j and XOR the known k,j answer. This recovers i,j. All these calls after the witness can contribute independent information. If the witness itself is the target, it is already in the history by premise.

**Joint necessity.** The first positive comparison involving any original coordinate of a component must use two originals of that component. Positive products cannot cross disconnected components, by bilinearity. Without such a first act one could delete all internal edges of that component while preserving the replies, unless it contains the witness, which has already fired. Pairs of isolated vertices are covered above. Sufficiency follows from the construction below.

## Exact extra work, including calls with already forced answers

Two endpoints of a positive edge are called twins here when they agree against every third vertex. For each component with at least three vertices, use the witnessed edge if it is there. Otherwise choose an edge with non-twin endpoints if one exists. Such an edge always exists in a connected noncomplete component, by a shortest path between nonneighbors.

Let i count isolated vertices, k count components of size two, and t count larger components where the selected first edge has twin endpoints. Write m=n(n−1)/2. Among histories minimizing the number of original calls, the exact minimum number of **all** calls is

    m + t + k − 1    if i = 0 and k > 0
    m + t + k        otherwise.

With the witnessed bit included, m independent responses are needed. After the witness the candidate tables are a binary affine space of dimension m−1. Each actual response either cuts the dimension by one or is already forced. Thus the excess over m counts acts whose answer was determined in advance.

### Why the excess is necessary

At the minimum original count the only original calls are the single seed in each nontrivial component and the isolate pairs. In a larger component with twin seed u,v, its product u+v is silent against every third original. Until another positive call there, only u,v and their sum can participate positively in that component. A further positive call must use the sum and one parent, whose answer **is already forced**. Without it, flipping both u,j and v,j for some third member j would be invisible. Calls involving products from other components are unaffected. This costs at least one extra call there.

A two-vertex component can likewise supply only its sum as a produced probe until it pays at least one forced call. If an isolated vertex is present, flipping both links to it would be invisible without that payment. Two unpaid two-vertex components would make flipping all four links between them invisible. Every probe available between them uses at least one sum, so the flips cancel. Hence at most one can escape the charge, and only without isolates.

### How to attain it

Keep a basis of **actually produced items** for the formal coordinates of each block of originals learned so far. A basis concerns binary coefficient vectors, before identifying equal profiles. It allows all further calls to avoid direct original pairs, even when the profiles are linearly dependent.

* After a positive seed u,v let w=u+v. For twin endpoints, compare w with u. The answer is already 1, but it supplies a new occurrence of v. The produced pair w,v spans the two original coordinates.
* With non-twins choose a third j positive to exactly one endpoint. Compare w with j to obtain z=w+j. Compare z with the endpoint silent to j. This is positive. Its answer tells which endpoint was silent, without requiring that fact as data. The three tests including the seed determine the three original entries, and w,z and the last product span all three coordinates.
* Grow a connected block using a next vertex j adjacent to it. Test j against the whole produced basis. This invertible change of queries determines every link from j into the block. Some answer is positive, giving an item with the new coordinate. Append it to the basis.
* Omit the paid step for one two-vertex component exactly when permitted by the formula. For every pair of nontrivial components use a complete produced basis on one side against the originals on the other. At least one side has the basis. Likewise use the bases against each isolate when necessary. Test the isolated originals against one another.

The calls determining the missing entries in each block are independent. The only excess is exactly the stated number of forced acts. The [implementation](Costs.py) checks the rank and count of these certificates on all 16,384 six-item tables with a fixed witness and all smaller sizes. A separate search through four items minimizes the two costs in order on explicit banks of compatible tables. In that search equal formal supports among produced items can be merged because they have identical effects and using them costs the same. A copy at an original support is still marked as produced.

## The smallest reason a settled answer can matter

Suppose the only initial comparison is a witnessed a,b and there is one more original x. We want to avoid any other direct comparison between originals. With c=a+b the test c,x can show that a and b agree against x. Both 00 and 11 remain possible. The only positive contacts left that can help are c,a and c,b. Their answers were fixed from the first act. Performing one creates a usable copy of a parent. A test between that copy and x decides both unknown answers. The known act supplies **access**. This cost disappears if the original pair can be tested directly or a free copy is supplied.

## Same knowledge, different actual positive events

[Same.obl](Same.obl) uses the four-position path a–b–c–x. Compare a,b and b,c, making u and v. Compare either u,c or a,v. Both tests ask 1+ac, which is undetermined beforehand. Both give 1 and produce exactly the same formal coefficient vector a+b+c. Finish with the original pairs ax,bx,cx. Both histories have six independent tests including the witness. All original profiles are distinct. All positions, their ordered comparison table, the sequence of bits and even the ordered list of formal sums coincide. Only one history directly tested u,c. Keeping the operand names or the actual syntax trees of products would distinguish them. The native program checks the differing calls and the collision of the returned profiles. Subsequent identical calls preserve the collision.
