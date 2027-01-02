# A single fixed compiler can erase an encounter across every launch

[Exact checker](uniform.py) · [Stored output](uniform.log) · [The state-dependent theorem](README.md) · [The 54 cuts of Report 47](../../REPORT-47.md#where-the-reference-was-hiding)

**Three unordered pairs are necessary and sufficient to reproduce the entire six-letter service on both banks. Any star suffices.** Each leaf-to-leaf operation can be replaced by one fixed word on the star. The same words work for every actual launch and arbitrary continuations. A proposed contact can be removed even before the launch is chosen.

This is a theorem about the ordered live grades, including every auxiliary at the declared boundaries. It uses the enlarged menu of both directed F18 offers on each available pair. Interior slots can change, including the anchors. A miss costs an offer and leaves the recipient unchanged. The compiler can run by a fixed sequence of offers, with no returned comparison bit or choice of path based on a hidden input. This assumes the available operations can be issued in order. It neither forces issuance nor establishes a particular physical route. If only positive requests can be *issued* and a miss aborts, the construction does not apply.

## 1 · An input-independent identity on three slots

Use chronological pairs, actor first. A negative pair denotes the inverse orientation in the optional skew signed service of [§5](README.md#5--a-conditional-signed-extension). The unsigned result needs no lift. The skew service uses right multiplication on hits, with the actor squared equal to minus one.

Ask for offer 01 using just the pairs 02 and 12 in both directions. Allow any initial comparison graph on three independent grades which is connected or empty. The following words have **minimum worst-case length among fixed words** for that entire promise.

| Service | Fixed word | Offers |
|---|---|---:|
| Unsigned | 21 12 02 21 12 02 21 12 02 21 12 | 11 |
| Signed with inverse orientation | 21 12 02 21 12 −02 21 12 −02 −21 −12 | 11 |
| Signed forward only | 21 21 21 12 02 21 12 02 21 21 21 12 02 21 12 | 15 |

Proof by exact finite reduction. In order 01, 02, 12 the nonempty tables are 110, 101, 011 and 111. For each table maintain the three current grades as coefficients in the opening basis. Apply the ordinary binary update on a hit. For the signed version use the opening representatives themselves as ordered generators. Multiplying grade b on the right by a contributes the sign exponent

$$
\sum_i b_i a_i + \sum_{i>j}b_i a_j B_{ij}
$$

in addition to their old signs and the orientation bit. This follows by moving the smaller indices left and removing paired squares. Every current generator remains skew since a hit joins anticommuting skew factors. The checker evaluates the words on every table and every choice of initial signs. It gets the same three outputs as one direct offer, including the case of a silent target. The empty graph fixes all three under every offer. The checker also applies the inverse words.

For the lower bound search on tuples of four simultaneous output frames, one for each nonempty table. Apply the **same** offered pair in every coordinate. The start is four identity frames, the goal their direct 01 images. Each edge has a unique inverse since the actor and hit status persist on the pair. The checker grows alternating breadth-first layers from these two ends with inverse edges on the goal side. After depths l and r, the two balls meet exactly when a word of length at most l+r exists. The first intersection occurs at 11 unsigned and 15 signed forward. Positive initial signs alone suffice for the latter lower bound. The unsigned lower bound holds also for signed words permitting inverse orientation by projection. The promise matters. If 01 alone is live, both other pairs miss forever and no such implementation exists.

## 2 · Every connected permission graph on the colour service

Suppose the grades project linearly to a binary plane, each projection is nonzero and comparison on this span is one exactly for unequal projections. Every triple is connected or empty. On a hit the recipient projects to the third nonzero vector, so this condition survives every offer. Thus on any connected permission graph with both directions on every edge, the table above implements every desired offer. Take a simple path and implement the edge between the first and third vertices using the first two edges. Iterate on the shortened path, expanding virtual instructions in place. For the oriented version use the inverse word for an inverse instruction. All hypotheses persist even internally. The construction uses no extra occupied positions.

Conversely, if the permitted graph disconnects a required pair which can hit, the recipient always stays in the opening span of its own component. By independence the requested updated grade lies outside that span. On a connected required menu with every letter effective somewhere, connectivity is therefore exact.

## 3 · Exact star costs on the original banks

On the four active positions of Report 47 the anchor colours 0 and 1 are distinct. The two moving colours range over all nine ordered pairs. The checker generates both 54-cut closures from the specified E and U openings, checks their nine tables, and replays the triple compiler on every nonincident letter of every star with all 16 input signs. The other four residents do not move. These colours describe the proof. The offered words never read them.

For sharper words choose a centre k and let the target be ij. Use the direct offer on an incident edge. The remaining cases reduce under exchanges of the anchors and exchanges of the rails to the following three. Under unsigned or oriented execution use the indicated prefix P, then kj, then the inverse of P. Under signed forward-only execution use the last column instead.

| k | ij | P | Unsigned or oriented | Signed forward only | Forward word |
|---|---|---|---:|---:|---|
| 0 | 12 | 01 10 | 5 | 7 | 01 10 01 01 02 10 01 |
| 0 | 23 | 20 10 02 20 | 9 | 15 | 03 03 03 30 20 03 30 20 03 03 03 30 20 03 30 |
| 2 | 03 | 21 12 20 02 | 9 | 13 | 12 12 21 12 02 02 20 02 23 02 20 12 21 |

The prefix never touches j and puts the initial actor, sign included when present, at the centre. Its inverse therefore restores the other three positions even after the offered update. The checker verifies these identities and the forward words on all nine tables and 16 signs. Simultaneous breadth-first search as in §1, now on nine frames and six directed star offers, gives the displayed exact minima. Independence of each opening frame guarantees distinct formal coefficient vectors give distinct actual grades. The signed lower bounds concern a service demanding all sign choices. No physical implementation of those signs follows from the grade identities.

Thus the worst cost of one logical letter is nine offers on any star in the unsigned or oriented case. A moving centre reduces the signed forward-only worst cost from fifteen to thirteen. These are star minima for individual letters. Longer words can have cheaper joint implementations. Three edges are necessary by connectivity, since the six-letter menu connects all four active slots and every letter hits on some launch. A star centred away from either endpoint of any selected pair omits that pair throughout all replacements and their inverses. For a signed forward-only inverse, inverse instructions can always be expanded by three copies, at additional cost.

All logical boundary readings are preserved. An observer who can resolve actual intermediate offers, protected anchors, timing, or attempts can ask a stronger question. A prohibition on a slot pair here concerns the **turns** of the service. Independent physical comparison taps would need their own accounting.

## Replay

Run `python3 -I -B uniform.py | cmp - uniform.log` in this directory. The standard-library checker is deterministic. The fixed words, searches and both bank closures are reproduced on each run.
