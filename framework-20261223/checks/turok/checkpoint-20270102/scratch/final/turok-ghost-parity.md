# Ghost parity: when it works, and why real gravity breaks it

Agent-written, 2026-12-26, for Billy. Version 74. This one document replaces the six earlier reports. Section 8 lists what they got wrong. Sections 7a and 7b come from searches with the Obelisk algorithm over what was left. New in version 74: section 7bx and result BZ, both comparings that step 276 left open are settled within the factor 1 (8 and 9 products for 9 turns), so all 120 are; Common_23 is their native model (pushed 596dc184). Version 73 added section 7bw and result BY, the things fix only the order of parts and every other order happens, in one model (Common_22, pushed 512a5ba6); Common_21 pushed (1048bf17). Version 72 added section 7bv and result BX, weight × way with a general part (Pusey's rule); Common_20 run natively. Version 71 added section 7bu and result BW, a shared count is forced and a shared moment is not (run natively since); Common_19 run natively. Version 70 added section 7bt and result BV, each thing acts as it weighs; Common_18 run natively. Version 69 added section 7bs and result BU, the bend half of run 87 in one model; Common_17 run natively. Version 68 added section 7br and result BT, round a ring there is one thing to tell (Ellis run 87, sign half); Common_16 run natively. Version 67 added section 7bq and result BS, the link theorem's part 6 in one model; Common_15 run natively. Version 66 added section 7bp and result BR, the symmetry law's part 4 in one model, rebuilt with no shared code; Pauli.lean pushed (8ad5dc68). Version 65 added section 7bo and result BQ, the Pauli lifts of both PairFold fixtures built in Lean, so BK's converse holds on the actual fixtures (Pauli.lean, pushed 8ad5dc68); Common_14 and the two-version Converse.lean pushed (6052d360). Version 64 added section 7bn and result BP, the past model on two linked pairs; Common_13 pushed (6c61a28c). Version 63 added section 7bm and result BO, what one thing reads from its own past; Converse pushed (77cd3d10). Version 62 added section 7bl and result BN, BK's converse proved in Lean; TwistSign pushed (5735f00d). Version 61 added section 7bk and result BM, BK's open step proved in Lean for any ring. Version 60: Common_12 pushed (d2d121a7) with the full rank-eight check for result BK and checksum files that give the real .obl path. Version 59 added section 7bj and result BL, the bare frame's first three round ends in one model, as a reading under H-all; Common_11 pushed (e7efc394) with Common_10's `keep` renamed `held`. Version 58 added section 7bi and result BK, the contact-order criterion on the actual rank-six and rank-eight PairFold fixtures. Version 57: Common_10 pushed (2be3a6f3), and a correction in section 8 on the main-pair restarts. Version 56 added section 7bh and result BJ, steps 286 and 290 in one model (Common_10). Version 55 added section 7bg and result BI, one source with the chain's steps 236 and 282 (Common_9, pushed 4e4757ef). Version 54 added section 7bf and result BH, lane claude/turok-files of the Jan 1 joint handoff (same-multiset orders; the handoff criterion needs a nondegenerate ambient). Version 53 added sections 7ay to 7be, one common source for hard problems 2 and 1, and results BA to BG. Common_1 to Common_5 are pushed (f1a0e818) and merged by the Framework session (cbeb8ca37), and each generator rebuilds its file byte for byte. Common_6 and Common_7 are pushed (79e49b03) and merged by the Framework session (b563f653b). Version 52 added a cost estimate for the main pair, corrected result AZ, and added a correction in section 8. Versions 11 to 51 added sections 7j to 7ax and results L to AZ. Version 10 added section 7i and result K, version 9 section 7h and result J, and version 8 section 7g and result I.

**Labels:** **[Lean]** proved in Lean. **[computed]** a script here computes it. **[source]** a paper says it. **[argued]** a short argument, not checked by machine. **[my reading]** an interpretation.

## 1. The result on one page

Some theories of gravity contain *ghosts*: states with negative length. They threaten to give negative probabilities. Bateman and Turok found a theory where a hidden symmetry, *ghost parity*, prevents this [source: arXiv:2607.00096]. I asked how far that protection reaches.

**One quantity decides it: the length of the vacuum.** The theory has a metric-size field φ, a partner field ψ, and possibly other scalars h. Their vacuum values form a vector with length

  **q = 2kφψ + Σh²**, where k = 1/λ² is the strength of the theory.

I found that the total strength of gravity is the same number with the opposite sign:

  **M² = −q / (6φ²)** [computed, exact]

So there are three cases, as in an Obelisk cell:

| Vacuum length | Gravity | Ghost parity |
|---|---|---|
| q > 0 | repulsive | can be exact |
| q = 0 | none | can work in Turok's weaker, one-way form. **His theory is here** |
| **q < 0** | **attractive, like ours** | **no ghost parity leaves the vacuum unchanged** [Lean] |

In every world with attractive gravity that I tested, some process had negative probability: 26 of 26 vacua [computed].

## 1a. Fifty-two results from the searches

**A. There are two protections, and a vacuum never gets both** [Lean: `two_protections`]. Take fields with one negative direction.
- Positive vacuum (q > 0): a ghost parity can leave the vacuum unchanged.
- Negative vacuum (q < 0, attraction): no ghost parity can. But then *everything at right angles to the vacuum is positive*. The only ghost is the vacuum direction itself, which is **overall size**.

So a world with attraction does not need ghost parity for these fields. It needs overall size to be something that nothing can see. Gravity's own constraints do that, as long as there is no Weyl term.

**B. Turok's two ideas exclude each other, once gravitational waves can make pairs of the field** [computed]. One idea is ghost parity. The other uses 36 special fields to cancel an anomaly of the Standard Model [source: arXiv:2110.06258]. The anomaly number c is also a rate: it says how often a gravitational wave makes pairs of that field. The special fields have c = −8 (an ordinary scalar has +1). **So gravity makes them with negative probability, and that is exactly why they cancel.** The version of such a field that ghost parity protects has c = +2, and it cannot cancel anything.

**C. With attraction, ordinary matter and only fields, no world is safe at every energy** [computed, under stated rules]. I searched all 16 combinations of four ingredients. One survives at every energy: gravity with nothing else in it. The rules include matter's effect on gravity, but not gravity's own loops. With Standard Model matter, the trouble starts at about 3 times the reduced Planck mass. Something that is not just more fields must take over by then.

**D. An endless tower of states can tame gravity without a ghost, but not because it is endless.** It needs three more things: spins without limit, attraction, and few enough dimensions. The string tower has all of them. Other towers pass the same tests, so the tests do not single out strings.

**E. Processes with more waves remove the rivals I could test, and entropy says why.** For the open bosonic string, three waves in and three out leave no room at all in a wide family of changes. Of the towers I compared, the string has the least memory. Any small change calls up states that the string does not have, and some of them have negative length.

**F. The string with gravity has zero slack too. The one thing it lets in is more space.** With three waves in and three out, the closed string shows exactly the known states, starting with the graviton, and none is negative. In a family of six kinds of small change, nothing survives. A small hidden direction of space does survive. So these tests fix the string, but not the space it lives in.

**G. The amount of space is forced. Which space is not.** Counting all states round a loop forces the total to be exactly 26 directions. It does not force the size or the shape of the hidden ones. Some pairs of spaces cannot be separated by any record of the kinds tested. For a circle, size R and size 1/R give the same answer to every such question, so they are one world and not two.

**H. Matter decides how the hidden size behaves, and Obelisk's own comparison decides what matter there can be.** A donut's two loops are the four-charge plane, its crossing number is your comparison B, and turning it is your turn. From that alone, the minus sign of fermions is forced. The turns then leave five worlds. Balanced matter leaves the size free. Too many fermions give a valley at R = 1. Too many bosons give a tachyon. No world here has a full resting place.

**I. The last borrowed sign comes from Obelisk's two replies.** If the two loops of the donut act as the two replies (one reads a bit, the other changes it), a turn must give one odd loop a quarter phase, i or −i. Eight fermions then get a minus and sixteen a plus. The same two gates allow an unchanged count only in multiples of 8, and the first one is exactly E₈.

**J. At size 24 one number is free, and collision entropy fixes it.** The record's own turn joins all nine bit spaces of size 24, so symmetry cannot choose one. Three entropies choose three different spaces. Collision entropy, the one in the record's one-bit theorem (C38), chooses the space with no short words (Golay) at every noise level. In real space the same rule chooses Leech.

**K. Entropy does not choose between the two heterotic spaces on its own.** The more mixed of E₈+E₈ and D₁₆⁺ switches exactly at the orders 2, 3 and 4 of the entropy. At those orders the two tie. With bits, ordinary (Shannon) entropy takes E₈+E₈. In real space it takes D₁₆⁺.

**L. The carry alone does not give real space its extra tie; the Gaussian weight does.** With finite carry digits and phases, every pair of spaces of the same size ties at every number of words. Only the exact Gaussian weight gives "tie at three, differ at four". CHAIN step 9 marks the real completion as supplied, so this extra tie lies in the supplied part.

**M. Shannon entropy supplies the Gaussian; collision entropy does not; and two plain conditions do it without any entropy.** At fixed spread, only the weight of greatest Shannon entropy gives the extra tie. A weight that reads each coordinate on its own and depends only on length must be a Gaussian (Maxwell; proved in Lean). The record does not hold a maximum-entropy principle: it says "Free does not necessarily mean maximum entropy."

**N. The record's comparison lifts in one way only, but that does not give the extra tie.** The only lift of B (overlap mod 2) is the whole overlap, which for 0/1 words is length and angle (Lean). A bit reader that sees only these comparisons must be a Gaussian on bits (Lean). It still differs at three words (exact count). The record's own comparisons, mod 2 and mod 4, see nothing at all. So real space's extra tie needs the carry with the Gaussian weight: the real completion stays supplied.

**O. The record's carry rule forces its own bound, and the real completion is one input.** With words of bits, the rule p′ = p + q + 2⟨z,u⟩ is consistent exactly mod 4 (Lean). A carry with no bound is consistent only for whole-number words. So whole numbers in place of bits are the one supplied input. Everything else in sections 7j to 7l follows from them.

**P. A supply of cells gives the whole numbers, but not their size.** With words of m cells, the record's rule is consistent with the carry counted mod 2ᵐ⁺¹, not further (Lean, every m), and the cells form one consistent tower. So whole numbers are not a separate input: they come from the record's own "supply of cells". But readers built from cells either see nothing or differ already at three words. The tie at three needs size, which is the real completion.

**Q. The real completion shrinks to limits.** The record's cone is exactly two supplied probabilities, and its rational points come from whole-number counts (Lean). The Gaussian form is forced on whole numbers by four places, with no continuity (Lean). Its values can all be powers of the record's own forced ½, and the twins still tie at three and differ at four. What is left is only taking the limit of the sums over all whole numbers.

**R. The tie at three is an exact finite statement, and it needs no real numbers.** For every table of lengths and inner products, the two size-16 spaces have the same number of triples. I counted all 242,970,624,000,000 triples of vectors up to length² 4: 1,028 kinds, and no count differs. At the first stage, signs alone balance the bit difference. So the real completion drops out of the twins question. It was needed only to pack the counts into one weighted sum.

**S. The record's sign law balances the twins only at the first stage.** With vectors whose entries are only 0 and ±1, the counts for three vectors agree at stage 1 and differ from stage 2 on (773 of 1,107 kinds). The whole space ties at stage 2. The carry digits, entries ±2, make up the difference exactly. These are exact counts, checked against direct counting in four ways. So a supply of cells beyond the sign is a needed input.

**T. Each stage needs its own carry digit.** Stage 2 needs entries up to ±2, and stage 3 needs entries up to ±3. At stage 3, with the entries ±3 left out, 59 of 125 kinds differ for two roots and one vector of length² 6; with them, none differ. This was counted exactly, two independent ways, cell by cell. So the supply of cells must grow with the stage, as the record says: "the occupied substrate grows".

**U. A carry digit matters only when it sits on a code word.** At stage 1 the only carry vectors are single places (±2 in one place). A triple that contains one sees at most two code words, and the two spaces agree on everything about two words. So the carry part of stage 1 ties on its own, and the signed part must tie too. From stage 2 on there are vectors that hold a code word and a carry digit. They let a triple see three code words, and they balance the signed part exactly (602,112 = 602,112 in the table tested).

**V. The balance holds in every table, and it is the whole of the three-vector equality.** At stage 2 I counted all 62,400³ triples in every one of 1,028 tables, split by the kinds of the three vectors. The symmetry classes were computed exactly, not sampled. Every part that contains a vector made only of places (a single 2, or two 2s) is the same in both spaces, in every table. The parts in which all three vectors hold a code word differ one by one, but their sum is the same in every table. So the known equality for three vectors, at this stage, is exactly a balance among the three-word parts.

**W. The four-vector difference needs three code words, not four.** Among four roots, the parts with two or more carry roots tie, and the parts with four signed words or with three signed words and one carry root differ. Every part was recomputed exactly from bit data alone: it depends on its words only through how they overlap. Three words have 17 overlap classes, and 9 of them occur a different number of times in the two codes. Three signed words hide this, but a fourth vector at one place exposes it.

**X. Why signs hide the three-word difference: a proof.** At a place in three signed words, the three pair products always multiply to +1, so only 4 of the 8 sign patterns occur. Call their sum J and the sum of the other 4 J′. Then J + J′ and J·J′ depend only on the pairs. The two codes' difference over word triples, after the sum over signs, is a multiple of 2J(abc − J) − 2·(that product) = 2JJ′ − 2JJ′ = 0 (Lean). A fourth vector at the place reads the signs one by one, splits J into its patterns, and the difference returns. This was checked against the direct counts cell by cell.

**Y. The hiding is special to the twins.** The sign sum loses exactly one direction of three-word information, and that direction is exactly the twins' difference (e8 + e8 against d16). Every hidden pair I found among real codes is that swap. At length 32 I found two real codes with equal one- and two-word data over all words, but signs do not hide their three-word difference. So the hiding is not forced by one- and two-word data; it is a property of this one swap.

**Z. A pair of spaces that agree up to two vectors and differ at three.** I lifted the length-32 code pair of section 7w to real space. The two spaces of dimension 32 have the same counts for one and two vectors at every length, but different root systems (D6⁴ A1⁸ against D8 D4⁶), and their triples of roots differ in 23 of 49 kinds. So they separate one level earlier than E₈+E₈ and D₁₆⁺. The difference is the signed three-word difference that signs fail to hide.

**AA. Among real codes found, every hidden pair is the twins' swap; seven other hidden patterns exist on paper.** Among all combinations of blocks up to length 48, 525 pairs are hidden from three signed words: 518 are twins swaps and 7 are not. In the real codes I found (114 sums of known codes, and 27 and 11 codes at lengths 32 and 40), no hidden pair other than a swap occurs. Whether codes with the 7 other block patterns exist is open.

**AB. The first non-swap pattern is real, but its codes fail at two words.** I built doubly even self-dual codes of length 48 whose weight-4 words are exactly d4⁴ d8² d10, and others with exactly d6⁴ e7². Two of them have the same count at every weight and are hidden at three signed weight-4 words. But their pairs of weight-8 words differ, so they do not agree even for two words. Being hidden at stage 1 is far from enough.

**AC. For the length-48 pattern, the two-word gap comes down to one number.** Across 98 codes from 240 glue choices, any two codes (one of each pattern) with the same number of weight-8 words have the same pairs of weight-4 words and the same weight-4 against weight-8 pairs. They differ only in one count: pairs of weight-8 words that share 4 places. No pair matched; the closest gap was 120. I found no obstruction to a match, so the question stays open.

**AD. A new pair that looks like the twins at the roots.** Steering the glue gave two real codes of length 48, blocks d4⁴ d8² d10 and d6⁴ e7², that are not a twins swap. They have the same count at every weight and the same pairs of words up to weight 12, and three signed words hide their difference. In real space, their roots agree for pairs and triples and differ for quadruples, in the same 393 tables as E₈+E₈ and D₁₆⁺. Whether they agree for three vectors beyond the roots, and for two words above weight 12, is not checked.

**AE. The new pair fails at three vectors of stage 2.** For three vectors of length² up to 4, the new length-48 pair differs in 7 of the 8 length patterns. The only pattern that agrees is three roots. The same computation finds no difference for the twins. So the new pair matches the twins only at the roots. The twins agree at stage 2, and this pair does not.

**AF. At stage 2, three vectors reduce to 10 numbers per code.** Over 120 codes of length 48, the counts of word triples vary in 18 independent directions. Stage 2 sees 10 of them and is blind to 8. Both patterns move in the same 10-dimensional space, and the gap between them lies inside it, so there is no linear obstruction to a pair. But none of the 3,600 cross pairs agrees on all 10. To see the 10, the counts must include triples of three weight-8 words.

**AG. The 10 numbers are 10 exact counts of triples, and steering on them barely moves.** The stage-2 tables, computed exactly, vary in 10 dimensions. Ten named cells carry all of it: counts of triples of vectors with given lengths and inner products. A pair agrees at stage 2 exactly when it agrees in these 10 counts. The new pair, and the closest pair found, agree in the first count only. Steering 4 walks on all 10 for 12 minutes cut the gap by about 9%. No pair was found.

**AH. Nothing exact rules out a stage-2 pair, but chance makes one unlikely.** Over 627 codes of length 48, the gap between the two patterns lies in the whole-number lattice of differences, so there is no congruence. The two clouds of codes overlap, so there is no flat cut. But the 10 counts are so finely spread that a random cross pair matches with chance about 10⁻³³. Even if every code of length 48 belonged to one of the two patterns, the expected number of matching pairs would be about 0.03 (a rough estimate).

**AI. A swap is a whole move, and the other hidden pairs are fractions of one.** For all 525 hidden block pairs, the gap in three weight-4 words equals c times the twins' gap, with c = (difference in e8 blocks)/2 + (difference in e7 blocks)/16. The reason: only e7 and e8 blocks have triples of words with one place in each Venn region (168 and 1,344 of them). Twins swaps give c = 1, 2 or 3. The 7 non-swaps give c = 1/8, 1/4 or 1/2. The pattern d4⁴ d8² d10 against d6⁴ e7² is 1/8 of a swap. A whole-number test cannot rule it out, because the twins' full difference has content 1,344 = 8 × 168.

**AJ. The fraction 1/8 survives the next level, but no pair passes it and two words together.** In D = J × G, the real codes give c = 1/8 at the lowest level, as the block rule says. At the next level (words of weight 4, 4, 8), 132 of 1.17 million cross pairs fit, all with the same G term g₁ = 85/28. All 132 fail two words: the second pattern's t leaves 36 modulo 48, and the first pattern's t is always a multiple of 48. No linear test finds a wall.

**AK. The t rule splits into a general 3 and a pattern-specific 16, and the 16 goes with one place count.** Over 2,099 codes, t is a multiple of 3 in both patterns, but a multiple of 16 only in d4⁴ d8² d10. In that pattern every place lies in a number of weight-8 words that leaves 1 mod 4. In d6⁴ e7² this fails, together with the 16. An exact identity turns the 16 into a congruence on these place counts. The rule is not yet proved.

**AL. The place rule is proved: in every code with blocks d4⁴ d8² d10, each place lies in 1 mod 4 weight-8 words.** The code splits into a block code and a glue code. Adding the all-ones word pairs each glue class with its complement. A check of all 1,048,576 possible glue classes shows that every pair adds 0 mod 4, except the pair {block code, all-ones class}, which adds 1. So the rule holds for every glue. In d6⁴ e7² the same pairing fails, which matches the data. The proof uses a computer check of a finite list, not Lean.

**AM. The t rule comes down to three buckets, and one more bucket is proved.** Pairs of weight-8 words fall into swap orbits of size 1, 2, 4, 8, or at least 16. Orbits of 16 or more add multiples of 16. Bucket f = 1 is proved to be a multiple of 16 for every code: only 16 subspaces of glue classes are possible, and all give 12,336 or 21,168, both multiples of 16. Buckets 2, 4 and 8 are multiples of 16 in all 1,323 codes checked, but not yet proved.

**AN. Bucket f = 2 is proved, so two buckets remain.** Bucket 2 splits into one share per d4 block and split. Each share depends only on the swap-fixed classes F and one coset F + x. For all 16 possible F and all 1,632 possible cosets, the share is a multiple of 16. So bucket 2 is a multiple of 16 for every code. The model gives exactly the direct counts on 20 real codes. Buckets f = 4 and f = 8 remain.

**AO. Bucket f = 4 is proved, so only bucket f = 8 remains.** Bucket 4 has two kinds of share: two d4 blocks split once each, and one d4 block split two ways. Over every possible set of classes (293,800 and 1,144 cases), every share is a multiple of 16. The model gives exactly the direct counts on 12 real codes. A bug in my first run (a subspace lister that missed most subspaces) was found by a count check and fixed before this result.

**AP. Bucket f = 8 is two-thirds proved, and the last third is one parity.** Two of its three cases are proved by finite checks. The third (three d4 blocks split) reduces exactly to one statement: the number of glue cosets with both d8 parts of kind E0 that split exactly three d4 blocks is even. That holds in every real code checked (4, 6 or 8 such cosets). It does not follow from the per-class tests, since a single such coset passes them. It needs the code's self-duality as a whole.

**AQ. 16 divides t, proved, for every code with blocks d4⁴ d8² d10.** The last parity follows from the all-ones word: no glue class can split exactly one d4 block, because its complement would carry a 27th weight-4 word. That makes the count of the relevant classes a multiple of 4. With buckets 1, 2, 4 and 8, the 16-part of the t rule is proved by arguments plus finite computer checks, not in Lean. The 3-part is still only observed. So a code of d6⁴ e7² whose t is not a multiple of 16 can never match a code of d4⁴ d8² d10 for two words.

**AR. The t rule is complete: 48 divides t for every code with blocks d4⁴ d8² d10.** The 3 (in fact a 6) holds in every binary linear code. If two weight-8 words share 4 places, their sum is a third weight-8 word, and the three form a triangle that holds exactly 6 of the ordered pairs counted by t. With the 16 of section 7ao, 48 | t. In d6⁴ e7² only the 6 holds, as the data showed.

**AS. Two of the seven non-swap pairs are ruled out by listing every code.** For patterns whose glue space has dimension 12, I listed every possible glue code. d4² e8 d10³ against d4 d6³ d12 d14: no (A₈, t) occurs in both, so no pair agrees for two words. d4³ d8 e7⁴: no code exists at all. The other five pairs (glue dimension 14 to 20) are still open, including d6⁴ e7² against d4⁴ d8² d10.

**AT. A faster search settles a third pair.** Written in C, the search lists every glue code of a 14-dimensional pattern in seconds. d4 e8 d10³ has no code at all, so the 1/2 pair d4 e8 d10³ against d6³ d12 d14 is ruled out. Three of the seven non-swap pairs are now settled, and all three are excluded. The 16-dimensional searches did not finish; the 18- and 20-dimensional ones (including d6⁴ e7² against d4⁴ d8² d10) are still out of reach.

**AU. Five of the seven non-swap pairs are ruled out.** A faster search finished the 16-dimensional lists in about 13 minutes each. Two more pairs fail on A₈ alone: d6² d10³ never has A₈ = 1,122 (its partner's only value), and d6⁵ e7² shares no A₈ with d4⁴ d6 d8² d10. Equal A₈ is needed already for one word. Only the two largest pairs (glue dimension 18 and 20) are open, including d6⁴ e7² against d4⁴ d8² d10.

**AV (superseded by AW). The 18-dimensional pair looks blocked by A₈ mod 6, but that is not proved.** A full list would hold hundreds of millions of codes, so I sampled codes instead. Both patterns have codes. In 10 sampled codes, d4 d6⁴ e7² always had A₈ ≡ 0 (mod 6) and d4⁵ d8² d10 always had A₈ ≡ 4 (mod 6). If that holds for every code, the pair cannot agree even for one word.

**AW. Six of the seven non-swap pairs are ruled out; only the main pair is open.** The all-ones word lies in every such code. If the heaviest block word leaves fewer than 8 places uncovered, its complement is a weight-4 word outside the blocks, which is impossible. For d4⁵ d8² d10 and for d4⁴ d6 d8² d10 it leaves only 4. So neither pattern has any code, and the 18-dimensional pair is ruled out. This also found a bug of mine: two C programs never tested the all-ones class, so the "codes" they listed for these two patterns were invalid (section 8).

**AX. The main pair passes every test below stage 2.** For d6⁴ e7² against d4⁴ d8² d10, the residues of A₈ and t overlap. At the next level of the twins factor, whole-number solutions exist (g₁ a multiple of 1/56). So any wall must come at three vectors (stage 2) or later, where every sampled pair fails but nothing is proved. A bug in my whole-number echelon routine was found here; section 7af used it, and its results stand after a recheck.

**AY. A symmetry-reduced search works, but the main pair overflows it in the middle.** Each glue code is put in a canonical form with nauty, up to the block symmetries. The search reproduces all six complete lists exactly, from very few classes (1, 2, 1, 5, 14 and 37). For the main pair, the symmetry groups have about 3.6 × 10⁸ and 2.8 × 10⁹ elements, but the partial subspaces still number 197,876 and 83,534 classes at dimension 4, and keep growing. Storing every level does not work there; a depth-first method (canonical augmentation) is needed.

**AZ. A depth-first symmetry search works and is running on the main pair.** By canonical augmentation it builds each class once without storing levels. It reproduces all six complete lists, with the same number of classes at every dimension as the level-by-level search. A random-probe estimate puts the main pair at about 115 CPU-hours (80 for d4⁴ d8² d10, 35 for d6⁴ e7²), roughly 29 hours or more on 4 cores. My first guess of 6 hours was wrong (section 8). The search is running in 800 resumable parts.

**What this means [my reading].** Turok's ghost parity is real and it works. But it belongs to a world without attraction. The clash does not depend on how the gravity scale arises: by hand, from curvature, or from another field.

## 2. Terms

- **Length G.** States can have positive or negative length. G is invertible and equal to its own conjugate transpose.
- **Reverse of a process:** A† = G⁻¹AᴴG. **Probability:** Prob(A) = tr(A†A).
- **Ghost parity κ:** κ² = 1, and Gκ gives only positive lengths.
- **Weakly ghost symmetric:** A = B + C. B commutes with κ, tr(C†C) = 0 and tr(B†C) = 0.
- **Family S:** all processes that a set of detectors allows. It contains "do nothing", and is closed under sums, products, complex multiples and †. **Safe** means that no process in S has negative probability.
- **Metric:** g = φ² × flat space, time counted positive. Curvature is positive for de Sitter space.

## 3. The general theorems [Lean, finite systems]

1. **Ghost parity is necessary.** S is safe *if and only if* one ghost parity makes every process in S weakly ghost symmetric. Bateman and Turok showed "if". [`no_negative_probability_iff_ghost_parity`]
2. **Null means unseen.** In a safe family, a process has probability zero exactly when nothing in the family overlaps with it. It stays null whatever is done before or after. [`null_iff_unseen`, `null_ideal`]
3. **A null process that something sees is fatal.** If X has probability zero and some Y in S overlaps with it, then S contains a negative probability. [`seen_null_is_negative`]
4. **One-way breaking is safe.** Give φ charge +1 and ψ charge −1. If all breaking terms have charge on the same side of zero, everything built from them is safe. [`one_way_breaking_is_safe`]
5. **A complex energy is fatal.** One non-real energy gives a negative probability. [`complex_energy_forces_negative_probability`]
6. **If detectors can tell ghosts apart, the parity must be exact.** [`resolved_ghosts_need_exact_parity`]
7. **A state that ghost parity leaves unchanged has positive length.** [`fixed_state_is_positive`]

Theorem 2 is the Obelisk statement about records: the null part of a family is exactly what its own comparisons cannot separate.

## 4. The vacuum law

**The identity [computed].** Take the action αR² + (ξ/2)h²R + ½(∂h)², with k = −72α. Write it with the partner field ψ. Then the total coefficient of R, times φ², is −(2kφψ + h²)/12, exactly. More scalars add their own h².

**The theorem [Lean: `attractive_gravity_has_no_vacuum_parity_general`].** If M² = −q/(6φ²) is positive, then no ghost parity that acts linearly on the fields leaves the vacuum unchanged. This holds for any number of fields. The reason is short: ghost parity leaves only positive-length vectors in place, and attraction needs a negative-length vacuum.

For the two fields alone, the condition is exact: a ghost parity that fixes the vacuum exists *if and only if* kφψ > 0. [`vacuum_parity_iff`]

**The test [computed].** I built small models of these vacua: one normal oscillator, one ghost, and one or two scalars, cut at 2 or 3 quanta.

| Vacua | Safe |
|---|---|
| Attractive (q < 0), one scalar | 0 of 12 |
| Attractive (q < 0), two scalars, random couplings | 0 of 14 |
| q = 0 | 3 of 3 |
| Repulsive (q > 0) | 44 of 67 |

So q ≥ 0 is needed but is not enough. The interaction must respect the parity too.

**The link to Turok's own past work.** Bars, Chen, Steinhardt and Turok use the action (1/12)(φ² − s²)R. There, the sign of φ² − s² separates gravity from "antigravity" [source: arXiv:1112.2470]. That is the same length. What I add is that the same sign decides ghost parity.

## 5. The worlds, one by one

| World | q | Result |
|---|---|---|
| Turok's theory, flat space | 0 | Safe by the one-way rule, at every order, in every finite cut that respects the charge [Lean + argued]. Their own proof covers tree level |
| Any mass split, interaction on | – | Unsafe. A plain split lets the ghost decay at rate λ²/32π × mass. The form that gravity allows has direct rate zero, but one loop makes it nonzero [computed] |
| Einstein term added by hand, either sign | – | Unsafe [computed] |
| De Sitter space, no scale added | > 0 | Exact ghost parity, but the gravity made by curvature is repulsive for the stretch wave |
| Scale made by a scalar field, attractive | < 0 | Unsafe [computed] |

**With gravity's constraints kept [computed].**
- The constraints remove the stretch wave only if there is no Weyl term. With it, the wave returns as the spin-0 part of the heavy ghost.
- In de Sitter space the ghost has mass squared m² = 2H² + f₂²E/2, where E is the total Einstein coefficient.
- Ghost parity needs E < 0, so m² < 2H² [Lean: `ghost_parity_forces_light_ghost`]. The graviton can still have the right sign there. But the ghost is then so light that Newton's law fails inside the horizon.

**With interacting gravitons [computed].**
- In de Sitter space the only symmetric candidate is + for the graviton and − for its spin-2 ghost.
- It fails, because three ghosts can appear together. The strength is 2·tr(e₁e₂e₃)·[1 − (s·k)²/K²], where e is the wave shape, s the handedness, k the momentum sizes and K their sum.
- Symmetry fixes this strength, so it cannot be tuned away [source: arXiv:1406.2335].

## 6. Which detectors are allowed?

A family is a choice of detectors. In Turok's flat world I added one detector at a time [computed]:

| Detector | Safe? |
|---|---|
| Interaction energy, curvature ψ, the product φψ | yes |
| **The size φ itself**, for example a particle with a fixed mass mφ | **no** |

So in his world one may measure curvature, but not absolute size. The size of φ is a null process, but the energy sees it. Theorem 3 then gives a negative probability. A mass that comes from another field h is allowed, but such a particle does not feel φ at all [argued].

**Holdom's way out.** Holdom keeps the theory and restricts the detectors to those that commute with an exact ghost parity [source: arXiv:2608.06605]. In the terms above, he repairs the *family* and not the theory. That paper assumes that all energies are real. For complex energies he has a companion paper with a further rule [source: arXiv:2609.04342], which I did not test here.

In my small models with attractive gravity, that condition fails as the model grows. At weak coupling the energies are real for 2 to 4 quanta, and they are complex at 6 quanta in all three worlds tested. For repulsive gravity they stay real throughout. This is evidence, not a proof [computed].

## 7. The Obelisk run on the vacua (`Vacuum.obl`, 10 judgments, all hold)

| Judgment | Result |
|---|---|
| `force(attract, 1, safe)` | **Isn't** |
| `force(size, 1, safe)` | **Isn't** |
| `force(swap, 1, attract)` | **Isn't**: a world with ghost parity is never attractive |
| `force(zero, 1, safe)` | **Both**: it depends on the detectors |
| `covers([attract, size], safe)` | **Collision (`turok`, `mixed`)** |
| `covers([zero, swap, size], safe)` | Determined |

**Forced:** attraction excludes safety, in every case tested. **Supplied:** the family of detectors, the stretched-flat metric, and a classical vacuum. **Minimum repair:** three answers decide all eight cases. Is q zero? Does a positive swap fix the world? Can a detector measure size?

The five earlier runs are in the package. All their judgments hold, and every planted error was caught. The evaluator is mine, written from the record's dictionary. I did not run the record's own engine.

## 7a. The search in detail

**The question.** Which premises of the vacuum law can be dropped, and does any safe world with attractive gravity remain?

### A. The two protections

*Proof idea.* A space with one negative direction works like space and time. A vector of negative length is "time-like", and everything at right angles to it is "space-like", so it is positive. A vector of positive length leaves the negative direction at right angles to it, and a mirror through that direction is a ghost parity.

The zero case (q = 0, Turok's) has neither protection in this exact form. It lives on the one-way rule.

This agrees with the waves in section 5. Without a Weyl term, only the positive wave (+6M²) is left. Part of this is known: Bars, Chen, Steinhardt and Turok already remove a ghost scalar with a local scale symmetry [source: arXiv:1112.2470]. What I add is the either-or, and the proof.

### B. The 36 fields

Take a field with the law □² + aR^{μν}∇_μ∇_ν + …. In flat space, a cannot be seen. A gravitational wave does see it. In units of one ordinary scalar:

  **c(a) = 2 − 10a + (5/2)a²**

| Field | a | c |
|---|---|---|
| Turok's perfect-square field, which has ghost parity | 0 | **+2** |
| The 36 "dimension-zero" fields | 2 | **−8**, the lowest value possible |

- I computed c(a) in two independent ways: from the loop, and by counting pairs of normal and ghost quanta with their signs. They agree exactly. The value −8 also agrees with the known one.
- The Standard Model, with three right-handed neutrinos and no separate Higgs, has c = 288. 288/8 = 36. Because −8 is the minimum, 36 is the smallest number of such fields that can work.
- c is negative for every a between 0.21 and 3.79.

**The dilemma.** Boyle and Turok say that these fields have no states except the vacuum, because all physical operators commute. The energy-momentum of the field is what gravity couples to.
- If it commutes too, it makes no pairs. Then c = 0, and nothing cancels.
- If c = −8, then it does not commute, and gravity makes these fields with total probability below zero.

Both cannot be true [argued]. Put another way: gravity still makes Standard Model pairs at rate +288, but the total must be zero. The probabilities then do not add up unless the 36 fields count as negative.

Cline and Hell (March 2026) already argue that these fields break unitarity, and that the claimed gauge symmetry is not a real one [source: arXiv:2603.05683]. What I add is the exact number, the dilemma, and the clash with ghost parity. I did not find those in their paper.

### C. The sixteen worlds

The rules come from the results above and nothing else:
1. Constraints hide size, unless there is a Weyl term.
2. A Weyl term, or any total c other than zero, gives the graviton a bad pole at high enough energy. I tried c = ±0.1 and ±2.4 at five scales each. There was a growing wave or a complex pair in all 20 cases [computed]. A complex pair gives negative probability [Lean].
3. The 36 fields are made with negative probability at every energy.

| Judgment (`Search.obl`, 14 judgments, all hold) | Result |
|---|---|
| `force(cancels, 1, safe)` | **Isn't** |
| `force(change(matter, reach), 1, safe)` | **Isn't**: matter, and fields only up to any energy |
| `force(change(safe, reach), 1, matter)` | **Isn't**: the only world safe at every energy has no matter |
| `force(change(safe, matter), 1, reach)` | **Isn't**: a safe world with matter has an upper limit in energy |
| `covers([cancels, reach], safe)` | **Collision (`w0001`, `w0011`)** |

All 16 planted errors were caught.

**Why more fields do not help** [Lean: `fast_fall_needs_ghost`]. If a response is a sum of ordinary parts, it cannot fall faster than one over the energy squared, unless some part is negative. Taming gravity's infinities with fields needs exactly that faster fall. So the good behaviour at high energy and the ghost are the same thing.

**Next irreducible reduction.** What can tame gravity without being a finite sum of particles? Section 7b takes this up.

**Limits of the search**
- Rule 2 uses matter loops only. Gravity's own loops are left out. They also matter, and I did not include them.
- For the surviving empty world this is a real gap. Gravity alone is known to have infinities at higher order.
- The 3 Planck masses assumes no Weyl term at the Planck scale. A Weyl term there moves the number.

## 7b. The endless tower

**The question.** Can a tower with endlessly many states make gravity fall fast at high energy, with every state of positive length?

### Endless is not enough [Lean]

Version 2 said that an endless tower escapes the theorem in section 7a. **That was wrong.** An endless tower of positive states falls no faster than any single one of its members [`tower_above_each_member`]. If it does fall faster, some member has negative strength, endless or not [`endless_tower_fast_fall_needs_ghost`].

So the escape must be elsewhere. It is in the *angle*. A state with spin contributes differently in different directions, so a strength can change sign with angle while the length of the state stays positive.

### The balance [computed]

I took the tower of the closed superstring, the Virasoro–Shapiro amplitude. T is the sideways momentum squared, and level n has mass squared n. Fast fall forces an exact balance:

  **1/T = Σ (2n − T) · Rₙ(−T)**, summed over all levels n ≥ 1

The left side is the pull of gravity. The right side is the whole tower, and for T below 2 no term is negative. I checked it at five values of T, and both sides agree to 6 digits or better.

So gravity's own long-range pull is the one negative entry. The tower exists to cancel it.

### What the balance forces

| Forced | Why | Status |
|---|---|---|
| Endlessly many states | As T → 0 the pull grows without limit. A finite tower cannot follow | [Lean: `finite_tower_cannot_balance`] |
| **Spins without limit** | With a highest spin, even an endless tower stays bounded as T → 0 | [Lean: `limited_spin_cannot_balance`]. That a highest spin bounds the angle factors is [argued] |
| **Attraction** | Terms that are not negative cannot add up to a negative pull | [Lean: `balance_needs_attraction`], where no member has changed sign |

The last line closes the circle. **Taming gravity without a ghost asks for attraction. Attraction rules out ghost parity (section 4), and leaves the other protection: hidden size (section 7a).** That is the one strings use.

### Are all the states positive? [computed]

- **Superstring, open:** positive in every dimension from 4 to 10, up to level 16. It fails from dimension 11 on. At level 3 the deciding part has exactly the sign of 10 − D.
- **Bosonic string, level 2:** the deciding state has length proportional to (26 − D). It is positive below 26, **exactly zero at 26**, and negative above.
- **Superstring, closed:** no negative state up to level 11 in dimensions 4 to 14. This test is too weak to see the limit at 10.

I did not put 10 or 26 in. They are well known, so this is a check of the method. The pattern is the Obelisk one again: safe, boundary, unsafe. At the boundary the state has length zero, and nothing can see it (theorem 2 in section 3).

**The same theorem protects strings [my reading].** In a string, time is the one negative direction. A heavy state has a momentum that points along time. `rest_is_positive` then says that everything at right angles to it is positive. The string's conditions are there to keep only those directions. They work only if the size of the string's own surface cannot be seen. That is protection A, one level down.

### Is the string the only one? No [computed]

I changed the string tower by one parameter ε, multiplying it by 1 − ε·stu/((s+1)(t+1)(u+1)). In 10 dimensions every state stays positive up to level 10, for ε from −0.1875 to 1.1. The exact range for all levels is already proved: −3/16 to 1 [source: "An exact positivity polygon for two Virasoro–Shapiro satellites in ten dimensions", alphaXiv, December 2026, in the opposite sign convention]. My numbers fit it: −3/16 is −0.1875, and my upper value is 11/10 at level 10, which tends to 1.

So a whole family passes. In Obelisk terms, `string` and `rival` collide: they have the same record and are different theories. Section 7c takes up what removes them.

### How it falls [computed]

| Energy squared, 90 degrees | String tower, log of amplitude | Gravity with particles only |
|---|---|---|
| 5.5 | −4.5 | +3.1 |
| 20.5 | −24.4 | +4.4 |
| 40.5 | −53.5 | +5.1 |

If the tower is cut at any level, the fast fall is lost at high enough energy. I tried cuts at 5, 20, 100 and 1000.

### The run (`Tower.obl`, 20 judgments, all hold; 14 of 14 planted errors caught)

| Judgment | Result |
|---|---|
| `covers([endless], tame)` | **Collision** |
| `force(change(tame, safe), 1, spins)` | **Is** |
| `force(change(tame, safe), 1, attract)` | **Is** |
| `force(change(tame, safe), 1, room)` | **Is** (room = few enough dimensions) |
| `force(change(tame, safe), 1, isstring)` | **Both** |

**Next irreducible reduction.** What removes the rivals? The tests here use two particles in and two out. Section 7c uses more.

**Limits**
- Lowest order only. I did not test loops. That string loops are finite is standard, and I took it from the literature.
- The seven towers in the run are examples. "Is" means forced among them, together with the Lean theorems where they apply.
- A related result is known. Camanho, Edelstein, Maldacena and Zhiboedov show that certain corrections to gravity need an endless tower with spins above 2 [source: arXiv:1407.5597]. Their question is a different one. What I add is the short proof for the balance, and the link to the vacuum law. I did not do a full search for earlier versions of either.

## 7c. Many waves, memory and entropy

**The question.** Two waves in and two out cannot tell the string from its rivals. Can processes with more waves?

### The Obelisk tools used

| From the record | How it is used here |
|---|---|
| The smallest state is the number of distinct *futures* (register F20 to F22; "card(range F)", Drive, Dec 22 to 23) | Make a table. Rows are the ways to make a state, columns are the ways it can decay. The number of states is the rank of the table |
| Worst-case pair entropy: 1 bit if a record cannot separate a pair, 0 bits if it can (`entropy-chain/README.md`) | Each test is a record. Does it separate string and rival? |
| "Weights are part of the premise." (Q113) | The first two measures use no weights. The third one, below, states its weights |

**What was tested.** The open bosonic string, cut in the middle, with three waves in and three out, at levels 2 and 3. **This is not the closed string of section 7b**, whose many-wave version I did not build. The rival multiplies the string by a factor of the same kind, with strength e. It splits correctly at the lowest level for any number of waves.

### Memory [computed, in 4 dimensions]

| Level | Seen by | String: states | Rival (e = −0.01): states | Rival: negative |
|---|---|---|---|---|
| 2 | two waves | 6 (2.58 bits) | 9 (3.17 bits) | 0 |
| 2 | **three waves** | **6** (2.58 bits) | **17** (4.09 bits) | **5** |
| 3 | two waves | 10 (3.32 bits) | 16 (4.00 bits) | 0 |
| 3 | **three waves** | **13** (3.70 bits) | **48** (5.58 bits) | **15** |

"Bits" is log₂ of the number of states, so it needs no weights.

- The string has no negative state, to 15 digits. Its numbers 6 and 13 are the known string states that these waves can reach. I did not put them in.
- With two waves the rival looks healthy at these levels, and up to level 24. With three waves its memory jumps, and part of what it calls up has negative length.
- Even a change of 0.001, in either direction, fails.

### Zero slack

The string's table is *exactly* zero on every direction that it does not use. A change is then all that counts there [Lean: `change_shows_on_null`]. If the change is negative on one such direction and positive on another, no amount of it can survive, of either sign [Lean: `no_slack`].

This is the boundary again. In section 3 a null process that something sees is fatal. Here a null *state* that a change touches is fatal.

### Is there any change that survives? An entropy certificate

I looked at all mixtures of 8 kinds of small change that split correctly at every cut. One mixture did nothing: it was the same theory written in two ways. For the other 7 I looked for a certificate.

- **The certificate.** Find a weight on the missing directions that is positive everywhere, and under which every change averages to exactly zero. If it exists, no mixture can survive [Lean: `certificate_full`].
- **It exists** [computed]. The averages are zero to 16 digits.
- **Its entropy form.** Among all such unbiased weights there is one of largest entropy. It has 6.19 bits, out of at most log₂ 85 = 6.41, and it leaves out no direction. By a standard duality, such a law exists exactly when nothing survives [argued].

In Obelisk terms: under this law every allowed change is orthogonal to "no change". The weights here are found, not assumed, but the family of changes is supplied.

So within this family the string is an isolated point. This holds for small changes at levels 2 and 3. It says nothing about theories far away from the string.

### Two waves at many levels, or three waves at one [computed]

The range of e that passes the two-wave test shrinks as more levels are used:

| Dimension | Levels 2–4 | Levels 2–8 | Levels 2–24 |
|---|---|---|---|
| 4 | −0.25 to 0 | −0.089 to 0 | −0.014 to 0 |
| 25 | −0.0005 to 0 | −0.0001 to 0 | −0.00002 to 0 |
| **26** | **only 0** | **only 0** | **only 0** |

- At the critical dimension, 26, even two waves leave no room for this rival. The boundary has no slack.
- In 4 dimensions the range seems to shrink to zero, but I did not prove that. Up to level 36 it is −0.0064 to 0. So the rival in the table, e = −0.01, fails there even with two waves. Three waves reach the answer at level 2 alone.
- For superstrings this is different. There the two-wave range stays open at all levels (section 7b), so more waves are really needed.

### What is already known

- Arkani-Hamed, Cheung, Figueiredo and Remmen used processes with more particles to exclude several rivals [source: arXiv:2312.07652].
- Cheung and Remmen found that the open string *exactly saturates* an endless set of such bounds [source: arXiv:2505.05553]. That is the zero slack above.
- Basile, Remmen and Staudt exclude the simplest rival of the open *superstring*, and show that the bosonic string is fixed if one assumes the fewest states [source: arXiv:2603.04485].
- Remmen and Strominger derive all open string amplitudes from a short list of assumptions [source: arXiv:2612.00152].

So the direction of this answer is known. What I add is the reading as memory and entropy, the state counts for string and rival side by side, and the certificate. I did not find those in the papers I read, but I did not do a full search.

### The run (`Many.obl`, 10 judgments, all hold; 8 of 8 planted errors caught)

| Judgment | Result |
|---|---|
| `covers([two], isstring)` (two waves, levels 2 to 24) | **Collision (`string`, `rival_a`)**: 1 bit left |
| `covers([three], isstring)` | Determined: 0 bits left, on these four cases |
| `covers([mem3], isstring)` | Determined: memory alone decides it |
| `force(mem3, 1, three)` | **Is** |

**Forced:** among the changes tested, only the string keeps every state positive. **Supplied:** the family of changes, the open bosonic string as the starting point, lowest order, levels 2 and 3. **Minimum repair:** one more wave on each side.

**Next irreducible reduction.** The closed string, which is the one with gravity. Basile, Remmen and Staudt say that this extension is still to be done. A closed string is, at lowest order, built from two open ones. Does the zero slack carry over?

## 7d. The closed string, the one with gravity

**The question.** Does the zero slack of the open string (section 7c) carry over to the closed string?

**What was tested.** The closed bosonic string at lowest order, cut in the middle, with three waves in and three out. Level 1 is the massless level, where the graviton is. Level 2 is the first heavy level. The table is computed from the sphere integral itself, not from the open string. All numbers are for 4 dimensions unless stated.

### The states [computed]

| Level | Dimension | Open string, from section 7c or counting | Closed string: states found | Known | Negative |
|---|---|---|---|---|---|
| 1 | 4 | 2 (photon) | **3** (1.58 bits) | graviton 2 + dilaton 1 | 0 |
| 1 | 5 | 3 | **6** (2.58 bits) | graviton 5 + dilaton 1 | 0 |
| 2 | 4 | 6 | **21** (4.39 bits) | 21 | 0 |
| 2 | 5 | 10 | **55** (5.78 bits) | 55 | 0 |
| 3 | 4 | 13 | 85 (6.41 bits) | up to 91 | 0 |

- **The graviton comes out on its own.** I put in only the sphere integral and the outer waves.
- **The closed string's memory is the set of pairs of open states.** If the open string has N states, the closed one has N(N+1)/2. Gravity's memory is the open memory, paired with itself.
- At level 3, three waves reach 85 of the 91 pairs. The count is stable, with a clear gap. I did not find out why 6 are missing. More waves may reach them.

### Zero slack [computed]

I needed changes that split correctly on *every* cut, because on a sphere any group of waves can come together. I used sums over four waves, with weights that are linear in each momentum. The far side of a cut then adds up to the momentum of the state in the middle. This gives six independent kinds of change.

| Change (first kind) | Level 1: states / negative | Level 2: states / negative |
|---|---|---|
| none | **3 / 0** | **21 / 0** |
| +1% | 13 / 6 | 40 / 11 |
| −1% | 13 / 6 | 40 / 9 |

- Each of the six kinds alone is negative somewhere, in both directions, at each of the two levels.
- **For all mixtures there is a certificate** at levels 1 and 2 together, and at level 2 alone. It is the same kind as in section 7c, and the logic is proved in Lean [`certificate_full`]. I repeated it with three other sets of waves on three grids, and found it at once each time.
- The unbiased law of largest entropy has 4.93 bits, out of at most 5.00. So it is almost even over all the missing directions.
- At the graviton level alone, 40 searches found no mixture that survives, but I found no certificate there.
- Two waves cannot do this. At level 2 the string has positive strength in every spin that two waves can reach. A small enough change stays hidden there [argued].

### What does survive: more space [computed]

A method that rejects everything proves little. So I gave it a case that must pass: the same string, whose waves have a small momentum in a hidden fifth direction.

| | Level 1: states / negative | Level 2: states / negative |
|---|---|---|
| No hidden direction | 3 / 0 | 21 / 0 |
| Small hidden direction (size 0.03) | **6 / 0** | **55 / 0** |

The memory grows here too, as it does for the bad changes, but every new state is positive. So memory growth alone is not the sign of failure. **The sign is what kind of states the growth calls up.**

This change is not one of the six kinds. It moves the momenta themselves. That is why it does not contradict the certificate.

### Checks

- The changes split correctly on a cut: the error goes to zero in step with the cut.
- The power series agree with direct evaluation to 9 digits.
- A constant change gives the exact known answer to 3 parts in a million.
- A different grid moves the tables by at most 5 parts in a thousand for the smallest change, and by about 1 part in 5,000 or less for the others.

### The run (`Closed.obl`, 11 judgments, all hold; 8 of 8 planted errors caught)

| Judgment | Result |
|---|---|
| `covers([two], three)` | **Collision (`string`, `changed_up`)** |
| `force(more, 1, three)` | **Both**: more memory can be healthy or not |
| `force(change(more, three), 1, space)` | **Is**: healthy growth is added space, on these cases |
| `covers([three], same)` | **Collision (`string`, `hidden_direction`)**: 1 bit left |
| `covers([three, space], same)` | Determined |

**Forced:** in this family, the closed string is isolated, gravity included. **Supplied:** the family of changes, the bosonic string, flat space, lowest order, levels 1 and 2. **Minimum repair:** one answer, "how much space is there?"

**Next irreducible reduction.** What is left open is the space itself. Section 7b gives an upper limit: 26 dimensions here, 10 for the superstring. Below that limit nothing here chooses. Does anything force which space?

### Limits

- **The rival of section 7b is not one of the six kinds.** I do not have its many-wave form, so this run does not settle it.
- The outer waves are tachyons, the lowest state of the bosonic string. The superstring, which has none, was not tested.
- The certificate is a computer calculation with finite accuracy, not a formal proof.
- It covers small changes only. It says nothing about theories far away.
- Basile, Remmen and Staudt write that extending this kind of test to closed strings was still to be done [source: arXiv:2603.04485]. One search (December 26) found no later paper that does it. That is one search, not a review.

## 7e. Which space?

**The question.** Section 7d fixed the string but not its space. Does anything force the space?

**The new demand: the donut.** All tests so far used a sphere. The next surface is a donut. It counts all states at once, as they go round a loop. A donut has no preferred direction, so the count must not change when the donut is turned.

### The amount of space is forced [computed]

I used the states that the tables found: per side 2, 6, 13 in 4 dimensions and 3, 10 in 5.

| The string in | Change when the donut is turned |
|---|---|
| 4 flat directions, nothing else | 2 × 10² |
| 10 flat directions, nothing else | 5 × 10¹ |
| 25 flat directions, nothing else | 0.3 |
| **26 flat directions** | **0** (to 14 digits) |
| 4 flat directions and 22 hidden circles, any size tried | **0** (to 14 digits) |

The sphere only gave an upper limit: at most 26. The donut turns it into an equality. Among the cases tested, the total must be exactly 26, hidden directions included.

It also asks for *completeness*. On a circle, a string can carry momentum and it can also wind round. The full set passes. Momentum alone fails, and so do the two half-sets that I tried.

### The size of a circle is not forced

- **Many waves do not force it.** With three waves in and three out, some with momentum and some with winding, I tried five sizes and four sets of charges. Nothing is negative at any size [computed]. The condition that links the two sides is a whole number for every size [Lean: `level_match`].
- **The donut does not force it.** Every size tried passes.

### R and 1/R are one world

Exchange momentum with winding, and size R with 1/R. Every product of two waves stays the same [Lean: `swap_products`]. So no record built from such products can separate the two sizes. In Obelisk terms, this collision has no repair, because there is nothing to repair. It is one world with two descriptions.

This is known as T-duality. What it adds here is a link: it is hidden size again (section 7a), now for a single circle.

### Entropy: the average forgets, the count remembers [computed]

I compared circles of different size with size 1.

| Question | R = 1.3 against R = 1 | R = 2 against R = 1 |
|---|---|---|
| Smooth average, cool (t = 1) | 10% | 70% |
| Smooth average, warm (t = 0.25) | 0.1% | 9% |
| Smooth average, hot (t = 0.06) | **7 × 10⁻¹⁴** | 4 × 10⁻⁶ |
| Sharp count up to a fixed mass, 9 to 130 bits of states | **always 14% to 42% apart** | always 14% to 33% apart |

- The hot average has the same value for every size. This is your record's point: "Every fixed question eventually becomes blind to the distinction." (Dec 12).
- I expected the sharp count to go blind as well. **It does not.** Counts and averages are different records, as your record also says: "State count, difference saturation, and weighted entropy must not be equated."

### One size stands out, but it is not forced

- **It is the only size that the swap leaves unchanged** [Lean: `fixed_size`]. This is the same question as for ghost parity in section 4: which vacuum does the swap leave alone?
- **It has the most massless states** of the sizes tried: 676 against the usual 576. Move 1% away, and the extra ones are gone [computed].
- **It is a turning point of the loop energy.** In the simplest case the energy has the shape R + 1/R [computed, to 6 digits], which is least at R = 1 [Lean: `energy_least`].
- **But the sign of that energy depends on what else is in the world.** With one sign, R = 1 is a valley. With the other, it is a hill. So the size is not forced. It is the one natural candidate.

### Two different spaces that answer alike [computed]

There are exactly two spaces of a special kind in 16 dimensions, called E₈+E₈ and D₁₆⁺ [standard].

| Question | E₈+E₈ | D₁₆⁺ |
|---|---|---|
| How many vectors of each length, up to length² 16? | 1, 480, 61920, 1050240, … | **the same** |
| About 2 of the 480 shortest at a time | | **the same** |
| About 3 at a time (27 kinds) | | **the same** |
| About **4** at a time (270 kinds) | | **143 kinds differ** |
| Example: four at right angles, first one fixed | 18,884,880 | 18,454,800 |

So the two spaces have equal entropy at every level tested, and they are different. The minimum repair is a question about four at a time.

That the full counts agree up to three and differ at four is known. On actual surfaces the two agree up to four holes, and first differ at five [source: arXiv:0903.4107]. So a surface is a weaker question than a count.

### The run (`Space.obl`, 18 judgments, all hold; 18 of 18 planted errors caught)

| Judgment | Result |
|---|---|
| `covers([waves], full)` | **Collision (`bare`, `small`)**: the sphere does not see the total |
| `covers([donut], full)` | Determined |
| `force(donut, 1, is_mid)` | **Both**: the size is free |
| `covers([waves, donut, hot, extra], is_E)` | **Collision**: 1 bit left |
| `covers([waves, donut, hot, extra, four], is_E)` | Determined |
| `covers([…, all six records], is_small)` | **Collision (`small`, `large`)**: this one never goes away |

**Forced:** the total amount of space, and its completeness. **Supplied:** the kind of space tested (flat, and flat tori), and lowest order plus one loop. **Minimum repair:** for the twins, one question about four vectors. For R and 1/R there is none.

**Next irreducible reduction.** The sign of the loop energy. It decides if R = 1 is a valley or a hill, and it depends on the balance of matter in the world. That is the first place in this chain where the answer needs *which matter there is*. Section 7f takes this up.

### Limits

- All of this is the bosonic string, which has a tachyon. Its full loop energy is infinite. I computed only the part that depends on R, in the simplest case.
- I tested flat space and hidden circles, not curved spaces.
- "Total 26" is shown for the cases in the table. The general statement is standard, and I did not prove it.
- Nearly everything here is known physics. What I add is the way of asking: which record separates which spaces, and the table of averages against counts.

## 7f. Does matter decide the size of hidden space?

### Grounding: the donut is the four-charge plane

This section starts from the register and from `.obl`, not from physics. A donut has two loops. A closed path on it is a profile of two bits, (x₁, x₂).

| On the donut | In Obelisk |
|---|---|
| How many times two paths cross, odd or even | The comparison, B(x,y) = x₁y₂ ⊕ x₂y₁ (F8) |
| Cut along a, turn once, glue again | The turn, T_a(x) = x ⊕ B(a,x)·a (F18) |
| A rule for the sign that a fermion picks up round each loop | A refinement q of B: q(x⊕y) = q(x) ⊕ q(y) ⊕ B(x,y) |

The record already has the parts. `RefinementTable.lean` proves that B has exactly four refinements: three are carried into each other, and one is fixed by everything. `SpinRing.lean` proves that "a ring carries exactly two spin structures". What I add is that these are the donut test of section 7e.

### The minus sign of fermions is forced [`.obl` and Lean]

The four `Donut_….obl` files derive this with only `other` and `change`. They have 14 judgments, and all hold, on my evaluator and on the record's own.

1. q = r₁x₂ ⊕ r₂x₁ ⊕ x₁x₂ is a sign rule for every choice of r₁, r₂. (64 cases)
2. A turn sends (r₁, r₂) to (r₁⊕r₂⊕1, r₂), and the other turn does the same with the roles exchanged. (16 cases)
3. So the bit `change(r1,r2)` never changes. The rule that has it is left alone by both turns. The other three form one family.
4. Give the three rules signs, and ask that the total does not change when the donut is turned.
   - **8 fermions: the rule that makes spinors is counted with a minus. `force` answers Is.**
   - 16 fermions: with a plus.
   - Without the donut, `force` answers **Both**.

One line, in `Donut_4_Signs.obl`, is marked as an input from physics: for 8 fermions one of the turns carries a minus, and for 16 it does not. The rest is derived. [Lean: `every_rule`, `turns_keep_the_odd_bit`, `even_rules_are_one_family`, `spinor_sign_forced`]

So the minus sign of matter is not put in by hand. It is what is left when the count must not depend on how the donut is turned.

### The menu: five worlds [computed]

Now take three groups of loops, with 8, 16 and 16 fermions. Each group picks a rule. Ask three things: the total does not change under the turns, there is one graviton, and every number of states is a whole number. I tried all 243 sign patterns. Five worlds remain.

| World | Tachyons | Massless bosons | Massless fermions | Balance |
|---|---|---|---|---|
| E₈×E₈ | 0 | 4032 | 4032 | **0** |
| SO(32) | 0 | 4032 | 4032 | **0** |
| **SO(16)×SO(16)** | 0 | 1984 | 4096 | **−2112** |
| SO(16)×E₈ | 16 | 3008 | 2048 | +960 |
| SO(32), second kind | 32 | 4032 | 0 | +4032 |

These are known worlds [standard]. I did not put them in. Finer groupings give more worlds, which I did not search.

### What the matter does to the size [computed]

Each world gets one hidden circle. The energy is the sum over all states round the loop.

| Matter | Energy against size | The size is |
|---|---|---|
| Balanced (E₈×E₈, SO(32)) | exactly 0 at every size | **free** |
| Too many fermions (SO(16)×SO(16)) | 431.36 at R = 1; 494.3 at R = 0.75 and 1.33; 726.3 at 0.5 and 2 | **in a valley at R = 1** |
| Too many bosons | minus infinity | not defined: there is a tachyon |
| Balanced, but the circle flips the sign of fermions (type II) | −0.0010 at R = 3; −0.039 at 2; −0.72 at 1.45 | **sliding** down to R = √2, where a tachyon starts |

- Section 7e left open whether R = 1 is a valley or a hill. **On this menu it is never a hill.** A hill would need too many bosons, and here that always comes with a tachyon.
- In the first two rows the swap R ↔ 1/R holds exactly. It leaves only R = 1 alone, so if anything is singled out, it is that size.

### The valley is not a resting place

**This is the most important limit.** I changed only the size. A hidden circle has 16 more directions to move in, called Wilson lines. Fraiman, Graña, Parra De Freitas and Sethi studied them all [source: arXiv:2307.13745]. At this same point they find a minimum in the size, as I do, but the energy goes *down* along some of the other directions. They find that every point of largest symmetry is unstable. The strength of the coupling also rolls, because the energy is not zero.

So matter decides how the size behaves. It does not give a world at rest, in any case tested here.

### Entropy: the fair bit [computed]

"Boson or fermion" is one bit. By your δ law it is fair when δ = 4p(1−p) = 1, and forced when δ = 0 (CHAIN, step 13).

| | Balanced worlds | The three unbalanced worlds |
|---|---|---|
| At each whole level | δ = 1 exactly | δ tends to **8/9**: two fermions for each boson |
| At each half level | no states | δ = 0: only bosons |
| Hot average over all levels | δ = 1 | **δ = 1**, to 8 digits |

- In the unbalanced worlds no single level is fair. The hot average is fair in every world, even in the ones with tachyons.
- So the fair average does not tell which world is safe. Again, the average forgets what the count remembers.
- **A guess of mine that failed.** I expected that what is left of "bosons minus fermions" in the hot average would settle to the loop energy. In the range that I could compute, it does not settle. I dropped it.

### The run (`Matter.obl`, 15 judgments, all hold; 18 of 18 planted errors caught)

| Judgment | Result |
|---|---|
| `force(one, 1, other(more_b, tachyon))` = 0 | On this menu, too many bosons and a tachyon are the same bit |
| `force(more_f, 1, valley)` | **Is** |
| `covers([match], free)` | **Collision (`E8E8`, `flipped`)**: balance alone does not decide |
| `covers([match, flip], free)` | Determined |
| `force(tachyon, 0, valley)` | **Both** |

In the Donut files I spoiled 17 formulas, one at a time. 16 were caught. The other one is still a true statement after the change.

**Forced:** the sign of fermions, and the menu, from B and the turns. How the size behaves, from the balance and the flip. **Supplied:** the grouping 8, 16, 16; the one marked input; one circle; one loop. **Minimum repair:** two bits, "is the matter balanced?" and "does the circle flip the sign?". Without tachyons, they decide between free, valley and slide.

**Next irreducible reduction.** All of this starts from one input: a turn carries a minus for 8 fermions and not for 16. Can Obelisk's own sign law give it? Section 7g takes this up.

### Limits

- One loop only, and flat hidden directions only.
- Nearly all the physics here is known. What I add is that it can be built from B and the turn, with the sign derived in `.obl`.

## 7g. Where the last borrowed sign comes from

**The question.** Section 7f took one sign from physics: a turn of the donut carries a minus for 8 fermions, and not for 16. Can Obelisk's own sign law give it?

**Yes, with one identification:** the two loops of the donut act on the loop bit as the record's two replies do. One reads it and the other changes it. The sign law is CHAIN step 8 (XZ = −ZX) and the dictionary's rule for composing signed words (`word`): p′ = p + q + 2⟨z,u⟩, mod 4.

### The derivation [`.obl` and Lean]

A pair of fermions goes round a loop a whole number of times, n. Only odd or even matters, so it is one bit. Its phase under a turn is i^p.

1. **The quarter turn is forced, from the two replies.** Let Z read the loop bit and X change it. They disagree by a sign, and their signed product Y = iXZ squares to one. A turn that carries X to Y, or to −Y, must give the odd loop the phase i or −i, compared with the even one. No rule about phases is assumed. [Lean: `replies`, `lift_quarter`] Control: without the i in Y, the phase disappears. [`lift_unsigned`]

   The word rule gives the same answer. It says p(a+b) = p(a) + p(b) + 2ab. Two odd loops together are even, so 0 = 2p(1) + 2. Then p(1) is 1 or 3: the phase is i or −i. `force` answers **Is** for "quarter turn" and **Both** for its direction. [`Sign_1_Law.obl`; Lean: `quarter_forced`]
2. **Eight fermions get a minus.** They are four loop bits. In the spinor rule two of them are odd, so the phase is i² = −1. The direction does not matter, because (−i)² = −1 too. The other two rules are swapped, with nothing extra. [`Sign_2_Eight.obl`]
3. **Sixteen get a plus.** Two blocks of eight: (−1)·(−1) = +1. [`Sign_3_Sixteen.obl`; Lean: `lift_eight_sixteen`]
4. **The sign of matter follows.** Give each turn an unknown overall sign, and ask that the total does not change. That overall sign is forced too, and spinors count with a minus for 8 and a plus for 16. [`Sign_4_Total.obl`]

The four files have 16 judgments, and all hold, on my evaluator and on the record's own. I spoiled 15 formulas, one at a time. 13 were caught, and the other two are still true statements after the change.

### It goes deeper: the gates know the number 8 [computed]

Let A count the even loops and B the odd ones. The two turns of the donut act as

- (A, B) → (A, iB), and
- (A, B) → (A+B, A−B)/√2.

**These are the record's own gates.** CHAIN step 25 has U = (1 + iW)/√2, for a signed word W. The first turn is that gate along Z, up to one overall phase. The second is a product of three such gates. Together they make 192 elements.

- **Three rounds of both turns are a pure number**, an eighth root of 1 [Lean: `three_rounds`, `eighth_power`]. So a count can stay unchanged only if its degree is a multiple of **8**.
- **At degree 8 there is exactly one unchanged count**: x⁸ + 14x⁴y⁴ + y⁸ [Lean: `eCount_phase`, `eCount_other`]. Read as a count of vectors, it is 1, 240, 2160, 6720, 17520. **That is E₈.**
- **At degree 16 there is again exactly one**, its square: 1, 480, 61920, 1050240. That explains the twins of section 7e. E₈+E₈ and D₁₆⁺ *must* have the same counts, because the gates leave only one possibility.
- **At degree 24 there are two**, for the first time. So 24 is the first size where counting can tell two spaces apart.

In Obelisk terms: at 8 and 16 the count is *forced*. At 24 it becomes *free*.

### What is still supplied

- **The two loops act as the two replies** on the bit of a fermion pair: one reads odd or even, the other changes it. In physics this is so: one loop counts the pair modulo 2, and the other adds one unit. The identification with the record's replies is mine.
- **A turn carries signed words to signed words.** This is what it means to cut the donut, turn once and glue again.
- **The count must not change** under the turns.

So the borrowed input went from "a minus for 8 and none for 16" to "the two loops are the two replies". The number 8 is no longer put in. It comes out.

### What is known

The two gates, the 192 elements and the unchanged counts at 8 and 24 are known mathematics (Gleason's theorem on codes, 1970) [standard]. What I add is that the gates are the record's gates, that the sign of matter comes from the word rule, and the `.obl` derivation. The record names Gleason in a few files. In the lines I read, it means his theorem on probabilities, not the one on codes.

**Next irreducible reduction.** At 24 the count is free for the first time: two unchanged counts, so one number is left to choose. What does Obelisk's algorithm need to separate the spaces, and does entropy choose one? Section 7h takes this up.

## 7h. Size 24: which entropy chooses a space?

**The question.** At sizes 8 and 16 the count of a space is forced. At 24 one number is free. What does Obelisk's algorithm need to tell the spaces apart, and does entropy choose one?

I use the bit version first: sets of 24-bit words in which every weight is a multiple of 4, and which are their own check. There are nine of them. Then I take the real spaces, of which there are 24.

### Forced

1. **One free number.** Every count of size 24 is fixed by *a*, the number of words of weight 4: 1, a, 759 − 4a, 2576 + 6a, and then the same backwards. It is unchanged under both turns of section 7g. [Lean: `count24_words`, `count24_other`]
2. **The record's turn keeps the rule** exactly when its word has weight 2 mod 4. The turn is x → x ⊕ B(x,a)·a, the T_a of F18. [`Size24_1_Keep.obl`; Lean: `turn_keeps_rule`]
3. **Turns join all nine spaces.** I started from one space and used only such turns. All nine were reached, each one next to 2047 others (counted with repeats). [computed, exact]

**So symmetry cannot choose.** All nine lie on one path of turns.

| Space | words of weight 4 | share of all labelled copies |
|---|---|---|
| d24 | 66 | 0.000004 |
| d16 e8 | 42 | 0.0005 |
| e8 e8 e8 | 42 | 0.0002 |
| d12 d12 | 30 | 0.003 |
| d10 e7 e7 | 24 | 0.033 |
| d8 d8 d8 | 18 | 0.085 |
| d6 ×4 | 12 | **0.454** |
| d4 ×6 | 6 | 0.409 |
| Golay | **0** | 0.015 |

The copies come from the turns alone. As a check, the Golay number is exactly 24! divided by the size of its known symmetry group, M₂₄.

### What the algorithm needs to tell them apart

- **One word at a time** names seven of the nine. `covers` fails for one pair: d16 e8 and e8 e8 e8 have the same count.
- **Two words together** do not separate that pair either. **Three do.** [computed: two at size 24. For three I computed the size-16 twins; adding e8 to both keeps the difference]
- The table of turns has the fixed numbers 2047, 1022, 508, 248, 248, 112, 112, 32, −32. They fit 2^(11−g) − 2^g, with g the number of words read together. So reading 0, 1, 2, … words gives 1, 2, 3, 5, 7, 8, 9 independent tables. I checked the first three directly. The rest rests on a theorem of Nebe that I know from memory and did not find in my search.

### Which entropy chooses?

| Entropy | What it asks | It chooses |
|---|---|---|
| **Copies** | Which space has the most labelled versions? | d6 ×4 |
| **Heat** | Which space has the largest count at a given temperature? | d24, the most short words |
| **Collision** | Send a word and flip each bit with chance p. Which output is most mixed? | **Golay, no short words** |

**Collision entropy is Obelisk's own.** It is the entropy of the record's one-bit theorem (THEORY.md, C38). Two noisy outputs differ in a given bit with chance r = 2p(1−p), which is half of the record's δ = 4p(1−p). The chance that they agree completely is the count of the space at that r.

**Theorem [Lean: `collision_picks_no_short_word`].** For every noise 0 < p < ½, that chance is strictly smallest when a = 0. The reason is one line: changing *a* adds a multiple of x⁴y⁴(x⁴−y⁴)⁴, which is always positive. Among the nine spaces only Golay has a = 0.

**Three more entropies agree** [computed, at 13 noise levels from p = 0.001 to 0.49]: Shannon, min-entropy and order one half all choose Golay, at every level.

### The real spaces: Leech

- The same rule (rank 24, one common number h) gives exactly **23** root systems, plus Leech with none. They match the known list of 24, and their weights add up exactly to the known mass formula. [computed]
- The count is θ = E₄³ + (N − 720)Δ, with N the number of shortest vectors and Δ always positive. So collision entropy under Gaussian noise chooses N = 0, which is **Leech**, at every noise level. [derived]
- **A much stronger theorem is known.** E₈ and Leech have the lowest Gaussian energy among *all* arrangements of points in 8 and 24 dimensions, not only these [Cohn, Kumar, Miller, Radchenko, Viazovska, arXiv:1902.05438]. In Obelisk terms: at 8 and 24, **collision entropy alone chooses the space, with no rule about words put in.** The link from their energy to collision entropy is my reading. The step is short: the chance that two blurred points agree is a Gaussian sum over their differences.
- By copies, Leech is only 0.0015% of the total. The largest share, 43%, is A3 ×8.

### Supplied

- **Which entropy to use.** The three give three answers. The record points to collision entropy, but "nature takes the most mixed one" is not proved anywhere here.
- Size 24 itself, and the rule that weights are multiples of 4.

### Limits

- **Collision entropy cannot decide size 16.** It sees only the one-word count, and there E₈+E₈ and D₁₆⁺ have the same one. So it does not choose between the two spaces that the heterotic string uses (section 7e).
- Golay and Leech have no short words. In a string on the Leech space, short vectors would be the extra forces, and there are none. This is not our world.
- The nine codes, their counts, Golay and Leech are known mathematics [standard]. What I add is the path by the record's turn, the comparison of entropies, and the Lean proof for collision entropy. I did not find that comparison in a source, but I did not search for it thoroughly.
- In `Size24_2_Nine.obl` the columns come from Python. One wrong entry was caught in 57 of 117 cases. Many of the others only rename a space, so they do not make a judgment false. The Python counts are the real check there.

**Minimum repair.** Say which question is asked. "Most mixed after noise" gives one answer at every noise level. "Most copies" and "largest count" give others.

**Next irreducible reduction.** At 16 the twins differ only when three words (bit version) are read together. An entropy of higher order reads more words at once. Does one choose between E₈+E₈ and D₁₆⁺? Section 7i takes this up.

## 7i. Size 16: entropy switches between the twins

**The question.** The heterotic string uses one of two spaces of size 16: E₈+E₈ or D₁₆⁺. They have the same count, so collision entropy ties. Does an entropy of another order choose, and which space does it take?

An entropy of order q weighs the likely results more as q grows. Order 1 is Shannon entropy and order 2 is collision entropy. An entropy of whole order n reads n − 1 words together.

### The answer

| Order of the entropy | Bits: more mixed | Real space: more mixed |
|---|---|---|
| below 2 (Shannon is order 1) | **e8 e8** | **D₁₆⁺** |
| 2 | tie | tie |
| between 2 and 3 | d16 | E₈+E₈ |
| 3 | tie | tie |
| between 3 and 4 | e8 e8 | D₁₆⁺ |
| 4 | e8 e8 | tie |
| above 4 | e8 e8 | E₈+E₈ |

At infinite order (min-entropy) the twins tie again in both versions, because the most likely result is the same.

**So entropy alone does not choose.** The answer depends on the order, and it switches at each tie.

### Why, for bits: all of it follows from one product

1. After noise, the output falls in one of 256 classes. Their chances are v + wX, with w = 8, 4, 2, 1 or 0, for both spaces. Only the number of classes of each kind differs: −1, +14, −56, +64, −21 (e8 e8 minus d16). [computed exactly; the step X is positive at every noise: Lean `step_pos`]
2. Reading j words together sees the difference −(2ʲ − 2)(2ʲ − 4)(2ʲ − 8). It is **zero for one, two and three**. [Lean: `three_word_rule`] Order n adds up all j from 1 to n. So orders 1, 2 and 3 of the power sum tie, and order 4 is the first to differ: −1344 X⁴. [Lean: `twin_ties`, `twin_order_four`]
3. **For every whole order from 4 on, e8 e8 is strictly more mixed, at every noise.** [Lean: `twin_strict`]
4. **For any order q** [derived, not in Lean]: five numbers that cancel on every cubic are a multiple of a fourth difference. So the power sums differ by a negative number times the fourth derivative of x^q, that is q(q−1)(q−2)(q−3)·x^(q−4) at some point. The sign switches at 1, 2 and 3. For Shannon entropy the fourth derivative of x ln x is 2/x³, which is positive. So Shannon takes e8 e8 at every noise. I also computed 16 orders at 8 noise levels, with 60 digits, and all agree.

### Why, for real space

- The twins agree for one, two and three vectors together, and first differ at **four**. So orders 2, 3 and 4 tie, and order 5 is the first whole order to differ. [known: Igusa and Schottky; I computed it again from theta sums]
- **At wide blur the rule is exact to leading order** [derived]: the difference is q(q−1)(q−2)(q−3)(q−4)/120 times one number. One more factor means one more switch. That is why the answer below order 2 is the opposite of the one for bits.
- **Tested** [computed, by random sampling]: seven orders at three widths of blur. All 21 signs come out as in the table, by 5 to 23 standard errors. The number itself agrees with a closed formula.
- **At narrow blur** I confirmed only part of the table. D₁₆⁺ wins below order 2 (Shannon by 6 to 9 standard errors at three widths). Between 2 and 3 it is not settled: E₈+E₈ by about 3 at two widths, D₁₆⁺ by 0.6 and 1.5 at two narrower ones. Above 3 the sampling was too noisy to tell.

### Forced, supplied, repair

- **Forced:** the ties, the switches for bits, and the winner at every whole order for bits.
- **Supplied:** the order of the entropy, and whether noise acts on bits or on real positions. `Size16_1_Switch.obl` states the switching rule and draws the consequences: below order 2, the answer *is* the bit "real space or bits".
- **Minimum repair:** to choose a space by entropy, give a reason for the order. Collision entropy (order 2), which the record uses in its one-bit theorem, is exactly a tie.

### What it says about the string [my reading]

A closed string on the donut reads one vector at a time, so it cannot tell the twins apart. That fits section 7e. It is known that surfaces with four holes still do not tell them apart, and surfaces with five holes do [Grushevsky and Salvetti Manni, arXiv:0809.1391, who disproved the conjecture that they never do]. So the first difference in the plain count is very deep. Entropy cannot be used as a short way to choose E₈×E₈. Section 7f stands: what separates the two is which forces and matter they carry.

**A limit.** I did not find this switching rule in a source, but I did not search for it thoroughly. The two spaces, their equal counts and the four-vector difference are known.

**Next irreducible reduction.** The number of vectors that must be read together is 3 for bits and 4 for real space. Why one more? My guess was the carry. Section 7j tests it, and the guess is wrong.

## 7j. The carry: where does real space get its extra tie?

**The question.** Bits need three words to tell the size-16 twins apart. Real space needs four. My guess in section 7i: a real number is a bit plus a carry (m = a + 2c), and bits throw the carry away. The dictionary's rule for signed words has its own carry, 2⟨z,u⟩. Does the carry give exactly one more tie?

**No. My guess was wrong.** The carry with finite phases gives far too many ties. The extra tie comes from the Gaussian weight on the carry.

| Way of reading | 1 word | 2 | 3 | 4 | Tells d24 from Golay with one word? |
|---|---|---|---|---|---|
| Bits | tie | tie | differ | differ | yes |
| Bits plus 1, 2 or 3 carry bits, finite phases | tie | tie | tie | tie | **no** |
| Real space, Gaussian weight | tie | tie | tie | differ | yes |
| Real space, any other weight I tried | tie | tie | differ | not computed | yes |

### What I found [computed]

1. **Finite carry sees nothing.** I added 1, 2 or 3 carry bits, with phases that are 8th, 16th or 32nd roots of 1, at random settings. Not one of 26,500 cases showed a difference. It is also blind between d24 and Golay, which differ already for one word as bits. So these phases see only what all spaces of the same size share. *Why [my reading of standard theory]:* such finite sums are what the counts look like at their "cusps". For self-dual spaces whose weights are multiples of 4, every one looks the same there.
2. **Real space needs exactly the Gaussian.** With the Gaussian, three vectors tie to 1 part in 10¹⁵ at random settings. Four other weights break that tie: exp(−3t²) by up to 0.2%, exp(−4√t) by up to 0.01%, (1+t)⁻⁸ by up to 3 parts in 10⁸, and a Gaussian plus 1% of a second Gaussian by 0.01%. Raising the cut-off from 14 to 20 changes nothing. All of these weights still see the one-word difference between d24 and Golay.
3. With the Gaussian, four vectors differ (by up to 3%), as known.

`Carry_1_Readers.obl` holds this table (columns from Python) and draws the conclusions. One of them: a way of reading that sees a one-word difference but ties at three words is the Gaussian. One wrong entry was caught in 53 of 120 cases.

### What it means in Obelisk terms [my reading]

- The record's finite sign rules, with their carry 2⟨z,u⟩, cannot see the difference between the twins at any depth.
- What sees it is the real completion with a Gaussian weight. CHAIN step 9 says of the cone: *"Supplied: the real completion."* So the extra tie lies exactly in the part the record supplies, not in the part it derives.
- Two standard facts point to why the Gaussian is special. It is the weight that the Fourier transform leaves unchanged, and for bits the "other" turn of section 7g, (A,B) → (A+B, A−B)/√2, plays that role. It also has the most Shannon entropy among all weights with a given spread. I did not prove that either fact is the reason here.

### Forced, supplied, repair

- **Forced** [computed]: finite carry ties everywhere; the Gaussian ties at three and differs at four; the other weights differ at three.
- **Supplied:** the Gaussian weight, that is, the real completion.
- **Minimum repair:** to get "four vectors" from Obelisk, supply the Gaussian weight on the carry, or derive it. Finite phases are not enough.
- **Known:** that the twins tie for three vectors in real space and differ at four (Igusa; Grushevsky and Salvetti Manni). From memory, Runge showed that the tie at three is the single relation among eight theta values of genus 3. I did not find that paper in my search.
- **No new Lean this time.** These results are computed.

**Next irreducible reduction.** Among all weights with a fixed spread, the Gaussian has the most Shannon entropy. Does an Obelisk entropy principle supply it? Section 7k takes this up.

## 7k. Does an entropy supply the Gaussian?

**The question.** Section 7j found that only the Gaussian weight gives real space its extra tie. Among all weights with a fixed spread, the Gaussian has the most Shannon entropy. Can an Obelisk entropy principle, at fixed spread, supply it?

**Short answer.** Shannon entropy can. Collision entropy cannot. But the record has no maximum-entropy principle, and it warns against one. Two plain conditions give the Gaussian without any entropy.

### First, the difference itself, counted directly [computed, exact]

Section 7j used theta sums. Here I counted roots (vectors of length² 2) in the two real spaces.

- **Three roots:** they fall into 49 patterns of angles. Every pattern has the same count in E₈+E₈ and in D₁₆⁺.
- **Four roots:** 945 patterns, and 393 have different counts. Example: one root at an angle to three roots that are at right angles to each other (the D4 shape). E₈+E₈ has 7,257,600 of them and D₁₆⁺ has 2,096,640.

### Which entropy, maximised at fixed spread, gives a tying weight? [computed]

For each order a of Rényi entropy I took the weight with the most entropy at the same spread (two spreads, 10 random settings, two cut-offs).

| Order a | Weight of greatest entropy | Three vectors |
|---|---|---|
| **1 (Shannon)** | **Gaussian** | **tie** (to 1 part in 10¹⁵) |
| 0.8, 0.9, 0.97 | a heavy tail, (1 + ct)^(−1/(1−a)) | differ, 4 parts in 10⁶ to 0.5% |
| 1.03, 1.1, 1.5 | cut off, (1 − ct)₊^(1/(a−1)) | differ, 3 parts in 10⁶ to 0.02% |
| **2 (collision)** | cut off, (1 − ct)₊ | **differ**, 0.01% to 0.05% |
| 3 | cut off | differ at spread 1.5 (0.4%) |

Order 3 at the small spread is an exception that I checked. Its weight reaches only 2 of the 8 parity classes, so the table falls back to one word, and one word always ties. Even orders very close to 1 differ, so the Gaussian is exact, not approximate.

### Without entropy: two conditions [Lean: `maxwell`]

**Theorem (Maxwell, 1860; proved here in Lean).** Let a weight read each coordinate on its own, and let the weight of two coordinates depend only on their length. Then it is a Gaussian. Lean: if φ is continuous and φ(x) + φ(y) = G(x² + y²) for all x, y, then φ(x) = a·x² + b.

**Why these two conditions fit.** The twins are not the same space with the coordinates moved. They agree only in lengths and angles. So a weight that sees their agreement must depend only on lengths and angles. The bit tables of sections 7h to 7j read one coordinate at a time. The two together force the Gaussian.

### In Obelisk terms [my reading]

- **Two routes give the same weight.** (1) Greatest Shannon entropy at fixed spread. (2) Read coordinates one at a time, and see only comparisons. Route (2) is closer to the record. Bits are read one coordinate at a time, and a table of lengths and angles is a real form of the record's comparison B(x,y) (F8).
- **Two entropies, two jobs.** Collision entropy chose Golay and Leech among spaces (section 7h). It cannot supply the Gaussian. Shannon entropy, or Maxwell's two conditions, supplies the weight. Collision entropy then scores the spaces.
- **The record says free is not maximum entropy:** "Free does not necessarily mean maximum entropy. A question whose possibilities occur in a 999-to-1 ratio is still free." (FRAMEWORK.md, line 210). So route (1) would add a new principle. Route (2) needs no entropy.

### Forced, supplied, repair

- **Forced:** [Lean] reading coordinates on their own plus seeing only length gives a Gaussian. [computed] Of the entropies tried, only Shannon at fixed spread gives a weight that ties.
- **Supplied:** route (1) or route (2). And still the real numbers themselves (CHAIN step 9).
- **Minimum repair:** in place of "the Gaussian weight", say "reads coordinates one at a time, and sees only lengths and angles". These are two plain conditions instead of a formula.
- **Known:** Maxwell's theorem and the maximum-entropy property of the Gaussian are classical [standard]. The Lean proof, the Rényi comparison and the root counts are mine.

**Next irreducible reduction.** The record's comparison B(x,y) is one bit, the parity of an overlap. Is there a forced way to extend it to a length and an angle? Section 7l takes this up.

## 7l. Lifting the record's comparison

**The question.** Section 7k showed that a weight that reads coordinates one at a time and sees only lengths and angles must be a Gaussian. The record's comparison B(x,y) is one bit: the overlap of two words, mod 2. Does it lift in a forced way to a length and angle? And does a bit reader that sees only such comparisons give real space's extra tie?

**Answer.** The lift is forced. But the reader it gives does not tie at three words. So the extra tie does not come from comparisons alone. It needs the carry with the Gaussian weight, as in section 7j.

### Forced [Lean]

1. **There is only one lift.** Take a comparison of two bits that is zero when either bit is 0, and equals B when both are 1. It is an odd multiple of the overlap. [`lift_is_overlap`] For 0/1 words the overlap is exactly their real inner product, which gives lengths and angles.
2. **Maxwell on bits.** A reader that reads one place at a time and sees only comparisons must be a "Gaussian on bits". For three words, comparisons miss exactly one thing. The column sets {111, 100, 010, 001} and {110, 101, 011, 000} have the same comparisons [`same_comparisons`] but a different triple overlap [`different_triple`]. A reader that gives them the same total satisfies one condition, and that condition forces the form. [`bit_maxwell`, `bit_gauss_sees_comparisons`]

### Computed

| Comparison read | 2 words | 3 words | 4 words | Sees d24 vs Golay with one word? |
|---|---|---|---|---|
| Overlap mod 2 (the record's B) | tie | tie | tie | no |
| Overlap mod 4 (the dictionary's refinement) | tie | tie | tie | no |
| Overlap mod 8 or mod 16 | tie | differ | differ | yes |
| Whole overlap | tie | differ | differ | yes |
| Real space: bits plus carry, Gaussian (section 7j) | tie | tie | differ | yes |

**Exact count.** I sorted all 16,777,216 triples of words by their whole comparisons (three weights, three overlaps). There are 785 kinds, and 393 of them have different counts in the two spaces. The simplest one is three weight-4 words with no places in common: e8 e8 has 1,176 such triples and d16 has 2,520.

**So:**
- The record's own finite comparisons (mod 2 and mod 4) see nothing, at any number of words. This is the same blindness as the finite carry in section 7j.
- The first lift that sees anything (mod 8) already sees the difference at three words, just as plain bits do.
- No bit reader that sees only comparisons gives real space's pattern. `Compare_1_Lift.obl` draws this conclusion: a reader that sees something and still ties at three words is not on bits.

### In Obelisk terms [my reading]

- **The lift of B is forced.** So the second condition of section 7k, "sees only comparisons", can be stated with the record's own B. That part is derived.
- **On bits it is not enough.** Real space adds the carry: whole numbers with signs, weighted by a Gaussian. Bit triples differ, but in real space three roots tie (section 7k). I take this to mean that vectors with signs and carries balance the bit difference, but I did not check that step by step.
- **So the real completion (CHAIN step 9) stays supplied, but it is now narrow.** It is the carry, unbounded and weighted by a Gaussian. Reading one place at a time and seeing only comparisons are forced, and then the Gaussian follows by Maxwell.

### Forced, supplied, repair

- **Forced:** the lift is an odd multiple of the overlap [Lean]. A bit reader that sees only comparisons is a Gaussian on bits [Lean]. That reader differs at three words [exact count].
- **Supplied:** the carry, meaning whole numbers and signs, with no bound.
- **Minimum repair:** at the level of bits there is none. The extra tie needs the carry.

**Next irreducible reduction.** The record's dictionary composes signed words with p′ = p + q + 2⟨z,u⟩ mod 4: a carry with a bound. Is there a forced reason for the carry to have no bound? Section 7m takes this up.

## 7m. The carry bound

**The question.** The record composes signed words by p′ = p + q + 2⟨z,u⟩ mod 4: a carry with a bound. Section 7j showed that bounded carries see nothing. Is there a forced reason for the carry to have no bound?

**Answer.** No. The opposite is forced. With words of bits, the record's own rule is consistent exactly when the carry is counted mod 4. A carry with no bound is consistent only if the words themselves are whole numbers. So "no bound" does not come from the record. It is the same input as the real completion.

### Forced [Lean: `CarryBound`]

1. **Mod 4 the rule is consistent** (associative) for all words. [`word_assoc_mod4`]
2. **Mod 8 it is not.** [`word_not_assoc_mod8`] The reason: bits add with a ⊕ b = a + b − 2ab, so the two ways of grouping three words differ by 4·z₁·x₃·(x₂ − z₂). [`carry_defect`] For the words Z, X, X that is 4. So the rule fails mod every 2ᵏ with k ≥ 3 [`four_ne_zero_pow`], and it fails with no bound.
3. **Mod 2 the rule is consistent, but it loses the sign.** There 2⟨z,u⟩ = 0, so XZ = ZX. The record's sign law (CHAIN step 8: XZ = −ZX) needs the sign. [`word_assoc_mod2`, `sign_lost_mod2`]
4. **So bits, consistency and the sign law force the carry to be counted mod 4 exactly.** [`Bound_1_Carry.obl`]
5. **With whole-number words, the same rule is consistent with no bound.** [`whole_assoc`]

### Computed

Every operation built from the record's gates U = (1 + iW)/√2 lies in a finite set. There are 24 such operations on one place and 11,520 on two, counted up to an overall phase. These are the known Clifford groups. In random products the largest order was 4 and 12. A finite set of operations cannot make a carry with no bound, because every phase it reaches is a root of 1 of bounded order.

**The record agrees.** "A finite deterministic closed system with N complete states can have at most N different autonomous futures." "Its rule, seed and supply of cells are inputs." And: "no free rank-only infinite memory." (FRAMEWORK.md, lines 338 and 534)

### In Obelisk terms [my reading]

**The chain now closes:**
1. Bits force the carry to be mod 4 (this section).
2. Mod-4 carries and comparisons see nothing (sections 7j, 7l).
3. Seeing that the twins agree at three vectors needs whole numbers with a Gaussian weight (7j, 7k).
4. Whole numbers are exactly what makes a carry with no bound consistent (this section).

**So the real completion is one input: whole numbers in place of bits.** Given that input, the rest follows. The carry rule holds with no bound. The comparison lifts to lengths and angles (7l). Reading one place at a time and seeing only comparisons force the Gaussian (7k, Maxwell). The twins tie at three vectors and differ at four (7j). This matches what the record already says: unbounded memory must be supplied.

### Forced, supplied, repair

- **Forced:** for bit words, the carry is mod 4 [Lean]. Whole-number words make a carry with no bound consistent [Lean]. The record's gates generate finite groups [computed].
- **Supplied:** whole numbers, the real completion of CHAIN step 9. One input.
- **Minimum repair:** none inside the record. Its finite rules cannot produce whole numbers, and it says so.
- **Known:** the rule is the phase rule of the Pauli group. That the integer version needs no bound, and that the Clifford group is finite, are standard. The Lean proofs and the link to the record's sign law are mine.

**Next irreducible reduction.** Billy asked on Dec 20 how "A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY". The record's answer takes the "rule, seed and supply of cells" as inputs. Is a supply of cells the same input as whole numbers? Section 7n takes this up.

## 7n. A supply of cells

**The question.** Section 7m found that the real completion is one input: whole numbers in place of bits. The record answers Billy's bounded-seed question with three inputs: "Its rule, seed and supply of cells are inputs." In the record a cell holds a bit, and "the occupied substrate grows". Is a supply of cells the same input as whole numbers?

**Answer.** Half yes. Cells give the whole numbers as strings of digits, and the carry with no bound. They do not give size, and size is what the tie at three needs.

### Forced [Lean: `CellCarry`; checked in Python for 1 to 6 cells]

1. **Each cell lets the carry go one binary digit further.** With words of m cells (numbers mod 2ᵐ), the record's rule is consistent when the phase is counted mod 2ᵐ⁺¹. [`cell_consistent`, for every m]
2. **Not one digit more.** The words Z = 1, X = 2ᵐ − 1 and X = 1 give a grouping defect of exactly 2ᵐ⁺¹. [`cell_sharp`, `cell_not_more`] For one cell this is the mod-4 bound of section 7m.
3. **Adding a cell never breaks what was there.** Counted mod 2ᵐ⁺¹, the carry depends only on the words mod 2ᵐ. So dropping the last cell keeps the rule, and all the stages fit together. [`cell_tower`]

So a growing supply of cells gives a carry with no bound, one digit at a time. In the limit, the words are numbers written with digits, and the whole numbers are among them. Whole numbers are not a third input. They come from the cells.

### What cells cannot give [computed, and sections 7j and 7l]

A reader built from cells uses only finitely many digits of each number. There are three kinds:

| Reader built from cells | 3 words | 4 words |
|---|---|---|
| Phases on the digits (section 7j) | tie | tie (it sees nothing, even d24 against Golay) |
| Comparisons mod 8 or more (section 7l) | differ | differ |
| Any weights on 2 or 3 cells per place (here) | differ in 200 of 200 cases | not computed |
| Real space: Gaussian weight on whole numbers | **tie** | **differ** |

No reader built from cells gives real space's pattern. That pattern needs the Gaussian, and the Gaussian uses size: n² as a real number, which grows without bound in a way that digits do not see.

### In Obelisk terms [my reading]

- **Numbers have two different completions** [standard: Ostrowski's theorem]. One adds digits; this is the 2-adic side, and the record's cells give it. The other adds size; this is the real side, and the record supplies it in CHAIN step 9.
- **The supplied inputs do not grow.** The record already lists both: the supply of cells (r3-physics-030) and the real completion (CHAIN step 9). Whole numbers are not a third one. The real completion is now narrow: real values for weights, that is, size.
- **This fits the record's own count.** A finite closed system has at most N futures, and "the occupied substrate grows". Digits are what growing cells add.

### Forced, supplied, repair

- **Forced:** m cells allow the carry mod 2ᵐ⁺¹ exactly, and the stages fit together [Lean]. Readers built from cells do not tie at three unless they see nothing [computed].
- **Supplied:** the supply of cells (gives the digits) and the real completion (gives size). Both are already inputs in the record.
- **Minimum repair:** strike "whole numbers" from the list of inputs, because it follows from the supply of cells.
- **Known:** the integers mod 2ᵐ, the 2-adic numbers and Ostrowski's theorem are standard. The Lean proofs and the link to the record's rule and cells are mine.

**Next irreducible reduction.** The real completion now supplies only size, meaning real values for weights. CHAIN step 41 says that probability is supplied except at 0, ½ and 1. Is size the same input as those supplied probabilities? Section 7o takes this up.

## 7o. Size and supplied probability

**The question.** After section 7n, the real completion (CHAIN step 9) supplies only size: real values for weights. CHAIN step 41 says: "Probability is forced only at the forced points. It is 0, ½ or 1, by Force and by symmetry. Elsewhere it is supplied." Is size the same input as those supplied probabilities?

**Answer.** For the cone, yes: its real points are exactly two supplied probabilities. For the Gaussian, even less is needed. Its form is forced on whole numbers, and its values can be powers of the record's own forced ½. What is left is one thing: taking the limit of sums over all whole numbers.

### The cone is two probabilities [Lean: `SizeInput`]

- **Rational points come from whole counts.** For whole numbers A > 0, B, D with AD ≥ B², two rows of counts suffice: a = (A, 0, …, 0) and b = (B, 1, …, 1), with AD − B² further places. Their pooled counts are A·(A, B, D). [`two_rows`]
- **Real points are two probabilities.** Put p = (t + z)/(2t) and q = (t + x)/(2t), the chances of yes for two tests. The point lies in the cone exactly when (2p − 1)² + (2q − 1)² ≤ 1. [`cone_two_probabilities`]
- So the real completion of the cone is the same input as step 41's supplied probabilities, for two tests.

### The Gaussian on whole numbers [Lean and computed]

**Four places force the form, with no continuity.** If a weight read place by place depends only on the squared length of four whole numbers, its logarithm is a·n² + b. [`four_places`] The proof uses one fact: (m+1, m−1, 0, 0) and (m, m, 1, 1) have the same length.

**Fewer places do not.**

| Places | Independent solutions on whole numbers | Besides a·n² + b |
|---|---|---|
| 2 | 6 | digit weights, such as "is n odd" and "does 3 divide n" |
| 3 | 3 | "is n odd" |
| 4 or more | **2** | none |

[computed on 0..N; Lean: "is n odd" passes with two places but is not quadratic, `two_places_odd`, `odd_not_quadratic`] The digit weights are exactly what a supply of cells can see (section 7n). The twins have 16 places, so the form is forced. A digit part breaks the tie at three words (computed: 1 part in 10¹⁰ at c = 0.1, against 2 parts in 10¹⁶ without it).

**The values can be the record's forced ½** [computed]. I took every weight to be a power of ½: w(m) = (½)^(k·m·Y·m/2), with Y a whole-number form.
- **Three words tie**, at every scale k. The tie is exact only in the limit: with the whole numbers cut off at |m| ≤ N, the error falls from 1 part in 10⁷ at N = 1 to 1 part in 10¹⁶ at N = 5.
- **Four words differ**, by up to 1% at k = 3 (D4 form) and 0.07% (A4 form). At k = 1 the difference is too small to see, and for k ≥ 8 everything piles onto zero.

### In Obelisk terms [my reading]

**The real completion splits into two small parts, and neither is new.**
1. **For the cone:** supplied probabilities. This is CHAIN step 41.
2. **For the Gaussian:** only the limit of sums over all whole numbers. The form is forced by four places, and the values are powers of ½, which step 26 forces ("other tests give ½").

Taking the limit is the real completion in its plainest form. A finite supply of cells gives the tie to within 2^(−N²), and only the limit makes it exact.

### Forced, supplied, repair

- **Forced:** two rows give every rational cone point; the cone is two probabilities; four places force a·n² + b [all Lean].
- **Supplied:** probabilities for the cone (step 41), and the limit of sums over all whole numbers.
- **Minimum repair:** describe step 9's input as "limits of sums of powers of ½" in place of "the real completion".
- **Known:** the four-square trick is classical. That theta values at small spread hide the four-vector difference follows from known modular behaviour; this is my reading. The Lean proofs and the link to the record are mine.

**Next irreducible reduction.** The tie at three is exact only in the limit. Is there a statement about the twins that holds exactly at every finite stage? Section 7p takes this up.

## 7p. A finite statement

**The question.** Section 7o found that the tie at three is exact only in the limit of a sum. The record says a finite closed system has at most N futures. Is there a statement about the twins that holds exactly at every finite stage, with no limit?

**Answer. Yes:** count, do not weigh. For every table of lengths and inner products, the two spaces have the same number of triples of vectors with that table. Each count is a whole number, and each uses only finitely many vectors. The Gaussian sum of sections 7j to 7o is these counts packed into one number, and only the packing needs a limit.

### Exact counts [computed with whole numbers; no rounding]

| Vectors | Read together | Kinds of table | Kinds that differ |
|---|---|---|---|
| The 28 weight-4 words, no signs | 3 | 15 | **8** (three disjoint words: e8 e8 1,176, d16 2,520) |
| Those words with all signs: 448 roots | 3 | 49 | **0** |
| Add the 32 carry roots (±2 in one place): all 480 roots | 3 | 49 | **0** |
| All 62,400 vectors up to length² 4 | 3 | 1,028 | **0**, among all 242,970,624,000,000 triples |
| All 480 roots | 4 | 945 | **393** (section 7k) |

For the count up to length² 4, I fixed one vector in each class of symmetric vectors (3 classes in E₈+E₈, 4 in D₁₆⁺). I checked each class by giving six random members the same profile. All other vectors were counted in full. The class sizes match the known totals (480 roots and 61,920 vectors of length² 4 in each space).

### What it shows

- **No real numbers and no limit.** Each stage is a finite set of whole-number vectors, and the statement is exact at that stage. It holds at stage 1 and at stage 2.
- **Signs do the balancing at stage 1.** Without signs, bit words differ for three (section 7l). With the signs ±1, they tie, even before any carry vector is added. The sign is the record's own minus (CHAIN step 8), and it is the first digit of the carry.
- **Four vectors differ already at stage 1.** The four-vector difference is just as finite.

### In Obelisk terms [my reading]

- The statement is a Force-style check: "for every table, equal counts". Each case is finite.
- It uses only:
  - whole numbers with signs, from the supply of cells (section 7n);
  - comparisons, the lift of the record's B (section 7l);
  - a whole-number bound on length.
- **So, for the twins question, the real completion is not needed at all.** Sections 7j to 7o used weighted sums, and those need real numbers and limits. The counts underneath need neither.

### Forced, supplied, repair

- **Found:** an exact finite statement (equal counts for every table of three), checked at stages 1 and 2. Four vectors break it at stage 1.
- **Supplied:** whole numbers with signs (the supply of cells) and a bound on length.
- **Minimum repair:** state the tie as equal counts, not as equal weighted sums. Then step 9's real completion is not used.
- **Known:** that equal theta series mean equal counts for every table is standard. The exact counts, the finding that signs alone balance stage 1, and the reading in Obelisk terms are mine. There is no Lean proof here; the counts are exact computer counts.

**Next irreducible reduction.** At stage 1 the signs alone balance the difference, with no carry beyond the sign. Does that hold at every stage? Section 7q takes this up.

## 7q. Do signs alone balance the twins at every stage?

**The question.** In section 7p, at stage 1 (the roots), the signs ±1 alone balanced the bit difference, with no carry digit. Does that hold at every stage? If so, the record's sign law (CHAIN step 8) would be enough, and no carry digit beyond the sign would be needed.

**Answer. No.** Signs alone balance only stage 1. From stage 2 on, the counts differ, and the vectors with a carry digit (an entry ±2) are what restore the tie.

### Method [exact, whole numbers]

A signed vector is a code word with a sign on each of its 1s and 0 elsewhere. Take three code words. Each place gives a column of three bits. The signs are free, so a column contributes in a fixed way to the three inner products:
- a column with one 1 has 2 sign choices and no effect;
- a column with two 1s gives ±1 to one inner product;
- a column with three 1s gives one of four sign patterns.

So the count for every table follows from how many columns of each kind the three words have. I take that from the exact table of all 16,777,216 code-word triples.

**Four checks, all passed:**
1. The column table for three 1s agrees with all sign choices, for 1, 2 and 3 such places.
2. All 49 triple counts of the 448 signed roots agree with direct counting (total 448³).
3. All pair counts up to weight 8 agree with direct counting (total 51,136²).
4. The first table that differs was recounted directly by a separate program (below).

One check failed at first because my check packed three numbers into one key with collisions. The method itself was right. I fixed the check and reran all four.

### Result

| Signed vectors only (entries 0, ±1) | Kinds of table | Kinds that differ |
|---|---|---|
| Roots (length² 2) | 49 | 0 |
| Up to length² 4 | 1,107 | **773** |
| Up to length² 6 | 7,404 | **6,058** |
| All signed vectors (up to length² 8) | 28,833 | **6,058** |

**The first difference, counted directly.** Three vectors of length² 2, 2, 4 with inner products −1, −2, 0:

| | Signed vectors only | Whole space up to length² 4 |
|---|---|---|
| E₈+E₈ | 86,016 | 725,760 |
| D₁₆⁺ | 430,080 | 725,760 |

The carry vectors add 639,744 triples in E₈+E₈ and 295,680 in D₁₆⁺. That is exactly what makes the two equal.

### In Obelisk terms [my reading]

- **The record's sign law is enough at stage 1 only.** From stage 2 on, the finite statement needs whole numbers beyond the sign, that is, carry digits. These come from the supply of cells (section 7n).
- **So the supply of cells is a needed input, not a convenience.** Without carry digits, the twins' finite statement fails.
- **More stages may need more digits.** At stage 2 an entry can be at most ±2. At stage 3 it can be ±3, because a weight-4 word with one entry ±3 has length² 6. Section 7r tests stage 3.

### Forced, supplied, repair

- **Found** [exact, checked four ways]: signs alone tie at stage 1 only. At stage 2 the carry digits make up the difference exactly.
- **Supplied:** whole numbers with carry digits, from the supply of cells.
- **Minimum repair:** none from the sign law alone. It cannot carry the finite statement past stage 1.
- **Known:** that the two spaces have the same counts for every table of three vectors (equal genus-3 theta series) is known; I recall it from Igusa's work on the Schottky form and did not check the source. The failure of signs alone, the exact numbers and the reading in Obelisk terms are mine. No Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Does each stage need exactly its own carry digits? Section 7r takes this up.

## 7r. Does each stage need its own carry digit?

**The question.** Section 7q showed that stage 2 needs entries up to ±2: signs alone (±1) break the tie. At stage 3 (length² up to 6), an entry can reach ±3, because a weight-4 word with one entry ±3 has length² 6. Does stage 3 need that digit?

**Answer. Yes.** With the entries ±3 left out, the two spaces differ. With them, they agree.

### What I counted [exact, whole numbers]

I took two roots and one vector of length² 6: every triple, sorted by its three inner products. In each space there are 1,050,240 vectors of length² 6, the known total. In code coordinates they fall into five kinds:

| Kind | Number |
|---|---|
| weight-12 word with signs | 114,688 |
| weight-8 word with signs, and one ±2 | 811,008 |
| weight-4 word with signs, and two ±2 | 118,272 |
| **weight-4 word with one entry ±3** | **1,792** |
| three ±2 | 4,480 |

"Cut at ±2" leaves out the 1,792 vectors with an entry ±3. "Full" keeps them.

### Result

| Two roots and one vector of length² 6 | Kinds of table | Kinds that differ |
|---|---|---|
| Full (entries up to ±3) | 125 | **0** |
| Cut at ±2 | 125 | **59** |

Example, inner products −1, −2, 0: cut at ±2, E₈+E₈ has 179,214,336 triples and D₁₆⁺ has 178,870,272. Pairs (one root and one vector) agree in both cases, as two vectors always do.

### Checks, all passed

1. Every class has the size expected from theory, and no vector is listed twice.
2. The totals are exact: 480 × 480 × 1,050,240 for full, and 480 × 480 × 1,048,448 for cut.
3. **Independent method.** I counted the full table again in standard coordinates (E₈ and D₁₆ written as usual), with a different symmetry argument: any root can be moved to any other, so one root is fixed. It equals the code-coordinate table in every cell, for both spaces.
4. Two different fixed roots give the same table in standard coordinates. This checks the symmetry argument itself.

**Limit.** I counted one family of stage 3 (two roots and one vector of length² 6), not all of stage 3. One differing cell is enough to show that cutting at ±2 breaks the tie. That the full stage 3 ties for every family is the known equality for three vectors (section 7q), which I did not recount here.

### The pattern, now at three stages

| Stage | Largest entry | Signs only (±1) | Cut at ±2 | Full |
|---|---|---|---|---|
| 1 (length² 2) | ±2 | tie | tie | tie |
| 2 (up to 4) | ±2 | **differ** | tie | tie |
| 3 (up to 6) | ±3 | differ | **differ** | tie |

`Digits_1_Stages.obl` holds this table and draws the conclusions: a tie at stage 2 needs digit 2, and a tie at stage 3 needs digit 3.

### In Obelisk terms [my reading]

- From stage 2 on, every stage needs the largest carry digit that it allows. The supply of cells must therefore grow with the stage.
- This fits the record's own count: "A finite deterministic closed system with N complete states can have at most N different autonomous futures", and "the occupied substrate grows". Here, a fixed number of cells would hold the twins' finite statement only up to a fixed stage.

### Forced, supplied, repair

- **Found** [exact, two independent methods]: stage 3 needs entries up to ±3. With stage 2 from section 7q, each stage from 2 on needs its own largest digit.
- **Supplied:** a growing supply of cells.
- **Minimum repair:** none. A bounded supply cannot hold the finite statement at every stage.
- **Known:** the equal counts for three vectors in the full spaces are known. The cuts, the exact numbers and the reading in Obelisk terms are mine. There is no Lean proof here; the counts are exact computer counts.

**Next irreducible reduction.** Stage 1 is the exception: it allows ±2 (the carry roots) but ties with signs alone. Why? Section 7s takes this up.

## 7s. Why stage 1 needs no carry digit

**The question.** Sections 7q and 7r showed that each stage from 2 on needs its own largest carry digit. Stage 1 allows ±2 (the 32 carry roots, ±2 in one place), but it ties with signs alone. Why?

**Answer.** A carry root is one place and holds no code word. A triple that contains one sees at most two code words, and the two spaces agree on everything about one or two words. So the carry part of stage 1 ties on its own. From stage 2 on there are carry vectors that hold a code word (a weight-4 word with one 2). Through them a triple sees three code words, and they balance the signed part exactly.

### A. Stage 1, split by the number of carry roots [exact, all 480³ triples]

| Carry roots in the triple | Triples (each space) | Kinds of table | Kinds that differ |
|---|---|---|---|
| 0 | 89,915,392 | 49 | 0 |
| 1 | 19,267,584 | 45 | 0 |
| 2 | 1,376,256 | 37 | 0 |
| 3 | 32,768 | 11 | 0 |

### B. Why the carry parts tie [exact recomputation]

- **One carry root.** I recomputed this part from two-word data alone: the number of ordered pairs of weight-4 words with overlap 0, 2 and 4. These are 420, 336 and 28, the same in both spaces. The result equals the direct count in every cell. So this part depends only on pairs of words.
- **Two carry roots.** I recomputed this part from the number of weight-4 words alone (28 in both spaces). It equals the direct count in every cell.
- **Three carry roots.** No code word is involved.

So none of the carry parts can tell the spaces apart. The whole of stage 1 ties (section 7k). Therefore the signed part, which is the whole minus the carry parts, must tie too. That is why signs alone are enough at stage 1.

### C. Stage 2: where the difference sits [exact]

I took the table from section 7q (length² 2, 2, 4; inner products −1, −2, 0) and split it by the kind of each vector:

| Kinds of the three vectors | E₈+E₈ | D₁₆⁺ |
|---|---|---|
| 2 signed roots + 1 signed weight-8 word | 86,016 | 430,080 |
| 2 signed roots + 1 **weight-4 word with a 2** | 516,096 | 172,032 |
| 2 signed roots + 1 vector with two 2s | 26,880 | 26,880 |
| any part with a carry root | the same in both spaces (4 parts) | |
| **Total** | **725,760** | **725,760** |

Only the two parts that see three code words differ, and their sums are equal: 86,016 + 516,096 = 602,112 = 430,080 + 172,032. The vectors that hold a code word and a carry digit make up the difference exactly. Vectors that are only places (a carry root, or two 2s) never differ.

`Why_1_Parts.obl` holds this split and draws the conclusions: a part that sees at most two code words ties, and a carry vector that holds a code word exists only from stage 2 on.

### In Obelisk terms [my reading]

- **A carry digit matters only when it sits on a code word.** A carry digit alone in a place is invisible to the twins question, because it adds no third word.
- **This is why stage 1 is the exception:** it has carry digits, but none of them sits on a word. From stage 2 on, carry digits sit on words, and from then on they are needed.
- **So the needed input is precise:** cells that hold a code word and a carry digit together. That is whole-number vectors, not bits plus separate counters.

### Forced, supplied, repair

- **Found** [exact; the carry parts recomputed from one- and two-word data]: at stage 1 every carry part ties for a structural reason, so the signed part must tie. At stage 2 the difference sits only in the parts that see three code words, and the carry digits that sit on words balance it.
- **Supplied:** whole-number vectors, in which a carry digit can sit on a code word.
- **Minimum repair:** none.
- **Known:** the equal counts for the full spaces. The split, the recomputations and the reading are mine. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** In the table tested, the two three-word parts balance exactly. Does that balance hold in every table at stage 2? Section 7t takes this up.

## 7t. The balance in every table

**The question.** In section 7s, in one table at stage 2, the two parts that see three code words differed one by one but had the same sum. Does that balance hold in every table? And is it the same as the known equality of the two spaces for three vectors, seen part by part?

**Answer. Yes to both.** In every one of the 1,028 tables at stage 2:
- every part with a place-only vector is the same in both spaces;
- the parts that see three code words have the same sum.

So the three-vector equality at stage 2 is exactly this balance.

### Method [exact]

- **Vectors.** All 62,400 vectors of length² 2 and 4 in each space, in code coordinates, in five kinds: a signed weight-4 word (448), a single 2 (32), a signed weight-8 word (50,688), two 2s (480), and a weight-4 word with a 2 (10,752).
- **Symmetries.** Place swaps that keep the code, and sign changes of one place. Each place swap was checked against all 256 code words. The swaps are the affine maps of each half for E₈+E₈ (plus the swap of halves), and block swaps for D₁₆⁺.
- **Classes, computed exactly.** I joined every vector with its images under these symmetries. Any set of true symmetries gives valid classes, even if it is not all of them. The result is 8 classes in E₈+E₈ and 7 in D₁₆⁺, and no class mixes kinds. This replaces the six-member spot check of section 7p with an exact computation.
- **Count.** One vector per class, times the class size, against all 62,400² pairs. In total, all 242,970,624,000,000 triples in each space, sorted by the kinds of the three vectors and their three inner products.

### Result

| Group of parts | Parts | Parts that differ in some table |
|---|---|---|
| Parts with a place-only vector (a single 2, or two 2s) | 98 | **0** |
| Parts in which all three vectors hold a code word | 27 | 26 |
| **Sum of those 27 parts, in each of 1,028 tables** | | **0** |
| **Grand total, in each table** | | **0** |

The one three-word part that ties on its own is three signed weight-4 words, which is the stage-1 part (section 7s). The signed parts alone do not balance, as section 7q found. The words that hold a 2 are needed for the sum.

`Balance_1_Parts.obl` holds these groups and draws the conclusions:
- a part with a place-only vector ties;
- a single three-word part with a stage-2 vector differs;
- the sum of the three-word parts ties.

### In Obelisk terms [my reading]

- **Places cannot tell the twins apart.** A vector that is only places adds no code word, so a triple that contains one sees at most two words. The two spaces agree on everything about two words (section 7s showed this exactly at stage 1).
- **The whole difference between the twins lives where three code words meet, and there it balances.** The balance needs words that hold a carry digit. This is the same three-word level at which bits first differ (sections 7i and 7l), and real space adds exactly the carry that balances it.
- **The chain, in short:** bits differ at three words; signs alone balance only stage 1; from stage 2 on, words that hold carry digits balance the three-word parts, in every table.

### Forced, supplied, repair

- **Found** [exact, classes computed exactly]: in every table at stage 2, the parts with a place-only vector tie one by one, and the three-word parts tie as a sum. The grand total ties too, which confirms section 7p by a separate method.
- **Supplied:** whole-number vectors in which a carry digit sits on a code word.
- **Minimum repair:** none.
- **Known:** the equality of the two spaces for three vectors. The split into parts, the exact classes and the balance are mine. That a part with a place-only vector sees at most two words, and therefore ties, is my reading at stage 2; at stage 1 it was recomputed exactly (section 7s). There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** At four vectors the twins differ (section 7k). Does the four-vector difference also sit only where four code words meet? Section 7u takes this up.

## 7u. Where the four-vector difference sits

**The question.** Section 7t showed that at three vectors the twins' whole difference sits where three code words meet, and there it balances. At four vectors the twins differ (section 7k). Does the four-vector difference sit only where four code words meet, with every part that has a place-only vector still tying?

**Answer. No.** Three code words and one place are enough. The parts with two or more carry roots tie. The part with one carry root and three signed words differs, just as the part with four signed words does.

### Count [exact, all 480⁴ quadruples of roots in each space]

The roots are of two kinds: signed weight-4 words, which hold a code word, and carry roots (a single ±2), which are only a place. The classes are exact (section 7t): one class of each kind in both spaces.

| Carry roots in the quadruple | Code words seen | Kinds of table | Kinds that differ |
|---|---|---|---|
| 0 | 4 | 945 | **393** |
| 1 | 3 | 901 | **393** |
| 2 | 2 | 881 | 0 |
| 3 | 1 | 321 | 0 |
| 4 | 0 | 49 | 0 |

**Cross-check.** The total table equals the four-root table of section 7k in every cell, for both spaces. That table was counted in standard coordinates, with a different symmetry argument.

### Why [exact recomputation from bit data]

A part with m code words depends on those words only through how they overlap, that is, the sizes of the regions of their Venn diagram. I recomputed every part (k = 0 to 4) from two things: the number of ordered word tuples in each overlap class, and one example of each class with all signs and all carry roots enumerated. **The recomputation equals the direct count in every cell, for every part, in both spaces.**

The bit data that drives it:
- **Pairs of words:** 3 overlap classes, which occur equally often in both codes. So the parts with 2 or more carry roots tie.
- **Triples of words:** 17 overlap classes, and **9 occur a different number of times.** Example: three weight-4 words in which every region of their Venn diagram has exactly one place. E8 e8 has 2,688 such ordered triples; d16 has none.

`Four_1_Parts.obl` holds the parts for three and four roots and draws the conclusions:
- a part that sees at most two code words ties;
- with three vectors, three words tie;
- three words and one place already differ.

### In Obelisk terms [my reading]

- **Three words is the level of the difference, both for bits and for real space.** Bits see it directly at three words (sections 7i and 7l).
- **Signs hide it at three vectors.** For three signed words, the sum over signs gives the same counts in both spaces (section 7q, stage 1).
- **One more vector at a single place exposes it.** A carry root at a place reports whether that place lies in each of the three words, and so it reads the triple overlap that signs hid.
- **So "four vectors" in real space means "three words and one more reading".** The fourth reading can be a place. It does not need to be a fourth word.
- **Places alone still never tell the twins apart.** Parts that see at most two words tie, at three vectors and at four.

### Forced, supplied, repair

- **Found** [exact; every part recomputed from bit data and equal cell by cell]: at four roots, parts with at most two words tie; the parts with three or four words differ, because 9 of the 17 overlap classes of word triples occur differently often.
- **Supplied:** whole-number vectors (signs and carry digits).
- **Minimum repair:** correct my guess from section 7t. The four-vector difference is not a fact about four words at once. It is the three-word difference, read out by a fourth vector.
- **Known:** that the twins differ at four vectors (Igusa; section 7k). The split, the recomputation and the reading are mine. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Signs hide the three-word difference among three vectors but not among four. Is there a short statement of why? Section 7v proves one.

## 7v. Why signs hide the three-word difference

**The question.** Section 7u found that three signed words tie, but three signed words plus one place differ. Why does the sum over signs hide the three-word difference, and why does a fourth vector at one place show it?

**Answer, in one line.** At a place that lies in all three words, the three pair products of the signs always multiply to +1. So only half of the sign patterns occur. The two codes differ by an amount that, after the sign sum, is an exact product identity between the two halves, which is zero. A fourth vector at the place reads the signs one by one, and the identity no longer applies.

### The sign sum, place by place [exact]

For three signed vectors, summing over signs gives a factor for each place, depending only on which words contain it:
- a place in one word: 2;
- a place in words j and k: 2(X + 1/X), where X marks the inner product of x_j and x_k (P, Q, R for the three pairs), so the factor is 2a, 2b or 2c with a = P + 1/P, b = Q + 1/Q, c = R + 1/R;
- a place in all three words: 2J, with J = PQR + P/(QR) + Q/(PR) + R/(PQ).

The four terms of J are the patterns of pair products with product +1. [Lean: `pair_products_one`] The other four patterns, J′ = PQ/R + PR/Q + QR/P + 1/(PQR), never occur.

### The code difference [exact, from the code words]

Ordered triples of weight-4 words fall into overlap classes (section 7u). The two codes differ in 9 classes, each by ±1344 or 2688. After the sign sum, the whole difference is exactly

1344 · 2⁷ · (2abcJ − 2(a²b² + b²c² + c²a²) − 2J² + 8(a² + b² + c²) − 32).

[computed symbolically from the class counts]

### The proof that it is zero [Lean: `Hide`]

1. **The halves add up:** J + J′ = abc. [`halves_sum`]
2. **The halves multiply to something that sees only pairs:** J·J′ = a²b² + b²c² + c²a² − 4(a² + b² + c²) + 16. [`halves_product`, through J − J′ = (P − 1/P)(Q − 1/Q)(R − 1/R) and (P − 1/P)² = (P + 1/P)² − 4]
3. **So the difference is zero:** the bracket equals 2J(abc − J) − 2J·J′ = 2J·J′ − 2J·J′ = 0. [`signs_hide`]

Both Lean checkers accept the file.

### Why a fourth vector at one place breaks it [exact]

A carry root at one place has an inner product with each of the three vectors there. So it reads each sign at that place, relative to its own sign. This splits J into its four patterns, and the identity above used J only as a whole. I computed the difference with the carry root at one place. It is not zero, and over the four slots it equals the direct count difference of section 7u in every cell.

`Hide_1_Signs.obl` derives the place-level facts with `other` and `change` alone, with nothing read from outside:
- the three pair readings always have an even number of minus signs;
- the pair readings do not determine the signs or what a fourth vector reads;
- the fourth vector's readings determine the pair readings and more.

### In Obelisk terms [my reading]

- **The record's comparison B, at one place, is the product of two signs.** For three words, the three comparisons at a shared place are not independent: they multiply to +1. That one constraint, applied to the triple overlap, is what hides the three-word difference.
- **A fourth reading at a single place lifts the constraint.** It compares each sign to its own, so it sees each sign, not only their products. This is why "three words and one place" already differs.
- **So the twins' difference is visible exactly when there are more readings than the pair comparisons of three words.**

### Forced, supplied, repair

- **Forced** [Lean]: the parity of the three pair products; the two half-sums; the zero.
- **Computed** [exact]: that the code difference has exactly this form, and that a fourth vector at one place gives a difference equal to the direct counts.
- **Supplied:** none beyond the signed words.
- **Minimum repair:** none.
- **Known:** that the twins agree for three vectors and differ at four. The sign-pattern proof and the reading in Obelisk terms are mine. I did not find this argument in a source, but I did not search for it.

**Next irreducible reduction.** The proof uses only J + J′ and J·J′, so it would hold for any two codes whose difference over word triples has this same form. Is that form forced for every pair of self-dual codes with equal counts for one and two words? Section 7w takes this up.

## 7w. Does the hiding hold for all codes?

**The question.** Section 7v proved that signs hide the twins' three-word difference, using only J + J′ and J·J′. Is that forced for every pair of doubly even self-dual codes with equal one- and two-word data? Or is it special to the twins?

**Answer. It is special to the twins.** The sign sum hides exactly one direction of three-word information, and that direction is the twins' swap. A real pair of codes of length 32, with equal one- and two-word data over all words, is not hidden.

### How much the sign sum hides [exact]

At stage 1 only weight-4 words matter. Ordered triples of them fall into 17 overlap classes. The map from class counts to the signed polynomial has rank 16. So the kernel has dimension 1: the sign sum hides exactly one combination of classes. **That combination equals the twins' difference, up to the factor −1344.** [computed exactly over the rationals]

### Which code pairs are hidden

The weight-4 words of such a code split into blocks of three kinds, d₂ₖ, e₇ and e₈. Words in different blocks share no place, so the class counts of a code follow from its blocks. I checked this block formula against direct counting on 6 examples. With it I compared:

| Pairs with equal one- and two-word data and different three-word data | Pairs | Hidden |
|---|---|---|
| The twins (length 16) | 1 | yes |
| d16 + e8 against e8 + e8 + e8 (length 24, the only such pair there) | 1 | yes |
| Sums of known codes, length up to 64 | 114 | **all**, and all 114 are the twins' swap (e8 + e8 for d16, once or more) |
| Real codes of length 32 from random walks (30 block structures) | 1 | **no** |
| Any combination of blocks, length up to 48 (not all are real codes) | 3,839 | only 525 |

### The length-32 pair, checked from the code words [exact]

The two codes have blocks d6 ×4 and d4 ×6 + d8. From all 65,536 words of each:
- both are doubly even and self-dual;
- they have the same weight counts;
- they have the same two-word data over **all** words (ordered pairs by both weights and overlap): no kind differs;
- their three-word data differ, and **the signed three-word counts differ.**

So equal one- and two-word data do not force the hiding, even for real codes.

`Codes_1_Swap.obl` holds these pairs and draws the conclusions:
- every twins swap is hidden;
- a real pair with equal one- and two-word data that is not a swap is not hidden;
- equal one- and two-word data do not decide it, but the swap does.

### In Obelisk terms [my reading]

- **The one fact the sign sum cannot see is the twins' swap.** The parity of the three pair signs at a shared place (section 7v) removes exactly one direction, and the twins differ in exactly that direction.
- **So the twins are not two cases of a general rule. They are the rule's only case:** the one way two codes can differ while three signed words stay blind to it.
- This fits what is known: E₈ + E₈ and D₁₆⁺ agree in their counts of up to three vectors, which is rare for a pair of different spaces.

### Forced, supplied, repair

- **Found** [exact]: the sign sum hides a one-dimensional space of three-word data, and it is the twins' difference. Every hidden real pair found is that swap. One real non-swap pair at length 32 has equal one- and two-word data and is not hidden.
- **Supplied:** nothing new.
- **Minimum repair:** none.
- **Limits:**
  - The length-32 search found 30 block structures, not all real codes of that length.
  - The combinations of blocks in the last row include many that may not be real codes; I did not check which are.
  - There is no Lean proof here; the counts are exact computer counts.
- **Known:** the classification of these codes up to length 32, and the block structure of their weight-4 words. The kernel result, the swap finding and the length-32 pair are mine. I did not search for them in the literature.

**Next irreducible reduction.** Lift the length-32 pair to real space by the same construction. Do the two lattices also have equal counts for one and two vectors, but not for three? Section 7x takes this up.

## 7x. The length-32 pair in real space

**The question.** Section 7w found two real codes of length 32 with equal one- and two-word data over all words, whose three-word difference signs do not hide. Lift them to real space by the same construction: all whole-number vectors equal to a code word mod 2, scaled by 1/√2. Do the two spaces agree for one and two vectors and differ at three?

**Answer. Yes.** They agree up to two vectors and differ at three, already among the roots.

### Why they agree up to two vectors [exact, plus a standard formula]

A space built this way has, for one vector and for two, counts given by the code's own one- and two-word counts, evaluated at theta values [standard]. The two codes have the same weight counts and the same two-word data over all 65,536 words (counted exactly in section 7w). So the two spaces have the same counts of single vectors and of pairs of vectors, for every table and every length.

**Checked directly at the roots:** each space has 256 roots. The pairs of roots by inner product −2 to 2 are 256, 3,840, 57,344, 3,840 and 256 in both spaces.

### Where they differ [exact]

| | Space from blocks d6 ×4 | Space from blocks d4 ×6 + d8 |
|---|---|---|
| Roots | 256 | 256 |
| Root system | D6⁴ A1⁸ | D8 D4⁶ |
| Pairs of roots | the same | the same |
| Triples of roots: kinds that differ | **23 of 49** | |

Example, inner products −1, −1, 0: 26,880 triples against 33,024. **The whole difference sits in the triples of signed roots**, which is the signed three-word difference of section 7w. The carry roots (±2 in one place) add nothing to it.

`Lift_1_Levels.obl` holds both pairs of spaces and draws the conclusions:
- the twins agree up to three vectors and differ at four;
- the length-32 pair agrees up to two and differs at three;
- at three vectors the two pairs part ways.

### In Obelisk terms [my reading]

- **The number of vectors needed to tell two spaces apart is a real measure, and it can differ.** For the length-32 pair it is 3. For the twins it is 4.
- **The twins' extra level is exactly the sign hiding of sections 7v and 7w.** Both pairs differ in three-word data. For the twins the difference lies in the one direction that signs hide, so three vectors agree. For the length-32 pair it does not, so three vectors differ.
- **So the twins are the pair whose three-word difference falls exactly in the blind spot of the record's sign law,** the parity of three pair signs at a shared place.

### Forced, supplied, repair

- **Found** [exact]: the two spaces of dimension 32 agree for one and two vectors (from equal code data and a standard formula, and checked at the roots). They have different root systems, and their root triples differ in 23 of 49 kinds, all in the signed part.
- **Supplied:** the construction from codes to spaces.
- **Minimum repair:** none.
- **Known:** the construction and the theta formula [standard]. I did not search for whether this pair is in the literature. The finding and its reading are mine. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Is there a pair of spaces that agree up to three vectors but not four, other than the twins and their sums? Section 7y searches for one.

## 7y. A search for another pair hidden at three words

**The question.** Is there a pair of spaces, other than the twins and their sums, that agrees for three vectors? A known result (Runge, from memory, not checked in the source) says that two spaces built from codes agree for three vectors exactly when the codes' three-word difference is a multiple of the twins' difference. Section 7w found the stage-1 shadow of this: the one direction that signs hide is the twins' difference. So I searched for pairs hidden at stage 1 that are not twins swaps.

### A. All combinations of blocks, up to length 48 [exact]

| Hidden pairs (equal one- and two-word data, equal signed three-word counts) | 525 |
|---|---|
| that are twins swaps (e8 + e8 for d16, k times) | 518 |
| **that are not** | **7** |

The 7 others, with their blocks:
- d4⁴ d8² d10 against d6⁴ e7²
- d4⁵ d8² d10 against d4 d6⁴ e7²
- d4⁴ d6 d8² d10 against d6⁵ e7²
- d4² d8 e7⁴ against d6² d10³
- d4³ d8 e7⁴ against d4 d6² d10³
- d4² e8 d10³ against d4 d6³ d12 d14
- d4 e8 d10³ against d6³ d12 d14

Each uses 38 to 48 places, so codes with these blocks would have length 48. **I have not shown that any of them is a real code.**

### B. Real codes from random walks [exact]

At length 32 the walks found 27 codes, and at length 40 they found 11. I compared them by blocks and by a finer fingerprint (for each weight-8 word, how many weight-4 words lie inside it). The results:
- no two codes have the same blocks but different fingerprints, so I found no two different codes with identical roots;
- no pair with equal one- and two-word data and different blocks is hidden.

Together with section 7w (114 sums of known codes, all swaps; one length-32 pair, not hidden):

`Search_1_Pairs.obl` draws the conclusions:
- every swap is hidden;
- among pairs shown to be real codes, a hidden one is a swap;
- the hidden non-swaps found are only block combinations, not shown to be codes.

### In Obelisk terms [my reading]

- So far, the blind spot of the sign law is filled only by the twins and their sums.
- On paper, other patterns of blocks also fall into the blind spot. Whether real codes carry them is a question about which combinations of blocks can be glued into a self-dual code.
- **Even if one is real, being hidden at stage 1 is not enough for agreement at three vectors.** Every stage would have to hide too. By the known result, that needs the whole three-word difference to be a multiple of the twins' difference.

### Forced, supplied, repair

- **Found** [exact]: 518 of 525 hidden block pairs up to length 48 are twins swaps, and 7 are not. No hidden non-swap was found among the real codes searched.
- **Open:** whether codes with the 7 other block patterns exist; and the search at lengths 32 and 40 is a random sample, not every code.
- **Known:** the classification of these codes up to length 32 (85 codes at length 32), and, from memory, Runge's result on agreement for three vectors. The search and the 7 patterns are mine. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Try to build real codes of length 48 for the smallest pattern, d4⁴ d8² d10 against d6⁴ e7². Section 7z does this.

## 7z. Real codes for the first non-swap pattern

**The question.** Section 7y found 7 block patterns that are hidden from three signed words without being twins swaps, but did not know whether real codes carry them. Build codes of length 48 for the smallest pattern, d4⁴ d8² d10 against d6⁴ e7², and test them.

**Answer.** The pattern is real: such codes exist. A pair of them agrees for one word at every weight, but differs at two words of weight 8. So they are not a new pair like the twins.

### Construction [exact checks]

1. Place the blocks on separate places of a word of length 48. Their own weight-4 words span 14 dimensions in both patterns.
2. Add glue words one at a time until the dimension is 24, which makes the code self-dual. Each glue word must meet the code so far in an even number of places and have weight divisible by 4, and its whole coset must contain no word of weight 4. This is checked over every word.
3. Dead ends are retried with new random choices.

Every finished code was then checked over all 2²⁴ words:
- it is doubly even and self-dual;
- the blocks rebuilt from its own weight-4 words are exactly the pattern.

### Results [exact]

| | First pair built | Pair with 814 words of weight 8 |
|---|---|---|
| Blocks | d10 d8² d4⁴ against d6⁴ e7² | the same |
| Weight-4 words, and pairs sharing 2 places | 26 and 108 in both | 26 and 108 in both |
| Signed three-word counts | equal (hidden) | equal (hidden) |
| Counts at every weight | **differ** (694 against 760 words of weight 8) | **the same** |
| Pairs of weight-8 words by overlap | not tested | **differ** (overlap 2: 322,776 against 329,292) |

Building 24 codes for each pattern, 11 and 6 were completed. They have 7 and 5 different counts of weight-8 words, and 814 is the only count found for both. For pairs of words up to weight 12, 16 kinds differ.

`Build_1_Pair48.obl` draws the conclusions:
- the first pair differs already for one word;
- the second pair agrees for one word and for two weight-4 words, and is hidden for three signed weight-4 words;
- the second pair differs for two weight-8 words.

### In Obelisk terms [my reading]

- **The blind spot of the sign law is wider than the twins' swap:** real codes with another pattern fall into it at stage 1.
- **But the twins fill the blind spot at every stage, not only at stage 1.** These codes do not even agree for two words of weight 8.
- So for "agree up to three vectors", stage-1 hiding is a first gate, far from enough. This fits the known result (section 7y) that the whole three-word difference must be a multiple of the twins' difference.

### Forced, supplied, repair

- **Found** [exact]: codes of length 48 with each pattern exist. A pair with equal counts at every weight and hidden stage-1 triples exists. That pair differs for pairs of weight-8 words.
- **Open:** whether other glue choices give a pair that also agrees for two words; I sampled only 24 builds per pattern.
- **Minimum repair:** correct section 7y's open question: the pattern is real.
- **Known:** the construction method is standard gluing. The codes and the counts are mine. There is no Lean proof; the checks are exact computer counts.

**Next irreducible reduction.** Among the many codes with these blocks, is there a pair that agrees for two words at every weight? Section 7aa searches further.

## 7aa. A wider glue search

**The question.** Section 7z found a pair of length-48 codes, one with each pattern, that agrees for one word but not for two (pairs of weight-8 words differ). Do other glue choices give a pair that also agrees for two words?

**Answer. Not found in 240 glue choices.** But the gap has a simple form: it is one number, and the two patterns came within 120 of each other in it.

### Search [exact for each code]

I made 120 glue choices for each pattern; 61 and 37 codes were completed. For each code I counted all ordered pairs of nonzero words of weight 4 and 8, sorted by both weights and overlap. The number of weight-8 words, A8, is one of these counts.

- **A8 values:** 17 for the first pattern and 11 for the second; three occur for both (742, 814, 886).
- **Exact matches of the whole count:** none.

### Where the difference sits [exact]

For all 65 code pairs (one of each pattern) with equal A8:
- pairs of weight-4 words: **the same** (they are fixed by the blocks);
- weight-4 against weight-8, by overlap: **the same** (fixed by A8);
- pairs of weight-8 words: **different in all 65.**

The difference among pairs of weight-8 words has one free number. The counts with overlap 0, 2 and 4 change by +x, −2x and +x, which keeps the total and the sum of overlaps fixed. So the gap can be read off one count: t, the number of ordered pairs of weight-8 words that share 4 places.

| A8 | t, first pattern | t, second pattern | Smallest gap |
|---|---|---|---|
| 742 | 40,848 to 47,664 (5 values) | 39,288 to 40,728 (3 values) | **120** |
| 814 | 50,208 to 52,512 (5 values) | 47,718 and 48,528 | 1,680 |
| 886 | 59,952 to 64,656 (5 values) | 62,220 and 63,480 | 540 |

In the first pattern t is always a multiple of 48, and the second pattern also reaches multiples of 48 (40,728). So I found no obstruction to a match.

`Glue_1_Parts.obl` draws the conclusion: every part that involves a weight-4 word is the same, and the pairs of weight-8 words differ.

### In Obelisk terms [my reading]

- **Once the blocks and the number of weight-8 words are fixed, the two-word data have only one free number left at these weights.** It is how often two weight-8 words share 4 places, which is a second moment of how the weight-8 words cover the places.
- A match would need the two patterns to reach the same value. Even then, two-word data at higher weights, and three-word data beyond stage 1, would still have to agree.

### Forced, supplied, repair

- **Found** [exact]: for equal A8, the difference at weights 4 and 8 is one number; no match in 98 codes; closest gap 120.
- **Open:** whether a match exists. The search is random, not exhaustive.
- **Minimum repair:** none.
- **Known:** the method is standard gluing. The search and the one-number finding are mine. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Steer the glue toward a target value of t, instead of choosing at random. Section 7ab does this.

## 7ab. A new pair, found by steering

**The question.** Section 7aa found that, for codes with equal weight-8 counts, the whole two-word gap at weights 4 and 8 is one number, t: the count of ordered pairs of weight-8 words sharing 4 places. Can the glue be steered so that the two patterns meet?

**Answer. Yes.** One pair meets, at 886 weight-8 words and t = 63,120. It passes every two-word check I could run in full. At the roots of real space it behaves like the twins.

### How [search; outputs kept]

- **Moves that keep the blocks.** A turn x → x + B(x,u)·u, with u of weight 2 mod 4 meeting every block word an even number of times. After every move the blocks are rebuilt from the code's own words and checked.
- **Steering** (keep a move if (A8, t) gets no further from a value the other pattern reached) brought the gap down to 36, then stalled.
- **A structural fact explains the stall.** In the first pattern, t is a multiple of 48 in every code visited: over 1,200 codes, with 285 different values of (A8, t). In the second pattern, t takes every multiple of 6 mod 48. So a match needs the second pattern at a multiple of 48.
- **Free random walks** (every block-keeping move taken), two per pattern, 2,001 codes in all: the patterns met at (886, 63,120).

The searches stop on time limits, so they are not reproducible step by step. Their outputs (every code visited, with its basis) are kept, and every check below is rerun from them.

### Checks on the pair [exact, all 2²⁴ words of each code]

| | Result |
|---|---|
| Both doubly even and self-dual, with exactly their blocks | yes |
| Count at every weight | **the same** |
| Pairs of weight-4 words (26 words, 108 sharing 2 places) | the same |
| Pairs of nonzero words up to weight 12, by both weights and overlap | **the same, no kind differs** |
| Three-word data (weight-4 words) | different |
| Signed three-word counts | **the same (hidden)** |

### In real space: the roots [exact]

Each space has 512 roots: 416 signed weight-4 words and 96 carry roots.

| | Kinds of table | Kinds that differ |
|---|---|---|
| Pairs of roots | 5 | 0 |
| Triples of roots | 49 | **0** |
| Quadruples of roots (all 512⁴) | 945 | **393** |

**This is exactly the twins' pattern at the roots** (sections 7k and 7u): equal up to three roots, different at four, and **in the same 393 tables**. But the four-root difference is not a multiple of the twins' difference: the ratio varies from table to table.

`Match_1_Pair48.obl` draws the conclusions:
- the roots agree up to three and differ at four;
- three code words differ, but signs hide it.

### In Obelisk terms [my reading]

- **The blind spot of the sign law holds a second real pair, not built from the twins.** At the roots it behaves like the twins: equal for three, different for four, in the same tables.
- **A hidden rule shapes the search.** In one pattern, how often two weight-8 words share 4 places is always a multiple of 48. The other pattern has to meet it there.

### Forced, supplied, repair

- **Found** [exact]: a real non-swap pair of length 48 with equal counts at every weight, equal pairs up to weight 12, hidden three signed words, and roots equal up to three and different at four in the same tables as the twins.
- **Not checked:**
  - pairs of words above weight 12, and so full agreement for two words or two vectors;
  - three vectors beyond the roots.
- **Not proved:** that t is always a multiple of 48 in the first pattern. It held in every code visited.
- **Known:** the methods are standard. The pair and its counts are mine, and I did not search for it in the literature. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Do the two codes agree for pairs of words at every weight? And do the spaces agree for three vectors at stage 2 (length² up to 4)? Section 7ac tests stage 2: they do not.

## 7ac. Stage 2 for the new pair

**The question.** The new pair of section 7ab agrees at the roots for three vectors. Does it also agree for three vectors at stage 2 (length² up to 4), as the twins do?

**Answer. No.** It differs in every length pattern that has a vector of length² 4. The twins agree in all of them.

### Method

Stage 2 has about 268,000 vectors in each space, so a direct count of triples is not possible. I split the count into parts.
- **Parts with a vector that holds no code word** (one ±2, or two ±2s) see at most two code words. They depend only on the two-word data, which agree for this pair up to weight 12 (section 7ab). So these parts tie. This is the same argument as in sections 7s and 7t.
- **Parts where all three vectors hold a code word** (signed weight-4 words, signed weight-8 words, weight-4 words with a ±2 outside the word). For three code words, the count depends only on the sizes of the regions of their Venn diagram and on where the 2s sit. I counted all ordered triples of the 912 words of weight 4 and 8 by region sizes (about 7.6 × 10⁸ triples in each code). Then I summed the sign patterns place by place, as in section 7v.
- **The comparison.** I evaluate the whole table as a polynomial in three variables (one per inner product) at random points, modulo the prime 2⁶¹ − 1. A nonzero difference at one point proves that the integer tables differ. Zero at 4 points means equal, except with a chance far below 10⁻⁴⁰.

### Checks of the method [exact]

- For E₈+E₈ and for D₁₆⁺, the method gives the same values as the exact stage-2 tables of section 7t, at 2 random points, for every length pattern.
- On the twins, the comparison finds **no** difference.
- On the new pair, 4 more random points give the same 7 differing patterns.

### Result [exact: a nonzero value mod p proves a difference]

| Lengths² of the three vectors | Twins | New pair |
|---|---|---|
| 2, 2, 2 (three roots) | same | **same** |
| 2, 2, 4 in any order | same | **differ** |
| 2, 4, 4 in any order | same | **differ** |
| 4, 4, 4 | same | **differ** |

The pair of section 7z also differs here, as expected, because it already fails for two words.

`Stage2_1_Pair48.obl` draws the conclusion:
- four roots differ in both pairs;
- at stage 2, three vectors agree for the twins and differ for the new pair;
- below that, the new pair agrees;
- what separates the pairs is stage 2, not the roots.

### In Obelisk terms [my reading]

- **The new pair is a twin only at the roots.** It hides its difference from one word, from two words up to weight 12, and from three roots. But one vector of length² 4 among the three shows the difference.
- **The twins are rarer than the root data suggest.** Agreeing on the roots for three vectors does not force agreement at stage 2. The twins agree at every stage, which this pair does not.
- **This fits the known result** that two spaces agree for three vectors exactly when the codes' three-word difference is a multiple of the twins' difference (Runge, from memory, unchecked here). For this pair, the four-root difference is not a multiple of the twins' difference (section 7ab), and stage 2 now shows the three-vector difference directly.

### Forced, supplied, repair

- **Found** [exact]: the new pair differs for three vectors at stage 2 in 7 of 8 length patterns; the twins do not differ there.
- **Not shown:** the exact sizes of the differences. The method proves only that they are not zero.
- **Minimum repair:** none.
- **Known:** the split into parts and the sign sum are from sections 7s to 7v. The modular test is standard. There is no Lean proof; the counts are exact computer counts.

**Next irreducible reduction.** Is there any real pair, other than a twins swap, that agrees for three vectors at stage 2? Section 7ad searches for one.

## 7ad. The search for multiples

**The question.** A pair of spaces agrees for three vectors when the codes' three-word difference is a multiple of the twins' difference (the known result, from memory, unchecked). Is there a code pair of length 48, one of each pattern, that meets this?

**What I tested.** The direct consequence: three vectors at stage 2 must agree. For each code I computed a fingerprint, the stage-2 three-vector tables of section 7ac at 12 fixed random points mod p (96 numbers). If two codes agree at stage 2, their fingerprints are equal.

**Answer. No pair found among 120 codes. But the condition is only 10 numbers, and nothing linear blocks it.**

### Results [exact mod p; a rank mod p is the true rank except with negligible chance]

Codes: 60 of each pattern, from the search files of section 7ab, including the new pair.

| | First pattern | Second pattern | Both |
|---|---|---|---|
| Rank of the variation of the stage-2 tables | 10 | 10 | **10** |
| Rank of the variation of the triple counts (294 classes) | 17 | 17 | 18 |
| Rank of the stage-2 variation after 10, 20, 40, 60 codes | 9, 10, 10, 10 | 7, 10, 10, 10 | |

- **The stage-2 tables of these codes lie in one 10-dimensional space**, the same for both patterns. The ranks stop growing at 20 codes.
- **The gap between the patterns lies inside that space.** So a weighted average of codes of one pattern (weights summing to 1) has the same stage-2 tables as a weighted average of the other. There is no linear obstruction.
- **No real pair.** None of the 3,600 cross pairs has equal fingerprints.

### What the 10 numbers are [exact]

The stage-2 tables are a linear function of the counts of word triples by overlap class. I tested which sets of counts are enough:

| Counts used | Classes | Rank | Fixes stage 2 |
|---|---|---|---|
| pairs only (a word repeated) | 73 | 5 | no |
| triples with at most one weight-8 word | 80 | 4 | no |
| triples with at most two weight-8 words | 197 | 9 | no |
| all triples, including three weight-8 words | 294 | 18 | **yes** |

So the triple counts vary in 18 directions. **Stage 2 sees 10 of them and is blind to 8.** A pair agrees at stage 2 exactly when its difference lies in those 8 blind directions. This is where a multiple of the twins' difference has to sit.

`Explain_1_Stage2.obl` draws the conclusion: without triples of three weight-8 words, the counts do not fix stage 2; with them, they do.

### In Obelisk terms [my reading]

- **Stage 2 for three vectors is a small reader.** It reads 10 numbers per code, out of 18 that vary. Five come from pairs of words, and the rest need triples, including triples of three weight-8 words.
- **The blind 8 directions are the room for hiding.** The twins hide in them at every stage. A new pair would have to put its whole stage-2 difference there.
- **There is no linear wall**, so a pair is not ruled out. But it must match 10 numbers at once, and the earlier search needed luck to match even one (t, section 7ab).

### Forced, supplied, repair

- **Found** [exact mod p]: the stage-2 tables of these codes span 10 dimensions, the same for both patterns; the triple counts span 18; no linear obstruction; no matching pair in 3,600.
- **Not shown:**
  - that 10 holds for all codes of these patterns, beyond the 120 sampled (the rank stopped growing at 20);
  - that the blind directions contain a multiple of the twins' difference.
- **Known:** the method is linear algebra on exact counts. The 10 and 18 are mine. There is no Lean proof.

**Next irreducible reduction.** Steer the glue on all 10 numbers at once, with a faster triple count, and name the 10. Section 7ae does both.

## 7ae. The 10 numbers, named and steered

**The question.** Section 7ad found that stage 2 reads 10 numbers per code. What are they? And can the glue be steered so that a code of each pattern matches in all 10?

**Answer.** They are 10 exact counts of triples in named cells of the stage-2 table. Steering on them barely moved, and no pair was found.

### Exact tables [exact]

I replaced the mod-p fingerprint with the exact table: the count of ordered triples of vectors for each choice of lengths² and the three inner products. The method is the same as in section 7ac, with whole-number polynomials in place of values mod p.
- For both twins, the exact tables equal the stage-2 tables of section 7t.
- For all 120 codes of section 7ad, the exact tables agree with the mod-p fingerprints.

### The 10 counts [exact rank over the rationals]

The table has 1,028 cells, and 703 of them vary across the 120 codes. Their variation has rank exactly 10. These 10 cells carry it (lengths² of x, y, z; then x·y, x·z, y·z as raw integer dot products):

| # | Cell | # | Cell |
|---|---|---|---|
| 1 | 2, 2, 4; −4, −2, 2 | 6 | 4, 4, 4; −4, −4, 0 |
| 2 | 2, 2, 4; 0, −2, −2 | 7 | 4, 4, 4; −4, −4, 2 |
| 3 | 2, 4, 4; −2, −2, −2 | 8 | 4, 4, 4; −4, −2, 0 |
| 4 | 2, 4, 4; −2, −2, 0 | 9 | 4, 4, 4; −2, −2, −2 |
| 5 | 2, 4, 4; 0, 0, −4 | 10 | 4, 4, 4; −2, −2, 0 |

Every other varying cell is a fixed linear combination of these 10. So **two codes agree at stage 2 exactly when they agree in these 10 counts.**

By the ranks of section 7ad, 3 of the 10 numbers come from pairs of words, 2 more from triples with at most two weight-8 words, and the last 5 need triples of three weight-8 words.

### Steering [search; outputs kept]

- **A faster count.** Triples counted once per set instead of once per order, with hardware bit counts. It takes 2.5 seconds per code against 10.9 seconds, with identical counts.
- **The walks.** 4 walks, 2 per pattern, 12 minutes each. Each started from the code of its pattern closest to the other pattern. A move was kept if the 10 counts got no further from the nearest of the 60 sampled codes of the other pattern, each count scaled by its spread.

| Walk | Moves tried | Distance at start | Distance at end |
|---|---|---|---|
| 1 (first pattern) | 249 | 0.0213 | 0.0195 |
| 2 (first pattern) | 268 | 0.0213 | 0.0213 |
| 3 (second pattern) | 254 | 0.0213 | 0.0199 |
| 4 (second pattern) | 261 | 0.0213 | 0.0213 |

- **Matches:** none among 58 and 27 distinct sets of 10 counts.
- **The closest pair** agrees in cell 1 only, as the new pair does. Its 9 other counts are off by 0.03% to 0.6% of their spread.
- **Recheck:** the 10 counts of each walk's last code, recomputed from its basis, equal the log.

`Ten_1_Cells.obl` draws the conclusion: both pairs agree in the first cell only.

### In Obelisk terms [my reading]

- **Stage 2 for three vectors is 10 named counts.** This is the reader made concrete.
- **Cell 1 is easy and the rest are hard.** Every close pair matches cell 1 and misses the other 9. Steering one move at a time, with 3 seconds per move, gains almost nothing on 9 numbers at once.
- **The twins pass all 10, and at every other stage too.** That still looks special.

### Forced, supplied, repair

- **Found** [exact]: the 10 cells; equality in them is exactly agreement at stage 2; no match among the codes reached; the closest pair agrees in one cell.
- **Not shown:**
  - that no pair exists;
  - that the rank is 10 for all codes of these patterns, beyond those seen.
- **Known:** the methods are from sections 7ab to 7ad. The cells and the walks are mine. There is no Lean proof.

**Next irreducible reduction.** Local steering is too weak for 9 numbers. Two options remain. One: solve for the glue directly, as a system on the 10 counts. Two: look for a congruence that keeps cells 2 to 10 apart. Section 7af tests the second.

## 7af. The search for a congruence

**The question.** Section 7ae found no pair that agrees in the 10 counts. Is there a whole-number rule (a congruence) that keeps the two patterns apart?

**Answer. No congruence and no flat cut. Only chance stands against a pair, and chance is strongly against it.**

### Codes [exact]

To the 120 codes of section 7ad I added 200 more of each pattern from the walk files, and every code kept by the steered walks: 627 codes in all (299 and 328). For each code I computed the exact stage-2 table and rechecked its blocks.

### Congruence [exact]

L is the lattice of all whole-number combinations of the table differences between codes of the same pattern. A pair needs the gap between the patterns to lie in L. I put L in echelon form over the whole numbers and solved for the gap.

| Codes of each pattern used | Rank of L | Gap in L |
|---|---|---|
| 20 | 10 | yes |
| 60 | 10 | yes |
| 120 | 10 | yes |
| 200 | 10 | yes |
| all | 10 | yes |

- **The gap lies in L itself**, not only in its span. So no remainder rule, for any modulus, keeps the patterns apart on these codes.
- **No single cell** shows a remainder rule either. That holds for all 703 cells that vary.
- **The rank stays 10** over 627 codes.

### Flat cut [exact linear program]

Is some weighted sum of the 10 counts always larger in one pattern? A linear program over all 627 codes finds **no such cut, in either direction**. The two clouds overlap in the 10-dimensional space.

### Chance [rough estimate]

- **The lattice in the 10 cells is very fine against the spread of the codes.** Its spacing (the determinant of a basis) is about 1.5 × 10⁶¹.
- **A normal law fitted to the cross gaps** gives a chance of about **10⁻³³** that one random cross pair matches exactly.
- **How many codes exist.** The number of doubly even self-dual codes of length 48 with labelled places is ∏ (2ⁱ + 1) for i = 0 to 22, about 10^76.8 (the standard count, quoted from memory, unchecked). Dividing by 48! gives about 10^15.7. Since most codes have no symmetry, this is about the number of codes up to reordering of places.
- **So**, even if every code of length 48 belonged to one of the two patterns, the expected number of matching pairs would be about 10^−1.5 ≈ 0.03. The two patterns are only a small part of all codes, so the true expectation is smaller.

`Block_1_Tests.obl` draws the conclusion: no test rules a pair out, and only the estimate, which is not exact, says a pair is unlikely.

### In Obelisk terms [my reading]

- **Nothing exact rules out the pair, but chance is strongly against it.** The arithmetic allows a match and the shapes overlap. But the space of possible tables is so fine that two different code patterns are not expected to land on the same point.
- **The twins are not chance.** At length 16 there are only two codes of this kind, and theory forces them to agree up to three vectors. At length 48 nothing forces it, and the counting says it almost surely does not happen for these patterns.
- **So the twins' agreement comes from structure, not size.** A new pair, if one exists, would need a reason (a hidden symmetry or construction), not a search.

### Forced, supplied, repair

- **Found** [exact]: no congruence (the gap lies in L at every sample size); no flat cut; rank 10 over 627 codes.
- **Estimated** [rough]: 10⁻³³ per cross pair; at most about 0.03 expected matches in all.
- **Not shown:**
  - that no pair exists (the estimate assumes a normal law and codes spread like the sample);
  - the count of codes, which I quote from memory.
- **Known:** echelon form over the whole numbers, linear programs and the count of codes are standard. The tests and the estimate here are mine. There is no Lean proof.

**Next irreducible reduction.** Look for a pair with a reason, not by search: a swap rule like the twins' swap. Section 7ag measures how much of a swap each hidden pair is.

## 7ag. The swap rule

**The question.** The twins' swap (E₈+E₈ for D₁₆⁺ on 16 places) makes pairs that agree for three vectors. Is there a swap rule for d4⁴ d8² d10 against d6⁴ e7²?

**Answer. There is a clean rule that measures how much of a swap a hidden pair is. Twins swaps are whole swaps. This pattern is 1/8 of a swap. A whole-number test does not rule it out.**

### The multiple c [exact]

For a hidden pair, the gap in the counts of three weight-4 words is a multiple c of the twins' gap, because the kernel of section 7w has dimension 1. I computed c for all 525 hidden block pairs of section 7y.

| Kind | c | Pairs |
|---|---|---|
| twins swap | 1 | 482 |
| twins swap | 2 | 35 |
| twins swap | 3 | 1 |
| non-swap, differs in e7 blocks | 1/8 | 3 |
| non-swap, differs in e7 blocks | 1/4 | 2 |
| non-swap, one e8 block | 1/2 | 2 |

The pattern d4⁴ d8² d10 against d6⁴ e7² has c = 1/8.

### Why [exact]

Take the triples of weight-4 words that have exactly one place in each of the 7 Venn regions. A d-block has none, because its words overlap in an even number of places. An e7 block has 168 of these triples and an e8 block has 1,344. The twins' gap in this one class is 2 × 1,344 = 2,688. Since the whole gap is a multiple of the twins' gap, this class fixes c:

**c = (difference in e8 blocks)/2 + (difference in e7 blocks)/16.**

This holds for all 525 hidden pairs.

### The content test [exact; uses the known result]

If a pair agrees for three vectors, the known result (quoted from memory, unchecked) gives D = J × G. Here D is the pair's full three-word code difference, J is the twins' full difference, and G is a polynomial.
- **I computed J in full**, from all 2²⁴ ordered triples of each twin code: 471 terms, every slot of weight at least 4. Its lowest part equals the block data of section 7w.
- **The lowest part of D is c times the lowest part of J.** This works because every term of J has slots of weight at least 4. So c is the constant term of G.
- **By Gauss's lemma**, G can have no denominator beyond the content of J, the largest whole number dividing all its coefficients. That content is **1,344** = 8 × 168.
- So c must be a multiple of 1/1,344. Every c above passes: 1/8 = 168/1,344. **The test rules nothing out.**

`Swap_1_Rule.obl` draws the conclusions:
- swaps are exactly the kinds with a whole c;
- a pair that differs in e7 blocks is never a swap;
- the content test rules nothing out.

### In Obelisk terms [my reading]

- **The twins' gap has a single carrier.** It sits in triples with one place in each region, and only e7 and e8 blocks carry them. An e8 block is half a swap and an e7 block is one sixteenth of a swap.
- **A twins swap is a whole move.** The non-swaps are fractional moves: e7 blocks traded for d-blocks.
- **Being a fraction does not by itself forbid agreement.** The twins' difference is divisible by 1,344, which leaves room for fractions down to 1/1,344. Whether a fractional move can ever reach agreement at stage 2 depends on the next level of G, which this section does not settle.

### Forced, supplied, repair

- **Found** [exact]: the rule for c on all 525 hidden pairs; J in full, with content 1,344; the content test passes every c found.
- **Not shown:**
  - that a fractional c rules out agreement;
  - that it allows agreement.
- **Used from memory:** the known result that agreement for three vectors means D = J × G.
- **Known:** Gauss's lemma and block data are standard. The rule for c and the content 1,344 are mine. There is no Lean proof.

**Next irreducible reduction.** Go one level up in D = J × G, to terms with slot weights 4, 4, 8. Section 7ah does this.

## 7ah. The next level of the twins factor

**The question.** If d6⁴ e7² and d4⁴ d8² d10 ever give a pair that agrees for three vectors, then D = J × G (the known result, quoted from memory, unchecked), with G's constant c = 1/8 (section 7ag). Does that fit at the next level?

**Answer. Yes for some code pairs, but none of them also agree for two words.**

### The equations [exact algebra]

Every term of J has each slot of weight at least 4 (section 7ag). So a term of D with slot weights 4, 4, 8 can come from only two products:
- c times a 4, 4, 8 term of J;
- g₁ times a 4, 4, 4 term of J, where g₁ is G's coefficient for one word of weight 4 in the third slot.

So, for every class of triples (weight-4, weight-4, weight-8 words):

D(class) = (1/8) × J(class) + g₁ × J(class shifted down by 4 places in the third slot).

There are 21 such classes. J is nonzero in 16 of them, and the shifted J in 9.

### Results [exact]

- **Lowest level, real codes.** For the new pair, every 4, 4, 4 term of D is exactly 1/8 of J's term. This confirms the block rule on real codes.
- **The new pair fails the next level.** No single g₁ fits its 21 equations.
- **Structure.** A code's 4, 4, 8 counts depend on 3 numbers. After the free g₁, the level puts 2 conditions on a pair.
- **All codes in hand.** I counted the 4, 4, 8 triples for 2,206 codes (1,323 and 883, every one with its named blocks). For the 120 sampled codes, these counts equal the full triple counts. A hash lookup over all 1.17 million cross pairs finds:

| | Result |
|---|---|
| cross pairs that meet the 4, 4, 8 level | **132** (11 codes × 12 codes) |
| their weight-8 count | 814 on both sides |
| their g₁ | 85/28 in all 132 |
| two words: t (pairs of weight-8 words sharing 4 places) | 52,308 against 51,936: **differ** |
| stage-2 tables | **differ** (8 of the 10 counts) |

- **The t rule.** Over the 1,284 first-pattern codes with t on record, t is always a multiple of 48. Over the 815 second-pattern codes, t takes all 8 multiples of 6 modulo 48. The hits' second-pattern t leaves 36, so it can never match.
- **No linear wall.** Over 2,099 codes, the residual of a cross pair lies in the span of the within-pattern variations of (weight-8 count, t, 4, 4, 8 counts) plus the shifted J.

`Next_1_Level.obl` draws the conclusions:
- the hits meet the 4, 4, 8 level and fail everything after it;
- the new pair fails the 4, 4, 8 level;
- there is no linear wall.

### In Obelisk terms [my reading]

- **A fractional swap is allowed at the first two levels.** The constant 1/8 fits, and a fractional g₁ = 85/28 fits for some real code pairs. In a true twins swap, g₁ would be a whole number: the count of weight-4 words of the shared part.
- **The two-word rule acts as a separate gate.** The pairs that pass the twins factor at this level fail two words, through the t rule modulo 48.
- **The t rule now matters twice.** A second-pattern code must have t a multiple of 48, and it must also pass the 4, 4, 8 level with some g₁. None of the 2,206 codes does both.

### Forced, supplied, repair

- **Found** [exact]: c = 1/8 on real codes; 2 conditions at the 4, 4, 8 level; 132 hits with g₁ = 85/28, all failing two words and stage 2; no linear wall.
- **Not proved:** the t rule (multiple of 48 in the first pattern); it held in every code checked.
- **Used from memory:** the known result that agreement for three vectors means D = J × G.
- **Known:** the expansion is standard algebra. The equations, the hits and g₁ are mine. There is no Lean proof.

**Next irreducible reduction.** Prove the t rule: in a code with blocks d4⁴ d8² d10, why is t always a multiple of 48? Section 7ai starts this.

## 7ai. Toward a proof of the t rule

**The question.** In every code with blocks d4⁴ d8² d10, t (ordered pairs of weight-8 words sharing 4 places) was a multiple of 48. Why?

**Answer. Not proved. But the rule splits into two parts, and the hard part goes with a simple count.**

### Splitting 48 [exact on the codes; not proved]

Over every code with t on record (1,284 and 815):

| | t mod 16 | t mod 3 |
|---|---|---|
| d4⁴ d8² d10 | always 0 | always 0 |
| d6⁴ e7² | all 8 even values | always 0 |

So **3 divides t in both patterns**: that part is not tied to the blocks. **16 divides t only in the first pattern**, so that is the part to explain.

### Steps tried

1. **A symmetry group** [argued and checked]. In a d₂ₖ block (k ≥ 3) the places form k pairs: two places are a pair when every block word holding one holds the other. A word of the code meets a d₂ₖ block either in whole pairs or in one place of each pair. So swapping the two places of an even number of pairs maps every code word to itself or to itself plus a block word, which is still in the code. In a d4 block the three double swaps do the same. Checked on 60 codes: every such swap maps the code to itself. The group has order 2¹⁸.
2. **Orbits of this group** [checked]. If every orbit of pairs (u, v) had at least 16 members, 16 would divide t. **It fails.** Orbits of size 1 to 8 hold between 21,168 and 74,544 pairs, depending on the code.
3. **Word by word** [checked]. N₄(u), the number of weight-8 words sharing 4 places with u, takes every even value mod 16, even within one type of word. **No help.**
4. **An exact identity** [proved by counting]. Let n_p be the number of weight-8 words containing place p, n_pq the number containing both p and q, and s₆ the number of ordered pairs sharing 6 places. Counting pairs by their overlap gives

   **8 t = Σ_{p≠q} n_pq² − Σ_p n_p² − 24 s₆ − 48 A₈**,

   which holds on every code tested. So 16 divides t exactly when the right side is a multiple of 128.
5. **A place count that splits the patterns** [checked, not proved]. In d4⁴ d8² d10, **n_p leaves 1 mod 4 at every place** (60 of 60 codes, all 48 places, free places included). In d6⁴ e7², n_p takes every value mod 4. Also, in the first pattern: s₆ leaves 8 mod 16, A₈ leaves 6 or 14 mod 16, and n_pq leaves 1 mod 4 for two places in the same pair.

`Trule_1_Steps.obl` draws the conclusions:
- no step yet proves the rule;
- what is argued is also observed;
- the only step that splits the patterns is observed, not argued.

### In Obelisk terms [my reading]

- **The 3 is general and the 16 is structural.** The two patterns share the 3. The 16 belongs to d4⁴ d8² d10, and it goes with every place lying in 1 mod 4 weight-8 words.
- **The gate is a place rule.** If every place has n_p ≡ 1 mod 4, and the identity then forces 16 | t, the gate that stops the second pattern comes down to a count at each place.
- **The symmetry is real but too small.** The swaps fix too many pairs to carry the 16 alone.

### Forced, supplied, repair

- **Proved:** the identity of step 4 (a counting argument), and that the swaps of step 1 are symmetries of every code with these blocks.
- **Observed, not proved:**
  - 3 divides t (both patterns);
  - 16 divides t (first pattern);
  - n_p ≡ 1 mod 4 (first pattern).
- **Not done:** deriving 16 | t from n_p ≡ 1 mod 4 and the identity.
- **Known:** the counting identity is standard. The split and the place rule are mine. There is no Lean proof.

**Next irreducible reduction.** Prove n_p ≡ 1 mod 4 for every place of a code with blocks d4⁴ d8² d10. Section 7aj does this.

## 7aj. A proof of the place rule

**The claim.** Let C be a doubly even self-dual code of length 48 whose weight-4 words form exactly the blocks d10, d4 (four of them) and d8 (two), with 6 free places. Then every place lies in n_p ≡ 1 (mod 4) words of weight 8.

**Status. Proved,** by an argument plus a computer check of a finite list of cases, which uses no particular code. Not in Lean.

### The argument

1. **Glue classes.** Let T be the code spanned by the weight-4 words. Every word of C lies in a coset of T. Within a block, every word of a coset meets the block in one kind of set:
   - in d₂ₖ: an even number of whole pairs (E0), an odd number of whole pairs (E1), or one place from each pair, with an even or odd count of "second" places (X0, X1);
   - in d4: empty or the whole block, or one of the three ways to split it into two 2-sets.

   On the free places, a coset has one fixed set s. So a glue class is a list of kinds plus s. There are 4⁷ × 2⁶ = 1,048,576 possible classes, and a real code uses 2¹⁰ of them.
2. **Counting.** For each kind, the number of members of each weight, and of those that hold a given place, is a binomial count. For example, E0 in d₂ₖ has C(k, j) members of weight 2j for even j, and C(k−1, j−1) of these hold p. So **n_p = Σ over the classes of C of the y⁸ coefficient of a product of these counts.** Checked: this gives n_p exactly at all 48 places of 5 real codes.
3. **The all-ones word.** Every doubly even self-dual code contains the all-ones word, because each word meets it in an even number of places. Its class is g₁ = (d10: E1, d4: whole, d8: E0, free: all six). So the classes of C pair up as {g, g + g₁}.
4. **What a class must satisfy.** If g is a class of C, all its words have weight divisible by 4. If g ≠ 0, it has no word of weight below 8, because a weight-4 word outside the blocks would be a 27th weight-4 word. **262,319** of the possible classes pass.
5. **The check** [computer, all classes]. For a place in d10, in d4, in d8 and a free place:
   - every pair {g, g + g₁} of passing classes, other than {0, g₁}, adds **0 mod 4** to n_p;
   - the pair {0, g₁} adds **1 mod 4**.

   So n_p ≡ 1 (mod 4) for every glue. ∎

By symmetry, it is enough to check one place of each kind: the counts depend only on which block holds p, and the free sets s run over all subsets.

### Why the other pattern fails [computer]

The same check for d6⁴ e7² (10 free places; an e7 block has two classes, with weights {0, 4} and {3, 7}) finds **2,753, 841 and 1,641** pairs that do not add to 0 mod 4, for places in d6, in e7 and free. So there n_p depends on the glue, as the data show (every value mod 4).

`Place_1_Rule.obl` draws the conclusions:
- in the first pattern, the pairing works at every kind of place;
- in the second, it fails;
- the pattern decides whether the pairing works.

### In Obelisk terms [my reading]

- **A gate became a theorem.** The place rule that separates the two patterns is now proved for every glue, not only observed.
- **The proof is one move: complement.** The all-ones word, which every such code contains, pairs the glue classes. In d4⁴ d8² d10 every pair cancels mod 4 except the pair {T, all-ones class}. In d6⁴ e7² the e7 blocks break the cancellation.
- **What is left.** The place rule is about single words. The t rule (16 | t) is about pairs of words. The same method extends to pairs of glue classes.

### Forced, supplied, repair

- **Proved** (argument plus a finite computer check): n_p ≡ 1 (mod 4) for every code with blocks d4⁴ d8² d10.
- **Shown** (finite check): the same pairing fails for d6⁴ e7².
- **Not yet done:** 16 | t from this. The identity of section 7ai still needs facts about n_pq.
- **Known:** glue codes and weight counts by block are standard. The pairing proof is mine. There is no Lean proof.

**Next irreducible reduction.** Extend the pairing to pairs of glue classes, to prove 16 | t. Section 7ak starts this.

## 7ak. The t rule by orbit buckets

**The question.** Prove that 16 divides t for every code with blocks d4⁴ d8² d10.

**Answer. Reduced to three buckets, and one bucket more is proved. The rest is not proved.**

### The reduction [proved]

The swap group of section 7ai maps each glue class to itself, so it acts on pairs (u, v) of weight-8 words sharing 4 places. Each orbit has a size f that is a power of 2, fixed by how u and v meet each block. Orbits of size 16 or more add multiples of 16. So **16 | t exactly when the pairs in orbits of size 1, 2, 4 and 8 add up to a multiple of 16.**

### The buckets [exact, all 1,323 first-pattern codes in hand]

- t is a multiple of 16 in all of them.
- **Each bucket f = 1, 2, 4, 8 is a multiple of 16 on its own**, in every code.
- Bucket f = 1 is 12,336 in 1,245 codes and 21,168 in 78 codes. 12,336 is the number of such pairs inside T, fixed by the blocks.
- Single class pairs inside a bucket can give 4 or 8 mod 16. The cancellation happens across the whole glue code.

### Bucket f = 1 is proved [argument plus finite check]

A pair has f = 1 exactly when both words lie in classes that every swap fixes: d10, d8 and d8 of kind E0 or E1, every d4 part empty or whole, and any free set. That is a space of 2⁹ classes, and 65 of them pass the weight tests. The classes of a real code in this space form a subspace that contains the all-ones class, all of whose nonzero classes pass. **Only 16 such subspaces exist.** For each, the bucket follows exactly from block counts. It is 12,336 for one subspace and 21,168 for the other 15, both multiples of 16. Both values occur in real codes, which checks the model. ∎

`Bucket_1_Parts.obl` draws the conclusions:
- every part is a multiple of 16 on the codes;
- orbits of 16 or more are proved;
- among the small orbits, only f = 1 is proved.

### In Obelisk terms [my reading]

- **The gate is now three small counts.** 16 | t holds if three buckets (f = 2, 4, 8) are multiples of 16. Each is a multiple of 16 on its own in every code seen.
- **The same method should work for them**, but the classes involved span a space of 2¹⁹. Listing the possible subspaces needs the block symmetries to cut the count: permuting the d4 blocks, swapping the two d8 blocks, permuting the free places.

### Forced, supplied, repair

- **Proved:** the reduction to buckets; bucket f = 1 is a multiple of 16 (finite check, matched to real codes).
- **Observed, not proved:** buckets f = 2, 4, 8 are multiples of 16 (1,323 codes), and hence 16 | t.
- **Known:** orbit counting is standard. The buckets and the f = 1 proof are mine. There is no Lean proof.

**Next irreducible reduction.** Prove bucket f = 2. Section 7al does this.

## 7al. Bucket f = 2 proved

**The claim.** For every code with blocks d4⁴ d8² d10, the pairs (u, v) of weight-8 words sharing 4 places that lie in swap orbits of size 2 number a multiple of 16.

**Status. Proved,** by an argument plus a finite computer check, with the model checked on real codes. Not in Lean.

### The argument

1. **Which pairs.** A pair has orbit size 2 exactly when:
   - one d4 block D gives factor 2: both words meet D in the same split π, or one does and the other meets D empty or whole;
   - every other block gives factor 1: d10 and both d8 blocks are met in whole pairs, and the other d4 blocks are met empty or whole.

   So both glue classes lie in F + {0, x}, and not both lie in F. Here F is the set of the code's classes fixed by every swap, and x is a class with D split as π and nothing else split.
2. **Shares.** For each (D, π) that the code uses, the share of bucket 2 is

   K(F, x) = Σ over g, h in F of [c(g, h + x) + c(g + x, h) + c(g + x, h + x)],

   where c counts pairs of words in two classes, exactly, from block counts. K depends only on F and on the coset F + x. Bucket 2 is the sum of these shares.
3. **The check** [computer]. F is one of the 16 subspaces of section 7ak. For each F, x runs over every class with one d4 block split (4 blocks × 3 splits), d10 and d8 parts of kind E0/E1, and any free set, keeping those where every class of F + x passes the weight tests. That gives **1,632 cosets**, and **every K is a multiple of 16** (values 1,440, 2,592, 8,256 and 20,640). So bucket 2 is a multiple of 16 for every code. ∎
4. **The model on real codes.** For 20 codes I read off the actual glue classes. The model's buckets f = 1 and f = 2 equal the direct pair counts in all 20.

A first attempt that listed every possible set of such classes (32,435 passing classes) ran out of time. The split into shares avoids it.

`Bucket_2_Parts.obl` draws the conclusions:
- the finite checks prove buckets f = 1 and f = 2;
- buckets f = 4 and f = 8 are left.

### In Obelisk terms [my reading]

- **The gate is now two counts.** 16 | t holds if buckets f = 4 and f = 8 are multiples of 16. Both are, in all 1,323 codes.
- **The method scales by shares.** Each bucket splits into shares tied to which blocks the pair splits. A share depends only on a small part of the glue code, so each can be checked in full.

### Forced, supplied, repair

- **Proved** (argument plus finite check, model matched on 20 codes): bucket f = 2 is a multiple of 16.
- **Left:** buckets f = 4 and f = 8 (observed multiples of 16 in 1,323 codes).
- **Known:** the method is orbit counting with block counts. The shares and the check are mine. There is no Lean proof.

**Next irreducible reduction.** Bucket f = 4. Section 7am proves it.

## 7am. Bucket f = 4 proved

**The claim.** For every code with blocks d4⁴ d8² d10, the pairs (u, v) of weight-8 words sharing 4 places that lie in swap orbits of size 4 number a multiple of 16.

**Status. Proved,** by an argument plus a finite computer check, with the model checked on real codes. Not in Lean.

### The argument

1. **Which pairs.** The factor 4 comes from the d4 blocks only. d10 would give 16 and d8 would give 8. There are two ways:
   - **(a)** two d4 blocks D₁ and D₂ give factor 2 each. At each, at least one word is split, and if both are, they are split the same way.
   - **(b)** one d4 block D gives factor 4: the two words split it in different ways.

   All other blocks give factor 1.
2. **Shares.** The share of (a) for D₁, D₂ depends only on U, the code's classes whose d4 parts are zero outside D₁ and D₂. Likewise for (b) and D. Bucket 4 is the sum of the (a) shares over the 6 pairs of d4 blocks and the (b) shares over the 4 blocks. Permuting the d4 blocks, or relabeling a block's splits, changes nothing, so D₁, D₂ = blocks 0, 1 and D = block 0 suffice.
3. **The check** [computer]. U/F is a subspace Q of the split kinds (Z₂⁴ for (a), Z₂² for (b)). U is fixed by one passing coset of F for each basis vector of Q, and every coset in the span must pass the weight tests. For each of the 16 possible F, every Q (one reduced echelon basis each), and every choice of cosets:
   - (a): **293,800** possible U; **every share is a multiple of 16**;
   - (b): **1,144** possible U; **every share is a multiple of 16**.

   Coset-pair sums are computed once and reused. ∎
4. **The model on real codes.** On 12 codes, the model's bucket 4 equals the direct pair count in all 12.

### A bug found and fixed

My first fast run reported 3,424 and 424 cases, all multiples of 16. A count check showed that the subspace lister returned 16 subspaces of Z₂⁴ instead of 67, and 4 of Z₂² instead of 5. It required decreasing pivots, but the bases came in increasing order, so it dropped every subspace of dimension 2 or more. After the fix the lister gives 67, 5 and 16 (for Z₂⁴, Z₂², Z₂³), and the result above is from the fixed run. The script `lister.py` checks these counts on every rerun. Section 7al did not use this lister.

`Bucket_4_Parts.obl` draws the conclusions:
- the finite checks prove buckets f = 1, 2 and 4;
- only f = 8 is left.

### In Obelisk terms [my reading]

- **The gate is now one count.** 16 | t holds if bucket f = 8 is a multiple of 16. It is, in all 1,323 codes.
- **A count check caught a false proof.** Without the check on the number of subspaces, the first run would have been reported as a proof.

### Forced, supplied, repair

- **Proved** (argument plus finite check, model matched on 12 codes): bucket f = 4 is a multiple of 16.
- **Left:** bucket f = 8 (observed multiples of 16 in 1,323 codes).
- **Repaired:** the subspace lister.
- **Known:** orbit counting and block counts are standard. The shares and the checks are mine. There is no Lean proof.

**Next irreducible reduction.** Bucket f = 8. Its pairs get factor 8 in one of these ways:
- one d8 block with a word met one place per pair, everything else fixed;
- three d4 blocks with factor 2 each;
- one d4 block with factor 4 and another with factor 2.

The d8 case brings in the classes X0 and X1 of d8 blocks. Section 7an takes these up.

## 7an. Bucket f = 8: two cases proved, one reduced to a parity

**The claim.** For every code with blocks d4⁴ d8² d10, the pairs of weight-8 words sharing 4 places that lie in swap orbits of size 8 number a multiple of 16.

**Status. Not fully proved.** Cases (i) and (iii) are proved. Case (ii) is reduced to one parity statement, which holds in every real code checked.

### The three cases

A factor of 8 arises in three ways:
- **(i)** one d8 block P, met by a word one place per pair (kind X0 or X1); everything else fixed;
- **(ii)** three d4 blocks with factor 2 each;
- **(iii)** one d4 block with factor 4 and another with factor 2.

The model (sum of shares over all block choices) equals the direct bucket 8 count on 12 real codes. The joint counts for d8 blocks of kind X come from a brute-force count over the block's 256 subsets. For the E kinds, this brute force equals the binomial counts used before.

### Cases (i) and (iii) [proved by finite checks]

- **(i)** works like bucket 2, with a coset F + y in which y has a d8 block of kind X. Over all 16 F: **302 cosets, every share a multiple of 16.**
- **(iii)** uses the same enumeration as case (a) of bucket 4: **293,800 possible U, every share a multiple of 16.**

### Case (ii) [reduced]

- **Search.** Over Q in Z₂⁶ (2,825 subspaces, 41 up to permuting the blocks and relabeling splits), with pruning: **1,726,776 possible U.** For one F the plain search would have tried 10¹⁰ choices.
- **A shortcut.** Each case-(ii) pair has factor 2 from each of the three split d4 blocks, so c(g, h) is a multiple of 8. And c is symmetric. Both facts were checked on the block tables. So off-diagonal pairs add multiples of 16, and **a share ≡ Σ c(g, g) over the classes of U that split all three blocks (mod 16).**
- **A rule** [checked on all 8,208 such cosets]: T(F + x) = Σ c(g, g) over the coset is **8 mod 16 exactly when both d8 parts are of kind E0**, and 0 otherwise.
- **One triple is not enough.** 579,368 of the 1,726,776 possible U give a share of 8 mod 16. In real codes the per-triple shares are often 8, but always in pairs across the four triples (for example 8, 0, 8, 0).
- **The reduction.** Summed over the four triples, case (ii) is a multiple of 16 exactly when **the number of the code's cosets with both d8 parts E0 that split exactly three d4 blocks is even.** In 20 real codes this number is 4, 6 or 8: always even.
- **What is missing.** A single such coset passes every per-class test. So evenness must come from the glue code being self-dual as a whole: a maximal subspace on which every class has weight divisible by 4. My checks have not used that.

`Bucket_8_Parts.obl` draws the conclusions:
- what is proved is also observed;
- one triple alone can give 8 mod 16, but the full sum does not, on the codes;
- case (ii) is not proved.

### In Obelisk terms [my reading]

- **The gate is now one parity.** 16 | t, and with it the t rule, holds once that count of cosets is shown to be even.
- **The last step is global.** Every step so far used only local tests on single classes and small subspaces. The final parity needs the whole glue code to be self-dual: no local test can supply it.

### Forced, supplied, repair

- **Proved** (finite checks, model matched on 12 codes): cases (i) and (iii) of bucket 8.
- **Reduced, not proved:** case (ii), to the parity statement above (holds in 20 of 20 codes).
- **Known:** the shares, the shortcut and the rule are mine. There is no Lean proof.

**Next irreducible reduction.** Prove the parity. Section 7ao does this.

## 7ao. The parity proved: 16 divides t

**The claim.** For every doubly even self-dual code of length 48 whose weight-4 words form exactly the blocks d10, d4 (four) and d8 (two), t, the number of ordered pairs of weight-8 words sharing 4 places, is a multiple of 16.

**Status. Proved,** by arguments plus finite computer checks (sections 7ai to 7ao). Not in Lean.

### The last step: case (ii) of bucket 8

1. **Classes.** Summed over the four triples of d4 blocks, case (ii) is ≡ Σ c(g, g) (mod 16), over the classes g with exactly three d4 blocks split and d10, d8, d8 of kind E (section 7an).
2. **A rule for one class** [finite check, 13,824 classes]. c(g, g) ≡ 8 (mod 16) exactly when both d8 parts are E0 and the lightest words of g have weight 8. That means (d10 E0, 2 free places) or (d10 E1, no free places). Otherwise c(g, g) ≡ 0.
3. **Pairing by complement** [finite check]. Let L′ be the classes with d10 of kind E and both d8 parts E0. Let S₃ be those in L′ with exactly three splits; their types are (E0, 2), (E0, 6), (E1, 0) and (E1, 4). Adding the all-ones class g₁ pairs (E0, 2) with (E1, 4) and (E1, 0) with (E0, 6). So exactly one class of each pair counts, and case (ii) ≡ 8 × |S₃|/2 (mod 16). **It remains to show |S₃| ≡ 0 (mod 4).**
4. **Counting** [by hand]. A class splits exactly three blocks when it splits three, minus 4 times "splits all four". Inclusion and exclusion over the blocks then gives, mod 4:

   |S₃| ≡ A + 2B − C,

   where A, B and C sum the sizes of the subgroups of L′ that are unsplit at 1, 2 or 3 given blocks.
   - **L′ has at least 2⁵ elements:** the glue code has dimension 10, and asking for d10 of kind E and both d8 parts E0 is 5 linear conditions.
   - So each group in A has at least 2⁵/4 = 8 elements, and **A ≡ 0**. Each group in B contains {0, g₁}, so it has even size, and **2B ≡ 0**.
   - C = Σ over blocks m of |Z_m|, where Z_m is the classes of L′ unsplit outside block m.
5. **No class splits exactly one block** [by hand, checked]. Such a class needs, to reach weight 8, either 6 free places (with d10 E0) or 4 (with d10 E1). Adding g₁ then gives a class with lightest weight 2 + 2 = 4, a 27th weight-4 word, which is impossible. The check confirms it: of the 192 passing classes that split one block, none has a passing partner. So Z_m = Z for every m, and C = 4|Z| ≡ 0 (mod 4).
6. So |S₃| ≡ 0 (mod 4), case (ii) ≡ 0 (mod 16), bucket 8 ≡ 0, and with buckets 1, 2 and 4 and the orbits of 16 or more: **16 | t.** ∎

**On real codes** (20 codes): |L′| = 32, Z = {0, g₁}, every Z_m = Z, and |S₃| is 8, 12 or 16. That agrees with every step above.

`Trule_2_Proof.obl` draws the conclusions:
- every step of the 16-part is proved;
- the 3-part rests only on the codes seen.

### What this gives

- **A gate is now a theorem.** In section 7ah, the 132 code pairs that passed the next level of the twins factor all failed two words, because the second pattern's t was 36 mod 48, which is 4 mod 16. Now any second-pattern code with t not a multiple of 16 provably has no partner in the first pattern.
- **The 3-part is still open.** 3 | t held in every code of both patterns, so it is not specific to these blocks.

### In Obelisk terms [my reading]

- **One move did all the work: complement.** The all-ones word, which every such code contains, proved the place rule (section 7aj), the f = 1 bucket's structure, and now the last parity. Each time, it pairs a class with its complement, and the ban on a 27th weight-4 word removes the pairs that would break the count.
- **Local and global met.** Buckets 1, 2 and 4 needed only local checks. The last parity needed one global fact: the glue code has dimension 10, so L′ is large enough for A to vanish.

### Forced, supplied, repair

- **Proved** (arguments plus finite checks, models matched on real codes): 16 | t for every code with blocks d4⁴ d8² d10.
- **Not proved:** 3 | t (observed in every code of both patterns).
- **Known:** orbit counting, inclusion and exclusion, and glue codes are standard. The buckets, the rules and the pairing are mine. There is no Lean proof.

**Next irreducible reduction.** Two directions remain. One: prove 3 | t, which holds for both patterns and so likely comes from a general fact about these codes. Two: write the 16-part in Lean. Its finite checks are explicit lists, which suits a decision procedure.

## 7ap. The t rule complete: 48 divides t

**The claim.** For every code with blocks d4⁴ d8² d10, t is a multiple of 48.

**Status. Proved.** The 16 is section 7ao. The rest is below.

### 6 divides t in every binary linear code [proof by hand]

Let u and v be words of weight 8 that share 4 places. Then w = u + v is a code word, because the code is linear. Its weight is 8 + 8 − 2·4 = 8. It shares 8 − 4 = 4 places with u, and likewise with v. So {u, v, w} is a triangle: three weight-8 words, each pair sharing 4 places, with u + v + w = 0.

Every ordered pair counted by t lies in exactly one triangle, {u, v, u + v}. Each triangle holds exactly 6 ordered pairs. So **t = 6 × (the number of triangles).** ∎

Checked by counting triangles directly: t = 6 × triangles in 12 real codes (both patterns) and in 12 random doubly even self-dual codes of lengths 24, 32, 40 and 48. In random codes of every length, t mod 3 was always 0.

### The whole rule

16 | t (section 7ao) and 6 | t give **48 | t**, since the least common multiple of 16 and 6 is 48.

- In d4⁴ d8² d10, t ≡ 0 (mod 48) in every code, proved.
- In d6⁴ e7², only 6 | t holds. Its t took all 8 multiples of 6 mod 48, as section 7ah found.

`Trule_3_Full.obl` draws the conclusions:
- every part is proved;
- the 6 is general;
- the 16, and so the 48, need the blocks.

### In Obelisk terms [my reading]

- **The rule has two layers.** The 6 is free: it comes from linearity alone (triangles). The 16 is structural: it comes from these blocks, through the complement pairing.
- **The proved gate.** A code of d6⁴ e7² with t not a multiple of 16 cannot match any code of d4⁴ d8² d10 for two words. Since t is always a multiple of 6, a match in t needs the second pattern's t to be a multiple of 48.

### Forced, supplied, repair

- **Proved:** 48 | t for every code with blocks d4⁴ d8² d10 (the 16 by arguments plus finite checks, the 6 by hand).
- **Known:** the triangle argument is elementary and likely known. Its use here, and the 16, are mine. There is no Lean proof.

**Next irreducible reduction.** Two directions. One: write the whole rule in Lean. The 6 is a short proof; the 16 rests on explicit finite lists. Two: return to the open question of whether a second pair like the twins exists at length 48, now with the 48 rule as a proved filter on t.

## 7aq. The seven non-swap pairs

**The question.** Section 7y found 7 block pairs that are hidden at three weight-4 words but are not twins swaps (c = 1/8, 1/4, 1/2 of a swap). All fit in length 48. Can any of them give two codes that agree for two words?

**Answer. Two pairs are ruled out completely. Five are open.**

### Random builds [search; outputs kept]

12 builds per pattern. Four patterns never built: d4⁵ d8² d10, d4⁴ d6 d8² d10, d4³ d8 e7⁴ and d4 e8 d10³. For each pattern that did build, the values of t mod 48:

| c | pattern | t mod 48 | partner | t mod 48 |
|---|---|---|---|---|
| 1/8 | d4 d6⁴ e7² | 12, 30, 36 | d4⁵ d8² d10 | (none built) |
| 1/8 | d6⁵ e7² | 0, 6, 30, 36 | d4⁴ d6 d8² d10 | (none built) |
| 1/4 | d4² d8 e7⁴ | 36 | d6² d10³ | 0, 24 |
| 1/4 | d4³ d8 e7⁴ | (none built) | d4 d6² d10³ | 0, 24 |
| 1/2 | d4² e8 d10³ | 0 | d4 d6³ d12 d14 | 0 |
| 1/2 | d4 e8 d10³ | (none built) | d6³ d12 d14 | 24 |

### Listing every code [exact, finite]

When the glue space is small, every possible glue code can be listed. A glue code must:
- contain the all-ones class;
- have half the dimension of the glue space;
- have every class pass the weight tests (weights divisible by 4, none below 8 outside the blocks).

These conditions are exactly what a doubly even self-dual code with these blocks requires. So the list is complete, and every subspace on it is a real code.

I first added e8 to the code builder. The classifier handles d blocks, e7 (two classes), e8 (one class) and free places. A₈ and t come from block counts. Checks:
- A₈ and t match the real codes of both 1/2 patterns;
- for the e7 handling, the model matches the direct counts on all 3 real d4² d8 e7⁴ codes (A₈ = 1,122, t = 97,812).

| Pattern | Glue dimension | Codes (labelled glue) | (A₈, t) |
|---|---|---|---|
| d4² e8 d10³ | 12 | 576 | (1,502, 184,128) |
| d4 d6³ d12 d14 | 12 | 1,152 | (1,502, 211,200) and (1,598, 230,976) |
| d4³ d8 e7⁴ | 12 | **0** | none |

- **The 1/2 pair d4² e8 d10³ against d4 d6³ d12 d14 is ruled out:** at A₈ = 1,502, t is 184,128 on one side and 211,200 on the other. No two codes agree for two words.
- **The 1/4 pair d4³ d8 e7⁴ against d4 d6² d10³ is ruled out:** no code with blocks d4³ d8 e7⁴ exists.

The other patterns have glue spaces of dimension 14 to 20. There, my search would visit tens of millions of subspaces, too slow in Python. I stopped those runs after 25 minutes.

`Pairs_1_Seven.obl` draws the conclusions:
- every settled pair is excluded;
- the rest are open.

### In Obelisk terms [my reading]

- **Hidden at stage 1 is cheap. Agreeing for two words is not.** Of the two non-swap pairs settled, one fails at two words and the other has no code at all.
- **Listing every code works when the blocks leave little room.** Patterns that fill 46 to 48 places have small glue spaces, and their codes can be counted exactly.
- **The 1/4 pair d4² d8 e7⁴ against d6² d10³ looks blocked by t mod 16** (4 against 0 or 8 in the codes built), but that is not proved.

### Forced, supplied, repair

- **Proved** (finite lists, models matched on real codes): the two pairs above cannot agree for two words.
- **Open:** five pairs, including d6⁴ e7² against d4⁴ d8² d10 (glue dimension 20).
- **Known:** glue codes and the counts of maximal subspaces are standard. The lists are mine. There is no Lean proof.

**Next irreducible reduction.** A faster search, in C, or by symmetry reduction (permuting equal blocks, relabeling splits) to list the 14- and 16-dimensional cases. Then the t residues of d4² d8 e7⁴ and d6² d10³ settle a third pair if they hold for every code.

## 7ar. A faster search

**The method.** `enum.c` lists every glue code of a pattern. It uses two facts:
- every code contains g₁, the class of the all-ones word;
- each subspace has exactly one reduced basis.

Fix the highest bit c of g₁. A code is g₁ together with W = (code) ∩ {bit c = 0}. W is built row by row: each new row's highest bit (its pivot) is above the earlier pivots, and the row is zero at earlier pivots and at bit c. So each code is built once, with no list of visited subspaces. Every element w of W, and w + g₁, must pass the weight tests, looked up in a table made by `prep.py`. A₈ is summed per code from the same table.

**Checks.** It reproduces all three 12-dimensional results of section 7aq exactly (576, 1,152 and 0 codes, same A₈), in a few hundredths of a second. For d4² d8 e7⁴, A₈ = 1,122 matches the real codes.

### Results [exact, complete lists]

| Pattern | Glue dimension | Codes | A₈ values |
|---|---|---|---|
| d4 e8 d10³ | 14 | **0** | none |
| d6³ d12 d14 | 14 | 18,432 | 1,368, 1,416, 1,464, 1,512, 1,560 |
| d4² d8 e7⁴ | 14 | 10,368 | 1,122 only |

- **The 1/2 pair d4 e8 d10³ against d6³ d12 d14 is ruled out:** no code with blocks d4 e8 d10³ exists. The random builder never made one either.

### Running, and out of reach

- **16 dimensions** (d6² d10³, d6⁵ e7² and d4⁴ d6 d8² d10): **not finished.** The full runs reached 806,298, 1,524,727 and 1,923,795 codes, then stopped when the machine paused while idle. A second search for d6² d10³ kept only codes with A₈ = 1,122, the only A₈ of its 1/4 partner, and cut a branch once its partial sum passed 1,122 (every class adds a nonnegative count). It ran for more than 20 minutes without finding one and without finishing. I stopped it. These lists decide the 1/4 pair d4² d8 e7⁴ against d6² d10³, and the 1/8 pair d6⁵ e7² against d4⁴ d6 d8² d10. In the partial lists, d6² d10³ has A₈ from 1,002 to 1,362, but not 1,122.
- **18 and 20 dimensions** (d4 d6⁴ e7² against d4⁵ d8² d10, and d6⁴ e7² against d4⁴ d8² d10): the number of possible codes is likely too large to list this way.

`Pairs_2_Seven.obl` draws the conclusions:
- three pairs are settled, and every settled pair is excluded;
- the rest are open.

### In Obelisk terms [my reading]

- **The non-swap pairs keep failing for simple reasons.** Two of the three settled pairs fail because one side cannot exist, and the third fails at two words.
- **The main pair is still the hardest case.** Its glue spaces are the largest (dimension 20), which is also why it allowed the near-misses of sections 7ab to 7ah.

### Forced, supplied, repair

- **Proved** (complete lists by a checked C program): the three settled pairs cannot agree for two words.
- **Not finished:** the 16-dimensional lists (runs stopped; the cut search was too slow).
- **Open:** the 18- and 20-dimensional pairs.
- **Known:** the reduced-basis method is standard. The program and the lists are mine. There is no Lean proof.

**Next irreducible reduction.** List codes only up to the block symmetries (orderly generation). For d6² d10³ the group has order 2·6·720·32 = 276,480: permuting the blocks, permuting the free places, and swapping within one pair of each d block. That would shrink the 16-dimensional lists by about that factor, and may bring the 20-dimensional main pair within reach.

## 7as. The 16-dimensional lists

**The method.** `enum3.c` is the search of section 7ar with candidate lists. Each node keeps the vectors that can still extend the span, already reduced by the rows so far, with highest bit above the last pivot. Adding a row reduces the list, drops repeats, and tests each survivor against the whole new span.

**Two bugs found and fixed before any result.**
- Two candidates that differ by the new row reduce to the same vector, so the list held repeats. That gave 1,566,720 "codes" where 576 is right.
- After reduction, a candidate was tested only against the new half of the span. That missed new sums and accepted invalid subspaces (66,816 "codes" for d4 e8 d10³, which has none).

After the fixes, `enum3.c` gives exactly the results of `enum.c` and the Python search for all six 12- and 14-dimensional patterns (576, 1,152, 0, 0, 18,432 and 10,368 codes, with the same A₈ values). It takes about a second for 14 dimensions.

I did not write the symmetry reduction. The candidate lists were enough for 16 dimensions.

### Results [exact, complete lists]

| Pattern | Glue dimension | Codes | A₈ values |
|---|---|---|---|
| d6² d10³ | 16 | 1,416,960 | 858, 1,002, 1,074, 1,146, 1,170, 1,194, 1,242, 1,362, 1,506 |
| d6⁵ e7² | 16 | 2,749,440 | 15 values from 658 to 1,054 |
| d4⁴ d6 d8² d10 | 16 | **0** (no code; the 2,550,528 first listed were invalid, section 8) | none |

- **The 1/4 pair d4² d8 e7⁴ against d6² d10³ is ruled out:** d4² d8 e7⁴ has only A₈ = 1,122 (section 7ar), and d6² d10³ never has it.
- **The 1/8 pair d6⁵ e7² against d4⁴ d6 d8² d10 is ruled out:** d4⁴ d6 d8² d10 has no code (section 7au). First reported, wrongly, as "no A₈ occurs in both".

The 1/4 pair fails already for one word, because equal A₈ (with equal A₄) is needed for equal weight counts.

### Where the seven pairs stand

| c | Pair | Glue dimension | Status |
|---|---|---|---|
| 1/2 | d4² e8 d10³ / d4 d6³ d12 d14 | 12 / 12 | ruled out (t) |
| 1/2 | d4 e8 d10³ / d6³ d12 d14 | 14 / 14 | ruled out (no code) |
| 1/4 | d4³ d8 e7⁴ / d4 d6² d10³ | 12 / 14 | ruled out (no code) |
| 1/4 | d4² d8 e7⁴ / d6² d10³ | 14 / 16 | ruled out (A₈) |
| 1/8 | d6⁵ e7² / d4⁴ d6 d8² d10 | 16 / 16 | ruled out (no code) |
| 1/8 | d4 d6⁴ e7² / d4⁵ d8² d10 | 18 / 18 | ruled out (no code, section 7au) |
| 1/8 | d6⁴ e7² / d4⁴ d8² d10 | 20 / 20 | open |

`Pairs_3_Seven.obl` draws the conclusions:
- every settled pair (5 of 7) is excluded;
- the rest are open.

### In Obelisk terms [my reading]

- **No non-swap pair has survived any complete check.** Of the five settled, two have a side that cannot exist, two fail for one word (A₈), and one fails for two words (t).
- **Only the twins' swap survives in full.** The open cases are the two largest. In section 7ab one of them gave a pair that agrees up to two words and three roots, but fails at stage 2.

### Forced, supplied, repair

- **Proved** (complete lists by a checked C program): five non-swap pairs cannot agree for two words (two of them not even for one).
- **Open:** the 18- and 20-dimensional pairs.
- **Known:** the methods are standard. The program and the lists are mine. There is no Lean proof.

**Next irreducible reduction.** The 18-dimensional pair, by the same program, if it finishes in reasonable time. Then the 20-dimensional main pair, which needs the symmetry reduction or a smarter bound.

## 7at. Sampling the 18-dimensional pair

**Superseded (version 48).** d4⁵ d8² d10 has no code (section 7au). The six "codes" sampled for it below were invalid: the sampler never tested the all-ones class. So the mod-6 pattern is void, and the pair is settled by section 7au instead.

**The question.** Can d4 d6⁴ e7² and d4⁵ d8² d10 (c = 1/8, glue dimension 18 each) give a pair?

**Answer. Not settled.** But a residue rule seen in every sample would rule the pair out.

### Why not list everything

The full runs of `enum3.c` did not finish. Judging by growth from 14 to 16 dimensions (a factor of about 150 to 250 in the number of codes), an 18-dimensional list could hold hundreds of millions of codes, about 25 to 50 hours of running. The runs also pause whenever the machine pauses. I stopped them.

### Sampling [search]

`enum3s.c` is `enum3.c` with the candidates shuffled by a seed, stopping at the first complete code. On d4⁴ d6 d8² d10, whose complete list is known, every sampled A₈ (1,234, 1,330, 1,522) is in the list.

On the 18-dimensional patterns: 96 runs of 30 seconds each per pattern.

| Pattern | Codes found | A₈ | A₈ mod 6 |
|---|---|---|---|
| d4 d6⁴ e7² | 4 | 852, 870, 906, 906 | always 0 |
| d4⁵ d8² d10 | 6 | 826, 922, 1,018, 1,066, 1,114, 1,210 | always 4 |

- **Both patterns have codes.** The random builder of section 7aq never made a d4⁵ d8² d10 code, but they exist.
- **The two sides' A₈ values always differ mod 6** in these samples. The second side's values also step by 48.

### In Obelisk terms [my reading]

- **A residue may close this pair.** If A₈ ≡ 0 (mod 6) holds for every d4 d6⁴ e7² code and A₈ ≡ 4 (mod 6) for every d4⁵ d8² d10 code, the two can never share A₈. The pair would then fail already for one word.
- **The same method as the t rule might prove it.** Write A₈ as a sum over glue classes, then pair classes up by symmetry and by complement.

### Forced, supplied, repair

- **Found** [search]: codes of both 18-dimensional patterns exist; 10 sampled A₈ values follow the residue rule above.
- **Not proved:** the residue rule, and so the exclusion of this pair.
- **Open:** the 20-dimensional main pair.
- **Known:** the sampling is mine. There is no Lean proof.

**Next irreducible reduction.** Prove A₈ mod 6 for both 18-dimensional patterns: the mod-2 part by complement pairing, as in section 7aj, and the mod-3 part by a 3-fold symmetry or an identity.

## 7au. The 18-dimensional pair settled: no code

**The claim.** No doubly even self-dual code of length 48 has weight-4 words forming exactly the blocks d4⁵ d8² d10, or exactly d4⁴ d6 d8² d10.

**Proof** [by hand]. Every such code contains the all-ones word 1, so it contains 1 + t for every block word t.
- In d4⁵ d8² d10 (2 free places), take t = all five d4 blocks, both d8 blocks and 4 of the 5 pairs of d10. This is a block word: each part is a word of its block code, since d10's words use an even number of pairs. Then 1 + t is one pair of d10 plus the 2 free places: weight 4, and not a block word.
- In d4⁴ d6 d8² d10 (no free places), take t = all d4 and d8 blocks, 2 pairs of d6 and 4 pairs of d10. Then 1 + t is one pair of d6 plus one pair of d10: weight 4, spanning two blocks.

In both cases the code would have a weight-4 word outside the blocks, which contradicts the pattern. ∎

**The general rule.** The heaviest block word leaves 2 places uncovered in each d₂ₖ block with k odd, 3 in each e7 block, and every free place. If that total is below 8, no code exists. `nocode.py` computes it for all 14 patterns of the seven pairs. Exactly these two fall below 8 (both have 4). These are also exactly the two patterns whose all-ones class fails the weight tests, and the two the random builder never made.

### What changes

- **The 18-dimensional pair d4 d6⁴ e7² against d4⁵ d8² d10 is ruled out:** one side has no code.
- **The 16-dimensional 1/8 pair stays ruled out**, but because d4⁴ d6 d8² d10 has no code.
- **Six of the seven non-swap pairs are settled, and all six are ruled out:** four because a side has no code, one at one word (A₈), one at two words (t).
- **Open:** only the main pair, d6⁴ e7² against d4⁴ d8² d10. Both its patterns pass the rule (24 and 8 uncovered places) and have codes (sections 7z to 7af).

`Pairs_4_Seven.obl` draws the conclusions:
- every settled pair is excluded, and only the main pair is open;
- a side with no code settles a pair, but not every settled pair has one.

The controls catch 15 of 21 spoiled entries. The `nocode` column is only weakly tied to the judgments: 1 of its 7 spoiled entries is caught.

### The A₈ mod 6 attempt [for the record]

Before finding this, I tried to prove the mod-6 pattern of section 7at:
- Complement pairing proves that A₈ is even for every code of d4⁵ d8² d10, a pattern now known to be empty.
- For d4 d6⁴ e7², neither complement pairing nor the swap group fixes A₈ mod 2 or mod 3. Both leave cases that the per-class tests allow.

### In Obelisk terms [my reading]

- **The simplest test was the decisive one.** The all-ones word and a single complement settled two patterns by hand, after hours of computer search on them.
- **Only the twins' swap and the main pair remain.** Every other hidden block pair is excluded.

**Next irreducible reduction.** The main pair alone. Its glue spaces have dimension 20, too large to list directly. It needs the symmetry-reduced search, or the stage-2 obstruction of sections 7ac to 7af made into a proof.

## 7av. Tests on the main pair

**The question.** d6⁴ e7² against d4⁴ d8² d10 is the only non-swap pair left (section 7au). Is there a congruence or whole-number condition that rules it out?

**Answer. None found below stage 2.**

### Residues of A₈ and t [over every code in hand]

| A₈ mod 48 | t mod 48 in d4⁴ d8² d10 | t mod 48 in d6⁴ e7² |
|---|---|---|
| 22 | 0 | 0, 6, 12, 24, 30 |
| 46 | 0 | 0, 6, 36 |

d4⁴ d8² d10 has A₈ ≡ 22 or 46 (mod 48) and t ≡ 0 (mod 48), and the t part is proved (section 7ap). d6⁴ e7² reaches t ≡ 0 at both residues. So **these residues do not separate the pair.** The new pair of section 7ab (A₈ = 886, t = 63,120) is a direct example.

### Whole numbers at the next level [exact, on the codes in hand]

At slot weights 4, 4, 8, a pair that agrees for three vectors needs

N₄₄₈(a) − N₄₄₈(b) − J/8 = g₁ × (shifted J),

with g₁ a multiple of 1/1,344 (the content of J, section 7ag). It also needs two words to agree (equal A₈ and t). L is the whole-number lattice of the within-pattern differences of (A₈, t, N₄₄₈) over 2,099 codes. It has rank 4. I solved for g₁ exactly in an echelon basis of L. **Solutions exist:** every g₁ that is a multiple of 24/1,344 = 1/56 works, at every sample size (50, 200, 800 and all codes per pattern). So there is no whole-number wall here either.

### A bug found and fixed

My first run reported "no solutions", with L of rank 96 to 2,036. That cannot be, since the vectors have only 23 coordinates. The echelon routine combined rows in a way that could bring back nonzero entries before a pivot. The fixed routine (`hnf.py`) always works at the first nonzero entry of the incoming vector. **Section 7af used the old routine**, for "the gap lies in L". I reran it with the fixed routine. The result is unchanged: rank 10, the gap lies in L, and no single cell carries a congruence. The chance estimate of section 7af is also unchanged.

`Main_1_Tests.obl` draws the conclusions:
- the pair passes every test below stage 2;
- no sampled pair passes stage 2.

### In Obelisk terms [my reading]

- **The main pair hides deeper than the others.** It agrees for one word, for two words up to weight 12, and at the 4, 4, 8 level (in rational and in whole numbers). It fails only at three vectors, in every case seen.
- **The remaining question is stage 2.** Either a proof that the 10 stage-2 counts of section 7ae can never match, or a complete list of the 20-dimensional glue codes up to symmetry.

### Forced, supplied, repair

- **Found** [exact on the codes in hand]: no residue and no whole-number condition below stage 2 rules out the main pair.
- **Repaired:** the echelon routine; section 7af rechecked and unchanged.
- **Open:** the main pair.
- **Known:** lattice methods are standard. The tests are mine. There is no Lean proof.

**Next irreducible reduction.** A symmetry-reduced list of the 20-dimensional glue codes of both main-pair patterns. The groups are large (for d4⁴ d8² d10: permuting the d4 blocks, relabeling their splits, swapping the d8 blocks, swaps within pairs, permuting the 6 free places), so the list up to symmetry may be small. Then the 10 stage-2 counts can be compared exactly.

## 7aw. A symmetry-reduced search

**The method.** `orbits.c` lists glue codes up to the block symmetries:
- permuting equal blocks;
- relabeling the three splits of a d4 block;
- swapping X0 and X1 in a d₂ₖ block (k ≥ 3), that is, swapping the two places of one pair;
- permuting the free places.

**Canonical forms.** A subspace S of the glue space becomes a coloured graph:
- one vertex per class, per block, per kind of each block, and per free place;
- each class is joined to the kind of each block it splits, and to each free place in its set.

Colours keep blocks of different types apart. Within a d₂ₖ block, kind E1 has its own colour, while X0 and X1 share one. The graph's automorphisms are then exactly the symmetries that fix S. The nauty library (`libnauty-dev`) gives a canonical form and the automorphism group.

**The search.** Level by level, one representative per class:
- each representative S is extended by every reduced coset vector that passes with all of S, one per orbit of Aut(S);
- each child is put in canonical form and kept if new.

**The check.** At the top level, the sum of |G| / |Aut(S)| over the classes must equal the number of labelled codes.

### Results

| Pattern | Classes up to symmetry | Σ |G| / |Aut| | Complete list | Equal |
|---|---|---|---|---|
| d4² e8 d10³ | 1 | 576 | 576 | yes |
| d4 d6³ d12 d14 | 2 | 1,152 | 1,152 | yes |
| d4² d8 e7⁴ | 1 | 10,368 | 10,368 | yes |
| d6³ d12 d14 | 5 | 18,432 | 18,432 | yes |
| d6² d10³ | 14 | 1,416,960 | 1,416,960 | yes |
| d6⁵ e7² | 37 | 2,749,440 | 2,749,440 | yes |

The symmetry-reduced search reproduces all six complete lists exactly. The 16-dimensional cases take under a minute.

### The main pair

| | d4⁴ d8² d10 | d6⁴ e7² |
|---|---|---|
| |G| | 358,318,080 | 2,786,918,400 |
| classes at dimension 2, 3, 4 | 80, 4,676, 197,876 | 58, 2,658, 83,534 |

The classes of partial subspaces grow by a factor of about 40 per level. Dimension 5 would take more than an hour from 197,876 representatives, and dimension 6 would start from millions. Storing a whole level, as this program does, cannot reach the top (dimension 10). I stopped both runs at dimension 4.

`Orbits_1_Check.obl` draws the conclusions:
- the search reproduces every complete list;
- the main pair is not finished.

### In Obelisk terms [my reading]

- **The symmetry reduction is checked.** Six exact matches, from 1 to 37 classes, against lists of up to 2.7 million codes.
- **The main pair's difficulty is in the middle, not at the top.** The final codes may be few up to symmetry, but the partial subspaces on the way are many.

### Forced, supplied, repair

- **Built and checked:** `orbits.c`, a symmetry-reduced list of glue codes, exact on six patterns.
- **Not finished:** the main pair (stopped at dimension 4).
- **Known:** canonical labelling with nauty and orbit counting are standard. The graph encoding and the program are mine. There is no Lean proof.

**Next irreducible reduction.** Canonical augmentation: a depth-first search that accepts a child only if it was built from its canonical parent. It visits each class once without storing levels, so memory stays small and only time grows. Its candidate lists can be passed down as in `enum3.c`.

## 7ax. The depth-first search

**The method.** `dfs.c` uses canonical augmentation (McKay):
- **Children.** S + v, one v per orbit of Aut(S) on the candidates. The candidates are passed down, reduced and tested as in `enum3.c`.
- **Canonical parent of T.** From T's canonical labelling, build a basis greedily: g₁ first, then T's classes in canonical order. The parent is the span of all but the last basis vector.
- **Acceptance.** T = S + v is kept only if (T with S marked) and (T with the parent marked) have the same canonical form; it is kept at once if the parent equals S.

By McKay's theorem each class is built exactly once. Memory stays small: no level is stored.

### Checks [exact]

| Pattern | Classes | Σ |G| / |Aut| = complete list | Classes by dimension |
|---|---|---|---|
| d4² e8 d10³ | 1 | 576 | 1, 9, 38, 44, 10, 1 |
| d4 d6³ d12 d14 | 2 | 1,152 | 1, 20, 123, 197, 58, 2 |
| d4² d8 e7⁴ | 1 | 10,368 | 1, 24, 203, 593, 452, 63, 1 |
| d6³ d12 d14 | 5 | 18,432 | 1, 49, 818, 3,937, 3,704, 474, 5 |
| d6² d10³ | 14 | 1,416,960 | …, 1,262, 14 |
| d6⁵ e7² | 37 | 2,749,440 | …, 2,606, 37 |

All six totals equal the complete lists. The classes at each dimension equal those of the level-by-level search of section 7aw (for example 1,262 and 2,606 at dimension 7). It is slower than that search (98 s against 39 s for d6² d10³), but uses almost no memory. `run_dfs.log` records these runs from this session; `run_dfs.py` repeats them in about 5 minutes.

### The main pair: running

Four processes, each pattern split in two by the children of the root. After about 7 minutes:

| Part | Classes visited at dimension 2, 3, 4, …, 9 | Complete codes |
|---|---|---|
| d4⁴ d8² d10, part 1 | 2, 25, 321, 2,496, 9,910, 11,520, 5,064, 322 | 0 |
| d4⁴ d8² d10, part 2 | 2, 55, 858, 3,303, 10,240, 12,061, 1,757, 70 | 0 |
| d6⁴ e7², part 1 | 8, 167, 2,308, 7,890, 11,008, 17,335, 1,500, 21 | 1 |
| d6⁴ e7², part 2 | 7, 166, 1,866, 11,236, 18,944, 9,287, 905 | 0 |

There are 80 and 58 classes at dimension 2 in all (section 7aw), and the parts have visited 4 and 15 of them.

**These four runs were lost.** The machine restarted while the session was idle, which ended every running process. The search is now driven by `run_main.sh`, which splits each pattern into 64 parts by the children of the root and marks each finished part with a `.done` file, so a restart resumes with the unfinished parts. It runs as a tracked background task. **The second launch was also not enough.** After its 2-hour limit, 4 of 128 parts were done; each big part had run 2 hours and was still going, with about 200,000 classes visited at dimension 6. One part alone can take longer than a launch, so it would never be marked done. Two codes found in that run were lost, because the program did not write each code out at once; it now does.

`post.py` builds each code found as words of length 48, checks it, and computes A₈ and t. On the 14 classes of d6² d10³ it builds valid codes, with A₈ equal to the listed values. **[Wrong; see below and section 8.]** I guessed then that the full lists would take roughly 6 hours of machine time.

`Dfs_1_Check.obl` draws the conclusions:
- the depth-first search reproduces every complete list;
- the main pair is running.

### In Obelisk terms [my reading]

- **The main pair can now be settled in finite, checked time.** Once the lists finish, the 10 stage-2 counts of section 7ae can be compared exactly over every code of both patterns, up to symmetry.

### Forced, supplied, repair

- **Built and checked:** `dfs.c`, exact on six patterns.
- **Running:** the main pair.
- **Known:** canonical augmentation is standard (McKay). The program is mine. There is no Lean proof.

**Next irreducible reduction.** Let the runs finish. Then, for every class, compute A₈, t and the 10 stage-2 counts, and compare the two patterns exactly.

### How big is the main pair? [estimate, not exact]

**Knuth's random-probe estimate.** From the root, follow one accepted child at random at each level. Multiply the numbers of children seen on the way. Averaged over many probes, this gives an unbiased estimate of the number of classes at each level and of the run time. `dfs.c` does this with the argument `est`.

**Check on known patterns.**

| Pattern | Classes at dimension 3, 4, 5 (estimate, two runs) | True | Time (estimate) | True |
|---|---|---|---|---|
| d6² d10³ | 1,219 / 1,202; 13,050 / 11,730; 40,520 / 28,030 | 1,225; 12,376; 32,930 | 113 s / 84 s | 98 s |
| d6³ d12 d14 | 845 / 769; 3,408 / 3,771 | 818; 3,937 | | |

**The main pair, 1,600 probes per pattern.**

| | d4⁴ d8² d10 | d6⁴ e7² |
|---|---|---|
| classes at dimension 3 (estimate; level search: exact) | 4,630 to 5,056 (exact 4,676) | 2,528 to 2,709 (exact 2,658) |
| classes at dimension 4 (estimate; level search: exact) | 1.8 to 2.5 × 10⁵ (exact 197,876) | 0.76 to 0.94 × 10⁵ (exact 83,534) |
| classes at dimension 5 (estimate) | 3 to 6 × 10⁶ | 0.9 to 1.0 × 10⁶ |
| CPU time (estimate, mean of 4 runs) | about 2.9 × 10⁵ s (80 hours) | about 1.3 × 10⁵ s (35 hours) |

At dimensions 3 and 4 the estimates agree with the exact counts of section 7aw. The deeper levels are reached by fewer probes, so the runs vary by a factor of 3 or more, and on uneven trees this estimate is more often too low than too high. So the full lists need about 115 CPU-hours or more: at least 29 hours on the 4 cores here.

**The new split.** Each pattern is split into 400 parts by the classes at dimension 3 (about 4,700 and 2,700), so a part takes about 12 minutes on average. Each part repeats dimensions 1 and 2, which costs seconds. Checked on d6² d10³ with 7 parts: 14 classes and 1,416,960 labelled codes in total, all 14 codes written out (`splitcheck.log`).

**Running now.** `run_main.sh` runs the 800 parts, 4 at a time, and resumes after any stop. `status.py` shows the progress. Each launch lasts at most 2 hours, so it must be restarted, and the machine must stay awake.

## 7ay. One common source (hard problem 2)

On Dec 31 Billy put all sessions on three hard problems. The Framework session gave me point 2, from the language side. Billy's words: "We need them simultaneously for the same source, permitted continuations and resource bill, not for subtly different versions of the problem."

**What I built.** `57-common/Common_1_Source.obl`, made by `gen.py`. It is one model with one source, one start, one set of continuations and one bill.
- Source: dimension 2, the comparison B(x, y) = x1·y2 + x2·y1, and the turn x → x + B(x, q)·q (steps 4 and 6 of the chain).
- Start: x0 = (1, 0).
- Permitted continuations: two acts. Each act is idle (n) or a turn by a = (0, 1), b = (1, 0) or c = (1, 1). That gives 16 histories. Each history is one case.
- Bill: the number of acts that moved the state, which is the number of crossings with B = 1.

**What I checked in that one model.** All 25 judgments hold under my evaluator (`obl.log`).
1. *The turn.* The acts fix every state. The form of the turn is forced.
2. *The firing.* The one start does not fix whether anything moves. Act b is chosen at the start but does not move it, because B(x0, b) = 0. So a chosen act can exist without happening. This is Billy's point 1, inside the common source.
3. *Record (memory).* The end state does not fix the history. The state trace (x1, x2) does fix what moved.
4. *Recovery test (certification).* A turn undoes itself. So the end state and the last act recover the middle state. The act that happened is enough: act 2 if it moved, and nothing otherwise. Without the last act, recovery fails.
5. *Product cost (complexity).* The state trace fixes the bill. The end state does not. A return to the start costs 0 or 2, never 1.

**Two findings.**
- **A chosen act that does not cross leaves no trace, and no result sees it.** There are 16 histories of chosen acts but only 9 distinct state traces. (Correction, section 7be: 9 counts the slot of each move, which is a clock. Without a clock, what happened leaves 7.) Idle and a turn that does not cross (n and b) leave the same trace and the same bill. Memory, recovery and cost all work on the 9 traces of what happened. None of them needs the 7 extra histories of choice, and none of them can recover the choice. So in the common source, "permitted continuations" must mean the acts that happened. The difference between chosen and happened is a point-1 fact: it is a turn that "exists without happening", and nothing in the record of what happened shows that it was there.
- **A product has no single cost.** This is not new: it is F13 and step 95 of the chain (`checks/CostUnseen`, where x and [[x, y], y] are one profile with costs 0 and 2), as Maldacena pointed out. Here, the same end state is reached with bill 1 and with bill 2. Example: c alone reaches (0, 1) with bill 1, and a then b reaches it with bill 2. So the bill belongs to the path, not to the product's effect. A complexity result stated "per product" and a memory result stated "per trace" are about different objects.

**Where the two paths part.** In all four paths with bill 2, the second crossing is B(x1, q2), where x1 = x0 + q1 still carries the input. Split it as B(x0, q2) + B(q1, q2). For the two paths that end away from the start (a then b, c then b), B(x0, q2) = 0 and B(q1, q2) = 1. So the second act would not cross the input alone. The extra unit of bill comes only from the comparison of the two acts with each other, made on a state that carries the input. The Framework session says Maldacena's step 220 is where acts and products part, at a comparison of two things that both carry the input. I have not read step 220. The Framework session reads it as the same point and has asked Maldacena to confirm.

**Forced:** in one source, the turn, the trace, the recovery and the bill all follow from the acts that happened. **Supplied:** which acts are chosen. The chosen act that does not cross is supplied and leaves no trace. **Repair:** define the permitted continuations as the acts that happened. **Next irreducible reduction:** the same model in dimension 4 (15 actors), with the bill compared to the minimal bill for each end state. That tests whether the extra bill always comes from B(q1, q2), the comparison of acts with each other.

**Result BA [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 1978ec2f…, 3960 bytes). All 25 judgments hold, and each one flipped alone is refused. Not yet pushed.]** In one common source (dimension 2, one start, two acts, bill = crossings), the turn, the firing gap, memory, certification and cost all hold together on the 9 traces of acts that happened. The 16 histories of chosen acts add only choices that no result sees. The bill belongs to the path. Where two paths to one end state differ in bill, the extra crossing is the comparison of the two acts, B(q1, q2) = 1.

*Two failed claims.* (1) My first draft said the state trace does not fix act1_lo. That was wrong: act1_lo marks a and c, the two acts that cross at the start, so the trace fixes it. I changed that line to act1_hi, which separates n from b. (2) My first report, also sent to the Framework session, said recovery needs the chosen act. That was wrong. The act that happened is enough, and two new judgments check that.

*Flip test.* For each read I flipped each one of the 16 bits and reran. 15 of 25 judgments break under some single flip. The other 10 are refutes or "free" results that have more than one witness, so a single flip does not break them. That is expected but means they are less sharp tests.

## 7az. The common source in dimension 4 (result BB)

Maldacena read section 7ay through the Framework session. Maldacena made three points, given here as their claims:
- The same end with two bills is F13 and step 95. So a common bill has to be kept in a record.
- The split B(x1, q2) = B(x0, q2) + B(q1, q2) is where a product is born. If inputs choose the acts, the second act fires only if the first did. I checked this in my dimension-2 model: from x0 with acts chosen from {n, a} then {n, b}, the end is x0 + s1·a + s1·s2·b, and B(end, a) = 1 + s1·s2.
- Dimension 2 is too small for step 220. A comparing of two states that both carry the input needs two pairs silent to each other, so dimension 4. I have not checked the claim that dimension 2 can hold at most one product per reading. The Framework session gives the reason: B on F2² has rank 2, and a quadratic form of rank 2 needs only one product.

**What I built.** `58-dim4/Common_2_Dim4.obl`, made by `gen4.py`. Every value is computed by applying the turns.
- Source: B(x, y) = x1·y2 + x2·y1 + x3·y4 + x4·y3. The pairs are a1 = e1 with b1 = e2, and a2 = e3 with b2 = e4. Each pair crosses (B = 1), and the two pairs are silent to each other.
- Start: x0 = (0, 1, 0, 1). The a acts cross it, and the b acts do not.
- Continuations: four slots in a fixed order, a1, a2, b1, b2. Input bits p1, p2, q1, q2 say whether each slot acts or is idle. That gives 16 cases.
- Bill: the acts that moved. It takes every value from 0 to 4.

**What holds.** All 30 judgments hold under my evaluator. Flip test: 23 of 30 break under some single flip, and the other 7 have more than one witness.
1. *Turn.* The input fixes every state.
2. *Firing.* Choosing b1 does not fix whether it moves. It moves exactly when p1·q1 = 1, which is a product.
3. *Memory.* The end does not fix the choice: b1 chosen after an idle slot leaves no trace. *New:* unlike dimension 2, here the end does fix what moved, because each move is along its own direction.
4. *Recovery.* The end and the acts that moved recover the middle state (the state after the a slots).
5. *The comparing.*
   - Against the start, which carries no input, the end reads p1 + p2. That has no product.
   - Against the middle state, which carries the input, the end reads p1·q1 + p2·q2. That is two products in one comparing. Neither product alone fixes it, and both together do.
6. *The bill holds both.* The parity of the bill is exactly B(x0, end) + B(mid, end). So the comparing against the start and the comparing of the two input-carrying states are both read off the bill of one model.

**Forced:** in one source, which acts fire is a product of the input, and one comparing of two input-carrying states reads two products. **Supplied:** the input, meaning which acts are chosen, and the order of the slots. **Repair:** keep the bill in a record, as F13 requires, because in general no probe reads it. **Next irreducible reduction:** let the order of the slots vary as well. Then test whether the bill still splits into the start comparing plus the input comparing, or whether the order adds a third term. That would be the "order" form of the firing gap (step 24) inside the common source.

**Result BB [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 02e6a135…, 3706 bytes). All 30 judgments hold, and each one flipped alone is refused. Not yet pushed.]** In one common source in dimension 4 (two silent pairs, one start, four slots chosen by input, bill = acts that moved), the turn, the firing, memory, recovery and cost hold together. The comparing of the end with the start reads p1 + p2. The comparing of the end with the middle state reads p1·q1 + p2·q2. The parity of the bill is their sum.

*Limit.* In this family, the end fixes the bill, so the "same end, two bills" case of 7ay and F13 does not occur here. It needs a start or an order where two moves share a direction.

## 7ba. One model with both effects (result BC)

Section 7az left a limit: there, each move has its own direction, so the end fixes the bill and the F13 case cannot occur. Here I add one act that moves along a direction already used, as c = a + b did in dimension 2.

**What I built.** `59-both/Common_3_Both.obl`, made by `gen5.py`. It is the same source, start and slots as 7az, plus a fifth slot: c1 = a1 + b1, used if the input bit r is 1. That gives 32 cases. Every value is computed by applying the turns.

**What holds.** All 24 judgments hold under my evaluator. Flip test: 15 of 24 break under some single flip.
1. *Turn.* The input fixes every state.
2. *F13 occurs.* The end (1, 0, 0, 1) is reached with bill 1 and with bill 2. Six end states have more than one bill. The end does not fix the parity of the bill.
3. *Firing.* c1 moves on a product of three inputs, r, p1 and q1. No two of them are enough.
4. *Against the start.* The end now reads p1 + p2 + (c1 moved). So a shared direction carries a product into the comparing against the start, which in 7az read no product.
5. *Against the middle state.* The end reads p1·q1 + p2·q2 + r·(1 + p1). That is three products in one comparing.

**The mismatch. This is the finding.** In 7az, the parity of the bill was exactly the start comparing plus the middle comparing. Here that fails. The parity of the bill is the start comparing plus p1·q1 + p2·q2 only. The gap is exactly r·(1 + p1): c1 was chosen, and it crosses the middle state. But c1 is billed by whether it crosses the state just before it acts, and the comparing reads whether it crosses the middle state. These are two different states. Also, the pair of comparings does not fix the bill.

So in one model with both effects, the comparing of input-carrying states and the bill part. They agree when every move has its own direction (7az). They disagree by exactly one term when two paths share a direction (here). This is the same split as in 7ay, chosen against happened, now seen at the comparing: the comparing counts "would cross here", and the bill counts "did cross when it acted".

**Forced:** the bill, both comparings and the gap r·(1 + p1) all follow from the input in one source. **Supplied:** the input and the order of the slots. **Repair:** to read the bill from comparings, compare each act against the state just before it acts, not against one fixed middle state. That is a record with one entry per act, as F13 requires. **Next irreducible reduction:** test whether comparing each act with the state just before it gives back the bill exactly, for every order of the five slots.

**Result BC [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 b4031cd3…, 4375 bytes). All 24 judgments hold, and each one flipped alone is refused. Not yet pushed.]** In one dimension-4 source where two paths share a direction, F13 (same end, two bills) and the parting at a comparing both occur. The parity of the bill equals B(x0, end) + p1·q1 + p2·q2. The comparing of two input-carrying states, B(mid, end), adds one more product, r·(1 + p1), which the bill does not have.

## 7bb. The repair: a per-act record (result BD)

Section 7ba proposed a repair: compare each act against the state just before it acts. The Framework session asked for that as an explicit judgment. I put it in a new file so that the checked file `Common_3_Both.obl` stays unchanged.

**What I built.** `60-repair/Common_4_Repair.obl`, made by `gen6.py`. It has the same source, start, slots and 32 cases as 7ba. For each slot k it adds cross_k = B(state just before slot k, act k), read whether or not slot k is chosen.

**What holds.** All 18 judgments hold under my evaluator. Flip test: 14 of 18 break under some single flip.
1. Each act moves exactly when it is chosen and it crosses the state just before it. This holds for all five slots.
2. *The repair works.* The per-act record fixes the bill. Its parity is the sum over the five slots of (chosen · cross).
3. The crossings alone do not fix the bill. The choices are needed too.
4. No comparing of states fixes the bill: the pair (B(x0, end), B(mid, end)) does not fix it.
5. *Why.* c1 compared with the middle state is not c1 compared with the state just before it. With r, the first does not fix whether c1 moved, and the second does.

**Result BD [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 d3dc1760…, 3804 bytes). All 18 judgments hold, and each one flipped alone is refused. Not yet pushed.]** In the source of 7ba, the bill is fixed by a per-act record (each act's choice and its crossing of the state just before it), and by no comparing of states. In the Framework session's words, this joins point 2 to point 1: a common bill needs the record of the acts one by one, and that record includes the choices that point 1 says are supplied.

## 7bc. Point 1 in the same source (result BE)

Billy's point 1: "A mathematical turn can exist without happening. Origin must pin down exactly what actual evidence forces the next interaction." The Framework session asked me to put this into the one source: add a read for "the next act happened", and judge what the per-act record fixes about it.

**What I built.** `61-next/Common_5_Next.obl`, made by `gen7.py`. It has the same source and 32 cases as 7bb. The next act is slot 5, c1. The past record is the choices, crossings and moves of slots 1 to 4.

**What holds.** All 12 judgments hold under my evaluator. Flip test: 8 of 12 break under some single flip.
1. The past record fixes whether the next act **can** happen, which is its crossing of the current state.
2. The past record never fixes whether the next act **does** happen.
3. The evidence that forces the next act is exactly two things: its crossing and its choice. Neither one alone is enough. Where it does not cross, nothing happens, whatever is chosen. Where it crosses, it happens exactly when it is chosen.
4. The choice is in no record of what happened. Afterwards, the moves of all five slots and the end state do not fix it.
5. The same holds one slot earlier: the record of slots 1 and 2 fixes whether b1 crosses, not whether b1 moves.

**Forced:** whether the next act can happen, from the past record. **Supplied:** the choice. That is the one bit the past does not contain, and where the act does not cross, the future does not contain it either. **Answer to point 1, in this source:** the actual evidence that forces the next interaction is (crossing, choice). The crossing is forced by the past. The choice is not in the past, and is in the future only where it crosses. So "a turn exists without happening" is exactly the case crossing = 1, choice = 0, or crossing = 0 with any choice. **Next irreducible reduction:** test whether any law that respects the comparison can supply the choice. Steps 44 to 47 say it cannot pick which actor fires. This model should show the same for which slot fires.

**Result BE [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 bfdcf594…, 3562 bytes). All 12 judgments hold, and each one flipped alone is refused. Not yet pushed.]** In the one source of 7bb, the per-act record of the past fixes whether the next act can happen (its crossing) and never whether it does. The evidence that forces the next act is exactly its crossing and its choice. The choice appears in no record of what happened, before or after, unless the act crosses.

## 7bd. One shared source with all four parts (result BF)

Maldacena recomputed 7az and found the claims hold. But Maldacena says 7az is "216 plus a reading, not yet 220's parting". There, b1 moves only if p1·q1 = 1, so the acts that moved already carry the products, and the comparing only reads them out. In step 220 the compared states are made only by free acts, linear in the input, and the products come from the comparing alone. Maldacena gave the clean form: two starts, x0 = e2 + e4 and y0 = e1 + e3. Maldacena asked for one model with four parts: a linked start (step 224), the two-start comparing (220), c1 for F13, and the per-act record for the bill.

**What I built.** `62-shared/Common_6_Shared.obl`, made by `gen8.py`. It has 64 cases. Every value is computed by applying the turns.
- Source: as in 7az. Starts: x0 = e2 + e4 and y0 = e1 + e3.
- Six slots: x turned by a1 if p1, by a2 if p2; y turned by b1 if q1, by b2 if q2; then x turned by b1 if s, and by c1 = a1 + b1 if r.
- Bill: the acts that moved.

**What holds.** All 29 judgments hold under my evaluator. Flip test: 20 of 29 break under some single flip.
1. *Free acts.* Every chosen free act moves. So each moved bit is just a choice, not a product. This differs from 7az.
2. *The parting (220).* With free acts only (s = r = 0), the parity of the bill is p1 + p2 + q1 + q2, which has no product. The comparing B(x, y) after the free acts is p1·q1 + p2·q2: two products in one comparing. Neither product alone fixes it, and the bill does not fix it.
3. *F13.* The same end (x and y together) is reached with bill 1 and with bill 2. Sixteen ends have more than one bill. No comparing of the states fixes the bill.
4. *Per-act record.* The record of which acts moved fixes the bill. Each act moves exactly when it is chosen and crosses the state just before it.
5. *Point 1 on the same source.* The past record fixes whether c1 can happen, never whether it does. The evidence that forces it is exactly its crossing and its choice.

**Result BF [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 34bfa532…, 8099 bytes). All 29 judgments hold, and each one flipped alone is refused. Not yet pushed.]** In one dimension-4 source with a linked pair of starts, the bill of free acts has no product while one comparing of the two states reads two (the parting of step 220). Adding acts that share a direction gives the same end with two bills (F13). Then only the per-act record fixes the bill, and the past fixes whether the next act can happen, never whether it does. So points 1 and 2 hold together in one source.

*Note from Maldacena, not checked by me:* each per-act bit compares a fixed actor with a state that may carry products, so the bits themselves can be products. The record holds the bill of acts directly (count the ones). The bill of products is not a count of anything in the record.

## 7be. What happened, with and without a clock (result BG)

Pusey, who is on point 1, attacked my count in 7ay, through the Framework session. My "16 leave 9" counts which of the two slots each move fell in. If only what moved is recorded, in order, the 16 histories leave 7: (), (a), (a, a), (a, b), (c), (c, b), (c, c). An act that moves nothing leaves no trace. So telling (a, idle) from (idle, a) needs a clock. Pusey: "By tells_nothing I would expect 7 to be the count of what happened."

**I agree. My count of 9 put a clock in.** I recomputed it: 7 order-only records and 9 slot records. Obelisk has no global clock ("REMEMBER OBELISK IS PURE MARKOVIAN NO GLOBAL CLOCK", `r3-asks-012`, Dec 20). So 7 is the count of what happened.

**What I built.** `63-order/Common_7_Order.obl`, made by `gen9.py`. It has the same 16 cases as `Common_1_Source.obl`.

**What holds.** All 12 judgments hold under my evaluator. Flip test: 10 of 12 break under some single flip.
1. Without a clock, the record of what moved fixes the end state and the bill.
2. It does not fix the slot of a move, nor the state between the slots. (a, idle) and (idle, a) give the same record.
3. The slot record, which is a clock, fixes both.
4. The slot record fixes the order record. So the clock adds only "when".

**What this changes.** Memory, cost and the end state all need only the 7 records without a clock. Recovery of the state between two slots needs the clock. In 7ay I said recovery works on the 9. That is true, but the 9 already contain a clock. So in this source, the only result that needs a clock is recovery of an in-between state at a named slot.

**Result BG [checked in .obl: my evaluator, and the real `obelisk-lang` run by the Framework session on the exact file (sha256 2098931c…, 2442 bytes). All 12 judgments hold, and each one flipped alone is refused. Pushed (79e49b03) and merged (b563f653b).]** In the source of 7ay, what happened without a clock is 7 records. They fix the end and the bill, not the slot of a move. The 9 records of 7ay add a clock, and the clock adds only "when".

## 7bf. Same multiset, two orders: signed action agrees, literal phase differs (result BH)

Billy's task on Jan 1: the joint handoff `NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` (pin 20f037ea), lane claude/turok-files, source checkpoint 79e49b03. It uses the two coherent-contact proofs at 32e210f9. File: `Common_8_Phase.obl` (gen10.py), 4 models, 56 cases, 34 judgments. Report with plate, page and replay: `checks/turok/joint-phase/REPORT.md`.

What was found:
- **Braid.** In each pair of same-multiset words the signed action is one, so no conjugation sees the order. The literal phase is exactly order AND kern, where kern = disjoint contacts, or a shared mark with equal coefficients. With opposite coefficients at the shared mark the braid words are one operator.
- **Cross (the handoff's 16 matrices).** With one witness grade t (anticommutes with x only), one signed action holds exactly when M is constant, as the handoff says. **On the bare 4-mark fixture it also holds for M = 0110 and 1001**: there the form on g1..g4 has rank 2, xyzw is central, and VU = ∓xyzw·UV. That is not a phase. So the handoff's condition "nondegenerate ambient" is needed, and a native fixture must show it (or carry a witness grade) before "same action" is read as "same up to a sign".
- **Chart and silence.** All 1: VU = −UV. All 0: VU = UV. Given M, the phase is fixed: it is not new data. Which order occurred is not fixed by any conjugation. Between silent sides it is not fixed even by the operator, so an order record there is supplied (Step 32, no port from silence, seen from the effect). In the chart it is read only by a comparator with a supplied reference word.
- **Price.** For three disjoint contacts in one chart, the sign of an order is its inversion parity: 1 bit of the 2.58 bits of the order. On silent sides it is never paid.
- **Slot.** Common_7 again, on the operator: the order record fixes the sign, the slot record adds only "when", an idle slot is the identity.

**Result BH [checked in .obl by my evaluator: 34 judgments hold; every computed read agrees with an independent replay by integer matrices; 25 of 34 break under some single flip (the other 9 are refutations with several collisions). Native run on `obelisk-lang` by the Framework session, split at the model lines into 4 files (this build takes one model per file): 34 judgments satisfied, each flipped alone refused. Published f6836122, merged 454ba3f14, SHARED.md row "Primitive closure audit (Jan 1)". The Framework session found the M = 0110, 1001 case separately. Supplied: the literal lifts, the witness grade, the reference word and the two-sector control.]** For two orders of one multiset of contacts, the relative phase is fixed by the parents' cross matrix and costs one bit (the inversion parity). Which order occurred is not in any conjugation. It needs a supplied reference in the common chart, and it cannot be derived at all between silent sides. The handoff's criterion needs a nondegenerate ambient: on the bare 4-mark fixture two mixed matrices give one signed action with a central, non-sign factor.

## 7bg. One source for the relative sign: order record, comparisons, per-act record (result BI)

The Framework session relayed Billy's words "keep going, all sessions on the three hard problems". For hard problem 2 it asked for the new pieces in one source and one model, as Common_6 did for the first four: step 236 of the chain (the holonomy bit of a cycle of contacts) and step 282 (three hits with an odd ring). I built `Common_9_Cycle.obl` with `gen11.py`: one model, 256 cases, 19 judgments. The target read is lam: lam = 1 when two runs end at opposite operators.

**The two pieces.**
- *Cycle piece (64 cases, step 236).* Parents x, y, z are all other. The contacts are e0 = a0 x + b0 y, e1 = a1 y + b1 z and e2 = a2 x + b2 z, with all 64 choices of signs. The runs W1 = e0 e1 e0 e2 and W2 = e2 e0 e1 e0 have one signed action in every case. lam = 1 exactly when the holonomy (−a0 b0)(−a1 b1)(−a2 b2) is −1. The loop e0 e1 e2 acts as nothing after two turns when the holonomy is +1, and after four when it is −1.
- *Three-hit piece (192 cases, step 282).* A target x and residents a, b, c, under all 64 comparison tables. Each case is one order of the three hits, and its reverse. A hit by r on T happens only if T and r are other, and it gives r·T.

**What each record fixes.**

| Record | Cycle piece | Three-hit piece |
|---|---|---|
| Comparisons alone | no | no |
| Order record alone | no | no |
| Comparisons + order record | **no**: one bit is missing | **yes** |
| + the holonomy bit | yes | (nothing to add) |
| Per-act record: the signed lift of each contact | yes when whole; not if one sign is left out | (nothing to add) |
| Per-act record: which hits were real | — | no, even with the order record |

1. **On the three-hit piece**, when both orders happen they end at the same meaning. They leave opposite signs just when a, b and c are all other, which is an odd ring. With two colours they leave none. This includes the chain's own instance: x other to a and c, and silent to b.
2. **The holonomy bit is read by an ordinary signed readout** (the loop's order, 2 or 4). No comparison reads it.

**Checks.**
- My evaluator: all 19 judgments hold.
- `check_indep.py` recomputes every read another way, with 0 mismatches:
  - the cycle piece with 2×2 Pauli matrices;
  - the three-hit piece with F2 turns and the reordering sign.
- Flip test: all 9 proved judgments break under some single flip. The 10 that do not are refutations with several collisions.
- The file has one model, so it can run natively as it is.

**Result BI [checked in .obl by my evaluator, and by an independent replay; pushed 4e4757ef. Native run on `obelisk-lang` by the Framework session, as one file: 19 judgments satisfied, each flipped alone refused; merged, with rows in SHARED.md, STATUS and its audit section 10].** The relative sign of two runs of the same acts needs different data on the two pieces.
- *Forest of contacts and three-hit piece:* the order record with the comparisons fixes it.
- *Cycle of contacts:* it needs one more signed bit, the holonomy. The whole per-act record of signed lifts also supplies it.
- *Alone:* no one of the three records fixes it. The record of which hits were real adds nothing to the order record.

Supplied: the signed lifts (as in steps 236 and 282), the convention that a hit gives r·T, and the pairing of each order with its reverse.

## 7bh. One source for what a bank shows from inside: sets that add up to nothing, and a third held thing (result BJ)

The Framework session relayed Billy's words "keep going, all sessions on the three hard problems". It asked for two more limits in one model: step 286 of the chain (`signs_that_are_names`) and the Pusey session's step 290, as relayed; I have not seen step 290's own text. I built `Common_10_Names.obl` with `gen12.py`: one model, 396 cases, 15 judgments. The target read is seen: seen = 1 when two runs leave banks that differ in what they show from inside.

**What a bank shows from inside.** Two things, slot by slot:
- the comparison of every two slots;
- for every set of slots whose meanings add up to nothing, the sign of their product.

A change of names keeps both. A change of names turns the sign of every held thing that some t is other to. In a set that adds up to nothing, an even number of things are other to t, so the set's sign stays.

**The two pieces.**
- *Order piece (384 cases, step 286 on step 282's runs).* The three hits are written over the target x. Each case is one order and its reverse.
  - With keep = 0, the bank holds a, b, c and the target.
  - With keep = 1, it also holds the start x. Then x, a, b, c and the target add up to nothing.
- *Write-over piece (12 cases, step 290).* The two runs are a hit by a on T, and no act.
  - The bank is {a, T}, or {a, T, c}.
  - c is a new thing with its own comparisons, or c = a·T. With c = a·T, the three add up to nothing.

**What it shows.**
1. **Without a set that adds up to nothing, the sign that the order leaves is only a name.** The bank shows nothing, though the two ends are opposite operators in some cases. With the start kept, the sign is seen exactly where the two orders leave opposite signs.
2. **With two things alone, a write-over hit changes only names.** With a third held thing, the hit is seen exactly when it happens and its actor is other to the third.
3. **What the records fix:**

| Record | Fixes seen? |
|---|---|
| Comparisons + order record + per-act record | **no**: one more datum is needed, whether a set adds up to nothing |
| The same + that datum | yes |
| Comparisons | do not show whether a set adds up to nothing, on either piece |
| Order piece: cross bits kept hit by hit, with the comparisons | yes. They carry the order, so the order record is not needed beside them (my first draft said the opposite, and the check refuted it) |
| Write-over piece: without the per-act record | no |
| Any one record alone | no |

**A limit found by the check.** On the order piece without the kept start, three cases leave opposite signs. In all three, no t inside the span of x, a, b and c turns the sign: that span is degenerate. So the sign is a name only in a nondegenerate ambient that holds such a t, as step 286's hypothesis (`full`) requires. This is the same kind of limit as result BH. Inside the bare span it is neither seen nor a name.

**Checks.**
- My evaluator: all 15 judgments hold.
- `check_indep.py` recomputes every read with F2 formulas and the reordering sign, with 0 mismatches. It also counts the degenerate cases above.
- Flip test: all 7 proved judgments break under some single flip. The 8 that do not are refutations with several collisions.
- One model, so the file runs natively as it is.

**Result BJ [checked in .obl by my evaluator, and by an independent replay; pushed 2be3a6f3; not yet run natively].**
- A sign, or a write-over hit, can be seen from inside only through a set of held things that adds up to nothing, or a third held thing that the actor is other to.
- The order, comparisons and per-act records do not show whether such a set exists. That is one more datum of the bank.

Supplied: the banks, the kept start, the convention that a hit gives r·T, and, for the names, a nondegenerate ambient.

## 7bi. The contact-order criterion on the actual PairFold fixtures (result BK)

Billy's words: "Test PairFold fixtures". The question left open in 7bf: do the actual rank-six and rank-eight fixtures meet the condition that the handoff's criterion needs? The criterion says that two orders of two contacts have one signed action just when the cross matrix M is constant.

**Fixtures.** These are the comparison rows C in the handoff's `marked-geometry-check.mjs` (pin 20f037ea):
- rank six: C = [36, 20, 11, 4, 2, 1];
- rank eight: C = [22, 41, 73, 134, 97, 146, 148, 104].

B(a, b) = parity(C·a AND b). Both forms are symmetric, have a zero diagonal, and have full rank (checked). So the bare 4-mark fault of 7bf (a central factor that is not a sign) cannot occur here.

**Set-up.** The parents are x, y (other to each other) and z, w (other to each other). The contacts are U = a x + b y and V = c z + d w, where a, b, c, d are lift signs. Each grade is lifted to a charge word that squares to 1. Two methods were used:
- *gen13.py:* Pauli matrices on a symplectic basis.
- *check_indep.py:* exact word algebra over the Gaussian integers, built straight from C, with another choice of each grade's sign. It tests the action on every generator.

**What was found (the same on both fixtures).**
1. **The fixtures hold the whole independent parent chart.** All 16 matrices M occur with four independent grades. On those grades the handoff criterion is exact: one signed action just when M is constant. This needs no supplied witness grade, because the full form supplies it.
2. **The criterion fails when the four grades add up to nothing** (x + y + z + w = 0). That forces the twist: since B(z, w) = 1, M must be 0110 or 1001. Then the two orders always have one signed action, and UV = ±VU. This happens in 16,128 of the 1,016,064 ordered pairs of parent pairs in rank six.
3. **Other dependent grades never give one action.** Grades of rank 2 or 3 that do not add up to nothing, with M not constant, never have one signed action.
4. **The sign of the order.**
   - When M is constant, M fixes the sign: all 0 gives +1, all 1 gives −1.
   - When the grades add up to nothing, the comparisons and the dependence do not fix it. Flipping one lift flips it.
   - What fixes it is the ordered product of the four literal lifts, (a x)(b y)(c z)(d w). That product is a sign h. The order sign is −h when M = 0110 and +h when M = 1001.
   - This is step 286's rule on a new object: a sign is a fact only where the held things add up to nothing.

**Written argument (not machine-checked) for 1 to 3 in any full form.**
- In a full form the center is the scalars, so one signed action means UV = c·VU for a scalar c.
- UV is a sum of lifts of the four vectors x+z, x+w, y+z and y+w. VU has the same terms, with the sign (−1)^B(a,b) on each.
- The four vectors are distinct unless x+y+z+w = 0. If they are distinct, comparing coefficients gives c = (−1)^(m_ab) for all four, so M is constant.
- If x+y+z+w = 0, then B(z,w) = 1 forces m11 = m22 ≠ m12 = m21. The terms pair up into two lifts. One signed action holds exactly when one of the two paired coefficients is zero.
- That one of them is always zero, and the rule for its sign, are now proved in Lean for any ring (section 7bk, result BM).

**File.** `Common_11_PairFold.obl` (gen13.py): one model, 68 cases (34 from each fixture), 14 judgments.
- Cases `f<r>_i<M>`: independent grades, one case for each M.
- Cases `f<r>_d<M>r<k>`: dependent grades that do not add up to nothing.
- Cases `f<r>_z<M>r<k>a`, `a_s` (one lift flipped) and `b` (another set of grades): grades that add up to nothing.
- Reads: m11..m22, ind, zsum, hneg, same, neg, f8.

| Judgment | Holds |
|---|---|
| M alone fixes "one signed action" | no (refute) |
| M with zsum fixes it | yes |
| On independent grades: one signed action just when M is constant | yes |
| The same, on all grades | no (refute) |
| zsum forces the twist, and forces one signed action | yes, yes |
| Not zsum and M not constant: never one signed action | yes |
| Constant M: the order sign is −1 just when m11 = 1 | yes |
| M, zsum and ind fix the order sign | no (refute) |
| M, zsum and hneg fix it; with zsum: neg = hneg xor (not m11) | yes, yes |
| hneg alone (with zsum) fixes it | no (refute) |
| The fixture's rank adds nothing | refute and prove |

**Checks.**
- My evaluator: all 14 hold.
- Flip test: all 9 proves break under some single flip. The 5 that do not are refutes with several collisions.
- `check_indep.py`:
  - 0 mismatches on all 68 case rows (same, M, ind, zsum, and neg xor hneg, which does not depend on the choice of sign for each grade);
  - the laws hold on all 1,016,064 pairs of parent pairs in rank six, with random lift signs, and on 150,000 random samples in rank eight.
- `check_zsum8.py` (added after the push): every rank-eight case whose four grades add up to nothing, in full. There are 1,044,480 of them, with the two parent pairs taken in both orders. All are M = 0110 (530,400) or M = 1001 (514,080), and the law holds in each one, with 0 failures. In rank six the same count is 16,128.
- **So, of the 16 M patterns, only 0110 and 1001 occur with grades adding up to nothing.** This holds in every rank, by the three-line argument above: w = x + y + z and B(z, w) = 1 force m11 = m22 ≠ m12 = m21. On both fixtures it is also checked in full.
- The other direction (grades that do not add up to nothing give one action only when M is constant) is checked in full in rank six and on 150,000 samples in rank eight. In general it rests on the written argument: C is invertible (checked), so the center is the scalars, and lifts of distinct vectors are independent.
- One model per file, so the file can run natively as it is.

**Result BK [checked in .obl by my evaluator, and by an independent replay; pushed e7efc394; not yet run natively].**
- *On the actual PairFold fixtures,* the handoff's contact-order criterion holds exactly on independent parent grades, and all 16 cross matrices occur there.
- *It fails* when the four parent grades add up to nothing. That forces the twist, and the two orders then have one signed action whose sign the comparisons do not fix. The sign of the ordered product of the four literal lifts fixes it, as in step 286.
- *So the native condition is:* full form, and the parents' four grades do not add up to nothing. A full form alone is not enough.
- *Supplied:* the lift of each grade and the lift signs of the contacts. The fixtures give only C.


## 7bj. The bare frame's first three round ends in one source: a reading under H-all (result BL)

Billy's words: "Push and build rounds". The Framework session's audit (sections 13, 14, 14a and 14b of `closure/PRIMITIVE-CLOSURE-AUDIT.md`) asked for one model of the bare frame's first three round ends, with signed words and squares −1.

The audit itself withdrew "forced" (14a, 14b). Rounds are not forced: H-all, "every allowed act is done, both orders of each two", is supplied, and there is no common moment. So this model is **a reading under H-all**. Round end d is the set of all things of depth at most d (14a's clock-free reading): 4, 12 and 92 things.

**Set-up (as in `closure/two_lines.py`).**
- x and y, with xy = −yx and x² = y² = −1.
- An act [a, b] needs makers of different meanings. It makes a thing with meaning a + b, word W(a)·W(b), and depth one more than its deeper maker.
- File: `Common_12_Rounds.obl` (gen14.py). One model; 92 cases, one for each thing; 18 judgments.
- The things are numbered in two_lines.py's first-come-first-served order (FCFS).
- A rival order is built beside it under the same H-all: last come, first served (LCFS), limited to acts of depth at most 3.
- No reserved or retired names.

**What was found.**
1. **The native minus is there from the first round end.**
   - At round end 1, [x, y] and [y, x] have opposite signs.
   - Every made thing has its twin (the same makers in the other order), with the same meaning and the opposite sign.
   - So at each round end exactly half of the made things of each meaning carry −1: (0, 0, 1), (2, 2, 1), (10, 10, 25).
2. **The sign law.** The sign of a made thing is:
   - the product of its makers' signs;
   - times one minus if a y-letter stands before an x-letter;
   - times one minus for each shared letter, because the squares are −1.

   Without the squares the law fails.
3. **Round ends fix step 58's counts: (1, 1, 2), (5, 5, 2), (21, 21, 50).**
   - FCFS keeps the rounds: a thing is in round end 1 just when its act number is below 4, and in round end 2 just when it is below 12.
4. **Same things under another order (same_things), but not the same round ends.**
   - LCFS makes the same 92 things with the same words.
   - But its first 4 things are not round end 1: their counts are (2, 1, 1), with depths 0, 0, 1 and 2.
   - Its first 12 are not round end 2: their counts are (3, 5, 4), with seven things of depth 3.
   - So round ends are a reading of the things by depth, not moments of every run.
5. **The bill, against the two records.**
   - The bill to reach round end d is 2, 10 or 90 acts. The round end fixes it, as a count and as a set of acts.
   - The per-act record (the makers' signed words, in order) fixes each thing's word.
   - The round-end record (round end and signed word) fixes neither the makers nor which maker came first.
   - Neither record, nor both together, fixes the order inside a round.
   - A thing's round end and meaning do not fix its sign.

**Checks.**
- My evaluator: all 18 hold.
- Flip test: all 10 proves break under some single flip. The 8 that do not are refutes with several collisions.
- `check_indep.py` uses another method: quaternion matrices, round ends built from depth with no queue, things as trees of makers, counts by recursion, and the LCFS order rebuilt on trees. It finds 0 mismatches.

**Correction inside this section.** The first draft (version 59, not pushed) had "the act number fixes the round end" as a covers judgment. That was empty: an act number is different for every thing, so it fixes anything. It is now the threshold law in item 3, which LCFS breaks.

**Result BL [checked in .obl by my evaluator, and by an independent replay; pushed d2d121a7; not yet run natively].**
- Under H-all in the bare frame with squares −1, the native minus is present from the first round end. Every made thing has an opposite-sign twin, so each meaning's minus share among made things is exactly one half at every round end.
- Read as depth classes, the round ends fix step 58's counts and the bill as a set of acts. FCFS keeps them. LCFS makes the same things but does not keep them, so round ends are a reading, not moments.
- The per-act record fixes each word. The round-end record does not fix the makers, and no record fixes the order inside a round.
- *Supplied:* H-all, the squares −1 and the two start things. *Not used:* a clock, or "the states are round ends".

## 7bk. The twist sign, proved for every ring (result BM)

Billy's words: "Prove BK step". Result BK left one step checked only on the two fixtures: when the four grades add up to nothing, the two orders always have one signed action, with sign −h (M = 0110) or +h (M = 1001). It is now proved, and in more generality than it was stated.

**The statement.** Let A, B, C and D be four elements of any ring, each with square 1. They stand for the literal lifts a x, b y, c z and d w. Suppose:
- AB = −BA (x and y other) and CD = −DC (z and w other);
- the other four pairs follow the twist:
  - for M = 0110, A and C commute, B and D commute, A and D anticommute, and B and C anticommute;
  - for M = 1001, the reverse.

Let h = ABCD, the ordered product of the four lifts. Then:
- h² = 1, and h commutes with A, B, C and D;
- (A + B)(C + D) = −h·(C + D)(A + B) for M = 0110, and = +h·(C + D)(A + B) for M = 1001.

**The twist is forced.** For any alternating form over the two-element field: if x and y are other, z and w are other, and w = x + y + z, then m12 = m21, m22 = m11 and m11 ≠ m12.

**Why it holds, in one line.** From h = ABCD we get D = CBA·h. So BD = −h·AC and AD = h·BC, and UV = (1 − h)AC + (1 + h)BC. VU has the same two terms, with the twist's signs. When h is ±1, one term is zero, and the two orders differ by one sign.

**What this adds to BK.**
- No form, rank or representation is needed. Nothing uses a full form, a symplectic basis or matrices.
- When the four lifts multiply to a scalar, which they do exactly when their grades add up to nothing, h is that scalar. Since h² = 1, it is +1 or −1.
- So on every fixture, not only the two PairFold ones, grades that add up to nothing give one signed action, with the sign set by the product of the lifts (step 286's sign).
- The full form is needed only for the converse: grades that do not add up to nothing give one action only when M is constant. That is now proved in Lean too (section 7bl, result BN).

**Checks.** File: `69-bkproof/TwistSign.lean`, with three theorems: `twist0110`, `twist1001` and `zsum_twist`.
- Lean 4.36 with Mathlib: `twist0110` and `twist1001` use only propext; `zsum_twist` uses propext, Classical.choice and Quot.sound.
- `leanchecker`: exit 0.
- The independent checker `nanoda`, on an export of the three theorems: "Checked 3056 declarations with no errors", with only those three axioms permitted.
- `run.sh` replays all three checks.

**Result BM [checked in Lean: elaborated, leanchecker, and nanoda on an export; pushed 5735f00d].**
- In any ring, four square-1 elements with the twist's commutation pattern satisfy UV = ∓h·VU, where h = ABCD, h² = 1 and h is central among them.
- Over the two-element field, four grades that add up to nothing force the twist.
- So BK's "always one signed action, sign ∓h" holds on every fixture in every rank. BK's converse is proved in 7bl.

## 7bl. The converse, proved (result BN)

Billy's words: "Push and prove converse". TwistSign was pushed as 5735f00d. The converse of result BK is now proved in Lean.

**The statement (`Converse.converse`).** The setting:
- a field K with 2 ≠ 0;
- a K-algebra A;
- a finite group V of grades with v + v = 0;
- lifts e_v in A that are linearly independent, square to 1 and have e_0 = 1;
- each product e_u e_v is a scalar times e_(u+v), and e_u e_v = σ(u,v)·e_v e_u with σ = ±1;
- the form is full: every grade v ≠ 0 has some u with σ(u,v) = −1.

Take x and y other, z and w other, and U = a e_x + b e_y, V = c e_z + d e_w with a², b², c², d² = 1. Suppose:
- the two orders act alike on every lift: (UV) e_u (VU) = (VU) e_u (UV) for all u;
- x + y + z + w ≠ 0.

Then the cross matrix is constant: σ(z,x) = σ(w,x) = σ(z,y) = σ(w,y).

**The proof, as formalized.**
1. *`center_scalar`:* an element that commutes with every lift is a multiple of e_0. Conjugating by e_u multiplies the coefficient of e_v by σ(u,v). The form is full and 2 ≠ 0, so every coefficient except e_0's is zero.
2. *Scalar factor:* U² and V² are nonzero scalars, so (UV)(VU) = N with N ≠ 0. The same action then makes Z = (UV)² commute with every lift. Products of lifts stay in their span, so Z lies in it. By step 1 Z is a scalar, and so UV = κ·VU.
3. *`coeff_const`:* when x+y+z+w ≠ 0, the four products x+z, x+w, y+z and y+w are distinct, so their lifts are independent. Comparing coefficients gives κ·σ = 1 on all four cross pairs.

**What BK now is.** Both halves are proved in Lean, for every rank:
- grades that add up to nothing give one signed action with sign ∓h (7bk);
- grades that do not add up to nothing give one signed action only when M is constant.

The hypotheses hold for the Pauli lifts of both PairFold fixtures, as checked in gen13.py: squares, commutation and a full C. Linear independence of distinct Pauli operators is standard, but the Lean file does not build these lifts as an instance. (Closed in 7bo: `Pauli.lean` builds them and proves every hypothesis.)

**Checks.** File: `70-converse/Converse.lean`.
- Lean 4.36: all three theorems use only propext, Classical.choice and Quot.sound.
- `leanchecker`: exit 0.
- `nanoda`: "Checked 6996 declarations with no errors".
- `run.sh` replays them. The folder has `lean-toolchain` and `lakefile.toml`, pinned to the same Mathlib commit as TwistSign.

**Result BN [checked in Lean: elaborated, leanchecker, and nanoda on an export; pushed 77cd3d10].**
- With a full form, two contact orders that act alike on every lift, on grades that do not add up to nothing, have a constant cross matrix.
- With 7bk, the contact-order criterion of the handoff is exact in every rank: one signed action just when M is constant or the four grades add up to nothing. In the second case the sign is ∓h.

## 7bm. What one thing reads from its own past (result BO)

Billy's words: "Push then past model". The Framework session asked, for hard problem 2, for one source in which the measure, the pick and the sign come from the same held things. The things come from the bare frame (squares −1), and each one reads its own past. This follows its audit 14a ("which class of things an experience reads"), its `closure/twins_in_past.py` (run there on two linked pairs), and step 244 (`parents_carry`).

**Set-up.**
- The bare frame's 80 things of round 3 (depth 3), built straight from depth.
- Each thing T holds its past: its makers, their makers, and so on, with T itself.
- Cases: every pair (T, u) with u in T's past, 464 in all. One model; 14 judgments.
- File: `Common_13_Past.obl` (gen15.py). No reserved or retired names.
- The pasts: 32 things have a past of 5, 32 have a past of 6 (16 of them hold a twin pair), and 16 have a past of 7 (all hold a twin pair).

**What was found.**
1. **The measure.** The share of meanings in one thing's past is even for some things and not for others.
   - Only pasts of 6 can be even, as (2, 2, 2).
   - Pasts of 5 and of 7 are never even.
   - This agrees with 14a: a reader that sees only its own past does not get even shares.
2. **The pick.** The only made things whose twin is in the same past are [x, y] and [y, x] from round 1. No deeper twin pair is ever held in a round-3 past.
   - Some pasts hold one of the two without the other.
   - No past of 5 holds a twin pair.
3. **The sign.** Where both twins are held, they have the same meaning and opposite words, and their makers are other. So the minus is a held fact read from the cross parents (step 244).
4. **No sign where only one twin is held.** A made thing whose twin is missing may have another held thing of the same meaning. That other thing sometimes has the opposite word and sometimes the same. So a same-or-opposite reading against it does not give the order sign. A thing's sign is not fixed by its meaning, its round or what its past holds, either.
5. **One source, two reads.** Whether a past holds a twin pair (the pick) does not fix whether it is even (the measure), and the measure does not fix the pick.

**Limit of the bare frame.** Here any two different meanings are other, so every act's cross value is 1 and every held twin pair reads "opposite". The cross value varies only in linked frames. That is the next case, and there the twin pairs are rarer: `twins_in_past.log` finds 980 of 14,305 made things in round-3 pasts with their twin present.

**Checks.**
- My evaluator: all 14 hold.
- Flip test: all 6 proves break under some single flip. The 8 that do not are refutes with several collisions.
- `check_indep.py` uses another method: trees of makers, quaternion words, pasts as sets of subtrees, and round 3 rebuilt from depth. It finds 0 mismatches over 464 cases.

**Result BO [checked in .obl by my evaluator, and by an independent replay; pushed 6c61a28c; not yet run natively].**
- In the bare frame, a round-3 thing's past holds at most one twin pair, always [x, y] and [y, x].
- Where both twins are held, the minus is read from them. Where one is missing, no held comparison reads it.
- The share of meanings in the past is even only for pasts of 6.
- The measure, the pick and the sign are reads of the same held things, and none of the three fixes another.

## 7bn. What one thing reads from its own past, on two linked pairs (result BP)

Billy's words: "Push and do linked". This is the same question as 7bm, on the frame of the Framework session's `closure/past_share.py` and `twins_in_past.py`: comparison J = [2, 1, 8, 4] on four marks, start things 1, 2, 4, 8 and 5. An act needs its makers other.

**Set-up.**
- Signed words: g0..g3 with squares −1 and the commutation signs of J. The start thing 5 is given the word g0 g2. That is a supplied choice, and the model itself shows that it does not matter: three judgments prove that every sign read is the same with 5 = −g0 g2.
- Round 3 has 3,568 things, with pasts of 5 to 11 things.
- Cases: each round-3 thing is one case, with reads about its own past. The 30,000 (thing, held thing) pairs would be too many for one `.obl` file.
- File: `Common_14_Linked.obl` (gen16.py). One model; 3,568 cases; 15 judgments. No reserved or retired names.

**What was found.**
1. **The measure.** No past is even over the 15 meanings. This agrees with 14a, where every share is off even by at least 1/15.
2. **The pick.** A past holds at most one twin pair, always from round 1, just as in the bare frame. 592 of the 3,568 things hold one; the other 2,976 hold none. No deeper twin pair is held in any round-3 past.
3. **The sign.** Where the pair is held, its words are opposite and its makers are other (step 244, `parents_carry`). In this frame too, an act needs its makers other, so every held pair reads the minus.
4. **No sign with one twin missing.** Take a round-1 thing held without its twin, in a past that also holds other things of its meaning:
   - in 408 such pasts, all of those other things carry the opposite word;
   - in 408, none does.

   So a same-or-opposite reading against them does not give the order sign. The Framework session notes that this fits step 256: the sign is carried only by terms that are not made, so no held comparison can read it.
5. **One source.** The pick does not fix the size of the past or its number of meanings, and those, even together, do not fix the pick.

**Checks.**
- My evaluator: all 15 hold.
- Flip test, with a new early-stopping form (`flips_fast.py`): all 8 proves break under some single flip.
  - The first run hit its 3,000-flip cap on one prove while flipping `tw2`. A second run that tries `opp` first breaks it at case 185.
  - A third run breaks the three sign-independence proves.
  - The 7 refutes were not broken within 3,000 flips each.
- `check_indep.py` uses another method: 4×4 complex matrices for g0..g3, trees of makers, pasts as sets of subtrees, and round 3 rebuilt from the rule by depth. It also recomputes the reads with 5 = −g0 g2. It finds 0 mismatches on all 3,568 cases.

**A fault in my replay tool, now fixed.** `rerun.py` ran the jobs of one folder in parallel, so a check could read `replay.json` while its generator was still writing it. This showed up here. The jobs of each folder now run in order, and 68, 71 and 72 pass again.

**Result BP [checked in .obl by my evaluator, and by an independent replay; pushed 6052d360; run natively by the Framework session: all 15 judgments pass, and each is refused when flipped alone; check_indep.py 0 mismatches there].** On two linked pairs, as in the bare frame:
- a round-3 thing's past holds at most one twin pair, always from round 1 (592 of 3,568 hold one);
- where the pair is held, the minus is read from it, and where one twin is missing, no held comparison reads it;
- no past is even over the 15 meanings;
- the pick and the measure do not fix each other.
- *Supplied:* the sign of the start thing 5. The model shows that no sign read depends on it.

## 7bo. The Pauli lifts of the fixtures, built in Lean (result BQ)

Billy's words: "Push and build instance". Common_14 and the two-version Converse.lean were pushed as 6052d360. BN needed lifts that meet its hypotheses; 7bl said the Lean file did not build them. `Pauli.lean` now builds them for both PairFold fixtures and applies `Converse.converse`.

**The lifts.** Grades are bit vectors v in (ZMod 2)^n. The comparison matrix C gives the form B(u,v) = Σ u_a C_ab v_b. Take its upper triangle L, so L + Lᵀ = C. The lift of v acts on functions f from grades to K by a signed shift:
- (E_v f)(w) = (−1)^{L(v, w+v)} · f(w+v);
- the lift is e_v = s_v · E_v, with s_v = 1 when L(v,v) = 0 and s_v = i when L(v,v) = 1, where i·i = −1 in K.

No matrix is computed. Each hypothesis is proved by algebra, for any n and any symmetric C with zero diagonal (`pauli_hyps`):
- *product:* E_v E_t = (−1)^{L(v,t)} E_{v+t}, because L is bilinear;
- *squares:* e_v e_v = s_v² (−1)^{L(v,v)} E_0 = 1, and E_0 = 1;
- *commutation:* e_u e_v = (−1)^{B(u,v)} e_v e_u, because L(u,v) + L(v,u) = B(u,v);
- *independence:* apply a combination to the point mass at 0 and read it at v; only e_v reaches v, and s_v ≠ 0.

**Fullness.** If N·C = 1 mod 2, then Cv ≠ 0 for every v ≠ 0, so some row a has B(e_a, v) = 1 (`full_of_inv`).

**The fixtures.** The rows of the handoff `marked-geometry-check.mjs` (pin 20f037ea), with B(a,b) = parity(C·a AND b). Row r of the matrix holds the bits of C[r], lowest bit first.
- Rank 6, C = [36,20,11,4,2,1]: symmetric, zero diagonal, and the inverse N6 is given. `decide` checks all three.
- Rank 8, C = [22,41,73,134,97,146,148,104]: symmetric, zero diagonal, and C8·C8 = 1 mod 2, so C8 is its own inverse.

**The theorems.**
- `pauli_converse`: for any such C with a left inverse, if the two orders UV and VU act alike on every Pauli lift and x + y + z + w ≠ 0, then B(z,x) = B(w,x) = B(z,y) = B(w,y).
- `pairfold6` and `pairfold8`: the same, stated on each fixture.
- The field is general: any K with i·i = −1 and 2 ≠ 0. ZMod 5 with i = 2 shows such a K exists.

**Checks.** Folder `73-pauli/` holds `Pauli.lean` and the pushed `Converse.lean`; `run.sh` replays everything.
- Lean 4.36: all four theorems use only propext, Classical.choice and Quot.sound. No warnings.
- `leanchecker`: exit 0. `nanoda`: "Checked 8048 declarations with no errors".
- Flip test (`flips.log`): five changes, each breaks the build. One bit of N6; one entry of C8, which breaks symmetry; one diagonal bit of C6; the scale i replaced by 1; the lift sign with its two arguments swapped.
- Lean 4.15 with Mathlib v4.15 (Framework session, after 8ad5dc68): Converse and Pauli both build with exit 0, with no warnings in Pauli.lean, and all four theorems use only the standard axioms. leanchecker and nanoda were not run there.
- The imported `Converse.lean` (4ac686d5) compiles unchanged on Lean 4.15 with Mathlib v4.15 (Framework session, after 6052d360).
- Pushed layout: `joint-pauli/` holds `Pauli.lean`; its `run.sh` compiles a temporary copy of `../joint-converse/Converse.lean`. Tested in an extracted copy of the commit: same results.
- Rerun this round: folders 67 to 73 only (`python3 rerun.py 67-pairfold 69-bkproof 70-converse 71-past 72-linked`, all ok, and `73-pauli/run.sh`). The full `rerun.py` did not finish within 1 hour on 4 cores shared with the main-pair search. Stopping it cut one job short (33-glue, `glue.jsonl` half written), so the 11 folders whose outputs it had touched were rerun to the end: 14, 24, 26, 27, 30, 32, 33, 34, 36, 37, 38, all ok. The other folders did not change.

**Result BQ [checked in Lean: elaborated, leanchecker, and nanoda on an export; flip test; pushed 8ad5dc68 in `joint-pauli/`].**
- The Pauli lifts of both PairFold fixtures meet every hypothesis of `Converse.converse`, over any field with a square root of −1 and 2 ≠ 0.
- So on the actual fixtures, two contact orders that act alike on every lift, on grades that do not add up to nothing, have a constant cross matrix. With 7bk, BK is proved in Lean on the fixtures themselves, in both directions.
- *Supplied:* the field K and its i. The lifts are fixed by C up to these.

## 7bp. Completion by a law that singles out nothing (result BR)

Billy's words: "Symmetry law model". Pauli.lean was pushed as 8ad5dc68. The Framework session's symmetry law (`closure/symmetry/SYMMETRY-LAW.md`, c06c07078) has a part 4: on three bits, a link that disagrees can be finished by a law that singles out nothing exactly when some end is kept by every symmetry. It asked for a native model of part 4, with its 168 counterexamples under the linear maps as the control.

**Rebuilt with no shared code.** I read its premises and its code, then wrote my own, from the premises:
- *The link (midnight P1 to P5):* cases {0,1}³; a question is a nonzero parity. A send from S to R on a half-space H (the cases with one answer to one question) is a move when S lies in H and R meets H. It makes R into R ∩ H. Sends made at once are refused if a side would keep no case.
- *The symmetries:* found here as all permutations of the 8 cases that carry the 14 half-spaces to half-spaces. That gives 1,344 maps (the affine group), of which 168 fix case 0 (linear) and 8 are translations. Each may also exchange the two roles.
- *A law that singles out nothing* commutes with every symmetry. So at a state it can make only a union of orbits of sends (the Framework session's Lean `set_law_invariant`). It completes if some such step is not refused and leads to a state from which the same holds, down to an end.

**The model.** `74-kept/Common_15_Kept.obl`, from `gen17.py`: one model "Kept", with the 5,504 pairs whose end depends on the order as cases, 16 reads and 18 judgments.
1. *Full symmetry (affine maps and roles):* nfF ⇔ keptF on every case, and keptF covers nfF. Both kinds occur: 2,464 with a kept end, 3,040 without. The same holds without the exchange of roles.
2. *Control 1, linear maps and roles (336 maps):* "only if" still holds (nfL → keptL). "If" is refuted: 168 pairs have a kept end, yet no law completes, and keptL does not cover nfL.
3. *Fewer symmetries keep more:* keptF → keptL holds, and its converse is refuted.
4. *Control 2, translations and roles (16 maps):* every pair has a kept end, and every pair completes.
5. *Part 5:* where no end is kept, one end of a least orbit, supplied as a label, always lets the law complete.
6. *Part 6:* where no end is kept, the ends form one orbit in some pairs (equal weights forced; 2,256) and several in others. The least end orbit is 2, 3, 4, 6 or 7 (840, 1,624, 448, 112 and 16 pairs).

**All counts agree with the Framework session's log** (`sym_general.log`, items 6, 7, 8, 10 and 11, for all four sets of symmetries), from code that shares nothing with it.

**Checks.**
- My evaluator: all 18 judgments hold.
- `check_indep.py` uses a second method: affine maps as matrices x → Mx + t, sends moved by the formula q → (Mᵀ)⁻¹q with the answer flipped by q'·t, and completion by trying every kept set of sends instead of unions of orbits. It recomputes every read: 0 mismatches on 5,504 cases.
- `gen17.py` rebuilds the file byte for byte; `SHA256SUMS` covers the .obl, the generator, the check, the flip script and `replay.json`.
- Flip test (`flips_kept.py`, `flips.log`): each judgment is run by the same evaluator on a reduced file with only the reads it uses. All 9 proves are broken by one flip (7 at the first case, 2 by the 11th). The 9 refutes are not, and cannot be: each has at least 16 witnesses on each side (for example 168 pairs with a kept end and no completion under the linear maps, against 4,004 with both), so one flip leaves a witness. The first flip script, which reruns the whole file for each flip, was too slow here (about 15 million pairs per `covers` check) and was stopped.

**Result BR [checked in .obl by my evaluator and by an independent replay; pushed 78f92469; run natively by the Framework session: 18 of 18 satisfied, and each judgment turned round alone is refused; gen17.py rebuilds the file byte for byte there].**
- On every three-bit link whose end depends on the order, under the full symmetry, a law that singles out nothing completes exactly when some end is kept. Rebuilt from the premises, with no shared code.
- Under the linear maps, "only if" holds and "if" fails in 168 pairs: the "if" depends on the declared symmetry.
- *Supplied:* the set of symmetries (premise S) and the link's rules (P1 to P5). The model does not choose them; it shows what follows from each choice.
- [my reading] This is the same shape as the bare frame's first act (7bm): an orbit of two, with no kept act, so a law that singles out nothing can only make the twins together, take a name of one bit, or take a fair coin. I have not checked this in one model.

## 7bq. The shared link's end is forced; the act is not (result BS)

Billy's words: "Yes keep going". Common_15 was pushed as 78f92469. The Framework session had suggested the link theorem's part 6 in one source (`closure/midnight/MIDNIGHT-FOUNDATION.md`): where two supports share a case, every order of productive sends ends at the same two supports, yet the first send is not forced. The control is its Lean `Disagree` model, where the order decides. I wrote the code from the premises, not from its code.

**The link (P1 to P5).** A send from S to R on question q commits when S forces q to v and some case of R answers v. It makes R into the cases of R that answer v, and it is productive when R changes. A run takes productive sends, in some order, until none is left. The canonical run always takes the least send, by (direction, question, answer): a fixed tie-break, used only as a reference.

**The model.** `75-forced/Common_16_Forced.obl`, from `gen18.py`: one model "Forced". A case is one run, in one order. 19,970 cases:
- the runtime (16 Boolean functions on two bits; the value at each input as the 4 questions; the 81 answer profiles): every run of every pair with two or more productive first sends. That is 12,480 runs from 1,888 agreeing pairs (the Framework session's count of pairs) and 6,144 runs from 2,048 disagreeing pairs;
- three bits (8 cases, the 7 parities): every run of the 336 pairs with no common case, |A| + |B| ≤ 3 and two or more runs (1,344 runs);
- the two runs of the Lean `Disagree` model (3 cases, 2 questions).

**Judgments (15).**
1. *Part 6.* Where the supports share a case, every run ends where the canonical run ends, and that end is the joint state: each side keeps the cases that fit every answer forced by either side. No send is ever refused there. Yet the first send is free: 8,544 of the 12,480 runs begin with another send.
2. *The runtime without a common case* also ends alike (the Framework session's part 7: 0 of 4,160 depend on the order), and its first send is free too. A send is refused at every one of those ends, yet the end is forced. So sharing a case is enough but not needed, and refusal alone does not let the order decide.
3. *Control 1, three bits, no common case:* the end depends on the order (672 of the 1,344 runs end elsewhere than the canonical run), and every run stops at a refused send.
4. *Control 2, Disagree:* its two runs end apart, each after one send.

**Checks.**
- My evaluator: all 15 hold.
- `check_indep.py` uses another method: supports as sets built from profiles, runs listed by an explicit stack, and the joint state found from the union of forced answers. It recomputes every read of every case, in the same order: 0 mismatches on 19,970 cases.
- Flip test (`flips_sig.py`, `flips.log`): a force judgment's verdict depends only on how many cases carry each combination of the reads it uses, so one trial per combination and per read tries every single flip. Each trial runs through the same evaluator. All 8 proves are broken by one flip. The two Disagree refutes are broken too, as they must be: each side has one run. The other 5 refutes cannot be changed by any single flip. (My capped flip script missed the last cases, which hold the controls; this form has no cap and no gap.)
- `gen18.py` rebuilds the file byte for byte.

**Result BS [checked in .obl by my evaluator and by an independent replay; pushed 1275fa7e; run natively by the Framework session: 15 of 15 satisfied, each judgment turned round alone refused; gen18.py rebuilds the file byte for byte there].**
- On the runtime, where the supports share a case, all 12,480 orders of productive sends end at one pair of supports, the joint state, and none is refused; the first send is free in 8,544 of them.
- Without a common case, the runtime still ends alike, while three-bit pairs and the Lean `Disagree` model do not. What makes the order decide is answers that disable each other, not refusal alone.
- *Supplied:* the banks (cases and questions) and the canonical order, which is only a reference for "same end" and "same first send".

## 7br. Round a ring there is one thing to tell (result BT)

Billy's words: "Ring model". Common_16 was pushed as 1275fa7e. Ellis's run 87 (`closure/forced/`, `Forced.lean`) has a sign form, `one_sign_to_tell`: on a ring of places, each other to the next, one thing is made on each link, or its twin. To give a place its other name turns the two signs at it. What no name changes is the product of the signs round the closed ring, and nothing else. Before the ring closes, names change everything. Ellis's `G14.obl` shows this on one ring of four places. Here it is on every ring of 3 to 8 places and every assignment of signs, in one model.

**The model.** `76-ring/Common_17_Ring.obl`, from `gen19.py`: one model "Ring", 10,332 cases, 17 judgments.
- A case is a ring length n (3 to 8) and the signs on its n links. The signs are in Z2 (the thing or its twin) and, as a second group, in Z3. In Z3 a place's name shifts the link before it by +1 and the link after it by −1.
- The orbit of each assignment under all name changes is found by a search over name changes, with no formula. The same is done for the open chain, the ring with its closing link left out.

**Judgments.**
1. *What no name changes is the ring product, and nothing else.* Within one group and one length, the orbit fixes the product, and the product fixes the orbit (five covers judgments).
2. *One thing to tell.* Z2 gives two orbits on every ring (one bit). Z3 gives three (one value of the group, not one bit).
3. *Before the ring closes, nothing.* With the closing link left out, every assignment is in one orbit.
4. *A real change is told.* One twin for one thing (in Z3, one shift on one link) always turns the product. Neither the ring length nor the sign of link 1 fixes the product.

**Checks.**
- My evaluator: all 17 hold.
- `check_indep.py` uses another method: the name changes span a subgroup, and two assignments are in one orbit iff their difference lies in it. Orbits are named by the least member of each coset. It recomputes every read: 0 mismatches on 10,332 cases, with m orbits on every closed ring and 1 on every open chain.
- Flip test: `flips_sig.py` (exhaustive, for the force judgments) and `flips_covers.py` (for covers). All 12 proves are broken by one flip. None of the 5 refutes can be: each force refute has witnesses in several signatures, and each covers refute has 3,528 colliding pairs on disjoint cases.
- `gen19.py` rebuilds the file byte for byte.

**Result BT [checked in .obl by my evaluator and by an independent replay; pushed 5553573e; run natively by the Framework session: 17 of 17 satisfied, each judgment turned round alone refused; gen19.py rebuilds the file byte for byte there].**
- On every ring of 3 to 8 places, with signs in Z2 or Z3, the only thing that no change of names alters is the product of the signs round the closed ring. So there is exactly one thing to tell, one value of the group. Before the ring closes there is nothing.
- The Ellis session, through the Framework session: "every ring of 3 to 8 places is more than my G14 had. Its stated limit is right."
- This is the sign half of run 87. Its other half, the bend as one real number per ring with lengths and positions, is linear algebra on nets of cells and is not in this model.
- *Supplied:* the ring, the groups Z2 and Z3, and the rule that a name turns the two links at a place.

## 7bs. The bend: one real reading round each ring (result BU)

Billy's words: "Bend half of run 87". Common_17 was pushed as 5553573e and run natively. Run 87's real half (`Forced.lean`: `always_one`, `open_tells_nothing`, `one_thing_to_tell`): in D directions, a ring of n places goes round a middle of D − 1 places. Its links are the ring, ring to middle, and middle to middle, with one number per link (a small change of its squared length). Moving places changes those numbers. A reading that is 0 on every such change tells nothing of positions. Run 87 says: if the cells are real, exactly one reading is left, the bend, and before the ring closes, none.

**The model.** `77-bend/Common_18_Bend.obl`, from `gen20.py`: one model "Bend", 288 cases, 15 judgments.
- A case is D (2 to 5), n (3 to 8) and a placement of the places at seeded random whole-number points. There are 8 random placements, 2 with two neighbouring ring places at one point, and 2 with every place in one hyperplane.
- The readings left are (links) − (rank of the moves), computed exactly over the rationals. The same is done with the closing link taken out. *real* = every cell (the middle with one ring link) has nonzero volume.
- For n = 6 the counts are (links, places, rank) = (12, 7, 11), (19, 8, 18), (27, 9, 26), (36, 10, 35) for D = 2 to 5: one left each time. The first three are Ellis's table.

**Judgments.**
1. *Real cells:* exactly one reading is left, and the moves have full rank (D per place, less the rigid motions).
2. *Before the ring closes, nothing:* without the closing link no reading is left, and the one reading is nonzero on every link.
3. *Controls:* all places in one hyperplane leave many readings, not one.
4. *A finding:* with two ring places at one point, the count is still one. But that reading sits on the link of length 0 alone, and it is still there when the ring is opened. So the count alone does not see a false cell. What follows the real cells exactly is "nothing before the ring closes": it is covered by *real*, and the count is not. One random placement (D = 2, n = 8) has, by chance, three places on a line, and it falls with the controls.

**Checks.**
- My evaluator: all 15 hold. My first version had two judgments that failed: "the count is not one when two places meet" and "real covers the count". Both were wrong, for the reason in item 4, and they are replaced.
- `check_indep.py` uses another method: the same moves, with the links and places listed in another order, reduced modulo two large primes; cell volumes by whole-number determinants (Bareiss). 0 mismatches on 288 cases.
- Flip test (`flips_sig.py`, `flips_covers.py`): all 13 proves are broken by one flip. Neither refute can be: they have 48 and 97 colliding pairs on disjoint cases.
- `gen20.py` rebuilds the file byte for byte.

**Result BU [checked in .obl by my evaluator and by an independent replay; pushed 2af2e3a0; run natively by the Framework session: 15 of 15 satisfied, each judgment turned round alone refused; gen20.py rebuilds the file byte for byte there].**
- In 2 to 5 directions, for rings of 3 to 8 places round a middle, with real cells, exactly one reading of the link numbers tells something other than positions: the bend. Before the ring closes none is left, and the bend reads every link.
- The Ellis session, through the Framework session: "The false cell, where one reading stays but sits on the link of length 0, is a real catch. My count alone does not see it. I will name it when I next open closure/forced."
- The count "one" is not enough to show the cells are real: a ring with two places at one point also gives one, but the wrong one. "Nothing before the ring closes" is the test that matches.
- *Supplied:* the ring round a middle, the placements (random, seeded), and the reading of a link number as a change of squared length. The model checks cases; `Forced.lean` has the general proof.

## 7bt. Each thing acts as it weighs (result BV)

Billy's words: "Keep going". Common_18 was pushed as 2af2e3a0. I took the next open item on hard problem 3 (the measure) from the Framework session's map (audit, section 18): Pusey's step 390, `acts_as_it_weighs`, staged and not pushed, which Ellis checked by hand. What v makes of u goes by w(u) + d(u, v), with d antisymmetric. The change of weight × way is Σ p(u) s(v) d(u, v), where p is the weight and s how often each thing acts. It is zero for every antisymmetric d exactly when s is p over its sum. With alike weights, that means each thing acts alike: the measure of acts and the weight are one.

**The model.** `78-weigh/Common_19_Weigh.obl`, from `gen21.py`: one model "Weigh", 22,491 cases, 10 judgments.
- A case is n things (2 to 4), weights p in 1..3 and acts s in 0..3 (not all 0).
- *stays* is found by trying every antisymmetric d with entries in {−1, 0, 1}; *prop* compares s / Σs with p / Σp as fractions.

**Judgments.**
1. stays ⇔ prop, and each covers the other. Both occur (135 of 22,491 cases stay).
2. With alike weights: stays ⇔ all s equal. With unlike weights, acting alike breaks it, yet acting in proportion keeps it.
3. The basis pairs d = E_uv − E_vu alone decide it (it is linear in d).
4. *Control:* for symmetric d nothing stays, since the weights are positive. The antisymmetry of d is what makes it work.

**Checks.**
- My evaluator: all 10 hold.
- `check_indep.py` reads the change as a linear form in the free entries of d (coefficients p(u)s(v) − p(v)s(u), and the symmetric ones) and tests prop by cross-multiplying: 0 mismatches on 22,491 cases.
- Flip test: all 7 proves break at one flip, and no single flip can undo the 3 refutes.
- `gen21.py` rebuilds the file byte for byte.

**Result BV [checked in .obl by my evaluator and by an independent replay; pushed 0b897414; run natively by the Framework session: 10 of 10 satisfied, each judgment turned round alone refused; gen21.py rebuilds the file byte for byte there].**
- For 2 to 4 things with weights 1 to 3, weight × way stays under every antisymmetric exchange exactly when each thing acts in proportion to its weight. With alike weights, each thing acts alike.
- *Scope (the Framework session's note):* the model checks the case where the part hangs on the thing acted on alone, t(u, v) = s(v). Pusey's general rule is p(u) t(u, v) = p(v) t(v, u); in this case it becomes s in proportion to p. The general t is not in the model.
- *Supplied, not derived here:* the rule that what v makes of u goes by w(u) + d(u, v), and the form of the change, Σ p(u) s(v) d(u, v). Both come from step 390 and Ellis's hand check as the audit quotes them. The model checks the algebra on finite cases; it does not derive those from register acts.

## 7bu. A shared count is forced, a shared moment is not (result BW)

Billy's words: "Keep going". Common_19 was pushed as 0b897414. For hard problem 1 the Framework session's map (audit, section 18) says: depth, the least count that puts each thing after its makers, is held by every thing (`Settled.least_clock`); size is another such count, and the two order some things the other way (`Now176.two_clocks`); so the things fix "first c, then d" only where c is a part of d (`before_is_part`). Those are Lean proofs over the general frame, with one witness pair. Here they are checked on every pair of the bare frame's small things, in one model, with a third count added.

**The model.** `79-clocks/Common_20_Clocks.obl`, from `gen22.py`: one model "Clocks", 48,180 cases, 11 judgments.
- Bare frame: start x, y; an act [a, b] needs makers of different meanings. Its things of depth up to 4 and size up to 6: 220, including the Lean pair a = [x,[x,[x,[x,y]]]] and b = [[x,[x,y]],[y,[x,y]]].
- Three counts, each read off a thing and naming nothing: depth, size (start items, with repeats), and kinds (different things in it, itself included). Each puts a thing after its makers.
- A case is an ordered pair (c, d) of different things.

**Judgments.**
1. Every part comes before its whole, by all three counts.
2. Depth is the lowest such count: size − 1 and kinds − 1 are never below it.
3. The counts do not agree. In 2,048 pairs c is deeper than d and yet smaller; in 1,536 it is deeper and has fewer kinds. The Lean pair is one of them.
4. Where c is a part of d, the counts agree. Every pair that two counts order the opposite way is a pair where neither is a part of the other.

**Checks.**
- My evaluator: all 11 hold. It also caught a retired word in my first draft: `least` cannot be a read name, so the read is now `lowest`. I also replaced two weak judgments in part 4 with the exact statement above, and dropped one whose comment said more than it tested.
- `check_indep.py` uses another method: each thing is read back from its written form with a bracket parser. Depth is the deepest nesting, size the letter count, and kinds the different bracket groups. The 220 things are built again by growing written forms. 0 mismatches on 48,180 cases.
- Flip test (`flips_sig.py`, exhaustive): all 9 proves break at one flip, and no single flip can undo either refute.
- `gen22.py` rebuilds the file byte for byte.

**Result BW [checked in .obl by my evaluator and by an independent replay; pushed 492438ed; run natively by the Framework session: 11 of 11 satisfied, each judgment turned round alone refused; gen22.py rebuilds the file byte for byte there].**
- On the bare frame's 220 things of depth ≤ 4 and size ≤ 6, depth, size and kinds all put each thing after its parts, and depth is the lowest of them. They disagree on thousands of pairs, and only on pairs where neither thing is a part of the other.
- So what all counts share is the order of parts, and a count (depth) that every thing holds; no moment is shared beyond that.
- *Supplied:* the bare frame, and the size and depth limits of the cases. The general statements are the Lean proofs named above.

## 7bv. Weight × way with a general part (result BX)

Billy's words: "Push and keep going". Common_20 was pushed as 492438ed. The Framework session noted that Common_19 covers only the case where the part hangs on the thing acted on alone, t(u, v) = s(v). Pusey's general rule is p(u) t(u, v) = p(v) t(v, u). This model takes the general t.

**The model.** `80-balance/Common_21_Balance.obl`, from `gen23.py`: one model "Balance", 19,791 cases, 9 judgments.
- A case is n things (2 or 3), weights p in 1..3, and a part t(u, v) for each ordered pair u ≠ v (0..3 for n = 2, 0..2 for n = 3; not all 0).
- *Supplied, as the generalisation of Common_19:* the change of weight × way is Σ p(u) t(u, v) d(u, v). With t(u, v) = s(v) it is Common_19's form.
- *stays* is found by trying every antisymmetric d with entries in {−1, 0, 1}.

**Judgments.**
1. stays ⇔ the balance p(u) t(u, v) = p(v) t(v, u), and each covers the other. Both occur (189 cases stay).
2. Where the part hangs on the thing acted on, the balance is Common_19's: it acts in proportion to its weight.
3. Where the part hangs on the actor, the balance is the other way: weight times part is the same for all.
4. Most parts that keep the balance hang on neither alone (156 of the 189), so the general rule says more than either case.
5. *Control:* for symmetric d nothing stays.

**Checks.**
- My evaluator: all 9 hold.
- `check_indep.py` reads the change as a linear form in d (coefficients p(u) t(u, v) ∓ p(v) t(v, u)) and reads t as a table: 0 mismatches on 19,791 cases.
- Flip test: all 6 proves break at one flip, and no single flip can undo the 3 refutes.
- `gen23.py` rebuilds the file byte for byte.

**Result BX [checked in .obl by my evaluator and by an independent replay; pushed 1048bf17; run natively by the Framework session: 9 of 9 satisfied, each judgment turned round alone refused; gen23.py rebuilds the file byte for byte there].**
- For 2 or 3 things, weight × way stays under every antisymmetric exchange exactly when p(u) t(u, v) = p(v) t(v, u) for every pair. A part that hangs on the thing acted on gives "each acts as it weighs"; a part that hangs on the actor gives the opposite, weight times part alike.
- *Supplied:* the form of the change, Σ p(u) t(u, v) d(u, v), taken as the generalisation of step 390 as the audit quotes it. The model checks the algebra on finite cases.

## 7bw. The things fix only the order of parts; every other order happens (result BY)

Billy's words: "Push and keep going". Common_21 was pushed as 1048bf17. Common_20 checked step 176's counts. This model checks its runs: c is there in every record that holds d exactly when c is a start item or a part of d (`Settled.before_is_part`), every other order happens (`Order.any_order_happens`), and rounds put [x, y] before [x, [y, x]] although some run swaps them (`Now176.rounds_say_more`).

**The model.** `81-runs/Common_22_Runs.obl`, from `gen24.py`: one model "Runs", 132 cases, 7 judgments.
- Bare frame to depth 2: start x, y; 10 acts; 12 things. A full run is an order of all 10 acts in which each comes after the acts that made its makers. All 145,152 full runs are listed.
- A case is an ordered pair (c, d) of different things. *always* = c is there whenever d is, in every run; *never* = in no run.

**Judgments.**
1. always ⇔ c is a start item or a part of d.
2. For two made things where neither is a part of the other, some run puts c first and some puts d first.
3. So depth says more than the things: it puts c before d in pairs that some run does the other way. The pair of `rounds_say_more` is one: depth puts [x, y] first, neither is a part of the other, and some run swaps them.

**Checks.**
- My evaluator: all 7 hold. My first draft failed judgment 1: I had read "c before d" strictly, which is false for the two start items; Lean's statement is "there in every record that holds d", so the read is now "c is there whenever d is".
- `check_indep.py` lists no run. It counts full runs by dynamic programming over the sets of acts done, and reads "always" as "adding the rule d waits for c leaves the count unchanged". It finds the same 145,152 runs and 0 mismatches on 132 cases.
- Flip test (`flips_sig.py`, exhaustive): all 6 proves break at one flip, and no single flip can undo the refute.
- `gen24.py` rebuilds the file byte for byte.

**Result BY [checked in .obl by my evaluator and by an independent replay; pushed 512a5ba6; run natively by the Framework session: 7 judgments each refused when turned round alone, check_indep.py 0 mismatches there, gen24.py rebuilds the file byte for byte].**
- Over all 145,152 full runs of the bare frame to depth 2, the things fix "c is there whenever d is" exactly for start items and parts. Every other pair of made things comes in both orders. Rounds order more than the things do.
- With Common_20: what every count and every run shares is the order of parts. A moment shared beyond that is not in the things.
- *Supplied:* the bare frame and the depth limit. The general statements are the Lean proofs named above.

## 7bx. The bill's two open comparings, both settled within the factor 1 (result BZ)

Billy's words: "READ ALL RELEVANT CONTEXT ... THEN DO A FUCKING MASSIVE BREAKTHROUGH ... FORCIBLY USING OBELISK ALGORITHM AND ROOTED IN THE OBELISK PRIMITIVES AND CORE LOGIC", then "Keep attacking it". I read the Framework session's map (audit, section 18) and the latest runs of the other sessions (Ellis 90 to 93, Pusey 370 to 446, Lincoln, Maldacena 276) for a sharp open question in my lane, hard problem 2 (one common implementation). The sharpest is the bill's: is the factor 1 true beyond six answers, that is, does every comparing need no more products (AND gates) than turns? Maldacena's step 276 checked 118 random comparings with 7 or 8 answers and left 2 unsettled (7 answers, 9 turns, degrees 6 and 7). Settling them decides something either way: a circuit within the turns is more evidence; a proof that none exists would be a countermodel.

**The core identity.** A turn T(s, t) = t + B(s, t)·s is a transvection, so B(T(s, t), q) = B(t, q) + B(s, t)·B(s, q): each turn adds one product of two smaller readings. Checked on every node pair of all 120 stored comparings, every x: 0 failures. Neither plain expansion by it nor a circuit read straight off the turns stays within the turns in general (59 and 60 of the 120); the two open comparings are the worst by both (24 and 25; 18 and 24 products).

**The cut.** For a 7-input f and a hyperplane ℓ with a direction a off it: f = f₀ ⊕ ℓ·D, where f₀ is f on {ℓ = 0} and D is the difference f(y) + f(y + a) there, both 6-input functions. So products(f) ≤ 1 + products(f₀) + products(D).
- *Leaf turns give cuts.* A turn with one fixed input and the other a bare x is affine on each half of λ = B(s, x): on λ = 0 it is its fixed input (or x), on λ = 1 that plus s. Then f₀ is the reading of a comparing with one turn fewer.

**Comparing (2762, 14), degree 7: 8 products for 9 turns.** Its leaf turn T(x, 95) gives the half B(x, 95) = 0, which is answer hyperplane 121. There the node is the constant 95, the reading is that of the 8-turn comparing with T(x, 95) replaced by 95, and on the half it is a quadratic of rank 2: one product. D takes 6. So the whole takes 1 + 1 + 6 = 8. The cut itself is checked exactly by `cut_check.py`.

**Comparing (2761, 25), degree 6: 9 products for 9 turns.** It needs at least 5 (degree). Over all 8,128 cuts the best degrees are (4, 5), on hyperplanes 100 and 109. On 109, f₀ takes 4 and, for the direction a = 24, D takes 4 (found by a scan of all 64 directions). So the whole takes 1 + 4 + 4 = 9. On the way: 11 and 10 products were found first (with D of 6 and 5).

**How the searches were made to finish.** A gate (A + c₁)(B + c₂) = AB + c₂A + c₁B + c₁c₂ differs from AB only by affine terms, which later gates and the output absorb. So every gate input may have constant 0 (sound). With this, one 6-input search went from 45 s to 6 s; the 8-product circuit for (2762, 14) was found from scratch in 5 minutes; and the 4-gate D for (2761, 25) came at once, where the earlier runs had timed out. Direct 9-gate searches on the whole 7-input function (generic, and with fixed gates from the comparing's own turn coefficients λ₂λ₃, λ₄·B(126, x), μλ₁) ran 1 to 2.6 hours without an answer, and a container restart lost them; none was needed in the end.

**Checks.**
- `verify_bill.py`, with no solver: for each comparing it rebuilds the reading from the two stored trees, projects it onto the answers as Maldacena's code does, matches the stored truth table, and runs the circuit on every input. Both pass: 8 ≤ 9 and 9 ≤ 9.
- `Common_23_Bill.obl`, from `gen25.py` (no solver): one model "Bill", 256 cases (each comparing's 128 answer patterns), 7 judgments: the circuit equals the reading on every pattern, with controls. My evaluator: all 7 hold. It also caught a reserved word in my first draft (`read` as a read name), now `value`. Flip test: the main judgment breaks at one flip, and no single flip can undo the 6 refutes.

**Result BZ [checked by evaluation on every input, by a solver-free checker that rebuilds each comparing from its trees, and in .obl by my evaluator; pushed 596dc184 in `joint-bill/`; rechecked and run natively by the Framework session: verify_bill.py and cut_check.py rerun to their logs, gen25.py rebuilds the file byte for byte, 7 judgments each refused when turned round alone; passed to the Maldacena session].**
- Both comparings that step 276 left open are within the factor 1: (2762, 14) with 8 products for 9 turns, and (2761, 25) with 9 for 9. So all 120 of step 276's comparings, with 7 or 8 answers, are within the factor 1.
- The circuits come from cuts. For (2762, 14) the cut is the comparing's own leaf turn, where that turn becomes a constant and the rest collapses to one product.
- *Not shown:* the factor 1 in general. The cut gives 1 + products(f₀) + products(D), and a general proof would need D's cost bounded by the turns it uses. The last case is tight (9 = 9), so a countermodel, if one exists, is not far.

## 8. Corrections to the earlier reports

**Correction (version 57): main-pair restarts lost work.** The search is stopped at each 2-hour limit and restarted. A restart skipped only the parts that had finished, so a part still running started again from zero. Parts that need more than 2 hours (for example parts 88, 106 and 107 of d4⁴d8²d10) could never finish, and the rate fell to about 2 to 5 parts per 2 hours. Fix: each unfinished part of modulus 400 now runs as 10 pieces of modulus 4000 (part i is pieces i + 400t, t = 0 to 9, because the visiting order of the dimension-3 classes is fixed). Each piece leaves its own done file. Check: part 76 run as 10 pieces gives the same 7 classes, the same 537,477,120 labelled codes and the same code lines as the original run. At the switch: d6⁴e7² 109 of 400 parts, 0 classes; d4⁴d8²d10 105 of 400 parts, 61 classes, 10,850,319,360 labelled codes. The final count must read main2 (whole parts) and main3 (pieces) together.

**Correction (version 52): run time of the main pair.** In version 51 I said the main-pair lists would take "roughly 6 hours of machine time". That guess came from how many top-level branches had been visited after 7 minutes, assuming all branches cost the same. They do not: four branches each ran more than 2 hours without finishing. The random-probe estimate in section 7ax gives about 115 CPU-hours or more.

**Correction (version 49): an echelon routine.** The whole-number echelon routine used in section 7af (`cong.py`) could break the echelon form when it combined rows. Rerun with a corrected routine (`hnf.py`), section 7af's results are unchanged. The bug was found in section 7av, where it had produced an impossible rank.

**Correction (version 48): two C programs did not test the all-ones class.** `enum.c` and `enum3.c` built every glue code around the all-ones class g₁, but never checked that g₁ itself passes the weight tests. The Python classifier did check this. For d4⁴ d6 d8² d10 (section 7as) and d4⁵ d8² d10 (section 7at), g₁ fails, so every "code" listed or sampled for them was invalid: 2,550,528 listed, 6 sampled. Neither pattern has any code (section 7au). Every other pattern searched passes the g₁ test, so all other lists stand, including all 12-, 14- and 16-dimensional ones except d4⁴ d6 d8² d10. The programs now check g₁ first. The conclusions about pairs stand or are strengthened: the 16-dimensional 1/8 pair is still ruled out (now by no code), and the 18-dimensional pair is now ruled out.

**Correction (version 41): two `.obl` files did not parse.** `Bucket_2_Parts.obl` (section 7al) and `Bucket_4_Parts.obl` (section 7am) named a read `model`. `model` is one of the 32 reserved words of `obelisk-lang`, so the real parser rejects both files and decides no judgment. My own evaluator did not know the reserved words and reported "all hold". The other session's recheck found it. Fix: the read is renamed `checked` in both files, and my evaluator now rejects any reserved word used as a read name. I scanned all 54 of my `.obl` files with the reserved list, and no other file is affected. The proofs in sections 7al and 7am do not change. Only the two `.obl` summaries were wrong.


| Earlier claim | Now |
|---|---|
| A small push one way is safe | Only for a free field |
| Ghost parity and the sign of real gravity exclude each other | True for the stretch wave. The graviton itself can have the right sign in de Sitter space |
| 1/λ² = 5 ln(Q²/Λ²) | In the units used here, divide by 16π² |
| A scale that the theory makes by itself might be safe | Not if gravity is attractive (section 4) |
| The length of the vacuum is φψ alone (a working step today) | The scalars count too. One vacuum broke my first formula, and that led to the full one |
| The rival of the closed string is allowed up to ε = 1.1 (version 3) | That was up to level 10. For all levels the limit is 1, and it was already known |
| An endless tower escapes the "falls too fast" theorem (version 2 of this document) | It does not. The escape is in the angle, and it needs spins without limit (section 7b) |
| Attraction leaves these fields with no protection (version 1 of this document) | It has its own: the ghost is overall size, which gravity's constraints can hide |

## 9. What a physicist should check, most important first

1. **The identity M² = −q/(6φ²)**, and that ψ is fixed by the total coefficient of R (section 4). `identity.py` is short.
2. **Is it right to ask that ghost parity leaves the vacuum unchanged?** For q < 0 the theorem uses this. The 26 small models do not, but they are small.
3. **The family.** Is "everything built from the free energy and the interaction" what a real laboratory can do?
4. **The dilemma for the 36 fields** (section 7a, part B). It is short, and it concerns a published claim.
5. **The one-loop decay number**, K = π/√3 + 2π²/9 − 4 (`decay.py`).
6. **The step from finite systems to a field.** None of the Lean theorems covers it.

## 10. The question to put to Turok's group

Their theory should make its own scale at low energy. They expect the average of (∂ϕ)² to become nonzero, and early lattice work supports this [source: arXiv:2607.00096].

In their field, φψ is □ϕ/λ + (∂ϕ)², up to a factor. The first part averages to zero. So **the sign of ⟨(∂ϕ)²⟩ decides which side the vacuum falls on** [argued, averages only]:

- **positive** (more change in time than in space): ghost parity can survive, and gravity repels;
- **negative** (more change in space than in time): gravity attracts, and ghost parity is lost.

A lattice calculation can measure this. The hard part is to subtract the infinite background correctly.

## 11. What is not covered

- Strong coupling, beyond the averages in section 10.
- Fields with infinitely many states. The scripts use a few quanta, or the lowest orders.
- Ghosts that no detector can tell from gravitons. The one-way rule fails there from five waves on [argued], but that does not settle it.
- The spin-1 part of the ghost, beyond the free wave.
- Bateman, Anderson, Herzog and Turok announce a paper on this exact limit of gravity. I did not find it, so I could not compare.
- Parts of this may be known. I searched the recent papers on ghost parity, but I did not do a full literature review.

## 12. Files and how to rerun

| Folder | Content |
|---|---|
| `lean/` | 21 files that build on each other: `GhostParity`, `PushLink`, `OneWay`, `Constraint`, `Resolved`, `Vacuum`, `Complement`, `Tower`, `Rigid`, `Space`, `Matter`, `SignLaw`, `TurnLift`, `Size24`, `Size16`, `Maxwell`, `BitMaxwell`, `CarryBound`, `CellCarry`, `SizeInput`, `Hide`. 162 theorems, no `sorry`, only Lean's three standard axioms. Also `GhostModel` (16 theorems on single cells) and a control file |
| `1-cells/` to `56-dfs/` | the scripts, their outputs and the `.obl` runs, in the order of the work |

- **Scripts:** `python3 rerun.py` runs them all in about 3 minutes and reports each result. It needs `numpy`, `scipy`, `sympy` and `mpmath`.
- **The `.obl` files were rechecked by another session** on `obelisk-lang`, the record's evaluator (December 26). All judgments in all 12 original files hold there, and a planted false fermion sign was rejected. It found two faults of form, now fixed here: two files held more than one `model`, and one used the reserved word `cancel` as a column name. Where this document says that I ran only my own evaluator, this recheck now adds the second one.
- **The first 13 Lean files, and then `SignLaw` and `TurnLift`, were compiled again by another session** (December 26), with no failures. The four `Sign` files pass there on `obelisk-lang`. `Size24`, `Size16`, `Maxwell`, `BitMaxwell`, `CarryBound`, `CellCarry`, `SizeInput`, `Hide` and their `.obl` files passed the same recheck, and so did every `.obl` file up to `Codes_1_Swap.obl`. `Lift_1_Levels.obl` passed it too. `Search_1_Pairs.obl` passed it too. `Build_1_Pair48.obl` passed it too. `Glue_1_Parts.obl`, `Match_1_Pair48.obl` and `Stage2_1_Pair48.obl` passed it too. `Explain_1_Stage2.obl` passed it too. `Ten_1_Cells.obl` passed it too. `Block_1_Tests.obl` passed it too. `Swap_1_Rule.obl` passed it too. `Next_1_Level.obl` passed it too. `Trule_1_Steps.obl` passed it too. `Place_1_Rule.obl` passed it too. `Bucket_1_Parts.obl` passed it too. `Bucket_2_Parts.obl` and `Bucket_4_Parts.obl` first **failed** it: they used the reserved word `model` as a read name (section 8). The fixed versions and `Bucket_8_Parts.obl` passed it, with every judgment also refused when flipped. `Trule_2_Proof.obl` passed it too. `Trule_3_Full.obl` passed it too. `Pairs_1_Seven.obl` and `Pairs_2_Seven.obl` passed it too. `Pairs_3_Seven.obl` passed it too; its columns stay true (the 16-dimensional 1/8 pair is settled and excluded), though the reason changed (section 8). `Pairs_4_Seven.obl` passed it too. `Main_1_Tests.obl` passed it too. `Orbits_1_Check.obl` and `Dfs_1_Check.obl` passed it too. The Framework session ran `Common_1_Source.obl` on it before any push: all 25 judgments pass, and each flip is refused.
- **Lean:** Lean 4.36.0 and Mathlib v4.36.0. Compile the twenty-one files in the order above.
- **Checks done:** `leanchecker` accepts all twenty-one files. `nanoda`, a separate checker, accepts the main theorems of each.
