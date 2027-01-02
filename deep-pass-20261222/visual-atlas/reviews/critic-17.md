> The raw report of the seventeenth AI reader of this atlas. It read all pages, print sheets and steps of the reading path, in version 29 of the atlas. The author of the atlas asked for it, and is an AI agent of the same family. Nothing is changed below this box. The programs that it names are not part of the atlas. What was done about each point: [REVIEW.md](../REVIEW.md), H1 and the following.

# Hostile review of the Obelisk visual atlas

Agent-written, 2 January 2027. I judged the still copy only. All states are at 1440 x 900 in light, if nothing else is said. I looked at all 14 pages, at three or more states of each page with a picture, at all 12 steps of the reading path, at all 16 print sheets and the two papers as PDF, at eleven pages in dark, and at twelve states on a phone (390 x 844). Where I give a number that a page does not print, I computed it from the page's own data.

**Severe:** a serious reader draws a false conclusion, or stops trusting the atlas. **Medium:** a reader misreads something, or gets lost. **Small:** friction.

Count: 14 severe, 22 medium, 8 small. Total 44.

Numbers that agree on every page where I found them: 202 worlds, 93 claims, 89 relations, 51 lanes, 40 trials, 153 of 15,625 charts, 0.2169. Numbers that do not agree: faults 9, 15, 22, 31 and 39.

---

## Severe

### 1. Worlds promises even shares for acts that the reader picks one by one
- **Where:** `worlds.html#w=6-4153`. Click two balls that a stick joins. Also step 2 of the path, `worlds.html?tour=2#w=2-1`, after a click on the two balls.
- **One sees:** "7 things after 1 act. 7 of 36 meanings are there. The shares even out. In the long run every meaning has the same share." I went on for 401 single acts and nearly always asked for the same meaning. It then had 49 % of all things. The sentence did not change. In step 2 these two stand side by side: "All shares are equal" and "The shares swing for ever".
- **Why it is a fault:** The sentence holds for complete rounds only. For single acts the atlas proves the opposite (Theorem 4, and `shares.html#single`: "One act at a time, any shares can come out in the limit"). So the newcomer reads the denial of the main result in step 2.
- **Repair:** Show the sentence only while every act so far came from the button "A round". After a single act write: "You chose the acts one by one. Then the shares can go anywhere. See Theorem 4."

### 2. "In rounds the shares tend to equal" is a sentence that the atlas itself calls false
- **Where:** `shares.html` (default, first and third panel), `shares.html#rounds`, the home card "What the order does to the shares", the Worlds button "The shares even out", `ledger.html#r=equal`, and the title of Theorem 5.
- **One sees:** "In rounds the shares tend to equal." The header says: "each order gives the shares another fate." Straight blue lines join the balls.
- **Why it is a fault:** `results.html`, section 9, lists this statement as an error in Proposition 13: "It said that in rounds the shares converge. That is true after complete rounds only." The margin of Theorem 5 says that inside round five one meaning can reach 99.9997 % of all things. The state `#rounds` says nothing of this, and its lines draw a calm way where the shares can go nearly anywhere. Worse: a completed level *is* a completed round. In the page's data the number of things is the same at all ten steps (13, 85, 3,653, 6,982,501, ...). So blue "equal" and red "anywhere in between" are one process, shown as two rivals.
- **Repair:** New title: "After each complete round the shares are nearer to equal. Inside a round they can go anywhere." Take the lines between the balls away, or draw a grey "not fixed". Make one panel of the two: "at the end of a round" and "inside a round". Change the header and the other places.

### 3. Join says that nobody has a contract for all four. Results gives one
- **Where:** `join.html`, button "What it shows"; path step 9; the home card. Against `results.html#proposition-13` and its section 7.
- **One sees:** "A full answer needs one contract that supplies all four at once. Nobody has one." Step 9: "nobody has joined all four." But Proposition 13 says: "The two together determine all four facts." Section 7 says: "Proposition 13 gives one contract in one abstract class of models, without a claim that it is least."
- **Why it is a fault:** This is the central open question of the atlas, and two pages answer it differently. Neither page names the other on this point.
- **Repair:** On Join write: "No trial of the lanes joins all four. In one abstract class of models two additions do settle all four (Proposition 13). Nobody has shown that they are the least, or that anyone can carry them out." Link both ways. Put the same line into step 9.

### 4. Supplied things stand in the colour of a proof
- **Where:** `islands.html#R24-02`, `#R64-14`, `#R53-35`, `#R26-01`. Also `ledger.html#r=equal`, section "Checked by the deep pass".
- **One sees:** A blue ball and "The reader gave it the role 'derived under its premises'", beside the quote "The availability of these unit lifts and actual legal controls remains a hypothesis." The same blue ball stands beside "Forced: every act that can happen happens: decision 3". The same words are amber at `#R63-02`, and `claims.html#n=J2-forced` uses them as its record for "rests on a supplied decision". "There is no grain. My lead was wrong." is red once and blue once. A note about a branch and a checkpoint is a "countermodel" once and "open" once. On Premises a program log stands without a comment: "a step and no last step are forced".
- **Why it is a fault:** The atlas exists to keep apart what is supplied and what follows. Here a hypothesis looks derived, and identical words have opposite colours. The page says "The reader gave it the role". The word AI does not stand on the page or in its key, and nothing says that two readers can differ on the same words.
- **Repair:** Take the colour from the claim graph where a quote backs a claim. Make all others grey, or say "label of one AI reader". Recheck by hand every blue quote that contains "hypothesis", "supplied", "forced" or "condition". Under the log write: "forced here means: if the rounds are granted".

### 5. "What rests on what" draws no support for 54 of 69 claims, and the withdraw tool hides it
- **Where:** `claims.html`; the home picture; path step 4. Then `claims.html#n=S-lift`, button "Withdraw this premise and see what loses it". Then `claims.html#n=S-prog`.
- **One sees:** Step 4: "93 claims, and under each one what it rests on." Home: "Each stands above what it rests on." But only 29 of the 89 lines are "rests on". Of the 69 claims that are not premises, 54 have no such line under them. They stand on "Level 1" together with 6 that have one. 14 of the 24 premises carry nothing and have no withdraw button, without a word. Withdraw "Contact lifts count as legal acts", and the banner says "6 claims lose a premise". "Opposite signs need an odd ring and a fit start" (its own text: "in a supplied signed lift") and "At any word length, the sign hides at rank one" (its own text: "signed-lift hypotheses") can never fall.
- **Why it is a fault:** The promise of the picture is false for most claims. "Nothing was recorded" and "stands on premises" look the same, against the contract's own test "Two different facts must never look the same". The note "The graph draws no premise here" comes only after a click.
- **Repair:** Give the 54 a look of their own, such as a dotted foot and the words "premises not drawn". Say the number in the header. Let the banner end with: "54 claims draw no premises. This answer does not cover them." Draw the missing lines where the text of a claim names its supply.

### 6. The four verdict bars claim more checking and more agreement than their cards have
- **Where:** `claims.html#n=Q`, the bars O1, O3 and O4; the home cards O1 and O3; the print sheet "What rests on what".
- **One sees:** O3 has half a ring and "rechecked here in part, own exact code". The two cards that carry it, "Conjugation alone cannot see the sign" and "An observer of grades alone can miss a twist for ever", have no ring and say "Reported". O1: "2 countermodels ... rechecked here in Lean", with a whole ring. Only one of the two was rechecked. O4: "4 later claims agree". Two of the four are cyan, "Experienced measure: not derived" and "Allowed words give no occurrence law". The O4 part of the panel says "Now: open".
- **Why it is a fault:** What was rechecked for O3 is "the discriminator and the silent-side control". The same panel says that edition v106 took that control away from under the verdict. An open claim cannot agree that something is shown not to be forced. And the home page promises: "Agreement that is not independent cannot look independent here." The Reading page counts "33 agreements, none independent". The bars and the sheet count them with no such word; only the panel has it.
- **Repair:** Give a bar the ring of its weakest carrier. O1: "1 of 2 rechecked". O3: no ring. Drop the count of agreements, or write "4 later claims, from lanes that had read it". Take open claims out of the count.

### 7. One claim is "Open" and proved at the same time
- **Where:** `papers.html`, last row of Paper 03. Print sheet "Three papers": right column and table.
- **One sees:** A cyan ring and "Open", and beside it "This atlas adds a proof for all." On the sheet the same claim is a blue ball under "The new theorems", and cyan "Open" in the table below.
- **Why it is a fault:** It cannot be both. The reader cannot tell which page is out of date. `gaussian.html` says that it is settled: "This was an open question of the deep pass."
- **Repair:** Use the state that `tools/papers_notes.json` already has: "Proved in this atlas", blue, no ring, "The deep pass has not rechecked it".

### 8. "Only if it looks back to the start" is denied on the same screen
- **Where:** `shares.html` (default, fourth card) and `shares.html#rule`; the sheet "Shares"; `claims.html#n=MD-memory`.
- **One sees:** Headline: "A fixed rule keeps the shares close to equal only if it looks back to the start." Under "On these terms": "Another way is to ask for the fifteen meanings in turn. That keeps the shares close to even as well. It reads no past".
- **Why it is a fault:** The condition is a counterexample to the headline. The atlas even draws such a run: target 15, "equal shares", under "One at a time". The true statement is about rules that rank acts by their pasts.
- **Repair:** "Among rules that rank acts by their pasts, a fixed look-back is not enough." Put the other way beside it, not in the small print.

### 9. The same start gives 25 things on one page and 85 on another
- **Where:** `worlds.html#w=5-153&r=2` against `shares.html#rounds`, "Computed again for this picture". Also path steps 2 and 3.
- **One sees:** Five things in a line, each pair acts once. Worlds: 9, 25, 169, 7,513 things after rounds one to four. Shares: "13, 85, 3,653 and 6,982,501 things". Step 2 says of two things: "1 act is possible." Step 3 lists for two things: "1 x meets y", "2 y meets x".
- **Why it is a fault:** Worlds counts a pair once, Shares and Twins count it in both orders. No page says that the two differ. Both call their numbers exact. A mathematician who checks one against the other will believe neither.
- **Repair:** Use one convention everywhere. If not: on Worlds write "x with y and y with x is one act here. On Shares and in the results it is two." Say that the long run is the same, if that is so, with its reason.

### 10. Step 6 prints "71 + 64 = 7" and calls it plain arithmetic
- **Where:** `algebra.html#e=lap` (path step 6), middle column and the panel, "Who checked it".
- **One sees:** "Act 4: 64 hits 71, and 71 + 64 = 7." And: "That 7, 39, 103 and 71 add up to zero is plain arithmetic." They add up to 220.
- **Why it is a fault:** The plus is addition without carry (exclusive or). No sentence of the page says so. The only hint is inside a quoted record far below ("its four masks XOR to zero"). Nor does the page say what the numbers are. Step 6 begins: "From 7 to 39, 103, 71, and home again." Here I stopped following the path. The step also says "Try the five cases", and the page shows six rows and says "In all six cases".
- **Repair:** First line of the exhibit: "The numbers are names. Each is a row of yes and no, read as binary digits. Plus means: add without carrying. So 71 + 64 = 7." Replace "plain arithmetic" with this rule. Use one number of cases.

### 11. The verdict step of the path cannot be read
- **Where:** `claims.html?tour=4#n=Q`. Also at 390 x 844.
- **One sees:** The whole plate in a part of the window. The middle text size is 3.8 px on a desktop and 1.7 px on a phone. The text says "The dashed amber boxes at the bottom are premises that someone supplied." These boxes are faded to near white, and the legend covers part of them.
- **Why it is a fault:** This is the step that gives the answer. A newcomer sees grey dust, and is told to look at the one thing that is faded.
- **Repair:** Make a small figure for this step: four bars, the nine countermodels with names, and the premises below in full amber. If the plate must stay, open it at reading size on O1 and do not fade Level 0.

### 12. "Open" means the opposite of its colour on the home page
- **Where:** `index.html`, title, second paragraph and the four cards. `results.html`, title of section 2. Against the key, `index.html#key`.
- **One sees:** "Even then the answer stays open." Each card says "Still open." under a red halved disc, the sign for a countermodel. The key says "Open: Not settled", cyan. In the colour map of the key the two stand at opposite ends: "shown not to be forced" and "not settled".
- **Why it is a fault:** A newcomer reads "open" as "nobody knows". The claim is the reverse: it is shown that the rules do not decide. This is the first thing that the atlas says, and its own colour map contradicts the word.
- **Repair:** Say "not fixed" or "free" for what is shown not to be forced. "What the primitives force, and what they leave free." "Even then the rules do not fix the answer." Keep "open" for the cyan ring only.

### 13. In dark mode the legends name the wrong marks
- **Where:** `corrections.html?theme=dark`, chart "Every finding of every audit" and the block. `papers.html?theme=dark#cell` and `#four`. `islands.html?theme=dark#R24-02`. A reader whose system is set to dark gets this mode without asking for it.
- **One sees:** Corrections: "Black: high (215). Grey: medium (483). Pale: low (620)." But here the high findings are white, and the low ones are dark grey. "Black plate: the new words name a finding": these plates are white. Papers: "The black balls are the corners of a 16-cell", "On the six dark edges", "The dark line": all are white. Quotes, key: "Black column with a pin": it is white.
- **Why it is a fault:** On Corrections the legend reads backwards. Who looks for "Pale: low" finds the 215 high findings. And the key on Claims says: "a darker mark has more shown, in light mode and in dark mode". On the dark ground that makes the unproved brightest: open has a contrast of 11 to 1, supplied 10.5 to 1, derived 5.3 to 1, price 3.4 to 1.
- **Repair:** Use no word for a grey tone in running text. Put the mark itself into the sentence, drawn in the current theme. Or change the words with the theme. In dark mode turn the scale of lightness round too.

### 14. "By lot: equal, but slowly" is not what the data show, and it has the sign of a proof
- **Where:** `shares.html` (default, fifth panel against the first) and `shares.html#lot`.
- **One sees:** "In rounds: equal" beside "By lot: equal, but slowly". A purple "Price" chip stands over a simulation.
- **Why it is a fault:** The panels have different ranges, and none is named. The rounds are drawn up to a number of things with 1,683 digits, the lots up to 30,005 things. I compared them at equal numbers of things, from the same five things. The measure is the largest gap among the four shares. In rounds, at 3,653 things: 0.048 away from equal. By lot, middle run: 0.048 away at 2,005 things, 0.034 at 5,005. So the middle run is not slower. Only the worst runs are: one in twenty is still 0.16 or more away at 30,005. "Slowly" is also a clock word for a count of things. And the page says "Nothing here proves it" and "a simulation has no evidence role", but "Price" means a proved cost.
- **Repair:** Write the range under each panel. Title: "By lot: near equal in most runs, far off in a few". Take the chip away, and do not show a claim about fixed rules as "The claim it shows".

---

## Medium

### 15. One result has four statuses and two prices
- **Where:** "Equal shares": `ledger.html#r=equal`, `claims.html#n=R5-conv`, `results.html#theorem-5`, the sheet "All 202 worlds".
- **One sees:** Premises: "Checked for starts of up to nine things", on 9 premises. Claims: "The limit itself is a written proof, with Lean ... that was not run here", on 1 premise. Results: "Complete on this page". Worlds sheet: "proved by the deep pass".
- **Why it is a fault:** What does the result cost, and who proved it? The pages that were made to answer this give four answers.
- **Repair:** One status line, used by all four: who proved what, for which starts, on which premises. Let the one premise on Claims open into its nine parts.

### 16. Blue means "proved for all" and "checked on a list"
- **Where:** The key on `claims.html`; `ledger.html#r=speed` ("How fast the shares even out") and `#r=equal`; `papers.html`, last row.
- **One sees:** In one key: "comes out of a proof" and "Proved or computed". Blue balls stand on "checked against the exact process on two small starts only" and on "7,827 cases, and a sketch of a proof".
- **Why it is a fault:** For a mathematician this is the most important difference of all, and the colour hides it.
- **Repair:** Two looks: a full ball for a proof of all cases, a ball with a cut for a finite check. Write the range under the name.

### 17. It is not clear how many primitives there are, and what "F" and "register" mean
- **Where:** `index.html`; `ledger.html`; `results.html#theorem-1`; the key on `claims.html`; `algebra.html`.
- **One sees:** Home: "two primitives". Premises: ten stones on the ground, F1, F2, "D2, D3", F5, F7, F8, F13, F18, F12, F4. Results: "A primitive among F1 to F22", after "the findings of the collection's foundations file". Key, under "F and a number": "A numbered part of the specification of .obl". Premises says "3 of its 18 main results stand on the register alone", and quotes "Only the algebra rests on R alone". Algebra says "Nothing here is derived from the primitives alone". No page says what the register is.
- **Why it is a fault:** Everything is measured against this ground. A reader cannot say what it is.
- **Repair:** One box, linked from every page: "The register is this document. F1 and F2 are its two primitives. These eight entries are definitions or readings on top of them." Give the parts of .obl another letter.

### 18. The stopped world costs nothing on one page and something on three
- **Where:** `ledger.html#r=static` against `twins.html#O1`, the home card O1 and `results.html#theorem-1`.
- **One sees:** "What was supplied for it: Nothing." Against: "Added before the question can be asked: Acts that make new things, and a record of them."
- **Why it is a fault:** This is the first countermodel, and the page "What each result costs" gives it the price zero. The other pages say that without acts the question does not exist.
- **Repair:** Put the addition on that tower as a cage. Or rename the tower: "The table alone does not speak of steps".

### 19. "Act" has three meanings
- **Where:** Path steps 2, 5 and 6; `worlds.html`, "What it shows"; the key on `claims.html`; `results.html`, Definitions 3 and 4.
- **One sees:** Step 2: an act makes a third thing, and both makers stay. Step 5: "acts that swap two of them", and nothing new comes. Key: "a value changes: the new value is the sum of the two". Worlds: "An act is a transvection." Results: the *turn* is the transvection, and the act makes a thing.
- **Why it is a fault:** The basic notion changes between steps without a word. "An act is a transvection" contradicts the atlas's own definition.
- **Repair:** Three words: "act" makes a thing, "turn" changes a value, "contact" swaps two marks. Begin step 5 with: "Here nothing new is made." On Worlds: "the new meaning is the image of one maker under the transvection by the other".

### 20. The home page does not say what Obelisk is, or what there is to prove
- **Where:** `index.html`, first screen.
- **One sees:** "Obelisk starts from two primitives." Then: "The two say nothing about acts, bearers, signs or measure." Then the verdict: "none of the four is forced".
- **Why it is a fault:** I never learned whether Obelisk is a theory, a language or a program. And a graph with one edge cannot force anything about acts. So the verdict follows at once, and a mathematician asks why it needs 93 claims, and leaves.
- **Repair:** One sentence on what Obelisk is. Then: "That two axioms of a graph say nothing about acts is immediate. What is not immediate: what stays free after each addition, and which rule fixes it. See Theorems 4 to 7."

### 21. The word list says "This is the whole list", and the main words are missing
- **Where:** `claims.html`, "How to read this", "Special words in the claims".
- **One sees:** 33 entries, such as "C76" and "graded law". Not there: other, meaning, register, ledger, lane, deep pass, obligation, contract, bearer, family, handoff. Most page headers say "Built from deep pass v122".
- **Why it is a fault:** A reader who meets "lane" or "deep pass" has nowhere to go. The same four things are called questions, obligations and facts.
- **Repair:** Add these words first. Put the list on every page. Use one name for the four.

### 22. The two faces of O4 are equal because a number was rounded
- **Where:** `twins.html#O4`.
- **One sees:** Both faces say "Over 94,000 acts". Below: "After 94,899 acts" and "After 94,894 acts". "What the face leaves out" names only the shares.
- **Why it is a fault:** The home page promises faces that are "equal down to the pixel", and the header says that they "are computed". Here the true numbers would tell the two worlds apart. The page prints them below the faces, but it does not list the rounding under what the face leaves out. So it looks like a trick.
- **Repair:** Run both worlds for the same number of acts, and print that number.

### 23. The fact in O3 is not the fact that differs
- **Where:** `twins.html#O3`, middle column.
- **One sees:** "The fact: Can the relative sign be read?" Answers: "+1" and "-1".
- **Why it is a fault:** That is a yes-or-no question. The two worlds differ in which sign it is, not in whether it can be read. A logician will think that the countermodel is for another claim.
- **Repair:** "The fact: which sign has the act, against the reference?" Then: "Both faces are the same, so the face cannot tell. So the sign cannot be read from it."

### 24. AI sessions carry the names of scientists, and the page does not say so
- **Where:** `lanes.html`, `islands.html`, `claims.html#n=J2-pauli`; the sheet "Which quotes are alike", group 14.
- **One sees:** Threads named "turok", "Ellis", "finster ten words", "Lincoln". A claim that ends with "(Turok)". "Maldacena session". The word AI does not occur on the Reading page or the Quotes page, nor in their keys. Only the strip of path step 11 says "AI sessions".
- **Why it is a fault:** A physicist will take these for known colleagues who contributed or agreed. That is the quickest way to lose trust.
- **Repair:** "AI lane 'turok'" in every label. One line in the header: "Lanes are AI sessions. Some carry the name of a scientist, who did not write or approve them", if that is the fact.

### 25. Words of peer review stand where there was none
- **Where:** `results.html#theorem-4` and `#theorem-6`, "Known before"; `claims.html#n=Q`, panel.
- **One sees:** "The referee names Niederreiter ... as the source. We did not see that text." "Each has a published countermodel. I rechecked those for O1".
- **Why it is a fault:** In a paper "the referee" is a human expert of a journal, and "published" means a journal or a preprint. Here the referee is an AI agent, and "published" means pushed to a branch. "I" is never named. The review log (B10) calls the word "published" fixed, but it still stands on the verdict.
- **Repair:** "An AI referee names". After the quote: "'Published' here: in a repository, not refereed. 'I' is the AI agent of the deep pass."

### 26. The home page counts partial Lean proofs as if some were full
- **Where:** `index.html`, the two boxes "For specialists"; `results.html`, "Status".
- **One sees:** "7 of them checked in Lean 4, in full or in part". In the margins of `gaussian.html` each of the seven names something that Lean does not cover. None is full. Theorem 6 counts, and its margin says "Not parts (a), (b) and (c)". Results: "Lean 4 ... checks the proofs of most statements for all cases". Of its 12, eight name a limit.
- **Why it is a fault:** "Checked in Lean" is the strongest word that the atlas has. The first page spends it too freely.
- **Repair:** Two numbers for each paper, such as "in full: 0, in part: 7". On the home page: "Lean proves the inequality for matrices, not that the matrices belong to states."

### 27. "An audit of the deep pass confirmed them" sounds independent
- **Where:** `index.html`, second box; `papers.html`, several rows ("Confirmed by the same audit").
- **One sees:** A confirmation by another party.
- **Why it is a fault:** The atlas's own Reading page, with "deep pass" and "this atlas" chosen, says: "Not independent. deep pass had this very commit of this atlas in its past when it wrote."
- **Repair:** "Another AI session, which had read this proof, derived it again and found no error."

### 28. Hadamard's inequality is shown without its name
- **Where:** `papers.html?tour=10#box` and `papers.html#box`.
- **One sees:** "For free fermions this atlas has a proof. In the smallest case it says: of all ellipsoids that touch the six sides of a cube, the ball is the largest. ... No human expert has reviewed it yet."
- **Why it is a fault:** That sentence is Hadamard's determinant inequality, known since 1893. It reads as if the atlas claimed it, and as if it still needed a review. The name stands only inside two proofs on `gaussian.html`.
- **Repair:** "That the ball is the largest is Hadamard's inequality (1893). New here, as far as checked, is that the three-party amount is this quotient of volumes."

### 29. "Who read whom" says more than the record
- **Where:** `lanes.html`, title; `lanes.html` in "Table", heading "Lane it read".
- **One sees:** A dense table under "Lane it read". Of its 1,852 filled cells, 1,012 are of the kind "only through other lanes". The key says that the record cannot show "how closely something was read".
- **Why it is a fault:** More than half of the cells show that a text lay in the past of a lane, not that the lane read it.
- **Repair:** Title: "Whose work lay in whose past". Heading: "Lane in its past". Keep "read" for the two darker tones.

### 30. The Reading page opens with a growth curve that is made by sorting
- **Where:** `lanes.html`, default.
- **One sees:** A filled grey ground that rises from the lower left to the upper right.
- **Why it is a fault:** The lanes are sorted by rank, and the height is the rank. So the rise is there by construction. It looks like growth over time. The fill between two lanes "says nothing", by the contract. The chosen commit has 50 of 50 lanes in its past, so the difference between "Strong" and "Pale" cannot be seen.
- **Repair:** Open with the table, or with a commit that lacks a third of the lanes. Draw steps or single posts, not a filled slope.

### 31. Claims has a time axis
- **Where:** `claims.html`, "3D", "Side" (and "Angle").
- **One sees:** Along the floor, in equal steps: "Night, Dec 31", "Dawn", "Morning", "Midday", "Afternoon", "Evening", "Late-evening", "Night, Jan 1 to 2", "Jan 2". Claims stand over them from left to right.
- **Why it is a fault:** That is how a timeline looks. The note "collection metadata" is small and in a corner. The numbers under the labels add up to 91, and the title says 93. Nine check boxes for the same batches take a full line above every state of this page.
- **Repair:** Call the batches "batch 1" to "batch 9", and put the hours into the panel. Close the sheets by default. Say "91, and the two beams".

### 32. 17 of the 40 trials "to supply more than one at once" stay inside one question
- **Where:** `join.html?tour=9`; the header of `join.html`.
- **One sees:** "These are the 40 trials on record to supply more than one at once." "In 17 the supplies fit". The grid shows 3 + 11 + 3 trials with one dot.
- **Why it is a fault:** The step asks whether one contract can supply all four. Loops at one corner say nothing about that. Of the 23 trials that do join, 11 fit, 11 do not, and one is open.
- **Repair:** Say these numbers first. Draw the 17 loops pale, or leave them to a button.

### 33. "What was corrected" counts praise as faults and a version number as a correction
- **Where:** `corrections.html` and path step 12.
- **One sees:** "53 audits found 1,380 faults and remarks." 62 of these are "checked and found right". Of 215 high findings, 111 are rings: no text names them. The passage that stands first under "Changed most often" has 30 changes. In 28 of them only digits changed, such as 121 versions to 122 versions.
- **Why it is a fault:** The reader wants one number: how many faults were fixed, and how many not. The page does not give it. And the passage that "changed most often" is a counter.
- **Repair:** "1,318 findings, and 62 checks that found no fault." For each high finding: fixed, not fixed, or not known. Leave out changes of digits only. Put the flat chart of the print sheet on the page; it can be read, and the block cannot.

### 34. "One visual language" is not kept for black, white, grey and the three rings
- **Where:** `index.html#key` against the pages.
- **One sees:** Home card of Algebra: "Grey has no sign, white is +1, black is −1." Worlds: dark is "there at the start", light "came by acts". Corrections: black is "high". Quotes: black is "the quote that you opened". The globe of three grey rings means equal shares (Shares), "all four: no trial" (Join), and that the model fails (24-cell). On Quotes grey is "no role, or more than one": 2,332 quotes and 42 quotes. Key: "nothing is there for looks alone". Contract: "Width and depth: Nothing", "Size of a card: Nothing".
- **Why it is a fault:** Who comes from Algebra reads a white ball on Worlds as +1. Two facts in one grey break the atlas's own test.
- **Repair:** Say: "Colours mean the same on every page. Black and white do not; each page says what they mean." Give the three rings one meaning. Give "more than one role" its own mark.

### 35. The first picture cannot be read, and the home page has no key button
- **Where:** `index.html`, top right; `claims.html`, "3D".
- **One sees:** About ninety marks without names. Five kinds of line and the depth have no words beside them. "Level 1" stands there twice, and there is no "Level 3" (the view "Front" has one). The amber cages are the palest marks, about 1.9 to 1 against the page. Home is the only page without "How to read this". The key is 6,700 px further down, and no link leads there.
- **Why it is a fault:** Step 1 is called "A very small start", and beside it stands the most complex picture of the atlas. And the supplied premises, the main message, are what one sees least.
- **Repair:** Put a graph with two dots and one line beside step 1. In the hero show the four bars and their countermodels only. Draw the cages darker. Add the button.

### 36. Quotes that "say nearly the same" only share words
- **Where:** `islands.html`, header, and the home card.
- **One sees:** "Raise the level, and only quotes stay that say nearly the same." At the bottom of the panel: "Likeness counts words, not meaning."
- **Why it is a fault:** At the default level 0.35 a question and its answer are in one group: `#R62-73` "Does Obelisk actually require an enduring individual source at all" and `#R72-89` "NO." Their likeness is 0.61.
- **Repair:** "Only quotes stay that share most of their weighty words. They can say opposite things."

---

## Small

### 37. Worlds promises meanings that the chosen law never reaches
- **Where:** `worlds.html#w=6-4153&law=first&r=1`.
- **One sees:** "It can reach 36 meanings." And: "11 of 36 meanings are there. The law owes nothing any more, so here it ends."
- **Why it is a fault:** Under this law it cannot reach 36. The word "end" has two meanings too: the sheet says "where each one ends", and the law in use "never ends".
- **Repair:** "If all pairs act, it reaches 36. Under this law it stops at 11." Say "closes on a family" for the first kind of end.

### 38. False and open claims are marked "New"
- **Where:** `papers.html`, rows "The lift to two qubits is unique" and "If one party is maximally mixed, the amount is at least one quarter".
- **One sees:** "False as stated" and "New, as far as checked" in one row. "Open" and "New" in the other.
- **Why it is a fault:** A false claim is not a new result. The mark belongs to the failure, or to nothing.
- **Repair:** Head the column "Was the claim, or its failure, known?" Leave the dots empty for open claims.

### 39. Home counts do not match the pages
- **Where:** `index.html`, cards.
- **One sees:** "20 claims with their sources, three exact exhibits". The page has 24 rows and five exhibits. "One new theorem". The page has six rows "new result, not in the paper". "Exact up to numbers with 421 digits". The rounds go to 1,683 digits.
- **Why it is a fault:** Home says that each view is "checked against the source counts". Three counts on home itself are not.
- **Repair:** Count them from the data, like the other cards.

### 40. The Algebra key is not complete
- **Where:** `algebra.html`, "How to read this", "Every mark of this view, and the fact it stands for".
- **One sees:** No entry for the black rings and white arcs (Quarter turns), the arrows on the ring (The odd ring), and the height of a case (Sixteen meetings). They are explained only in "What it shows".
- **Why it is a fault:** The heading promises every mark.
- **Repair:** Add the three lines, or change the heading.

### 41. The print sheets explain things that are not on the paper
- **Where:** Sheets "Shares", "Twin worlds", "Who read whom", "Which quotes are alike", "What was corrected".
- **One sees:** Shares: "the number of things that the slider says", four times, and "the page names the other two". Its key explains a "dark band, pale band" that is not drawn. Twins explains "Pale box" and "Dashed amber frame under a face"; Who read whom explains "Filled and outlined"; none is drawn. Quotes: "Seven tones from 0.12 to 0.60" without a scale, and all above 0.60 looks the same. Corrections: the same dash for "named in a text" (27) and "not named" (35).
- **Why it is a fault:** Paper has no slider. Two facts share one mark in the key itself.
- **Repair:** Make the key from the marks on the sheet. Print the value of the slider. Draw a scale of tones. Draw the second dash hollow.

### 42. Raw code marks stand in the text
- **Where:** `join.html#t=contract` ("**Additional operational premises:**"), `claims.html#n=Q-join` ("$(0,8,8,6)$"), `claims.html#n=Q` (backticks round Happen.lean), `islands.html#R64-14` ("*Forced:*"), `results.html`, section 9, and page 16 of its PDF ("*Theorem 7, the word shape.*" with its stars).
- **Why it is a fault:** It looks unfinished, and on Results it is the page's own text.
- **Repair:** Render the marks in quotes, as the page does for formulas. Fix the nested emphasis in section 9.

### 43. Words lie on top of each other
- **Where and what one sees:** `algebra.html#e=turns`: "sign on yxDrag to turn". `claims.html`, 3D, Side: "Jan 2Drag to turn"; Front: the note at the upper right lies on the cyan frame. `lanes.html?tour=11`: the note at the foot lies under the threads, and "0 hand-overs" is cut. `algebra.html#e=band`: the last column of the table is cut. `claims.html`, default: the legend covers the lowest cards. After "Withdraw": the banner covers the cyan question.
- **Why it is a fault:** Labels are lost at a common window size.
- **Repair:** Put the hints outside the picture. Keep a margin for the legend and the banner.

### 44. Names of pages do not match the words in the text
- **Where:** The bar on every page; `worlds.html`, "What it shows".
- **One sees:** The text sends the reader to "the ledger". The bar has no "Ledger"; the page is called "Premises". "Reading" opens the lanes. But "reading" is also a batch ("reading rounds"), an interpretation ("Readings of the register"), a value ("What each slot reads"), an extra observation (Twins) and the path itself.
- **Why it is a fault:** One cannot find the page by its name, and one word has six meanings.
- **Repair:** Call the pages "Premises" and "Lanes" everywhere. Say "interpretation" for a reading of the register, and "batch" for a round.

---

## The reading path, as a newcomer

| Step | Where I got lost | Word used before it is explained | Fault |
|---|---|---|---|
| 1 | The text is clear. The picture beside it shows 93 claims | F1, primitives, derived, price | 35 |
| 2 | After one act: "equal" and "swing for ever" together | meaning, register, silent, rounds, reciprocals | 1, 9 |
| 3 | Two things now have two acts, and step 2 said one | source, sign, face, obligation, testable | 9 |
| 4 | Nothing can be read, and the amber boxes are faded | primitives, verdict, level, round | 11, 5 |
| 5 | An act no longer makes a thing. It swaps two marks | marks, signed act, literal act, lift, shell | 19 |
| 6 | **Here I gave up.** 7, 39, 103, 71 come from nowhere, and 71 + 64 = 7 | lap, home, holds, resident, parent, roster, handoff | 10 |
| 7 | I am back. "Kind" here is "meaning" in step 2 | measure, and the four corners "other to A, to B" | 2 |
| 8 | The idea is clear. The signs on the cages are not | register, reading, W, I, P1, S0 | 17 |
| 9 | 17 of the 40 strands do not join anything | contract, supply, trial | 32, 3 |
| 10 | Another subject. No sentence leads back | free fermions, party, mode, GM2, Lean | 28 |
| 11 | The text is clear. The picture looks like growth | lane, commit, hand-over, pinned | 30, 24 |
| 12 | The path ends in the history of a file called STATE | edition, plate, audit | 33 |

Step 1 asks: "What follows from that alone?" No step answers it in one sentence. The last step should.

## Do not touch: these parts work

1. The box "No human expert has reviewed them", the line "0 reviews by a human expert so far", and the margins of Results (proof, Lean, tested, review).
2. The grid on Premises with the three buttons "everything", "the three readings", "nothing".
3. The ball in the box and Figure 1: the map is linear, and picture, volume and number agree.
4. The grid of dots under the Join picture, with "An empty place is no result"; the list of agreements on the Reading page; "So this is not a count of independent voices" on Quotes.
5. The gallery of the 202 worlds and the table of the five families on its sheet. I checked the table and the counts, and they are right.
