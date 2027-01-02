# Changelog

Agent-written. Newest first.

## 37. Two boxes with the same words in front, and a different fact behind
- **The four pairs of [twin worlds](twins.html) as solid objects.** This is the verdict of the audit as a thing that one can walk around. From the front the two boxes are the same, word for word. Behind the front stand two different worlds, and the back of each box names the fact that differs: "Each bearer is back" on one, "They changed places" on the other. So what can be read in front does not force the fact.
- Each pair is 28 cm wide, with raised letters in the font of the pages (`tools/letters.py`). As USDZ for a Mac or an iPhone, as GLB and STL, and as STEP with the plates and without the letters. Each pair also has a path-traced picture from behind.
- The check script compares the two fronts letter by letter, compares them with the words of the page, and asks that the two backs differ.

## 36. The objects on your table, and what a small singular value costs
- **Every solid object as USDZ.** Eleven files of 26 to 152 kB. On a Mac, press the space bar. On an iPhone, open the file and choose AR: the object then stands on your table in its real size, for example the cover with 9 cm. Each part keeps its name and its meaning. The files were checked with Pixar's own validators (`tools/usdz.py`).
- **The price of a small singular value**, as a chart at [the insulator](papers.html#chern) and as Figure 6 of [GAUSSIAN.md](GAUSSIAN.md). All 1,033 states of three single modes in steps of 1/48 are grey dots. They fill a region with two exact borders. The lower one is Theorem 13: no state of free fermions lies below it, whatever its size. For each of the eight squares the page says what its singular value costs, and what it has.
- **Three raw referee reports** in `reviews/`, so that anyone can compare them with [REVIEW.md](REVIEW.md).

## 35. What a Chern number costs
Cut an insulator of free fermions in the plane into three parts that meet in one point. How much do all three parties share there? [GAUSSIAN.md](GAUSSIAN.md) now has an answer with a proof, and there is a new exhibit.

- **Theorem 13.** With the Chern number ν the multi-entropy GM₂ at the meeting point is at least ½ |ν| log(125/108), or 0.073 |ν|. This holds for every gapped insulator of free fermions and for all angles of the cut. The reason is one operator, the twist. It turns the three parts of each orbital against each other by thirds of a turn. A paper of December 2026 used it for another measure. Its least singular value bounds GM₂ of every state from below, and for each singular value this bound is the best one. Lean checks this bound for real matrices of every size (`lean/Obelisk/GaussianTwist.lean`).
- **Proposition 14.** All small singular values count: each pair has its own price, and the prices add up. And we know exactly which states reach the bound. Both proofs are by the AI referee who read Theorem 13.
- **The referee's points.** An AI referee read Theorems 12 and 13 before they came here. It found no hole in the proofs. It found that we had missed the source of the twist, and that two sentences on our search said too much. All points are in [REVIEW.md](REVIEW.md).
- **A conjectured bound does not hold.** Field theory gives ⅛ log 2 = 0.0866 for an ideal edge, and a paper of 2024 conjectured that no gapped state has less. Its own numbers lie slightly below, at 3.990 where the bound is 4. We get 3.98977, the same for squares with 32 and 40 places a side. A search that changes one model with the Chern number 1 ended at 0.0853, from thirteen starts. What the least value is, is open, and it is the ninth open problem on the home page.
- **Theorem 12.** Each place has a part of GM₂, and no part is below zero. Away from the places where all three parties are near, the parts fall off exponentially. This is the junction law, which was known from numbers and from an argument; here it has a proof and explicit constants.
- **[An insulator, cut in three](papers.html#chern).** 784 places, one column for each. Three pictures in one scale: the orbital at the meeting point with its partner on the edge, where GM₂ sits, and where the Chern number sits. Two ways to cut, four insulators, two charts. With the Chern number 0 the square is empty. The first picture is also a solid object: `models/insulator.glb`, `.step` and `.stl`, one closed piece with 142 exact parts, and a path-traced picture.
- The numbers are from `tools/insulator.py`, in double precision. The check script computes a small square and the least state again with its own code. Parts (a) to (c) of Theorem 13 have tests too, (a) and (c) in exact numbers with √−3.
- Takes in version 123 of the deep pass. It changes notes on the collection only: all claims and relations of the graph are the same.

## 34. Which signs are a choice, and which are not
Each contact is lifted with a sign that somebody chose. A referee had asked what happens if one chooses the other one (B11 in [REVIEW.md](REVIEW.md)). Now one can try it.

- **Three switches on [the cover](algebra.html#e=cover).** Turn the sign of a lift round, and the coins in the faces change. With the sign of 23 turned round all eight six-sided faces are white: going once round them costs nothing. The six four-sided faces stay black for each of the eight choices. So the two shells cannot be taken apart by any choice. The page also gives the fewest crossings for each choice, seven or six and never none, and puts the bars so.
- **A third strip at [the half twist](algebra.html#e=band).** Left and middle: two contacts that share a mark. Turn the sign of one lift round, and each strip becomes the other, so that sign is a choice. Right: the contacts 12 and 34, which share none. Here the half twist stays for all four choices.
- **The reason in one sentence** (Proposition 11): on three marks the signs can be chosen so that the lifts obey the relations of the swaps themselves, and on four marks they cannot, because lifts of 12 and 34 never commute. Schur’s double cover begins with the fourth mark.
- All of it is computed twice: in the exact algebra, and with integer matrices of size eight. The fewest crossings are found as a shortest pairing of the black faces, and once more by a search through all 16,384 sets of faces.
- The CAD file of the strips and the path-traced picture of all eight objects are new.

## 33. The verdict as one object, and one word for one thing
The medium and small points of the critic are repaired (H15 to H44 in [REVIEW.md](REVIEW.md)).

- **A new first picture.** The home page opens with all that the two primitives give: some things, and which two of them are other. Under it stands the verdict as one solid object, built by a script from the claim graph: a slab in four equal parts, nine countermodels that carry it, what they rest on, and a break line where the record names nothing. The open question hangs above it, a frame that does not close. Each ball is a link to its claim. The object is a CAD file too: `models/verdict.glb`, `.step` and `.stl`. A test finds the camera from four of the claims, and the other nine must stand where it says.
- **What Obelisk is.** The home page says it in the words of the register, and then which part of the result is plain and which part is not. Each key begins with 14 first words.
- **Proved for all, or computed for a list?** Five of the 18 results on [Premises](ledger.html) were computed for a list of cases. Their balls now have a cut, and the panel names the list. Papers has one such claim.
- **One status for equal shares.** Premises, Claims and Results show one and the same text: who proved it, for which starts, and on which nine premises.
- **Corrections counts right.** The audits found 1,318 faults and gaps, and 62 times that something is right. 53 changes in the documents are changes of numbers only. For 111 of the 215 faults that an audit called high, no text says what was done.
- **One word for one thing.** A batch is what the deep pass collected together. An interpretation is a way to understand the register. An observation is what somebody can see. The word “reading” had stood for all three. And where an audit derived one of our proofs again, every page now says that it had read the proof before.
- **No name under another.** In every 3D view a band at the foot stays free for the hint, and the legend of the claim plate stands under the plate. A new test looks at all 3D views from all directions, and finds each name that is hidden or cut.
- Also: on [Lanes](lanes.html) grey posts stand where a filled slope had seemed to rise. Lean is counted in two numbers, in full and in part. The names of some lanes are only names of AI sessions, and the pages say so.

## 32. Every page, as a hostile reader sees it
An AI agent read all pages as a newcomer and as a hostile expert. It found 44 faults, and 14 were severe. We tried each severe one ourselves, and all of them were real. They are repaired here. [REVIEW.md](REVIEW.md) lists all 44 with their state (H1 to H44).

- **A claim from close by.** The page Claims has a new view: one claim, what it rests on step by step, and what uses it, at a size that can be read on a phone too. For the verdict it shows four columns with their countermodels. The reading path opens it at step 4, where the letters had been 4 pixels high.
- **Gaps in the record can be seen.** Under 54 of the 69 claims that are no premises the graph draws nothing that they rest on. They now carry a break line, as in engineering drawings, and each shows the words of its own label that name what it assumes. Whoever withdraws a premise reads what the answer does not cover.
- **After complete rounds, not in rounds.** Five pages said that in rounds the shares tend to equal. That is true at the end of each round only. Inside a round they can go anywhere, and the page Shares now shows both facts for the same rounds. Whoever picks acts by hand on Worlds no longer reads that the shares even out.
- **No more checking than there was.** Each of the four answers has the ring of its weakest countermodel. On Quotes the colour is called what it is: the label of one AI reader, which nobody checked. Each quote shows the claims that it backs, with their own roles.
- **Dark mode turned round.** What is black on paper is white on a dark ground, and the words now turn with it. The dark colours are computed anew, so that in both modes a mark that stands out more has more shown.
- **One act or two for a pair.** Worlds counts a pair once, Shares counts both orders. Both pages and Theorem 5 say so now. All 202 small worlds have the same fate in both ways, and the check runs them again.
- **What is open.** The home page lists eight open problems, each with what is known and what would settle it. For the numbers that lie between two bounds a line shows where they can still be.
- Also: the two worlds of O4 are cut at the same number of acts. One claim of the papers was open and proved at once. The sum 71 ⊕ 64 = 7 has its sign. Join and Proposition 13 name each other.

## 31. The note on fermions after its tenth reading
- **The two newest proofs had had no third reader. Now they have one.** A sixteenth AI referee was asked to break them: the number 0.2701 in Theorem 2 (d), and both bounds for merging two parties in Proposition 11. It wrote its own programs, and tried 97,262 random states, 16,993 climbs and 19,805 states that are not Gaussian. Its verdict for both: correct as stated.
- **It found four points beside the steps of the proofs** that were not right or not complete. The most serious one: the note did not say which partial trace it means, and with the ordinary one the formulas are false. All points are repaired, and [REVIEW.md](REVIEW.md) lists them (G93 to G104).
- **An exact formula for merging two parties** (Proposition 11 (c)), from the referee’s form of the proof: the multi-entropy falls by exactly $2^{2-q}$ times a Rényi-2 entropy. We tested it in exact numbers. Then we looked for it in the literature. For spins it has been known since December 2026, and the note names the author.
- **Two of our own tests were weaker than they looked.** They passed only because their random numbers are fixed. One dropped small eigenvalues before it added them. The other one used an angle a little outside the condition of the theorem. Both are repaired, and the full check now runs every test of the note with three sets of random numbers. No theorem was touched by this.

## 30. The five families as solid bodies
- The five families in which the small worlds end are CAD files now: `models/families.glb`, `.step` and `.stl`. A ball stands at each place of the family, a ring at the silent place, and the lines of the cube hold them together. So one can print them: five pieces, closed, each about 50 millimetres high or less. The panel of [worlds.html](worlds.html) has the files and a path-traced picture.
- **From a result to a world where one can see it.** In the [ledger](ledger.html) seven results lead to a small world that shows them. Four of them say which of their numbers this atlas counted again with its own program.

## 29. Four laws for the same worlds
- **Choose the law of acts.** The register gives none, so the page of [all small worlds](worlds.html) now lets you supply one of four, as the deep pass wrote them down. Each pair once: it goes on for ever. All pairs in every round: it goes on for ever too, and the smallest world has equal shares from its first round. Each pair of meanings once: it ends, and of each meaning came the same number of things, in whatever order one acts. Only the first things: it ends after one round.
- So one sees with one click that the same world does other things under another law. Whether it goes on, and how much there is of each, is decided by what is supplied.
- The groups and the questions follow the law. The second count covers all four laws, and agrees with three more logs of the deep pass: 47 of 47 worlds, and 6, 10 and 126 of 142.
- The poster shows two worlds under two laws each.

## 28. Every world with up to six things
- **A new view: [worlds.html](worlds.html).** A world is a few things, and which two of them are other. With two to six things, and at least one pair that is other, there are exactly 202. They all stand on one page, each as a small picture, in groups by where they end. It is the place to begin: here one can work the two primitives by hand.
- **The cube of meanings.** Each meaning has its place in a cube of 4 × 4 × 4. On each axis it is silent, or one of three that are other to each other. Two meanings are other if that holds on an odd number of axes. So the picture is no arrangement by taste: the places carry the whole comparison. The volume of a ball is its share of all things.
- **Nothing happens until you act.** The register gives no law of acts, so a world stands still. Choose two balls that are other, and they make a third. Or let all pairs act, in rounds. The numbers are exact, with up to a thousand digits. Undo takes every act back.
- **What one sees.** 185 worlds fill one of only five families, of 3, 10, 15, 21 or 36 meanings. The other 17 fall into parts. With more than three meanings the shares even out. With three they swing for ever. Only in five worlds is there just one act that can come first.
- **The census is counted twice.** The deep pass counted these worlds with its own programs. This atlas counted them again with another program, from another side: by the formula of Burnside, thing by thing, and with exact fractions. All numbers agree, and the check compares them with the logs of the deep pass.
- **A poster** of all 202 worlds, with three of them run, and the numbers of the five families as strongly regular graphs. Where a world ends was known before, as orbits of groups generated by transvections. The page and the poster name the works.
- The reading path has a new second step: the smallest world, which does nothing until the reader acts.

## 27. What each result costs, and who supplied it
- **A new view: [ledger.html](ledger.html).** The deep pass keeps a ledger of every premise that it uses. Until now the atlas did not show it. Here each of its 18 main results lies on a tower. The tower has one hollow cage for each premise that was supplied: first the readings of the register, then a gap, then what sessions added. The ground is the register itself.
- **What one sees at a glance.** Three results lie on the ground: the algebra, that no meaning is silent to all, and that nothing static forces a step. All the others need something that was put in, from one premise to ten. Everything about a running process stands high.
- **Grant or refuse.** Each premise has a box. Refuse one, and every result that needs it is crossed out, in the towers and in the grid beside them. With the three readings alone still only three of the 18 stand. A result that falls has lost this proof. Another proof may need less.
- **Every cage has a source.** A tower holds exactly the premises that are named in a sentence of the deep pass, and the panel quotes that sentence with its place. The build stops if a sentence names other premises than the tower has. A second program reads the same tables in another way and compares.
- The panel says how the results were chosen, which ones the ledger names and the picture leaves out, and that a tower counts premises and does not weigh them.
- The reading path has an eleventh step: the ledger stands between the shares and the join.
- The view has its print sheet, its rows in the key, keys for the keyboard, a table, and four planted faults in the self-test.
- Two tests of the home page and of the reading view looked at too little, and are repaired.

## 26. The building of claims, and a home page that opens with it
- **The 3D view of the claims is rebuilt.** Before, it was a cloud of thin lines and cards with letters of four pixels. Now the glyph of the role fills each card from far away, as a solid thing: a hollow cage for what is supplied, a ball for what is derived, half a ball and half a cage for a countermodel, a stack for a price, an open ring for what is open. So one sees the building at a glance: cages on the floor, results above them, countermodels under the verdict, and the open question on top. Come nearer, and the words appear.
- **Each of the four directions has a use now.** From the front: questions by levels. From the side: reading rounds by levels. From the top: rounds by questions, with the verdict drawn as an outline only. The names face the reader in each of them.
- Frames no longer cross in front of the claims, lines keep a width that can be seen, and a faded card has no words.
- New checks: from every direction no name is under 11.9 pixels, no two names touch, and none is cut by the edge. From far away no card shows words; from near every card does. The colours of the 3D picture are tested pixel by pixel like the others.
- **The home page opens with this building,** and with the six glyphs that it is made of. Before, the first screen held only words. The page is shorter too: the two papers stand side by side, and so do most of the views.
- The reading view opens at full width, where its names can be read. In the share pictures every corner has its name in sight.
- A card on the home page still said that the algebra has five objects. It has eight. A test compares such words with the data now.
- In the cube of contacts with four contacts, two numbers no longer hide behind the name of the end.

## 25. The marks forget the order, and the sign does not
- **A new object on the algebra page: [No shared mark](algebra.html#e=apart).** Contacts that share no mark do not get in each other’s way: the marks end at the same places in every order. But each swap of two neighbours costs −1. So the sets of contacts form a cube, and every square of it carries −1. Choose two orders, and see the squares between them.
- **Two copies that cannot be kept apart.** Two literal acts stand over each signed act, so the cube has two copies. At least 1, 3 and 8 steps must lead from one copy to the other for 2, 3 and 4 contacts. Turn the bars and try.
- **Known before, and we say so.** In statistical physics this cube is called fully frustrated, and B. Derrida, Y. Pomeau, G. Toulouse and J. Vannimenus found the least numbers in 1979. The same signs stand in the theory of fermions on a lattice, and in H. Huang’s proof of the sensitivity conjecture of 2019.
- The object is in the CAD files and in the path-traced picture. The print plate of the algebra has two sheets now.
- **The print sheets can be found.** The home page lists all of them, and the key of each view leads to its own. Until now they stood in a folder and no page named them.

## 24. The note on fermions after its ninth reading
- **One sentence in [GAUSSIAN.md](GAUSSIAN.md) was false, and is corrected.** It was about insulators: the link between the three products of correlations and the Chern number holds for an infinite sheet. In a finite sample the edge cancels the whole of it, and one must look only at a large disk far from the edge. Found by the fifteenth AI referee, who read the newest proofs and found all of them right. Nine smaller points are repaired too, and [REVIEW.md](REVIEW.md) lists them (G81 to G92).
- **A better number in the upper bound: 0.2701, before 0.2729.** No number below 0.26602 is possible. So the largest error that is left is 1.5 percent. The proof by the same referee is shorter than the old one. We derived it again and wrote its two halves as one identity, which the test checks in exact numbers. With it the number in Theorem 8 (b) is 0.406.
- **Merging two parties now has a bound from both sides** (Proposition 11): the multi-entropy of fermions falls by at least nothing and at most $\log2$ for each mode of the smaller party, for every pure state of fixed parity. Both bounds are reached. For spins this was known, and the note names who proved it.
- A new test found an old mistake in a test: one of its five states did not have the fixed parity that the proposition asks for. It is replaced, and the test checks this now.

## 23. One record, all its places
- **Every record card now says where else the atlas shows that record:** in which claims, which twin worlds, which trial of the join, which solid object, which statement of the results, and among which quotes. One click leads there, in the right state. So the views are one net now, and a record can be followed through all of them.
- The places are worked out from the same reviewed texts that the views are built from. A check works them out again, looks for dead ends, and follows a part of the links in every view to see that the record really stands there.

## 22. A reading path for a newcomer
- **[Ten steps through the atlas](index.html?tour=1).** One view and a few sentences for each step: the two primitives, the four questions, the verdict, what the marks cannot show, a real lap, the shares, the trials to join the supplies, the side question with an exact answer, who had read whom, and what was corrected. A strip under the bar holds the words and the way to the next step. It covers nothing, and one click ends it.
- Each step opens its view in the right state. The numbers in the words are counted from the data of the page. A check follows every link, as on a phone, and reads what the page then shows.

## 21. The join: which supplies were tried together
- **A new view for the main open question: [join.html](join.html).** None of the four obligations is forced, so each must be supplied. Does one contract supply all four? The deep pass keeps a list of the trials that bear on this. Now one sees them all at once.
- The four obligations stand at the corners of a tetrahedron. Each trial is one strand between the obligations it joins. The strand is whole if the supplies fit together in that model. It is broken if they do not fit as they stand. A bead in the gap means that a kept record stands between them. The colour is the evidence role of the record, as everywhere.
- **What it shows.** There are 40 trials. In 17 the supplies fit, in 22 they do not as they stand, and one is open. In 13 of the 22 the reason is a record that is kept. No trial joins all four, and none joins three with the measure among them. Only five trials put the measure beside another obligation.
- Below it stands the same as a grid, one column for each of the fifteen ways to take some of four. Each trial opens the sentence of the deep pass that lists it, its record, and what it does not say.
- An empty place is no result, and the page says so. We read all 61 records that name all four obligations, or three with the measure. None is a trial of all that it names.
- A check looks up every sentence in the deep pass, word for word. Another one reads all paragraphs of the deep pass about the join and looks for a record that the view does not hold. It found two that had been missed.
- A print plate with all 40 trials by name, and 21 entries that bear on the join by analogy or in general. The claims about the join lead to the view.

## 20. The real lap: the marks come home, and do not tell the sign
- **A new object on the algebra page: [The real lap](algebra.html#e=lap).** The handoff names one lap of real meanings: 7, 39, 103, 71 and back to 7. The residents 32 and 64 act in turn. The object shows all fifteen sums of the four parents 3, 35, 4 and 68. A parent stands at a corner of a tetrahedron, a sum of two in the middle of an edge, a sum of three in the middle of a face. So three beads on a straight line always add up to zero. Each act is a mirror, and a pane of glass shows it.
- **Why the lap is not the free chart.** Its four marks add up to zero, and opposite marks are silent. So they lie in a flat square, and not at the corners of a tetrahedron.
- **Why the marks do not tell the sign.** The source names five ways to hold the two acts, and the page shows each one. One lap leaves −1 in two of them, +1 in one, and no number in two. Kept as words, it leaves the product of two squares. And if the parents of one act change sign at one use only, the sign of the lap changes, and no mark shows it. All of this is supplied, and the page says so.
- The five cases agree with the source line by line. Two computations agree: one with matrices, one with signs on bit masks. The object is in the CAD files, in the path-traced picture, and on the print plate, which has a fourth row now.
- **Each claim in the graph leads to its solid objects:** those that show it, stand on it, or are limited by it.

## 19. Why exactly 153, and what merging does
- **A new object on the algebra page: [All sign charts](algebra.html#e=charts).** Four marks have six contacts, and each contact is missing or has a sign at each end. That makes 15,625 charts, and each is one block now. A block stands in the direction of its contacts, between the four marks. Take away what hides a sign, step by step: 15,625, 5,625, 2,025, 729, 153. So one sees why exactly 153 charts hide no sign: 1 + 24 + 96 + 32. For n marks the same count gives 1 + 4·n(n−1)/2 + 32·n(n−1)(n−2)/6; that formula is new here. The object is in the CAD files, in the path-traced picture and on the print plate, where the 729 charts also lie flat.
- **A new proposition in [GAUSSIAN.md](GAUSSIAN.md): merging two parties** never raises the multi-entropy of fermions, for every pure state of fixed parity. An AI referee found the proof, and confirmed Theorem 10. Theorem 10 has an upper bound now, and the note says why the signs in it are the only possible ones.
- **Two papers that came first.** Our "states built from pairs" are the states that a network of two-party sources can make (W. Witczak-Krempa, 16 December 2026). The same three products of correlations decide when the Markov gap is zero (P. Gaudin and C. Berthière, 23 November 2026). The note says so now. It makes the main theorem easier to read: $GM_2>0$ means that a source shared by all three parties is needed.
- The checks are faster, with the same tests: a planted fault repeats only the parts that read a changed file.

## 18. Any number of parties, and the deep pass confirms the main theorem
- **Confirmed.** The deep pass audited the note of version 14 (its audit X6, in version 122). It derived the three main theorems again, looked for counterexamples, and built the Lean files itself. It found no error in the mathematics and three small points in the wording, which are fixed. Its two conjectures about free fermions now stand in its register as proved by this atlas. The papers page shows the new verdict and the one before.
- **A new theorem, for any number of parties** (Theorem 10 of [GAUSSIAN.md](GAUSSIAN.md)). The Rényi-2 multi-entropy of a pure fermionic Gaussian state is at least one half of the sum of the entropies of the single parties. The two are equal exactly for states that are built from pairs. For three parties this is the earlier theorem. We found no formula and no such bound for more than three parties in the literature. The multi-entropy here carries the signs that fermions need when copies are exchanged. Without them the statement is false from four parties on. An AI referee saw that our first page did not say so; the note now has the state that shows it.
- **A better number in the upper bound: 0.2729, before 0.3016.** So the three squares of correlations give the quantity up to a factor of 4.4. No number below 0.26602 is possible. The same AI referee found the proof, and we derived it again. With it, and with another proof by the referee, the number in Theorem 8 (b) falls from 0.61 to 0.41.
- **The short proof is in Lean,** for real matrices of every size: the matrix behind the identity, the lower bound with its case of equality, the same for any number of parties, and the sharp number 1/4 if one party is maximally mixed. Lean has 19 files now, and 68 theorems that the pages name.
- **A new exhibit: [Four parties](papers.html#four).** One particle that four parties share is one point of a tetrahedron. Move the level, and see which states keep at least that much beyond their pairs: first only those that all four share. The bars show how it grows with the number of parties. The note has it as Figure 4.
- Takes in versions 121 and 122 of the deep pass, with the audits X6 and X7. All claims and relations of the graph are the same.

## 17. One identity behind the bounds: a ball in a box
- **New mathematics.** [GAUSSIAN.md](GAUSSIAN.md) has an identity now. Put the correlations between the three parties into one symmetric matrix $\mathcal S$. Then the contraction $Z$ of four copies of the state has $Z^2=\det(1-\tfrac12\mathcal S^2)$. So $GM_2$ is one half of the total correlation of three groups of ordinary Gaussian random numbers (Theorem 1 (b) and (c)). A total correlation is never negative. So $GM_2$ is never negative.
- **The main proof is half a page.** Both bounds come out of one integral. The number in the upper bound falls from 0.755 to 0.3016, so the quantity is known up to a factor of 4.9 and no longer 12. For weak correlations it is known exactly to leading order: one sixteenth of the sum of the three squares.
- **An open question of the deep pass is settled.** If one party is maximally mixed, then $GM_2\ge\tfrac14\operatorname{Tr}(P-P^2)$ for every such state, and $\tfrac14$ is the best number (Proposition 4 (c)). Versions 117 to 120 had proved it in several cases and expected it in all. The identity gives it in two steps.
- **The same determinant belongs to three copies** (Theorem 9). The third moment $p_3$ of the fermionic partial transpose has $p_3^4=\det(1-\tfrac34\mathcal S^2)$. So its square is at most $\operatorname{Tr}\rho_A^3\operatorname{Tr}\rho_B^3\operatorname{Tr}\rho_C^3$, and the two are equal exactly for states that are built from pairs. We found no such inequality in the literature.
- **The proof as a picture.** For three single modes the identity compares two volumes: a ball, and an ellipsoid that touches all six sides of the same box. No ellipsoid in a box is larger than the ball. This is the new Figure 1, and a new exhibit on the [papers page](papers.html#box). Choose a state, turn the box, and move the number s: at s = 1 it shows $GM_2$, at s = 1.5 the third moment.
- The old Figure 1 and its sliders showed an older and longer proof, and are gone. That proof stands word for word in `lean/README.md`, because Lean follows it. So the lower bound is proved twice, in two ways, once by machine.
- In Theorem 8 the number 1.52 becomes 0.61, and 0.89 becomes 1.68, or 2.37 in the norm with exponent 4.
- **Two hostile AI referees** read the new parts. They found no hole in the proofs, one false caption, and sentences that said too much. One of them found the short form that the note has now. `REVIEW.md`, G45 to G57. The proofs in the new form are tested with exact numbers. No human expert has read any of it.
- **Takes in versions 119 and 120 of the deep pass,** with two new audits, N23 and X5. All claims and relations are the same; one claim has new words.

## 16. Version 118 of the deep pass: the round of 2 January
- **New data.** 93 claims, 89 relations, 4,494 records of 74 readers, 209 pinned commits. Seven new claims, and none changes the verdict: none of O1 to O4 is forced. Two of them are countermodels, for O2 and for O3.
- **Two new lanes** in the picture of who read whom, and this atlas itself. Of the other 50 lanes, 21 have a commit of the atlas in their past, directly or through another lane. So their agreement with it is not independent, and the view shows that.
- **Credit.** The formula for Z with three positive matrices is a case of a formula of Gass and Levin of 23 December. The note said that it had found none. It is corrected in the theorem, the table and the references.
- No label of a card is cut any more, and a check looks at all of them.

## 15. What was corrected, and what a small value says
- **A new view: [corrections.html](corrections.html).** Every document of the deep pass through all its editions, as a block of glass. From above it is the page: each brick is one passage, as wide as it has words. Downwards lie the earlier editions, one layer each. A solid plate inside the block is a change of words. It is black if the new words name a finding of an audit.
- Open a passage, and every version stands there, the old words struck out and the new ones underlined, with the finding that asked for the change: what was wrong, and what to do.
- All 1,297 findings of all 49 audits are there too, one dot each, by how serious they are and by whether a text names them. And the claims that STATE.md lists as withdrawn.
- The picture is exact. A check puts every edition of every document together again from the bricks and compares it with git.
- **The note on free fermions has two new results,** with complete proofs. First: the sum of squares that bounds the quantity from below bounds it from above too. So up to a factor of 12 the quantity is a sum of three products of correlations. Second (Theorem 8): if the value is small, then the state is close to one that is built from pairs, and how close does not depend on the size of the system. We found no such statement in the literature.
- The new upper bound is in Lean too, for matrices of every size, up to its last step: `lean/Obelisk/GaussianAbove.lean`.
- A tenth AI referee read both new results. It found no hole in the proofs, one false sentence, and limits that the note did not name. All of it is in `REVIEW.md`, G35 to G43.
- **A known value.** For the critical Majorana ring in three parts, field theory gives one eighth of log 2. The determinant formula reaches it: the difference halves each time that the ring doubles.
- A figure for it, in the note and on the papers page: every state lies between two straight lines. On the page the chosen state moves between them.
- **Takes in versions 116 and 117 of the deep pass.** Audit X4 found no mathematical error in the reductions of paper 03, and gives the paper more credit. The papers page shows the new verdict and the one before. Audit N22 made two claims more exact.
- **Credit.** The coordinating lane had a statement like Theorem 8 before this atlas, for one block of the covariance and one maximally mixed party. The note says so.
- **The pages fit a phone.** The whole page scrolls, the 3D picture keeps its height, and no name of a button is cut. A check opens every page at the size of a phone.

## 14. Which quotes are alike, and version 115 of the deep pass
- **New data.** The night round of 1 to 2 January: 86 claims, 82 relations, 3,838 records, 183 pinned commits, and four new lanes. Seven new claims. None changes the verdict: none of O1 to O4 is forced.
- **A verdict changed.** Paper 03 claims both bounds for free fermions if one party has one mode, and its proof had a gap. The deep pass closed it on 2 January. The papers page shows the new verdict, and what it was before. A second claim of that paper, the reduction to parties with m, m and 2m modes, now has a written proof and its own row.
- **A new view: [islands.html](islands.html).** All 3,838 quotes of all readers stand as one landscape. Each quote is a column. Its height is its likeness to the quote that it is most like. Raise the level, and what stays hangs together in groups that say nearly the same. The picture is exact: at each of 89 levels the land falls into the same groups as the quotes. A check counts both.
- Open a quote: the quote that it is most like stands beside it, with the words that they share. Then comes its group, in the order of reading, and one sentence on who had read whom. So ten lanes that say the same do not look like ten independent voices.
- It found something. Some pairs of lanes hold the same sentence in nearly the same words, and no record shows that one had read the other. So the record of who read whom is not complete. The page lists these pairs.
- Show one lane, one role or one question, and the other columns turn pale. Search finds every quote.
- The likeness counts words, not meaning. The page says so, and what does not count: common words, the targets of links, commit ids and TeX commands.
- A print plate with the largest groups by number.
- **The note on free fermions was read again** by a ninth AI referee, who found no hole in the proofs. Four errors outside them are corrected: an inverted number, a sentence under Figure 1, and two statements on credit and on Lean. REVIEW.md lists all points.
- One more exact bound, from that referee: if one party with k modes is maximally mixed, GM2 is at most k times log((1+√2)/2), and this value is reached.

## 13. Sharp bounds for free fermions, from both sides
- **New mathematics.** [GAUSSIAN.md](GAUSSIAN.md) now holds for every pure state of free fermions that three parties share, with any number of modes:
  - **Lower bound.** $16\,GM_2$ is at least the sum of the squares of three products of correlations. So $GM_2$ is never negative, and it is zero exactly if the state is built from pairs. 16 is the best number. These are Conjectures E and E* of the deep pass, with the constant that its searches suggested.
  - **Upper bound.** $GM_2\le\tfrac k2\log\tfrac{125}{81}$, where $k$ is the number of modes of the smallest party. It is reached exactly by $k$ copies of one state of three modes. Paper 03 had claimed the case $k=1$ with a proof that has a gap.
  - In matrices: a chain of inequalities for three positive matrices with sum 1 (Theorem 6). And a more general inequality for normal matrices in a sector (Theorem 7).
- **The two bounds are proved in Lean, for matrices of every size**, from the determinants on: `lean/Obelisk/GaussianLow.lean`, `GaussianSharp.lean` and `GaussianTop.lean`. That 16 cannot be improved is proved there too. Not in Lean: fermionic states, and the step from them to the determinants.
- How it was found: AI agents proved the lower bound first in a longer way. The agent that put it into Lean found a proof of half a page. The sharp form is what one gets if one keeps the terms that the short proof leaves out. Two more AI agents read the note to find faults; [REVIEW.md](REVIEW.md) lists what they found. No human expert has read it.
- **A correction.** Version 12 said that one identity for three single modes was new. It is that of paper 03, grouped in another way. The note now says so.
- Two figures in the paper. Figure 1 shows the proof of the lower bound for a party with one mode: the amount is a bar of three parts, and none is negative. Both figures are also files of 183 mm, the width of a journal page.
- On the papers page this picture can be moved by hand: three eigenvalues and their weights. Three buttons lead to the largest value and to the two kinds of zero. Both bounds stand on the same scale.
- The panel of each claim now explains the special words that the claim uses, 33 in all, each with its source.
- The sixteen meetings of the algebra have a flat map of four by four. In the picture in space two cases hide each other; on the map none does, and the rule can be read from it: a sign can hide exactly in the first row, in the first column and on the diagonal.
- [DATA.md](DATA.md) explains every data file and every field. `MANIFEST.tsv` has the size and the checksum of every file.
- The PDFs hold no Type 3 font any more, and are a third as large. New checks: the fonts of each PDF, and that no word leaves its sheet. The second one caught a real fault at once.
- **New data:** the deep pass audited its own theorems once more (audit X2), and added Proposition H′. It proved the determinant formula too, in another way, two minutes after version 12 of this atlas; the two proofs were written apart. It reduced the case of a party with one mode (Theorem M). And it found that an equivalent determinant is older [arXiv 2410.08284, 2612.38483]. The verdicts on the papers page and the credits follow it: the formula now counts as proved.
- The numbers of the statements changed: the former Theorem 2 is now Proposition 4, the former Theorems 3 and 4 are now Theorems 5 and 6.
- Ten more planted faults, for the two newest pages.

## 12. Three papers, one new theorem, and a second note for specialists
- **New data:** the deep pass checked three manuscripts of 19 December against their sources, and found one new theorem. `papers.html` shows all 20 claims, each with two verdicts: does it hold, and was it known? Every verdict opens the words that it rests on.
- All pure Gaussian states of three single modes are one solid. Slide the level, and the states with less than that amount stay. Cut it open along the states in which one party is maximally mixed: there the theorem holds for any number of modes.
- The 24 states of the 24-cell are the middles of the 24 edges of a 16-cell. So eight hidden states are enough. Add noise, turn it in the fourth dimension, and see at which visibility both rules can hold.
- Two Bell tables show why the definition in paper 07 breaks its own example.
- **New mathematics:** [GAUSSIAN.md](GAUSSIAN.md). A complete proof of the determinant formula, which the deep pass had listed as an open task. A shorter proof of the new theorem, now without that premise. A short proof for three single modes: one identity gives the lower bound, and the height of the pass is exact. And the open general case as one inequality for three positive matrices, proved when they commute. An AI referee found the four theorems correct, and eleven points around them; all are fixed. Lean checks eleven of the steps.
- The claims page opens at a size that can be read, with its key and a small map. A withdrawn premise is crossed out, and no longer drawn in the colour of a countermodel. The reading page opens unrolled.

## 11. Two false statements corrected, and whole claims on the plates
- **Corrected:** Proposition 13 (b) said that in rounds the shares converge. That holds after complete rounds only: inside a round one meaning that goes first reaches 99 % of all things. And Theorem 7 defined *shape* wrongly. A second AI referee found both. RESULTS.md lists them under *Corrections*, and REVIEW.md, part F, has all seven points.
- The limits of six Lean proofs are now named next to them.
- The claims plate prints every claim with all of its conditions. Before, 13 were cut. No text on any plate is cut now, and a check guards it.
- Takes in deep pass v114. The claim graph did not change in it. The new candidates of 1 January come next.

## 10. Results for specialists, formal proofs, and five referees
- `RESULTS.md`, `results.html` and a PDF: 22 numbered definitions and statements in standard mathematics, with complete proofs, references, and a test for each. The page says what each question adds to the primitives before it can be asked.
- A sharper central theorem: when every ready pair acts in rounds, the shares become equal from every start exactly for the *mixing* families. Every connected family that the comparison tells apart, with more than three meanings, is mixing.
- Proposition 13 puts all four questions into one class of models, and shows two additions that settle all four there.
- `lean/`: proofs in Lean 4 with Mathlib for 12 of the 16 statements, in full or in part.
- Five AI referees read the atlas. [REVIEW.md](REVIEW.md) lists their 50 points and what was done.
- **Corrected numbers.** For a rule that looks back three steps, round 5 is 25.7% and not 21.7%. For four steps, round 6 is 9.4% and not 6.2%. The tool, and the log that it agreed with, split acts that the rule cannot tell apart.
- **Corrected sentences.** The rule of O4, the testable rules of O1, the rules that were said to leave a world, "only if" for the look-back, and which parts of the algebra pictures depend on the signs of the lifts.
- The twin worlds: the face comes off the box, the parts have names, the scale of O4 has numbers, and a second program counts the face of O4.
- The shares: 1,000 simulated runs with bands in the place of three, a control for the rule that looks back, and lower bounds for rounds 7 and 8.
- The checks now compare the verdict, the badges, the primitives and the labels with their sources, give every picture a fingerprint, and count what could not run.

## 9. Deep pass v113
- Took in version 113, which applies audit N21. Four claims were reworded, and five cite more exact records. The old text stands beside the new. No role changed, and the verdict is the same.
- Three short titles now say what the corrected claims say: the balance demands on the tape are supplied, the end grades tell which version acted and not who bore it, and the result on the material bearer is about one model.

## 8. What the order does to the shares
- `shares.html`: the same acts in five orders, side by side and one at a time. Two questions are put to every thing, so the shares of the four answers are one point in a tetrahedron.
  - In rounds, 64 starts go to equal shares. With only three meanings the shares swing between two points.
  - One act at a time, fifteen targets are reached. Ask for shares of your own, and the page finds the order that gives them.
  - Level by level, the shares come to equal at each completed level. In between they walk along a knot, along all edges, or through a grid that fills the whole tetrahedron. The last level ends with a number of things that has 421 digits. All of it is exact.
  - By a rule, the shares stay close to equal if the rule looks back to the start. Six small charts show why a rule that looks back a fixed number of steps fails.
  - By lot, three simulated runs go to equal, and slowly.
- Every order is supplied, and each page state says so. The colour of a line is the role of the claim that the order shows.
- The start is the one of the framework lane's steps 294 to 314. Its 36 numbers on rules that look back come out the same here, to all four decimals of its log.
- Links from the claim graph and from the twin worlds of O4. A print plate and a picture for the home page.
- The pictures of the home page are now cut from the stage itself. Before, a toolbar showed in the picture of the claim graph, and its top beam was cut off.

## 7. Deep pass v112
- Took in the late-evening round of 1 January: 79 claims, 75 relations, 3,150 records, 158 pinned commits. Five new claims. None changes the verdict.
- Three claims changed their role after audit N20, and four were reworded. The old role and the old text stand beside the new.
- The record of reading now holds 44 lanes and 3,110 commits. Each of the 946 pairs of lanes shares a past. The claim graph has 25 "agrees" relations, and none is independent.
- The twin worlds of O3 now say that a carrier for the literal act would be a new primitive, as the framework lane's step 256 has it.

## 6. Twin worlds
- `twins.html`: each of the four countermodels as two boxes with the same face and a different inside. Turn both boxes at once and see the fact that the face does not show.
  - O1: one record of six acts. One world goes on, the other stops.
  - O2: three calls give every slot its reading back. In one world the two bearers have changed places. No copy is needed.
  - O3: contacts 12 and 34 in either order move every mark alike. The two acts are opposite.
  - O4: two schedules of 94,899 and 94,894 single acts under the same rules. In one the shares even out. In the other one meaning goes to a half.
- Twelve additions that tell the worlds apart, each supplied, each with what is known about a smaller one. A reading makes the faces differ. A rule leaves only one of the worlds.
- "The same face" is tested on the glass: 0 of 240,350 pixels differ in each pair.
- The models are checked again with other means: every program of up to five steps for O2, 8 by 8 matrices for O3, and a replay of every scheduled act for O4.
- Each countermodel in the claim graph now has a button that opens its two worlds.
- A print plate, a picture for the home page, and smoother rods in the vector drawings.

## 5. Who read whom before writing
- `lanes.html`: 43 lanes and 2,950 commits, in the order of reading. The order comes from who names whose commit, and no clock is used. 6,283 places, each with its commit, file and line.
- What it shows: every lane had other lanes in its past, and each of the 903 pairs of lanes shares a past.
- Each of the 24 "agrees" relations of the claim graph is now judged. In 23, one side had the other's commit before it wrote. In one, a lane agrees with itself. None is independent. The claims page says so on each such line, with the exact places.
- 3D: a ring of threads that unrolls into a drawing. Choose a commit, and its past turns dark. Choose two, and the overlap is what they share.
- The reading table, a list, a print plate, and a picture for the home page.
- Three errors of mine, found while I checked this view and repaired before it was published:
  - My first scan found that one lane, "finster ten words", had read nobody. Its own text says that it uses a file of the framework lane, without naming a commit. Named files now count too. I read each of the 29 places by hand, and left out three that say the file was not there yet.
  - I counted a past by its highest number. That is wrong for lanes that worked in parallel. The pasts are now exact sets.
  - I compared time stamps of different time zones as text. They are used in one place only, to see whether a named file was there already.

## 4. Deep pass v110 and v111
- Took in the afternoon and evening rounds of 1 January: 74 claims, 70 relations, 2,922 records, 139 pinned commits. Eleven new claims. None changes the verdict.
- Shown as corrected, with the old text beside the new: seven reworded claims (audits N18 and N19), and one claim that moved from O1 to O2. My short labels of four claims now carry their condition, such as "on one supplied tape".
- Two rounds are both called "evening": the wave of 31 December and the round of 1 January. The atlas now tells them apart by their own lines in the pin list. My first build mixed them up, and the checks caught it.
- New in a claim's panel: the nearest published work, from section 8 of the joint audit, with links to each paper. It is that audit's reading, and the panel says so.
- The ring exhibit now says that the ring has no chords.
- Pictures on the home page are stored without loss. Lossy storage had bent the hue of thin lines, and a hue is a fact here.

## 3. Every mark carries one fact; the algebra as solid objects
Billy's rule, 1 January 2027: "ALL COLORS AND REPRESENTATIONS MUST HAVE MATHEMATICAL OR LOGICAL MEANING AND CLEANLY MAP". I checked the atlas against it. It failed in several places, and this is what changed.

**What was wrong, and what it is now**
- *Colours.* The role colours were chosen to look different, no more. Now they are one linear map: opposite roles have opposite colours, *price* is *derived* plus *countermodel*, *control* is grey. They are also further apart than before for colour-blind readers.
- *Blue links and sliders, bluish greys.* They said nothing. Everything that is not a role is now a pure grey.
- *Places in the claim graph.* A search had put claims where the wires were shortest. Now every place is computed from the facts: obligation, storey, support level, then role, round and name.
- *Claims about all four obligations* stood in some column. Now they are bars across all four.
- *Lines.* The dash patterns were arbitrary. Now the share of a line that is drawn says how tight the tie is, in quarters.
- *Glyphs.* A hexagon for a price and a diamond for a control said nothing. Now a price is a stack of coins and a control is the empty-set sign. A countermodel is two halves with the same outline, one filled and one not.
- *The first draft of the algebra models* used brass for five different things, and white and black for four. It was never published. The models were designed again in one grammar: white +1, black −1, grey no sign.

**New**
- `algebra.html`: five objects to work by hand, with conditions, sources, corrections, and a list of what is free in each drawing.
  - The cover. With contacts 12, 23 and 34, the corners, edges and faces of one solid are the 24 signed acts, the contacts and the relations. Every face turns the sign, so the two literal acts cannot be kept on two separate shells. Seven crossings are the least. All six contacts give eight such shells: 384 literal acts over 192 over 24.
  - Sixteen meetings, each as its own comparison graph, on a cube of four questions.
  - Eight one-bit rules on a cube of three questions: six with one quarter turn, two with three.
  - The strip of twin acts, with and without the half twist.
  - The odd ring, with legal hits by hand and two orders with opposite signs.
- `models/`: the same five objects as GLB, STEP and STL, from one geometry file. A path-traced picture, and a print plate.
- The contract `tools/encodings.json`, the key that is made from it, and the tests of it.
- The cover is checked a second time with other means: 2,304 contact steps against 8 by 8 integer matrices.

## 2. Deep pass v109, and the edit history
- Took in the midday round: 63 claims, 59 relations, 2,557 records, 104 pins. Six new claims, one claim moved from O3 to O1, four reworded.
- Every claim that a later edition changed now has a revision triangle. Its panel shows old text beside new, with the audit findings that name it. Relations that were redrawn or removed are listed too. All of it is read from the six committed editions of `dag.json` (v104 to v109): 44 changes to 23 claims, 17 relations redrawn, 9 removed.
- The layout is three times faster, and is kept when the graph has not changed.

## 1. First version (from deep pass v108)
- Data layer: the claim graph, 2,417 reader records, 127 cited records, 92 pins, kept word for word.
- Design system: six roles, three evidence levels and five relations, each with a shape as well as a colour. Light and dark.
- Claims view: 3D and plate, linked. Front view of the 3D scene equals the plate. Search, keyboard, table twin, formulas one click away.
- Premise withdrawal: take out a supplied premise and see which claims lose it, and whether the verdict still stands.
- Print plate of the claim graph, SVG and PDF.
- 77 checks and a self-test with 14 planted faults.

Note: version 108 held 2,417 reader records. The task text says about 2,550; that count includes the midday round, which came with version 109.
