# Review log

Agent-written. Five referees read this atlas on 1 January 2027, twelve more read its papers after that, and another one read all its pages on 2 January. **All of them are AI agents of the same family as the author, each with a context of its own. They are not human experts.** Their reports found real faults. This page lists what they found and what was done. No human expert has reviewed anything here yet.

Three of the raw reports are here in full: those of the [sixteenth](reviews/referee-16.md), the [seventeenth](reviews/critic-17.md) and the [eighteenth](reviews/referee-18.md) reader. The earlier ones came as messages, and only what this page says about them was kept.

State: *fixed*, *fixed in part*, or *open*. A fixed point names the place.

## A. The proofs in RESULTS.md

The referee tried to break every proof, wrote its own exact programs, and confirmed the core of each one.

| # | Found | Done |
|---|---|---|
| A1 | Theorems 6 and 7 did not say that the start must generate the family. Without that they are false | fixed: both now begin with it |
| A2 | The refutation line of Theorem 5 was false: six pairs of four points swing for ever | fixed. It also led to a sharper theorem: the shares become equal from every start exactly for *mixing* families (Lemma 3, Theorem 5) |
| A3 | Proposition 9 rested on a machine count | fixed: the group and its presentation are now derived by hand |
| A4 | Theorem 2, "enough to decide it", left out the values after every single move | fixed |
| A5 | Older sources were missing | fixed: [CF69, DR95], [HH92], [MCL69], [KN74], and the remark on the signs in [ABS64]. Two works that the referee named are not in the index that we used. We name them and say so |
| A6 | Theorem 4: the constant of the warm-up holds only after every meaning is present | fixed |
| A7 | Theorem 7: the shape of a past was not defined | fixed |
| A8 | Theorem 5: the example with three meanings had no argument | fixed, and proved in Lean for all rounds |
| A9 | Theorem 1: "every run" did not fit Definition 6 | fixed |
| A10 | Theorem 6: the polygon must lie in the open simplex, and the walk begins near the equal point | fixed |
| A11 | Proposition 8: independence of the labels was asserted and not shown to be needed | fixed, with an example |
| A12 | Theorem 12: what "other" means, and why one orientation is one order | fixed, and proved in Lean |
| A13 | The word *run* | fixed |
| A14 | Mixing has a simpler form: every other pair lies in four members that are pairwise other | fixed: it is now the definition, and Lemma 2 takes a few lines |

Found by the author while correcting: in Proposition 13 the observation must cover the first acts only, or it would show the shares.

## F. A second look at the newest proofs

After edition 10 a sixth AI referee attacked the statements that were new in it, and compared each Lean theorem with the words. It checked Lemma 3 by program on every closed family in dimensions 2, 4 and, up to isometry, 6.

| # | Found | Done |
|---|---|---|
| F1 | **False:** Proposition 13 (b) for O4. Inside a round the order is free, so the shares need not converge act by act. From the start with five things, one meaning that goes first reaches 83 %, 99.4 % and 99.9997 % inside rounds three to five | fixed, tested, and listed under *Corrections* in RESULTS.md |
| F2 | **False as defined:** Theorem 7. A shape must leave out the order of the two makers | fixed, and listed there |
| F3 | Proposition 13: the run must have n acts, the list of answers must not be empty, the past must be that of the first n things, and the pair for O3 must stand at the n-th act | fixed |
| F4 | Theorem 5: "the shares converge" must say *after round t* | fixed |
| F5 | Lemma 3 (a), one step about the neighbours of d; (b), classes are not vectors | fixed: the classes now live in a quotient space |
| F6 | Definition 5: an example needs an odd number of points | fixed |
| F7 | Six Lean theorems assume or leave out more than the page said | fixed: each limit is named next to the theorem |

## G. The note on fermionic Gaussian states

The numbers in this table are those of that day. Since then Theorem 2 is Proposition 4, and Theorems 3 and 4 are Theorems 5 and 6.

A seventh AI referee read `GAUSSIAN.md` line by line, and tested it with its own program: 74 Gaussian states with up to six modes against the definition by four copies, 59 Slater determinants, and both expansions. **It found all four theorems correct as written.** It had no access to the web, and did not check the literature.

| # | Found | Done |
|---|---|---|
| G1 | The height of the pass was quoted, and depended on a list that we had not checked. It can be proved directly | fixed: it is now Theorem 3 (b), with the proof of the referee |
| G2 | The proof of Theorem 4 (a) can be three lines long, if the first formula of the source is derived too | fixed: Theorem 1 now has that formula, with a proof, and Theorem 4 (a) uses it |
| G3 | Definition 1 asked Wick's rule only of A and B | fixed: of all modes |
| G4 | The note did not say that the sign needs a Gaussian state, and that *built from pairs* is not a product of pairs | fixed: two warnings after Theorem 2 |
| G5 | The constant of the known inequality stood on the wrong side | fixed |
| G6 | Near pure modes the quoted Proposition D′ says less than we wrote | fixed |
| G7 | Claims of the collection were missing: one party with one mode, and rank two | fixed: both are named, with the state of their proofs |
| G8 | Credit: [LZO24] treats all Majorana covariances; (2) and (3) are steps of Lemma F; paper 03 has an ordered chart too; what [CN26] asked | fixed |
| G9 | "Every statement has an exact test" said too much | fixed: it says what is not tested |
| G10 | That the second vector is Gaussian was asserted | fixed: one line of proof |
| G11 | The two ways that fail had no examples | fixed, and tested |
| G12 | The lower bound of Theorem 3 needed a list of 71 coefficients. The AI agent that wrote the Lean proofs found one identity with six terms instead | the note now uses it |

### The second reading: Theorems 1 to 7 with any number of modes

An eighth AI referee read the new version, derived every step again, and tested it with its own program: 144 states against the definition, 88,538 covariances for the lower bound, 126,564 matrices for the upper bound, and exact fractions in more than 30,000 cases. **It found no hole in the proofs of Theorems 1, 2 and 3.** It had no access to the web. Two sentences outside the theorems were wrong.

| # | Found | Done |
|---|---|---|
| G13 | **A wrong credit.** The identity for the lower bound of Theorem 5 is in paper 03 already, in another grouping. The note called it new | fixed in the note, in the table of what was known, and in the changelog |
| G14 | **A wrong sentence.** "Only three facts about y were used": for complex matrices the proof needs absolute values and real parts | fixed: it is now Theorem 7, with a proof for complex matrices |
| G15 | The note said that a wider sector fails "in numerical examples". One rotation of the plane shows it, and that the angle is the best one | fixed: part of Theorem 7, with the example |
| G16 | Theorem 3 (b): the pairs of conjugate blocks exist only for a suitable basis | fixed: the basis is chosen first |
| G17 | Theorem 2 (b): the change of basis must be real | the new proof works with real spaces throughout |
| G18 | "Gaussian state" must be "pure Gaussian state", and "largest exactly for k copies" left out two conditions | fixed |
| G19 | The two terms of the Rényi reflected entropy and of the mutual information belong to different states | fixed: both are named |
| G20 | The classical bound that was cited is for normal coefficients | no longer needed: the new proof does not use it |
| G21 | One letter for two things, twice | fixed |
| G22 | Figure 1: the numbers below the panels were roots of the sides of (2) | the figure is new, and its numbers are those of the text |
| G23 | The literature search did not ask for a largest value | fixed: searched, and nothing found. [IN25] asks for it among three qubits |
| G24 | Credits for the value of the W state and for the doubled state were missing | fixed, after a look at the source |
| G25 | Theorem 6 covers all pure Gaussian states, not only those with a fixed number of particles | added as part (b), with a proof and an exact test |

After that reading Theorem 2 got its short proof and its sharp form, and Theorems 6 and 7 got new parts.

### The third reading: the sharp form

A ninth AI referee read that version, derived every step again, and tested each inequality on its own with a new program: 88,526 random covariances and states for (1) to (6), 5,347 of them again in exact fractions, 49,650 large states, 121,844 triples of matrices for (14), and 320,000 cases for Theorem 7. The result: **no hole in the proofs of Theorems 1, 2, 3, 5, 6 and 7 and of Proposition 4.** The referee found four errors outside the proofs, and smaller points:

| No. | What was wrong | What was done |
|---|---|---|
| G26 | **An inverted number.** In the converse of Theorem 3 (b) each copy gave 81/125. The quotient (1) is 125/81 there | fixed |
| G27 | **A wrong sentence** under Figure 1: the three points are not the eigenvalues of −iΓ, which has six. They are those of its half for particles | fixed. The caption also says now that the means are of squared absolute values, and why its q is the root of the q in (1) |
| G28 | **Too much claimed for Lean.** For part (c) of Theorem 2 Lean has another family of states, and only for one size | fixed, in the note and on the page |
| G29 | **Credit.** The deep pass had proved more of Theorem 2 than we said: the value 0 for every state built from pairs, and the sign in one more case | fixed in the abstract and in the table |
| G30 | Theorem 7 needs an orthogonal split. Two matrices in the proof must be invertible and two positive, and it did not say why they are | fixed |
| G31 | Theorem 6 (c), equality: a division by a number that was not shown to be different from 0 | fixed |
| G32 | The note called a number open that its own formula (9) settles: the largest value if one party is maximally mixed | now Proposition 4 (b), with the proof of the referee, a climb by a second program, and an exact test |
| G33 | The second open question has an answer for a fixed number of particles, by a theorem of Lin | answered in another way, for every pure Gaussian state: Theorem 8 |
| G34 | Three letters stood for two things in one proof, and one sentence was garbled | fixed |

The referee did not compile the Lean files, and did not check the outside literature, Figure 2, or the programs of this atlas.

### The fourth reading: the sum from above, and small values

A tenth AI referee read Theorem 2 (d) and Theorem 8, derived every step again, and tested them with its own programs: 121,722 states for each step of Theorem 2 (d), 39,431 for each step of Theorem 8, 1,116 more with 60 or 90 digits, and climbs for the best numbers. Its $GM_2$ agreed with the contraction of the state vector for 54 states. **It found no hole in the proofs.** It found one false sentence, and limits that the note did not name.

| No. | What was wrong | What was done |
|---|---|---|
| G35 | **A false sentence.** Small $GM_2$ was said to mean "a state in which only pairs of parties are entangled". The state in the centre of Theorem 5 is built from pairs, and it is a GHZ state in another basis | fixed |
| G36 | "Two AI agents derived every step again" was not true of the two new results | fixed: the note says who read what |
| G37 | Theorem 8 (a) is empty unless $GM_2$ is below $6.8\cdot10^{-5}$, and the note did not say so. A critical ring has 0.085 | fixed: a paragraph on what the theorem does not say. The ring is now in section 3 and in Figure 3, with its limit from field theory |
| G38 | Parts (a) and (b) use different norms, so they are no equivalence for large systems | fixed, with the example of the referee, which we tested again |
| G39 | Four steps were not spelled out: one use of Cauchy and Schwarz, the formula of a mean, two equal norms, and that each such matrix is the covariance of a state | fixed |
| G40 | "At most 3.05" named no norm, and the note's own family of states goes beyond it in one norm | fixed: the numbers of the referee's climbs for each norm, and which states are left out |
| G41 | "For free fermions it is these" said too much | fixed: the sum gives the size, up to a factor |
| G42 | No way was named that would refute (d), and the heading of the section and the list of searches left it out | fixed. We searched again, and looked into three works |
| G43 | Part (c) can say more: 4 is the smallest exponent for which (a) can hold | added, with a shorter proof that came out when we checked it. It also shows that no number below 0.89 will do in (a) |

The referee did not check the proofs of the other theorems, the Lean files, the figures, the programs of this atlas, or the outside literature.

### Found by our own search, after atlas 15

| No. | What was wrong | What was done |
|---|---|---|
| G44 | **Credit.** The note said that it had found nothing like Theorem 6 in the literature. The formula for Z in its part (a) is a case of a formula of Gass and Levin of 23 December 2026, for permuted copies in three regions and a fixed number of particles | fixed: in the theorem, in the table and in the references. An exact test compares the two determinants |

### The fifth reading: one identity behind the bounds

An eleventh AI referee read what was new in version 17: Theorem 1 (b) and (c), the new proof of Theorem 2, formula (6), Theorem 5 (c), the numbers in Theorem 8, and Theorem 9. It derived every step again and tested it with its own programs: 4,000 states against the state vector, with up to five modes; every displayed step in exact numbers on six states; 15,949 states for the inequalities; and about 3,700 climbs for the best numbers. **It found no hole in the proofs and no wrong number.** It found a false caption and three sentences that said too much. And it found a shorter form of the theorems.

| No. | What was wrong | What was done |
|---|---|---|
| G45 | The first page said that agents had tested the proofs. None had read the new ones. This is G36 again | fixed: the first page says who read what, and what nobody has read |
| G46 | **A false caption.** Under Figure 1 the steps to the dot were "the correlations of this party with the other two", and all 0 for the state on the left. In that state B and C are maximally entangled. What is 0 are the correlation coefficients of the three random numbers | fixed |
| G47 | "Correlated only through the third party" is the usual phrase for independence when the third number is known, and that is false. And "it is these" said too much, as in G41 | fixed: the text gives the covariance and no more |
| G48 | "Three copies of the state are enough for an upper bound" promised too much. The bound is infinite in every state with the largest $GM_2$, and it grows on the critical ring | fixed, with the numbers |
| G49 | The proof that 9/2 and 9/32 are the best numbers was not finished: a condition was missing, and the states | fixed |
| G50 | Smaller points: a difference that only almost halves, a limit without a proof, letters with two meanings, four steps without a reason in the proof of Theorem 9 | fixed. The limit of $\Sigma$ for the critical ring is $36\,\zeta(3)/\pi^4$, by a computation of the referee that we did again |
| G51 | **A shorter form.** The Pauli matrices are not needed. Both quantities come from one determinant of a real matrix, with one row for each Majorana operator | the note now has this form. We found a shorter derivation, and the formulas $Z^2=\det(1-\tfrac12\mathcal S^2)$ and $p_3^4=\det(1-\tfrac34\mathcal S^2)$ |
| G52 | **A better number** in Theorem 2 (d): 0.3016 in place of 0.3246 | added, with the proof. By a longer way the referee gets 0.2865; that is not in the note |
| G53 | The last part of Theorem 8 can say more: no number below 2.37 will do in the norm with exponent 4 | added, with the proof |

The referee did not check the outside literature, the Lean files or the programs that draw.

### The sixth reading: one party maximally mixed

A twelfth AI referee read only Proposition 4 (c), which settles a question that the deep pass had left open. It tested every step in exact fractions on 431 states with up to seven modes, the bound against the definition on 46,945 states, and both on 9.5 million random pairs of matrices and in about 5,400 descents. **Its verdict: part (c) is proved, and one quarter is the best number.**

| No. | What was wrong | What was done |
|---|---|---|
| G54 | One step had no reason: why a number does not grow when two matrices grow | fixed, and shorter: independent noise never makes a mutual information larger |
| G55 | **Credit.** "If P and W commute" makes no sense, for they act on different parties: it must be $Y^TY$ and $W$. And the text said of a second lane that it had expected one quarter, without a source | fixed. What we say about those two lanes is from the deep pass, and the text says so |
| G56 | Letters with two meanings in one proof, inverses that were not shown to exist, a lost file name, and no word on whether we had searched the literature for (c) | fixed |
| G57 | The referee found more. With $x=P-P^2$ also $GM_2\ge\tfrac12\operatorname{Tr}\log\tfrac{2-x}{2-2x}\ge\tfrac14\operatorname{Tr}x+\tfrac3{16}\operatorname{Tr}x^2$, and both numbers are the best ones | not in the note: the proof is longer, and nobody else has read it. It held in all tests. One short consequence is in section 6: the number 32/3 of another lane becomes 16/3 |

After these two readings the proofs of Theorem 1 (b), Theorem 2, Proposition 4 (c) and Theorem 9 were written again in the shorter form.

### The audit of the deep pass: Theorems 1 to 3

This reading is not ours. The main session of the deep pass asked an auditor of its own to check version 14 of the note (`candidates-20270101/audit-X6`, version 122 of the deep pass). It derived every step of Theorems 1, 2 and 3 again by hand. It compared the formula with state vectors on 87 states with up to eight modes, tested each step on thousands of covariances, and searched for counterexamples by climbing, with end points at 50 and 60 digits. And it built the Lean files from scratch: 14 files without an error, and 138 theorems with the three standard axioms only. **Its result: 12 findings say "confirmed", three are low, and none is higher.** The deep pass now lists its Conjectures E and E* as theorems of this atlas. Both sessions are AI agents of the same family, and the auditor had read our proofs. So this is a second check, and not an independent discovery.

| No. | What was wrong | What was done |
|---|---|---|
| G58 | X6-10: in Lean the upper bound is for the number of modes of the first party. The note says: of the smallest one. That step uses the symmetry of the parties, which is on paper | fixed: in the note, beside the theorem, and in the Lean file |
| G59 | X6-11: two old labels in the Lean files. `one_party_mixed` is the sign in Proposition 4 and not its bound, and "Theorem 6 (c)" is part (d) now | fixed |
| G60 | X6-12: the first page did not say that only one of the two agents had read the sharp form of Theorem 2. This is G36 and G45 again | fixed: the first page points to this log, which says who read which version |

The audit knew version 14. So it does not cover the short proofs of version 17, Proposition 4 (c), Theorem 5 (c), Theorem 9 and Theorem 10.

### The seventh reading: the short proofs, in their new form

A thirteenth AI referee read version 17 as it stood after the two readings above: the first page, Theorem 1 (b) and (c), Theorem 2, Proposition 4 (c), Theorem 8 (b) and (c), and Theorem 9. It derived each step before it opened any file of this atlas. Then it tested them with its own programs: 23 states with 2 to 7 modes from the state vector, 48 covariances in exact fractions, 28,620 states with up to 30 modes and 196,380 with one party maximally mixed for the inequalities, the critical ring with up to 576 modes, and about 15,800 climbs. **Its verdict: each of these statements and proofs is correct.** It then looked at the newer text with Theorem 10, and found the one serious fault of this reading there.

| No. | What was wrong | What was done |
|---|---|---|
| G61 | **A false sentence.** The first page said of "the Rényi-2 multi-entropy" that it is at least one half of the sum of the entropies, for any number of parties. Theorem 10 is about a contraction with the signs of fermions. For the multi-entropy of [GKS22], without signs, the sentence is false for every $q\ge4$. The referee gives a state: four single modes, and the sum of all basis states of even parity. It has $\tfrac74\log2$, and one half of the sum is $2\log2$ | fixed: on the first page, in the theorem, and on the papers page. Section 8 says why the signs are needed, with this state and a second one. Both are in the exact tests |
| G62 | **A better number** in Theorem 2 (d): 0.2729 in place of 0.3016. No number below 0.26602 is possible | added, with the proof of the referee. We derived it again and tested each step on 4,000 states |
| G63 | **A better number** in Theorem 8 (b): 0.41 in place of 0.61 | added, with the proof of the referee, derived and tested again |
| G64 | "Climbs from random states ended at the same number." Many of its climbs ended at about one quarter | fixed: the text says where they ended |
| G65 | $2^{5/4}$ is 2.378, and the text said 2.37 | fixed |
| G66 | The list of the tests that run in double precision was too short | fixed |
| G67 | Two conditions were missing: the intervals on the ring have fixed proportions, and Proposition 4 (b) answers a question only if the two other parties have enough modes | fixed |
| G68 | Two sentences with an unclear word: whose faults the agents looked for, and "all values are known" | fixed |
| G69 | The warning about states that are not Gaussian can be stronger: a climb found $GM_2=-0.137$ | the text has a state with a closed form now, with $-0.134$ |

The referee did not check the outside literature, the history, the Lean files, Theorems 1 (a), 3, 5 (a) and (b), 6, 7 and 8 (a), or the proof of Theorem 10.

### The eighth reading: any number of parties

A fourteenth AI referee read Definition 3, Theorem 10, the first page and sections 9 to 11. It derived every step of Theorem 10 again. Then it compared Definition 3 with the formulas, with all signs, on 42 states with up to six modes and up to five parties, tested the bounds on about 93,000 states and the case of equality on 160. **Its verdict: Theorem 10 is right for the quantity of Definition 3.**

| No. | What was wrong | What was done |
|---|---|---|
| G70 | The false sentence of G61, on the first page and in "Would be refuted by". This referee found it too, before it saw the repaired text | fixed in version 18 |
| G71 | "What it says" read as if Theorem 10 made a known result sharper. The known result is about spins, another quantity, and only for the Rényi index 2 | fixed. What holds with the signs is Proposition 11 now |
| G72 | Section 9 did not say that the ordinary contraction fails for four and more parties, and called the contraction with signs something that the note does not treat | fixed |
| G73 | "Proved in Lean from Theorem 1 (a) on" is not so for Theorem 10. There Lean starts at the determinant in (27) | fixed |
| G74 | **Credit.** A determinant for signed permutations of copies is in [GL26], for three regions | fixed in the table and in the text |
| G75 | Definition 3 gave no reason for the signs, and said without a proof that all parties are alike | fixed, with the proofs of the referee: the signs are the only ones that give the ordinary entropy for two parties |
| G76 | Small points: each pair counted once, an unclear vacuum, a matrix that "turns" another one, the caption of Figure 4, blocks that depend on the basis | fixed |
| G77 | **A shorter proof** of (27), without Slater determinants | the note has it now |
| G78 | **New.** If two parties are merged, the multi-entropy with signs never grows, for every pure state of fixed parity | Proposition 11, with the proof of the referee. We derived it again, and tested it on 78 mergers of states that are not Gaussian |
| G79 | **New.** An upper bound by the sum of the entropies, the best number in the lower bound, and for four parties a determinant without copies | Theorem 10 (e), Theorem 10 (b), and *Four parties* in section 8 |

The referee did not check the literature, the Lean build, the figures, or Theorems 3 to 9.

### Found by our own search, in version 19

| No. | What was wrong | What was done |
|---|---|---|
| G80 | **Credit.** What the note calls "built from pairs" was classified on 16 December 2026: these are the pure Gaussian states that a network of two-party sources can make (Witczak-Krempa). And on 23 November 2026 Gaudin and Berthière proved for a fixed number of particles that the Markov gap is zero exactly if the same three products vanish | fixed: on the first page, in Theorem 2, in section 8 and in the table. So $GM_2>0$ has a meaning that can be checked: a source that all three parties share is needed |

### The ninth reading: the newest proofs

A fifteenth AI referee read version 19 of the note: Theorem 2 (d), Theorem 8 (b), all of section 8 and the first page. It derived every step again. Then it tested them with its own programs: each inequality of Theorem 2 (d) on thousands of random states, 4,753 climbs for the best number there, 69,542 pairs of states for Theorem 8 (b), about 180 states that are not Gaussian for Proposition 11, and all 256 choices of signs for three parties. **All four proofs are right.** It found one false sentence, nine smaller points, and two better results.

| No. | What was wrong | What was done |
|---|---|---|
| G81 | **A false sentence.** The note said that the trace of the three products of correlations is $\tfrac2{3\pi}$ times the Chern number of an insulator. In every finite sample the whole trace is 0, for the edge cancels the rest. The sentence is right for the infinite plane | fixed in section 3, with the reason. We looked at a lattice of 24 by 24 sites: the whole trace is 0, and a disk of radius 10 gives 0.212207, which is $\tfrac2{3\pi}$. The test file checks in exact numbers that the whole trace is 0 |
| G82 | "Without the signs this is the multi-entropy of [GKS22]." Not so if one drops only the signs of the matrices, for the operator still exchanges fermions | fixed: with no signs at all |
| G83 | That the signs change nothing for three parties was said for every state, and shown for Gaussian states | it holds for every state of fixed parity. The proof stands at the end of Proposition 11 |
| G84 | "Only these signs give the ordinary entropy." That they do give it was not shown | fixed, by (29) |
| G85 | Theorem 10 (b): no reason why the example for three parties serves for more | fixed |
| G86 | The proof of Proposition 11 (a) used that all parties are alike. That was shown only up to a sign | fixed: a new order of the copies gives both sides the same sign |
| G87 | A heading said that the positive eigenvalues are more evenly spread. That is not what is proved, and false for most states | the new heading says what is proved |
| G88 | Five letters with two meanings: $C$, $\kappa$, $\Delta$, $m$ and $B$ | fixed |
| G89 | Three sentences on the first page lacked a condition: "pure Gaussian", "after rotations inside the parties", "as states of fermions" | fixed |
| G90 | **A better number** in Theorem 2 (d): 0.2701 in place of 0.2729. So 0.406 in place of 0.41 in Theorem 8 (b) | added, with the proof of the referee. We derived it again, wrote its two cases as one identity, and tested each step on 9,744 states |
| G91 | **New.** In Proposition 11 $Z_q$ is positive, and a merger lowers the multi-entropy by at most $\log2$ for each mode of the smaller party | added, with the proof of the referee, and with states that reach each bound. For spins both are known [ERI26, JUN26], and the note says so |
| G92 | Found by our new test: one of the five states in the old test of Proposition 11 had no fixed parity, so the proposition says nothing about it | fixed. The test checks the parity of its states now |

The referee did not check the cited works, the Lean files, the programs of this atlas, the upper bound in Theorem 10 (b) except by numbers, or whether 0.26602 is the best number in Theorem 2 (d).

### The tenth reading: the two newest proofs

The two results that the ninth reader gave had only been derived again by us. So a sixteenth AI referee was asked to break them: Theorem 2 (d) with its number 0.2701, and both bounds of Proposition 11. It read every step, derived both results in its own way, and wrote its own programs: 97,262 random states and 16,993 climbs for the first, more than 19,000 states that are not Gaussian with three, four and five parties for the second, the numbers with interval arithmetic, and an exact certificate for 0.26602. **Its verdict for both: correct as stated.** It found four points beside the steps of the proofs that were not right or not complete, five places that were hard to check, and a better form of the second proof.

| No. | What was wrong | What was done |
|---|---|---|
| G93 | Section 9 said that in the family of Theorem 2 (c) all steps of the proof of (d) but one are equalities. That is so only for $0<1-4\varepsilon\le\sqrt2-1$ | fixed: the condition stands there. The largest quotient lies in this range |
| G94 | Three sentences took 0.26602 for the largest quotient of the family. It is 0.2660206…, so they were false in the seventh decimal | fixed in sections 3, 6 and 9 |
| G95 | The example that reaches the second bound in Proposition 11 (b) lacked a condition: nothing else may be shared. Our first repair asked this only of the two parties, and the referee showed that this is not enough for four or more | fixed |
| G96 | The number 0.26602 could not be checked on the page, for $GM_2$ of the family was not given | fixed: both formulas stand in the proof |
| G97 | The 20,000 numbers in the proof of (d): nothing said how they were computed, or how much room there is | fixed: the largest one is 0.27006, now computed with 40 digits in the test. The referee found the same with integers and outward rounding |
| G98 | The partial trace for fermions was not defined, and the formulas are false if one takes the ordinary one in a Jordan–Wigner picture with other modes in between: then $\operatorname{Tr}\tau\tau^*$ is 0.55 to 1.17 times $Z_q$. The same holds for the state $\rho_G$ of a group of parties that do not stand side by side | fixed: both are defined. A draft of the report had called this a point of wording, and we had copied that. The referee corrected it |
| G99 | A matrix and a group of parties had the same letter | fixed: the matrix has no name any more |
| G100 | "For every $l$": nothing was said about $l$ beyond the number of negative eigenvalues | fixed |
| G101 | "Built from pairs, with all parties maximally mixed" cannot hold if one party has more modes than the two others together | fixed |
| G102 | That the parity must be fixed was used and not shown to be needed | fixed: an example with one mode stands after the proposition |
| G103 | **A better form of the proof.** The referee wrote the operator in the proof by its Schmidt decomposition. Both bounds and the cases of equality come out at once | added as Proposition 11 (c). It is an exact formula for what merging two parties does. We tested it in exact numbers for three and for four parties. Then we looked for it in the literature: for spins it is known since December 2026 [ERI26], and the note says so |
| G104 | Found by us when we ran all tests with other random numbers. The test of Theorem 2 (d) dropped small eigenvalues before it added them, and the test of Theorem 7 used an angle a little above $\tfrac\pi4$, outside the condition of the theorem, because $\tfrac{29}{70}$ was taken for a number below $\sqrt2-1$. Both passed only because their random numbers are fixed | fixed: all eigenvalues are used, and the angle has an exact test. The full check now runs every test of the note with three sets of random numbers. The theorems were not touched by this |

The referee did not check the cited works, the Lean files, the drawings, Theorems 3 to 7 and 9, or whether 0.2660206… is the best number in Theorem 2 (d).

### The eleventh reading: where it sits, and the cost of a Chern number

An eighteenth AI referee read section 9 before it was published here: Theorem 12, a first version of Theorem 13 (G105 to G115), and then a shorter version with a stronger bound (G116 to G120). It derived every step again, and tested them with its own programs: 3,971 random states for Theorem 12, 2,883 states with exact kernels, 20,000 states and 791 climbs for the small singular values, 40,000 random matrices for (35), and the insulator with 16 to 32 places a side. It also read the passages in six of the cited works. It could not break a theorem, and the faults that it found are in the text around the proofs. What stands on the page now is a third version, which takes its points.

| No. | What was wrong | What was done |
|---|---|---|
| G105 | **A missing credit.** The operator that we called the twist, the proof of its index, and the step with the theorem of Brown, Douglas and Fillmore are in [WIK26], a paper of 16 December 2026. We cited this paper for other things, and had not seen these pages | fixed: the theorem, its proof, *Known before*, the table in section 11 and the first page name it. We read the pages. New here are the formula for $GM_2$ with this operator, the sharp bound, and the lower bound for a Chern number |
| G106 | **Two sentences that do not hold.** That the twists of all insulators with the same Chern number are equal up to a compact operator is false for the number 0. And a compact change need not sit near the meeting point: it can even make $GM_2$ infinite. So the theorem does not show that one model has the least value for all | fixed: the conditions are named, and the text says that this is a reason to expect it and not a proof |
| G107 | The search for the least value did not go over "all changes" of the first orbitals, as we had said. It keeps the symmetry of the three parties and the reflection | fixed: the text says so, and names the chain. The referee searched without these symmetries, from ten random starts, and found the same number |
| G108 | The bound for finite samples was true but weak: it lost a factor 2, and counted one vector only | replaced. The referee's own bound counts all small singular values, each with its own price. It is Proposition 14 (a), with the referee's proof. We derived it again and tested each step |
| G109 | $GM_2$ in the infinite plane is a definition, and all numbers are from finite samples. That the two belong together was not said | added: the paragraph *Large samples*, with the referee's proof |
| G110 | The number that is expected for the Markov gap was missing, and our three insulators were not those with the smallest gap | fixed: the number stands there, and seven insulators were computed. The smallest gap is 13 percent above it, not 15 |
| G111 | [LZO24] has twice the number in its abstract | added |
| G112 | "The conjectured number is not a bound" rests on numbers in double precision | fixed in sections 9 and 11 and on the home page |
| G113 | The index theorem that we cited is for one orbital at each place | fixed: another work is cited, and a proof through a trace covers every $P$ that falls off exponentially. The idea is the referee's. We derived it again and looked at it in numbers |
| G114 | **When the bound is reached.** The referee found a simpler state that reaches it, and proved that there are no others | added as Proposition 14 (b), with the referee's proof in a shorter form. So the bound for a Chern number is never reached |
| G115 | Six points of wording | fixed |
| G116 | **A false sentence** in the second version: that a state whose twist has no singular value below $\tfrac12$ is built from pairs | fixed. We had found it too. An example stands on the page |
| G117 | That the bound for insulators is twice as large for small singular values was true, and did not follow | fixed by the next point |
| G118 | **One statement in place of two.** Count the singular values up to a given size. Then the bound for the kernel and the one for the least singular value are the same theorem, with a shorter proof | done: this is Theorem 13 (a) now. Lean proves it for real matrices of every size |
| G119 | For infinitely many modes a kernel can have an odd dimension, so "each of them twice" was wrong there. And the proof of (35) divided by 0 in a trivial case | fixed |
| G120 | The exact tests of Theorem 13 use states with a fixed number of particles only | said in section 12. The tests in double precision have other states too |

The referee did not check the Lean files, the pictures, the published version of [LZO24], the texts of [ASS94], [BDF77], [KIT06], [BBR13] and [CV14], the square with 40 places a side, or whether an earlier work has a lower bound. It had not seen the third version, in which the parts stand together, and its own two proofs were read by us only.

## B. The mathematics of the pictures

| # | Found | Done |
|---|---|---|
| B1 | "Two worlds that the existing primitives both allow": the primitives are not listed, and more than the primitives is used | fixed: the home page quotes F1 and F2, and each question names what is added first |
| B2 | O4: "the oldest waiting pair goes first" was not the rule that was run, and the word "kept" was typed in | fixed: the rule is stated as it is, and a second program replays every act and counts the breaks. The checks run it on four worlds that break a rule on purpose |
| B3 | O1: "whatever testable rule you add, both worlds pass" is false | fixed: every testable rule that the first world keeps, the second keeps too. Proved in Theorem 1 |
| B4 | Shares: "close to equal, if it looks back" must be "only if". The same shapes ranked otherwise fail | fixed: the title, and a control that shows the failure |
| B5 | O1 and O4: the face leaves things out and the page did not say so | fixed: each pair says what its face leaves out |
| B6 | Algebra: the half twist, "all fourteen faces" and "seven is the least" depend on the signs of the lifts | fixed: the texts say which part holds for every choice |
| B7 | "Equal at each completed level" is true only in the limit | fixed |
| B8 | "Larger and larger groups" is false for some rounds | fixed: "in the end", with lower bounds for rounds 7 and 8 |
| B9 | By lot most pairs never act, so the acts are not the same in all five orders | fixed |
| B10 | "Published" countermodels are not refereed; the square of xy is not free | fixed |
| B11 | A switch for the sign of each lift, and a strip from the contacts 12 and 34 | fixed in version 34: three switches on the cover, and a third strip beside the two others |

## C. The framing

| # | Found | Done |
|---|---|---|
| C1 | In F1 and F2 alone the four facts cannot be stated | fixed: said on the home page and in the first lines of RESULTS.md |
| C2 | "Act" means three things in O1 to O4, so these are results about three theories | fixed: said there, and Proposition 13 gives one class of models in which all four facts have a meaning |
| C3 | Nothing said that agents wrote this or that no expert reviewed it | fixed: first lines of the home page and of RESULTS.md |
| C4 | The rule "less deep partners first" was said to leave a world that breaks it | fixed: it rules out both drawn worlds, and the number of breaks is computed |
| C5 | If the order is not part of a world, the two worlds of O4 are one | fixed: said on the page and in Theorem 4 |
| C6 | The audit says "Among testable progress rules none is weakest", and O1 shows that no testable rule gives progress | open: this is the audit's text, which this atlas quotes and does not change |
| C7 | Words without a definition: C76, grade-only, lane, round | fixed: the panel of each claim explains the special words that it uses, 33 in all, each with its source (`tools/words.json`) |

## D. The pictures as pictures

| # | Found | Done |
|---|---|---|
| D1 | Claims plate: 13 conditions are cut off | fixed: a row is as high as its longest text, and a check compares every card with `dag.json` word for word. The lanes plate had five cut texts as well: fixed |
| D2 | Claims page: a withdrawn premise draws red dashes, and sheets in 3D fade the colours | fixed: crossed out in black and grey, and a sheet is an outline only |
| D3 | Shares: three simulated runs under the heading "equal"; two rules drawn alike; a scale that is not explained | fixed: 1,000 runs with bands, grey because a simulation proves nothing; thick and thin lines; the scale is named |
| D4 | Twins: equal faces were drawn unequal by perspective; stray circles on the plate; no scale in O4 | fixed: parallel projection, plain tubes, a scale, and both numbers |
| D5 | Claims page: too small to read as it opens | fixed: it opens on the plate alone, no word under 11 pixels, with the key in sight and a small map. A check measures it |
| D6 | Reading page: the ring stands for nothing; a wrong word in dark mode; an overlap on the plate | fixed: it opens unrolled, in the order of the table, and the key says that the ring is nothing |
| D7 | The key covers two views of six, and some of its lines are not exact | fixed |
| D8 | Algebra: two of the sixteen cases overlap, and the numbers 2, 4, 6 are not explained on the plate | fixed: a flat map of four by four beside the picture, on the page and on the plate. The rule can be read from it |
| D9 | No figure fits a journal page | fixed: `plates/figure-1` and `figure-2` are 183 mm wide, as SVG and PDF, with letters of about 8 points. No PDF holds a Type 3 font any more: the PDFs use fixed weights of the page font. The A4 papers are set in the same way |
| D10 | Phone and keyboard | fixed: every page fits a screen of 390 by 844 points, and a check measures it. The keyboard was tested before on the pages with a slider, a list or a search |

## H. All pages once more, as a hostile reader

A seventeenth AI agent was asked to read every page of version 29 as a newcomer and as a hostile expert: all pages, all steps of the reading path, all print sheets, in light and dark, on a desktop and on a phone. It compared what the pages say with each other and with their data. It found 44 faults, 14 of them severe. We tried each severe one ourselves, and every one was real. All 14 are repaired in version 32, and the medium and small ones in version 33. It also named what should stay as it is: the line that no human expert has reviewed this, the grid on Premises, the ball in the box, the grid under the join, and the gallery of the small worlds.

| # | Found | Done |
|---|---|---|
| H1 | Worlds promised even shares for acts that the reader picks one by one. That denies Theorem 4 | fixed: the long run is said for complete rounds only. Whoever picks an act reads that the order can lead the shares anywhere |
| H2 | "In rounds the shares tend to equal" stood on five pages. It is true after complete rounds only, and our own section 9 says so | fixed on all pages. On Shares the first and the third picture now say that they show the same rounds, at their ends and inside them. A line between two rounds has no colour any more, and on each walk a ball marks where a round ends |
| H3 | Join said that nobody has a contract for all four. Proposition 13 gives one, in one abstract class of models | fixed: each page names the other |
| H4 | On Quotes a hypothesis stands in the colour of a proof. The colour is the label of one AI reader, and no page said so | fixed: the page, its key and the panel say it. A quote shows the claims that it backs, with the roles of the claims, and the words in it that name something supplied |
| H5 | "Under each claim what it rests on": for 54 of the 69 claims that are no premises the graph draws nothing, and the tool that withdraws a premise passed over them in silence | fixed: these claims have a break line at their foot, in 3D, on the plate and in the key. Each shows the words of its own label that name what it assumes. The tool says what it does not cover |
| H6 | The four answers claimed more checking and more agreement than their countermodels have | fixed: an answer has the ring of its weakest countermodel, and says how many were rechecked. Open claims no longer count as agreeing. The audit says that it rechecked the countermodels for O3, and what it names is not one of the two that carry the answer now. That is a point for the deep pass |
| H7 | One claim of the papers was "Open" and proved at the same time | fixed: "proved in this atlas", with a note that the deep pass still lists it as open |
| H8 | The headline on look-back was denied by the small print beside it | fixed: it speaks of rules that rank acts by their pasts, and the other way stands beside it |
| H9 | The same start gave 25 things on one page and 85 on another: one counts a pair once, the other in both orders | fixed: both pages and Theorem 5 say so. We ran all 202 small worlds in both ways. Each has the same fate, and the check runs them again |
| H10 | "71 + 64 = 7" stood without the rule for the plus | fixed: the sign is ⊕, and the first lines say what the numbers are |
| H11 | The step of the reading path that gives the answer could not be read: letters of 4 pixels | fixed: a close-up of any claim, with what it rests on and what uses it. For the answer it has four columns |
| H12 | "Open" on the home page meant the opposite of its colour | fixed: what is shown not to be forced is "not fixed". "Open" is kept for what nobody has settled |
| H13 | In dark mode the words "black" and "pale" named the wrong marks, and what is least shown was brightest | fixed: the colours are computed anew, so that in both modes a mark that stands out more has more shown. Words for tones turn with the mode, and two tests watch over both |
| H14 | "By lot: equal, but slowly" is not what the runs show, and a simulation had the sign of a proof | fixed: most runs come near to equal as fast as the rounds do, and one in twenty stays far off. Each picture names its range |
| H15 | One result has four statuses and two prices on four pages | fixed: one text says who proved it, for which starts, and on which nine premises. Premises, Claims and Results all show this same text |
| H16 | One colour for "proved for all" and "checked on a list" | fixed: a ball with a cut stands for a result that was computed for a list of cases, on Premises and on Papers, in 3D and on paper. The panel names the list |
| H17 | It is not clear how many primitives there are, and what "register" means | fixed: every key now begins with 14 first words, and the home page quotes the register |
| H18 | The stopped world costs nothing on one page and something on three | fixed: the result on Premises is now called “The table alone does not speak of steps”, and says that Theorem 1 supplies acts first |
| H19 | "Act" has three meanings | fixed: an act makes a new thing, a turn changes a value, a contact exchanges two marks. The list of words says so, and the reading path says where nothing new is made |
| H20 | The home page does not say what Obelisk is | fixed: the home page says what Obelisk is, in the words of its register, and what is plain and what is not |
| H21 | The list of words lacks the main ones | fixed: see H17 |
| H22 | The two faces of O4 were equal because a number was rounded | fixed: both worlds are cut at 94,899 acts, and the face shows the exact number |
| H23 | O3: the fact that was named is not the fact that differs | fixed: the fact is which sign the act has |
| H24 | AI sessions carry the names of scientists | fixed: Lanes, Quotes and the list of words say that such a name is only the name of an AI session |
| H25 | Words of peer review stand where there was none | fixed: “an AI referee names”, and under the verdict stands who “I” is and what “published” means there |
| H26 | The home page counts partial Lean proofs as if some were full | fixed: two numbers, one for statements that Lean checks in full and one for those that it checks in part |
| H27 | "An audit confirmed them" sounds independent | fixed on all pages: the audit had read the proof before it derived it again, and every place says so |
| H28 | Hadamard's inequality stood without its name | fixed: on the page and in the reading path |
| H29 | "Who read whom" says more than the record | fixed: the page is called “Whose work lay in whose past”, and so are the heads of its table |
| H30 | The first picture of Reading rises because it is sorted | fixed: the page opens with the table. In 3D a grey post for each lane takes the place of the filled slope, and the chosen commit has a third of the lanes outside its past |
| H31 | The reading rounds on Claims look like a time axis | fixed: they are called batches, and the key and the hint say that they are no time in the theory |
| H32 | 17 of the 40 trials stay inside one question | fixed: this is said first |
| H33 | Corrections counts praise as faults, and a version number as a correction | fixed: 1,318 faults and gaps, and apart from them 62 times that something is right. Changes of numbers only are counted apart and have a pale plate. For each fault that an audit called high the page says whether the texts tell what was done. For 111 of 215 they do not |
| H34 | Black, white, grey and the three rings have more than one meaning | fixed in part: the key says that colours mean the same on every page, and that black, white and grey do not. “More than one role” has a grey of its own. The empty place on Join and the impossible ball of the 24-cell are single rings now, so the globe of three rings stands for equal shares alone |
| H35 | The first picture cannot be read at its size, and the home page has no button for the key | fixed: the first picture is new. It is the verdict as one solid object, built from the claim graph, with each claim under its own link. The key has its button |
| H36 | Quotes that "say nearly the same" only share words | fixed |
| H37 | Worlds promised meanings that the chosen law never reaches | fixed |
| H38 | False and open claims were marked "New" | fixed: the question is now “Was that, or its failure, known?” |
| H39 | Three counts on the home page were wrong | fixed, with a test |
| H40 | The key of Algebra lacks three marks | fixed: the three marks are in the key |
| H41 | Print sheets explain marks that are not on the paper | fixed for all sheets. The sheet of Quotes has a scale for its seven tones, and the sheet of Claims shows the break line |
| H42 | Code marks stand in the text | fixed: a mark of a source text stays, for the quote is word for word, but it is pale |
| H43 | Words lie on top of each other in six states | fixed: in every 3D picture a band at the foot stays free for the hint. The legend of the plate stands under the plate. A new test looks at every 3D view from every direction |
| H44 | Page names and words in the text do not match | fixed: Premises and Lanes have one name each. “Reading” no longer stands for a batch, an interpretation or an observation |

## E. Doing it again from scratch

| # | Found | Done |
|---|---|---|
| E1 | **A wrong number.** "6.2%" for a rule that looks four steps back must be 9.4%, and one "21.7%" must be 25.7%. Our tool, and the log of the framework lane that it agreed with, split acts that the rule cannot tell apart | fixed, and recounted in another way. The page names both numbers and the reason. The conclusion is the same: a larger group is worse for the rule |
| E2 | Without git history the build stopped half-way and left damaged data | fixed: the editions of the claim graph are kept in `data/editions.json`, and a failed build puts the old data back |
| E3 | After a failed build the home page still said that all checks passed | fixed |
| E4 | Five false headlines passed all checks: a badge, the verdict, a label, an invented reading, a wrong picture | fixed for four: badges are computed, the verdict and the primitives are compared with their lines, labels are locked to the claims they stand for, and every picture has a fingerprint. An invented reading is found only with the lanes' git history, and the log now says when that part did not run |
| E5 | Checks that did not run were not counted | fixed: the last line of the log counts them |
| E6 | Lean sources and versions were missing | fixed for RESULTS.md: `lean/`. The Lean files of the other lanes are in their branches |
| E7 | The lanes' history is not in this branch | open: it is about 870 MB |
| E8 | A data dictionary, a manifest, a licence, a citation file | fixed for two: [DATA.md](DATA.md) has words for every file and field, and `MANIFEST.tsv` the checksum of every file. The licence and the names on a citation are for the owner to decide |
