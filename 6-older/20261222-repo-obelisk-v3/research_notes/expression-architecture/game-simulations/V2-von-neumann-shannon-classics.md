# V2. Von Neumann, Shannon and the classics, read in the original

2026-11-27. Second pass, lane "primary classics". Follows `BRIEF-2.md`.

## How to read the marks

- `[full]` the whole text was read.
- `[sect]` the sections named were read in full; the rest of the work was not.
- `[search]` passages were found by text search and only the passage and its surroundings were read.
- `[ocr]` read through machine reading of a page scan. Letters and especially formulas can be wrong.
- `[secondary]` known only through another source, which is named.
- `[memory]` stated from memory, not from a text read in this pass.
- `[mine]` my own setting-beside, translation or arithmetic.

**One departure from the brief's contract, item 2.** I work under a standing limit on reproducing
in-copyright text: no sentence-length quotations from works still in copyright. So verbatim sentences
appear here only from (a) von Neumann's two German papers of 1927 and 1928, which are in the US
public domain, each with my own English rendering marked `[mine]`, and (b) one line of the 1982
Shannon oral history. For every other source I give the source's own technical terms in *italics*,
a close paraphrase that keeps its hedges, and the exact section, page and URL where the sentence
stands, so the passage can be pulled. Where the brief wanted the source's words and I give a
pinpoint instead, that is why.

## Read in full

| Source | URL read at | What was read |
|---|---|---|
| J. v. Neumann, "Zur Theorie der Gesellschaftsspiele", Math. Annalen 100 (1928) 295–320, German original | https://gdz.sub.uni-goettingen.de/download/pdf/PPN235181684_0100/LOG_0013.pdf | `[full][ocr]` all 26 pages; the proof in §3 skimmed |
| Same, English translation by S. Bargmann, "On the Theory of Games of Strategy" (1959) | https://cs.uwaterloo.ca/~y328yu/classics/vonNeumann.pdf | `[full][ocr]` the scan is two-up and the reading is patchy; used to check my German reading |
| von Neumann and Morgenstern, *Theory of Games and Economic Behavior*, text of the third edition (1953 printing; first edition 1944) | https://archive.org/download/in.ernet.dli.2015.215284/2015.215284.Theory-Of_djvu.txt | `[sect][ocr]` §2.2.3–2.2.4, §3.8.1, §4.1.2, §4.3–4.8, §6.1–6.4, §9.1.5, §11.1, §11.3–11.4, §14.1–14.8, §15.6–15.8, §17.1–17.3, §17.5–17.7 (statements, not proofs), §17.11, §18.6–18.7, §19.2, §20–21, §25.1–25.2, §30.1.1. About 60 of 640 pages |
| J. v. Neumann, "Thermodynamik quantenmechanischer Gesamtheiten", Gött. Nachr. 1927, 273–291 | https://gdz.sub.uni-goettingen.de/download/pdf/PPN252457811_1927/LOG_0020.pdf | `[search][ocr]` pp. 275–277 and footnote 18 on p. 281 |
| von Neumann, *Theory of Self-Reproducing Automata*, ed. Burks (1966) | https://archive.org/download/theoryofselfrepr00vonn_0/theoryofselfrepr00vonn_0_djvu.txt | `[sect][ocr]` Part I Third Lecture (pp. 57–62), end of Fourth Lecture (p. 66), Fifth Lecture (pp. 74–87); Part II §1.1.2, §1.6.3.1, end of §1.7.3, §1.7.4.2, §1.8, §2.1.1. Much of Part I is Burks's summary in square brackets, and I say so where it matters |
| J. Nash, "Non-Cooperative Games", Annals of Math. 54 (1951) 286–295 | https://www.cs.vu.nl/~eliens/download/paper-Nash51.pdf | `[sect][ocr]` introduction, definitions, Theorems 1–2 (statements), "Applications" |
| J. Harsanyi, "Games with Incomplete Information Played by 'Bayesian' Players, Part I", Management Science 14 (1967) 159–182 | https://www2.cs.siu.edu/~hexmoor/classes/CS491-F10/Harasyani.pdf | `[sect]` abstract, contents, glossary, opening of §1 with footnote 2 (pp. 159–164) |
| R. Aumann, "Agreeing to Disagree", Annals of Statistics 4 (1976) 1236–1239 | http://www.ma.huji.ac.il/~raumann/pdf/Agreeing%20to%20Disagree.pdf | `[sect][ocr]` p. 1236 and the definitions on p. 1237; proof and example not read |
| C. Shannon, "A Mathematical Theory of Communication" (1948) | https://people.math.harvard.edu/~ctm/home/text/others/shannon/entropy/entropy.pdf | `[search]` introduction, §6 on H, §12 on equivocation |
| C. Shannon, "Communication Theory of Secrecy Systems" (1949) | https://www.cs.virginia.edu/~evans/greatworks/shannon1949.pdf | `[search]` summary (pp. 656–659), §2 (pp. 661–663), §10 perfect secrecy (pp. 679–680), §21 with footnote 12 (pp. 703–704) |
| C. Shannon, "Programming a Computer for Playing Chess" (1950) | https://www.pi.infn.it/~carosi/chess/shannon.txt | `[search]` §2 and the start of §3–5 |
| C. Shannon, oral history interview by R. Price, 28 July 1982 | https://ethw.org/Oral-History:Claude_E._Shannon | `[search]` the passages on entropy, von Neumann, cryptography, Turing, minimax |
| M. Tribus and E. McIrvine, "Energy and Information", Scientific American 225(3) (1971) 179–190 | https://www.esalq.usp.br/lepse/imgs/conteudo_thumb/Energy-and-Information.pdf | `[search]` the passage under "What's in a name?" |
| A. Liversidge, "Profile of Claude Shannon" (1987) | https://gwern.net/doc/cs/algorithm/information/1987-liversidge.pdf | `[search]` passages on the mind-reading machine, Wiener, entropy |
| L. Szilard, "On the Decrease of Entropy in a Thermodynamic System by the Intervention of Intelligent Beings" (1929; English translation 1964) | https://fab.cba.mit.edu/classes/862.22/notes/computation/Szilard-1929.pdf | `[sect]` pp. 301–305; equations did not extract |
| R. Landauer, "Irreversibility and Heat Generation in the Computing Process" (1961) | https://fab.cba.mit.edu/classes/862.22/notes/computation/Landauer-1961.pdf | `[sect][ocr]` abstract, §1, §3, §4, summary; §5–6 (switching kinetics) not read |
| C. Bennett, "The Thermodynamics of Computation — a Review" (1982) | https://fab.cba.mit.edu/classes/862.22/notes/computation/Bennett-1982.pdf | `[sect]` abstract, §1, start of §3 (Brownian copying), §5; rest not read |
| J. Maynard Smith and G. Price, "The Logic of Animal Conflict", Nature 246 (1973) 15–18 | https://www.energia.mta.hu/~szabo/EGT20/library/maynard_n73.pdf | `[full]` |
| R. Axelrod and W. Hamilton, "The Evolution of Cooperation", Science 211 (1981) 1390–1396 | http://www-personal.umich.edu/~axe/research/Axelrod%20and%20Hamilton%20EC%201981.pdf | `[sect]` summary, "Strategies in the Prisoner's Dilemma", "Robustness", "Stability" (opening), "Initial Viability" (opening) |
| W. Press and F. Dyson, "Iterated Prisoner's Dilemma contains strategies that dominate any evolutionary opponent", PNAS 109 (2012) | https://pmc.ncbi.nlm.nih.gov/articles/PMC3387070/ | `[sect]` abstract, introduction, the two "extortion" sections; appendices not read |
| A. Rapoport, D. Seale, A. Colman, "Is Tit-for-Tat the Answer?", PLoS ONE 10(7) (2015) | https://journals.plos.org/plosone/article/file?id=10.1371/journal.pone.0134128&type=manuscript | `[sect]` abstract, introduction, the wins-versus-points reanalysis |
| R. Lewontin, "The Units of Selection", Ann. Rev. Ecol. Syst. 1 (1970) 1–18 | https://joelvelasco.net/teaching/167/lewontin%2070%20-%20the%20units%20of%20selection.pdf | `[sect]` pp. 1–2 and the closing paragraph (pp. 15–16); the middle only by search |
| G. Price, "Selection and Covariance", Nature 227 (1970) 520–521 | https://www.dynamics.org/Altenberg/LIBRARY/REPRINTS/Price_selection_Nature.1970.pdf | `[ocr]` the scan cuts the margin and mixes two columns; I could read the set-up and one remark, not the equations |
| G. Akerlof, "The Market for 'Lemons'", QJE 84 (1970) 488–500 | https://www.sfu.ca/~allen/Ackerlof.pdf | `[search]` §II opening (pp. 489–490) |
| M. Spence, "Job Market Signaling", QJE 87 (1973) 355–374 | https://www.sfu.ca/%7Eallen/Spence.pdf | `[search]` §3–4 (pp. 358–360) |
| *Thomas' Calculus*, Twelfth Edition (Weir, Hass), text of a scan | https://archive.org/download/thomas-calculus-12th-edition_202601/Thomas_%20Calculus%20%2812th%20Edition%29_djvu.txt | `[search][ocr]` preface line, contents, §9.5 opening and its exercises 9–13, a Chapter 3 exercise. 11th and 14th edition texts searched for the same words |

## Part I

### 1. Von Neumann 1928: what the paper does, in its order

**The question and the circle.** The paper asks how one of n players must play to get the most
favourable result, and says at once that the question is not clear, because each player's fate
depends on the others, who are moved by the same motives.

> "Man fühlt, daß ein gewisser Zirkel im Wesen der Sache liegt." (Einleitung 1, p. 295)
> `[mine]` One feels that a certain circle lies in the nature of the thing.

**Any event can be read as a game.**

> "Und letzten Endes kann auch irgendein Ereignis, mit gegebenen äußeren Bedingungen und gegebenen
> Handelnden (den absolut freien Willen der letzteren vorausgesetzt), als Gesellschaftsspiel
> angesehen werden, wenn man seine Rückwirkungen auf die in ihm handelnden Personen betrachtet."
> (p. 295)
> `[mine]` And in the end any event at all, with given outer conditions and given actors (their
> absolutely free will presupposed), can be regarded as a game of strategy, if one looks at its
> effects on the persons acting in it.

Footnote 2 there says this is the main problem of classical economics.

**The definition of a game has who-knows-what in it.** A game is a fixed series of events, each
with finitely many outcomes. Some depend on chance with known probabilities ("Ziehungen", draws).
The others depend on the will of a player ("Schritte", steps), and for each of these:

> "es ist bei jedem dieser Ereignisse bekannt, welcher Spieler S_m seinen Ausfall bestimmt, und
> von den Resultaten welcher anderer („früherer") Ereignisse er im Moment seiner Entscheidung
> bereits Kenntnis hat." (p. 296)
> `[mine]` for each of these events it is known which player S_m determines its outcome, and of the
> results of which other ("earlier") events he already has knowledge at the moment of his decision.

Item δ of the formal definition requires, for every step, the list of draws and steps whose
outcome that player knows when he decides; these are called "früher" (earlier), and there may be
no cycles among them. Item ε gives n real payoff functions that sum to zero identically (pp.
296–297). `[ocr]`

**A strategy absorbs everything a player can learn, so strategies are chosen in ignorance.** A
"Spielmethode" (strategy) says what the player will do at each of his steps for every combination
of results he will then know; he "mit einer fertigen Theorie ins Spiel geht" (p. 299; `[mine]`
goes into the game with a finished theory). Then:

> "Folglich muß die Wahl der Spielmethode selbst bei jedem Spieler in absoluter Unkenntnis der
> Wahlen der übrigen Spieler und der Resultate der „Ziehungen" erfolgen." (§1.1, p. 300)
> `[mine]` Consequently the choice of the strategy itself must be made, by every player, in
> absolute ignorance of the choices of the other players and of the results of the draws.

So every game is brought to a form where each player picks one number without knowing the others'
picks, and chance is removed by passing to expected values (§1.1–1.2). After that step the paper
says nothing of a "game of chance" is left and each player's result depends on all the choices.
`[ocr]`

**Two players: the gap is the advantage of seeing through the opponent.** With payoff g(x, y) to
S1 and −g to S2, S1 can secure Max_x Min_y g and S2 can hold S1 to Min_y Max_x g, and
Max Min ≤ Min Max, with strict inequality in an unnamed two-by-two example (payoffs 1, −1, −1, 1)
and in Morra (paper, stone, scissors) (§2.2, pp. 302–303). The reading the paper gives:

> "(Auf Grund der Spielregeln durfte S_2 nicht wissen, was S_1 spielen wird, er mußte also aus
> anderen Gründen wissen, wie S_1 spielt, das ist es, was wir mit „durchschauen" andeuten
> wollen.)" (p. 304)
> `[mine]` (By the rules of the game S_2 was not allowed to know what S_1 will play, so he had to
> know for other reasons how S_1 plays; that is what we mean to indicate by "seeing through".)

> "Wenn die beiden Zahlen gleich sind, so bedeutet dies: es ist gleichgültig, welcher von den
> beiden Spielern der feinere Psychologe ist, das Spiel ist so unempfindlich, daß immer dasselbe
> herauskommt." (p. 304)
> `[mine]` If the two numbers are equal, this means: it does not matter which of the two players
> is the finer psychologist; the game is so insensitive that the same thing always comes out.

> "Die Verschiedenheit der zwei Größen Max Min und Min Max bedeutet eben, daß von den zwei
> Spielern S_1 und S_2 nicht jeder gleichzeitig der klügere sein kann." (p. 304)
> `[mine]` The difference of the two quantities Max Min and Min Max means just this, that of the
> two players S_1 and S_2 not each can be the cleverer at the same time.

**The device ("Kunstgriff"): choose probabilities, not a move.** Each player names probabilities
and draws his move from an urn. The paper's stated reason:

> "Demgegenüber schützt er sich gegen das „Durchschaut-werden": denn wenn etwa ξ_1 = ξ_2 = ½ ist,
> so vermag niemand (selbst er nicht!) vorauszusagen, ob er 1 oder 2 wählen wird!" (§2.3, p. 304)
> `[mine]` Against that, he protects himself against "being seen through": for if, say,
> ξ_1 = ξ_2 = ½, nobody (not even he himself!) is able to predict whether he will choose 1 or 2!

The expected payoff h(ξ, η) is then a bilinear form, and the paper notes why the equality now has
a chance:

> "denn g(x, y) konnte irgendeine Funktion sein, während h(ξ, η) eine Bilinearform ist!" (p. 305)
> `[mine]` for g(x, y) could be any function, whereas h(ξ, η) is a bilinear form!

**The theorem and its conditions.** Max_ξ Min_η h(ξ, η) = Min_η Max_ξ h(ξ, η) for every bilinear
form h, with ξ and η ranging over probability vectors on finitely many choices (stated §2.3,
proved §3). The proof is carried out for a wider class: continuous functions f(ξ, η) satisfying a
condition (K), which in my words is that the set where f ≥ A is convex in ξ and the set where
f ≤ A is convex in η (p. 307 ff.). `[ocr]` Given: two players, zero sum, finitely many pure
choices, payoffs that may be averaged (expected values), each player caring only for his expected
value.

**Chance comes back by itself.**

> "Das Zufallsabhängige („hazarde", „statistische") liegt so tief im Wesen des Spieles (wenn nicht
> im Wesen der Welt) begründet, daß es gar nicht erforderlich ist, es durch die Spielregel
> künstlich einzuführen: auch wenn in der formalen Spielregel davon keine Spur ist, bricht es sich
> von selbst die Bahn." (§2.4, p. 306)
> `[mine]` What depends on chance (the "hazard", "statistical" element) lies so deep in the nature
> of the game (if not in the nature of the world) that it is not necessary at all to introduce it
> artificially through the rules: even when there is no trace of it in the formal rules, it breaks
> its own way through.

**"Symmetric" and "fair" as the paper defines them.**

> "Ein 2-Personen-Spiel ist offenbar als „gerecht" zu bezeichnen, wenn M = 0 ist; und als
> „symmetrisch", wenn die Spieler S_1, S_2 dieselben Rollen haben." (p. 305)
> `[mine]` A two-person game is evidently to be called "fair" when M = 0; and "symmetric" when the
> players S_1, S_2 have the same roles.

Symmetric means h(ξ, η) = −h(η, ξ), a skew-symmetric matrix; then M = 0, so a symmetric game is
fair. Morra is symmetric; the first example is fair without being symmetric (pp. 305–306).
`[ocr]`

**What the paper says it owes to Borel.** A footnote on p. 306 (number 9 or its continuation) says that while the paper was being
finished von Neumann learned of a note by E. Borel (Comptes rendus, 10 January 1927) which poses
the bilinear-form question for a symmetric two-person game and states that no example of
Max Min < Min Max is known, and adds:

> "Unser vorstehendes Resultat beantwortet seine Fragestellung."
> `[mine]` Our result above answers his question.

Borel's notes themselves were not read.

**Three players: the symmetry of the rules does not carry over to the outcome.** For three
players the paper tries to assign each a value such that no two can jointly get more by combining,
and shows this fails whenever D = M_{1,2} + M_{1,3} + M_{2,3} > 0, where M_{i,j} is what the pair
can take from the third in the two-person game "pair against one". The example is three players
each naming another; a matched pair takes 2 from the third.

> "sie können dann den dritten ohne weiteres ausplündern, trotzdem die Spielregel absolut
> symmetrisch, d. h. das Spiel formal gerecht ist." (§4.1, p. 313)
> `[mine]` they can then plunder the third without more ado, although the rule of the game is
> absolutely symmetric, i.e. the game is formally fair.

The result: each player has a "Grundwert" (basic value), and each of two who ally gains D/6 above
it while the third loses D/3 (§4.3). The paper's comment on what is new:

> "Aber der Wert der Partie für einen Spieler hängt nicht nur von der Spielregel ab, er wird
> vielmehr ganz entscheidend dadurch beeinflußt (wenigstens, sobald D > 0 ist), welche der drei an
> sich gleichmöglichen Koalitionen ... zustande gekommen ist. Es macht sich geltend, was dem
> schablonenmäßigen und ganz ausgeglichenen 2-Personen-Spiele noch völlig fremd ist: der Kampf."
> (p. 316)
> `[mine]` But the value of the play for a player does not depend only on the rule of the game; it
> is rather decisively influenced (at least as soon as D > 0) by which of the three in themselves
> equally possible coalitions has come about. What asserts itself is something still wholly foreign
> to the stereotyped and fully balanced two-person game: struggle.

**More than three: a conjecture, not a result.** For each set of players the paper defines the
constant M(S), what that set as a coalition can get from the rest, and says:

> "Ich glaube die Vermutung aussprechen zu dürfen, daß die Wert- und Koalitionsverhältnisse bei
> einem Gesellschaftsspiele durch diese 2^n Konstanten allein bestimmt sind." (§5.3, p. 319)
> `[mine]` I believe I may voice the conjecture that the relations of value and coalition in a game
> of strategy are determined by these 2^n constants alone.

It says a general proof is missing for n > 3 and "eine befriedigende allgemeine Theorie fehlt zur
Zeit noch" (`[mine]` a satisfactory general theory is at present still lacking). It names the two
types found so far "eindeutig" and "symmetrisch-mehrdeutig" (the 1959 translation renders these
*strictly determined* and *symmetric non-strictly determined*) and asks whether
"asymmetrisch-mehrdeutige" types occur for n > 3 (p. 317–318). The last paragraph promises a
numerical treatment of poker and counts the proof that one must "bluff" as an empirical
confirmation (p. 320).

**Not found in the 1928 paper.** I found no statement there about games where each player knows
all earlier events (the later *perfect information* theorem), and chess is named only once, in a
list of examples (p. 295). `[ocr]`, so absence is likely but not certain.

### 2. *Theory of Games and Economic Behavior* (1944): what it adds on information

All section and page numbers are of the 1953 printing, read at the archive.org text URL above.

**What kind of problem it is.** A participant in an exchange economy tries to maximise something
of which he does not control all the variables; the book says this is not a maximum problem but a
mixture of several conflicting ones, and that the others' variables cannot be treated as chance
because the others are guided by the same principles (§2.2.3, pp. 10–11; §14.1.2, p. 99). `[sect]`

**It assumes everyone knows the rules, and says so.** §3.8.1 (p. 30) says the book cannot avoid
assuming that all participants are completely informed about the physical characteristics of the
situation and can do all the mathematics; it calls this *complete information*, declines to
discuss it, and goes so far as to doubt the importance usually given to *incomplete
information* in economic and social theory, on the ground that phenomena usually put down to it
(the examples named are *discrimination*, *incomplete exploitation*, *transfer* or *tribute*)
appear in the theory although the theory assumes complete information. Footnote 1 there says the
only kind of incomplete information the book recognises is the kind the rules prescribe (a player
not being told some earlier choice), and that this would better be called *imperfect
information*. `[sect]`

**Game, play, move, choice, rules, strategy.** §6.1 (pp. 48–49): the *game* is the totality of its
rules; a *play* is one instance of its being played from beginning to end; a *move* is the
occasion of a choice, a component of the game; the *choice* is the alternative picked in a play.
Rules are distinguished from strategies: a strategy is the player's own and may be good or bad;
the rules are described as absolute commands, and if they are broken the thing is by definition no
longer that game. `[sect]`

**State of information is part of the description of every personal move.** §6.3.1 (p. 51): for
each personal move the rules must say what the player knows of the earlier choices. An earlier
move whose outcome he knows is *preliminary* to his move; being merely earlier in time is
*anteriority*. Preliminarity implies anteriority, not the reverse. §6.4.1: games where the two
coincide are games of *perfect information* (chess; backgammon, which has chance moves too).
§6.4.2: where they do not coincide, preliminarity need not be transitive. In poker, player 1's deal
is preliminary to his bid, his bid is preliminary to player 2's bid, but the deal is not
preliminary to player 2's bid. In bridge the same failure occurs inside one player, because the
"player" is split into two partners who may not share what they hold. `[sect]`

**Signaling, in the book's sense.** §6.4.3 (pp. 53–54): when move B is seen at move C, and B was
influenced by an earlier move A that is not seen at C, then B is a *signal* from A to C. If B and C
belong to the same player (bridge partners) his interest is to promote it: *direct signaling*. If
they belong to opponents (poker) the earlier player's interest is to prevent it, by irregular play
that makes the signal uncertain: *inverted signaling*. The book says either kind is usually
possible only at a cost in direct losses, so the problem is one of balancing, and that all its
important examples of intransitive preliminarity contain chance moves. §19.2.1 (pp. 188–189)
names both motives for *bluffing* (seeming strong when weak, and making it known that one sometimes
bids high when weak so that high bids on strong hands get called) and calls both instances of
inverted signaling. `[sect]`

**Information partitions.** §9.1.5 (pp. 70–71): at a personal move the plays still possible are
divided into disjoint sets, each set being what the player cannot tell apart at that moment; the
actual situation lies in a finer set than the one he knows. (These sets are what later writers
call information sets; that name is not in the passages I read. `[memory]` for the later name.)
§11.1.1 (p. 79): a *strategy* is a complete plan saying what the player will choose for every
possible actual information he may have. §11.3 (about p. 84): in the resulting *normalized form* each
player has one move and makes it in complete ignorance of the others'. `[sect]`

**The two auxiliary games are games of one-sided knowledge.** §14.2 (p. 100): the *minorant game*
is the same game except that player 1 chooses first and player 2 chooses knowing it; the
*majorant game* is the reverse. Their values are v1 = Max Min and v2 = Min Max. §14.4.1 (pp.
105–106): the same two numbers can be read as the value of the original game when player 2, or
player 1, has *found out* his adversary's strategy by whatever means (the book sets the basis aside, noting only that it may be experience from earlier plays). §14.4.2: Δ = v2 − v1 ≥ 0 is the
advantage of finding out one's adversary instead of being found out, and it is the same number for
both players (footnote 1, p. 106). The game is *strictly determined* when Δ = 0, which holds if
and only if the payoff matrix has a saddle point. §14.7.1 (p. 110): when Δ > 0 one might think no
solution exists without assuming *who finds out whom*; footnote 3 puts Δ > 0 as: both players
cannot each be cleverer than the other. `[sect]`

**Perfect information makes the gap vanish.** §15.6–15.7 (pp. 123–125): every zero-sum two-person
game with perfect information is strictly determined, by induction on the number of moves, and
this holds with chance moves as well. For chess the value is one of 1, 0, −1, so one of three
cases holds (White can force a win, both can force a draw, Black can force a win), and §15.7.2
says that if the theory of chess were fully known no play would remain: the result would be
settled before the start. The book
adds that the proof gives no usable method, and that this practical difficulty is what leaves
struggle and surprise in the game. §15.8.3 notes that the simpler backward argument assumes the
opponent's rationality, which the book elsewhere says must be avoided, and that in the zero-sum
two-person case this can be excused because an opponent's irrationality cannot harm one. `[sect]`

**Why mixed strategies, in the book's words.** §17.1.1 (p. 144): in Matching Pennies the player
will concentrate not on finding out the opponent but on avoiding having his own intentions found
out. §17.2.1 (pp. 145–146): playing several strategies at random is an effective protection
because the opponent cannot find out what the player's strategy will be when the player does not
know it himself; the passage closes by remarking that not knowing is itself a good protection against
giving information away. §17.3 (pp. 146–148) meets the objection that the theory is static and
about one play, yet talks of being found out: if a complete and convincing theory existed and both
knew it, each would have to assume his strategy found out, so a satisfactory theory must make the
two extremes (1 found out, 2 found out) agree; footnote 3 on p. 148 says the final theory does
imply the strategy is found out and tells the player how to adjust so that this causes no loss.
`[sect]`

**The main theorem and the reason given for it.** §17.6 (statement) and §17.7.1 (pp. 155–156):
with mixed strategies Max Min = Min Max always (*general strict determinateness*), though not
always with pure strategies; the reason given is that the pure-strategy payoff is an arbitrary
function while the mixed-strategy payoff is a bilinear form. Conditions as read: two persons, zero
sum, finite numbers of pure strategies, numerical utilities for which expected values make sense
(the book derives these in §3 and the appendix; not read). `[sect]`

**Chance moves are not what matters; the state of information is.** §18.6.1 (pp. 182–183):
whether a game calls for probabilistic play depends on whether it is strictly determined, not on
whether it has chance moves; any chance move can be replaced by personal moves under imperfect
information with the same strategic possibilities. §18.7.1: Matching Pennies is described as the
natural device for producing probabilities ½, ½ from personal moves and imperfect information,
and cutting the deck is given as a case, with lack of information named as the necessary condition
for the device to work. `[sect]`

**Symmetry in the book.** Three places read. (i) §14.3.4 and §14.6: the minorant and majorant
games are each unsymmetric, and are carried into each other by interchanging the players; the
characterisation of the value is nevertheless stated the same way for both; interchanging the
players sends v1, v2 to −v2, −v1 and leaves Δ unchanged. (ii) §17.11.2 (pp. 165–166): a game is
*symmetric* when the two players have precisely the same role, which is skew-symmetry of the
matrix; the value of each play of a symmetric game is zero; a game with value zero is *fair*, and
a fair game need not be symmetric (Stone, Paper, Scissors is symmetric; Matching Pennies is fair
without being symmetric). (iii) §21.3 (pp. 224–225): the three-person majority game is wholly
symmetric in its rules, yet since coalitions are sure to arise the players' conduct will of
necessity be unsymmetric; the book says it is instructive that the rules are fair and the conduct
necessarily is not. `[sect]`

**Three or more players: coalitions, compensations, imputations.** §20.1 (pp. 220–221): passing
from one player to two removed the pure maximum problem; passing from two to three removes the
pure opposition of interest; a player may choose with whom to have parallel interests, which is
choosing an ally. Between two zero-sum players agreements are said to be pointless. §21.2.1
(p. 223): in the majority game each chooses in ignorance of the others, so collaboration must be
agreed before the play, *outside the game*, and the rules give no way to judge what enforces such
agreements; the book says it sees no escape from considering them. §21.3: which of the three
coalitions forms is said to be beyond the scope of the theory at that stage. §4.3.2 (p. 35): a
partner may pay a *compensation* to keep an ally who has a better offer elsewhere, so how a
coalition divides depends not only on the rules but on the alternative coalitions. `[sect]`

**What a coalition gets.** §25.1.2–25.2.1 (pp. 238–240): split the players into a set S and the
rest, suppose full cooperation inside each, and a zero-sum two-person game results whose value to
S is v(S), the *characteristic function*. The book says it expects to say everything about
coalitions, compensations, and coalitions joining or fighting one another, in terms of v(S)
alone, and flags two reasons this may seem unreasonable: v(S) comes from a fictitious two-person
game, and it says what S gets from its opponents but not how the proceeds are divided inside S.
§25.2.2: the division is expected to be fixed by what each partner could get by leaving for
another coalition. `[sect]`

**How it is divided: imputation, domination, solution.** §30.1.1 (pp. 263–264): an *imputation* is
a list of n amounts, each at least what that player can get alone, summing to zero. A set S of
players is *effective* for an imputation when what it gives them in total does not exceed v(S).
Imputation α *dominates* β when there is a non-empty set, effective for α, every member of which
gets strictly more in α than in β. §4.4 (pp. 37–39): domination is not transitive, and can run in
a circle, because different dominations can rest on different effective sets; the book says this
is a circumlocution for something typical of social organisations, the ways states of society can
upset each other. §4.5.3 (p. 40): a *solution* is a set of imputations such that (a) none in the
set is dominated by one in the set and (b) every one outside is dominated by some one in the set.
The book notes the definition is circular (implicit), that it characterises solutions without
showing there is one or only one, and (§4.6.3, p. 42) that existence had not been proved in full
generality and that it mostly finds many solutions. `[sect]`

**"Standards of behavior".** §4.6.1–4.6.3 (pp. 40–42): a solution is read as an *accepted standard
of behavior* or *established order of society*: not one rigid apportionment but a variety of
alternatives. Condition (a) is that the standard is free of inner contradiction; (b) that it can
be used to discredit any non-conforming imputation. The stability is called *inner*: it works only
on the hypothesis that the standard is generally accepted, and different standards on the same
physical background may contradict each other. §4.3.3 (p. 36): the alliances that did not form are
said to have a *virtual existence* and to shape the one that did. §4.6.4 (pp. 42–43): the aim is
said to be not what ought to happen under a priori principles but where the equilibrium of forces
lies. §4.8.1 (p. 44): rules of play for each participant are what the book calls *strategies*; it
keeps "standard of behavior" for sets of imputations. `[sect]`

**Static, by its own description.** §4.8.2 (pp. 44–45): the theory is called static through and through; a
dynamic theory is said to be preferable and not yet possible; §4.8.3 surmises that a dynamic
theory will describe change through simpler things such as a single imputation valid at the
moment. §17.3.1 repeats that the analysis is of one play, not a sequence. `[sect]`

**In one play of a von Neumann game** `[mine]`: the parties are n players and a chance device; a
play is one sequence of choices, one per move; each party knows what the rules let it know at each
move (in normalized form: nothing of the others' choices); what comes out is a payment to each
player, summing to zero in the cases read; given are the rules, the payoff functions, the
probabilities of chance moves, numerical utility, and complete knowledge of all this by everyone.

### 3. What came after on the information side

**Nash 1951.** The introduction says the book's n-person theory is of a type Nash calls
*cooperative*, built on coalitions, and that his own is built on the absence of coalitions: each
participant acts independently, without collaboration or communication (p. 286). An *equilibrium
point* is an n-tuple of mixed strategies in which each player's strategy maximises his payoff with
the others' held fixed (p. 287). Theorem 1: every finite game has one; the paper says the notion
generalises the solution of a two-person zero-sum game, whose equilibrium points are the pairs of
opposing good strategies. Theorem 2: every finite game has a *symmetric* equilibrium point, where
a symmetry is a permutation of the pure strategies that preserves the game's structure (p. 288–
289). "Applications" (p. 295) describes cooperative play as play where players may communicate and
form coalitions enforced by an *umpire*, and proposes modelling the pre-play negotiation as moves
in a larger non-cooperative game. What it generalised: from zero-sum two-person to any finite game,
keeping the normal form and complete information. `[sect][ocr]` The 1950 PNAS note was not read;
Nash 1951 says its proof used Kakutani's theorem.

**Harsanyi 1967.** The abstract says the paper treats games where players are uncertain about
parameters of the situation such as payoff functions, available strategies, or what the others
know, each player holding a subjective probability distribution over the possibilities. §1 (p.
163) cites the book, p. 30, for the split between *C-games* (complete information) and *I-games*
(incomplete), calls it a major deficiency that game theory had been almost wholly restricted to
C-games, and locates the difficulty in an apparent infinite regress of expectations about
expectations. Footnote 2 separates complete/incomplete (about the rules) from perfect/imperfect
(about earlier moves) and says the second had been much discussed. The construction: each player
gets an *attribute vector* or *information vector* c_i (later called his type; `[memory]` for the
later name), and if the players' distributions are *consistent*, that is derivable as conditionals
of one *basic probability distribution*, the game can be replaced by one in which nature first
draws the vectors by lottery and each player learns only his own; this *Bayes-equivalent* game has
complete but imperfect information. The abstract says the theory is later extended to the
inconsistent case. What it generalised: the book's complete-information assumption, by turning
ignorance of the rules into ignorance of a chance move. `[sect]`

**Aumann 1976.** Two people have *common knowledge* of an event if both know it, each knows the
other knows it, and so on without end. Theorem (p. 1236): if two people have the same priors and
their posteriors for an event are common knowledge, the posteriors are equal, even if based on
different information. The paper says the result fails if they merely know each other's
posteriors, and says of itself that once the framework is in place it is mathematically trivial.
Information is modelled as a partition of the states of the world for each person (p. 1237), the
same device as the book's §9. `[sect][ocr]`

**Akerlof 1970.** §II (pp. 489–490): buyers of a new car know only the probability that it is good;
owners learn more with use; the paper's phrase for the result is an *asymmetry in available
information*, sellers knowing more than buyers. Good and bad cars must then sell at one price, so
most cars traded will be lemons and good cars may not be traded at all; with a continuum of grades
it says it can well happen that no market exists. Traders are assumed to be von Neumann–Morgenstern
expected-utility maximisers; no game-theoretic solution concept appears in the passages read.
`[search]`

**Spence 1973.** §3–4 (pp. 358–360): an employer sees *indices* (unalterable attributes) and
*signals* (alterable ones, education being the example); altering a signal has *signaling costs*;
the paper's *critical assumption* is that a signal cannot distinguish applicants unless its cost
is negatively correlated with productive capability; an equilibrium is a set of employer beliefs
that are *self-confirming*, not disconfirmed by the data they generate, and the loop of beliefs,
wages, signal choices and new data is described as repeating with each wave of applicants.
`[search]`

### 4. Shannon, Gibbs, von Neumann: entropy and the name

**Shannon 1948, what it says of its own measure.** The introduction: the meaning of a message is
irrelevant to the engineering problem; what matters is that the actual message is one selected
from a set of possible messages, and the system must work for every possible selection because
the actual one is unknown at design time; following Hartley a logarithmic measure is used. §6:
quantities of the form H = −Σ p_i log p_i measure *information, choice and uncertainty*; the form
of H is said to be recognisably that of entropy in certain formulations of statistical mechanics,
and to be the H of Boltzmann's H theorem; footnote 8 cites Tolman's 1938 textbook. In the text I
searched, the name Gibbs does not occur, and von Neumann is named once, for the ergodic theorem
(in a footnote). §12: the conditional entropy of what was sent given what was received is
called the *equivocation*; rate of transmission is source entropy minus equivocation; Theorem 10
reads it as the capacity an outside observer would need to send corrections. `[search]`

**Von Neumann 1927.** The paper sets out to build a thermodynamics of quantum ensembles and says a
counterpart of Boltzmann's formula will come out:

> "(es wird ein Analogon der Boltzmannschen Formel herauskommen)" (p. 276)

It normalises the entropy of pure ensembles to zero and obtains for an ensemble with statistical
operator U, Spur U = 1:

> "S = − N k Spur (U ln U) (N ist die Anzahl der Elemente von 𝔖, k die Boltzmannsche Konstante)"
> (p. 277) `[ocr]` (the scan reads "N7" where N k is meant; `[mine]` correction)

Footnote 18 (p. 281), on the semi-permeable walls used in the argument:

> "Diese Fähigkeiten erinnern auffälligerweise an diejenigen des „Maxwellschen Dämons". Sie sind
> trotzdem harmlos. L. Szilárd hat in einer im Drucke befindlichen Arbeit ... gezeigt, welche
> Eigenschaften des „Maxwellschen Dämons" es sind, die ihn zu entropievermindernden Handlungen
> befähigen, und wie dieselben thermodynamisch zu kompensieren sind. Es kommt, wie dort dargelegt
> wird, hauptsächlich auf die Gabe des „Erinnerns" an"
> `[mine]` These abilities are strikingly reminiscent of those of "Maxwell's demon". They are
> nonetheless harmless. L. Szilárd has shown, in a paper now in press, which properties of
> "Maxwell's demon" it is that enable him to entropy-reducing actions, and how these are to be
> compensated thermodynamically. What matters, as is set out there, is chiefly the gift of
> "remembering".

The name Gibbs does not occur in the OCR text of this paper. `[search][ocr]` The 1932 book was not
read.

**The formal relation.** `[mine]`, exact as mathematics: Shannon's H = −Σ p_i log p_i is a
function of a probability distribution. With U diagonal with eigenvalues p_i, −Spur(U ln U) =
−Σ p_i ln p_i, so von Neumann's 1927 expression per element equals k times Shannon's H in natural
units. The same form for a classical ensemble is usually credited to Gibbs (1902) `[memory]`;
Gibbs was not read, and neither Shannon 1948 nor von Neumann 1927 names him in what I read.

**Von Neumann's own account of the lineage.** In his review of Wiener's *Cybernetics* (1949; year `[memory]`), quoted
at length by Burks in *Self-Reproducing Automata* pp. 60–61, von Neumann says Boltzmann found
entropy proportional to the logarithm of the number of alternatives still possible after
everything macroscopically known has been recorded, which he restates as the logarithm of the
amount of missing information; and that this was elaborated by Nyquist and Hartley for
communication (1924, 1928), by Szilard for physics (1929), and by himself for quantum mechanics
(1932, Ch. V); he then recommends Szilard's paper and Shannon's 1948 work, and gives it as
a belief with reasons behind it that the degeneration laws of entropy have valid analogues when
entropy measures information, and as a suspicion that thermodynamics connects with new extensions
of logic. `[sect]` (the review itself not read; this is Burks's quotation of it)

**The naming anecdote, its one source, and Shannon's later word.** Source: Tribus and McIrvine
1971, under "What's in a name?". Tribus reports that in 1961 he asked Shannon what he had thought
about on confirming his measure, and gives Shannon's reply as a quotation: his concern was what to
call it; he thought of "information", then "uncertainty"; von Neumann told him to call it entropy
for two reasons, that the function already had that name in statistical mechanics, and, more
important, that nobody knows what entropy really is so he would have the advantage in debate. The
article calls it von Neumann's jest. `[search]` So the anecdote is Tribus's recollection, printed
ten years on, of what Shannon told him about a conversation at least thirteen years before that.

In the 1982 oral history Price puts the Tribus story to Shannon. Shannon laughs, asks whether von
Neumann told him that, and answers Price's doubt with a no; a little later:

> "I'm quite sure that it didn't happen between von Neumann and me." (Shannon to Price, 1982, at
> the ETHW URL above)

He says he is not sure where he got the idea and thinks somebody had told him, and agrees that he
knew entropy from thermodynamics through reading. Price states in the interview that the word
entropy occurs once in Shannon's 1945 cryptography report, likened there to statistical mechanics,
and that he does not believe Shannon was in contact with von Neumann in 1945. In the same
interview Shannon says that part of the 1948 paper was taken verbatim from the then-unpublished
secrecy paper. `[search]` Shannon also said in 1987 that Wiener was not a big influence on his
ideas there (Liversidge). `[search]`

### 5. Shannon where an adversary is present

**Secrecy 1949.** The a priori probabilities of keys and messages are defined as the *enemy
cryptanalyst's* a priori knowledge (p. 657). §2 (pp. 661–662) assumes the enemy knows the system
in use, calls the assumption pessimistic and for that reason safe, and says the situation is like the theory
of games where it is assumed the opponent *finds out* the strategy; footnote 3 cites von Neumann
and Morgenstern. The same section says the enemy does not know which key was chosen, so the keys
that might have been are as important to him as the actual one, that it is only the existence of
these other possibilities that gives any secrecy, and compares this to threats not carried out in
chess and to the *virtual existence* of unrealised imputations (p. 662–663). It states that the
only difference between the decipherer's knowledge and the enemy's is the key. *Perfect secrecy*
(§10, p. 679): for every cryptogram the a posteriori probabilities of the messages equal the a
priori ones, so interception gives the enemy no information; it is possible but needs, for a
finite number of messages, as many keys as messages (summary, p. 659). The *equivocation* H(N)
measures how uncertain the enemy remains after N letters; the key's equivocation never increases
with N. §21 (p. 703–704): design is called a max min problem, as always in a *battle of wits*;
footnote 12 describes designer and cryptanalyst as a zero-sum two-person game with complete
information and two moves, the second made knowing the first, the value being the average work to
break a cryptogram. `[search]`

**Chess 1950.** §2: chess has no chance element and each side has *perfect information*, and
from these two facts, citing von Neumann and Morgenstern 1944, it infers that any position is won
for White, drawn, or won for Black; the paper calls this for practical purposes an existence theorem, and
estimates about 10^120 variations from the initial position. A *strategy* is a process for
choosing a move in any position, *pure* if it always chooses the same move in the same position,
*mixed* if it has statistical elements. A *type A* strategy considers all variations to a fixed
depth and then applies an approximate evaluating function. `[search]`

**Mind-reading machine.** The 1953 memorandum was not obtained. All I read is one sentence in
Liversidge's 1987 profile: a machine that anticipated whether a challenger would choose heads or
tails, with a parenthesis crediting Hagelbarger with the invention and Shannon with a
stripped-down version. `[search]`; mechanism `[not read]`.

### 6. A bit and heat: what is claimed and under what conditions

**Szilard 1929** (English translation). The aim is to find the conditions that seem to allow a
perpetual-motion machine of the second kind when an intelligent being intervenes. The claim: a
system in which measurements occur shows a sort of *memory faculty* (one parameter records what
another was earlier), and this would allow a permanent entropy decrease were measurements not
necessarily accompanied by entropy production (p. 301–303). The production is first calculated
by postulating that the Second Law is fully compensated, giving an inequality between the
entropies produced by the two outcomes of a two-way measurement; S̄ = k log 2 for each satisfies
it (p. 304). Then a specific inanimate device is analysed and found to produce exactly the amount
required. Hedges kept: the amount produced can always be more than this but not less; and
the paper puts it as a reasonable assumption, not a proof, that a measurement is fundamentally
tied to a definite average entropy production. It also compares exploiting fluctuations without measurement
to a game of chance whose expected winnings are zero or negative (p. 302). `[sect]` The inequality
itself did not extract from the PDF; from memory it is e^(−S1/k) + e^(−S2/k) ≤ 1. `[memory]`

**Von Neumann's 1949 figure.** Burks's summary of the Fourth Illinois Lecture (*Self-Reproducing
Automata* p. 66): von Neumann computed a thermodynamical minimum of energy per elementary act of
information of kT ln N, about 3 × 10^−14 erg for N = 2 at 300 K, against roughly 3 × 10^−3 erg per
binary act in a neuron and 6 × 10^2 erg in a vacuum tube. `[sect]` (Burks's summary, with phrases
of von Neumann's)

**Landauer 1961.** Abstract: computing machines inevitably involve logical functions without a
single-valued inverse; this *logical irreversibility* is associated with physical irreversibility
and requires a minimal heat generation per machine cycle which it puts, with the word typically, at
the order of kT for each irreversible function. §1 works the example RESTORE TO ONE on a particle in a bistable well: one
conservative force law cannot take both starting states to ONE. §4: resetting N bits that have
been thermalised, or that are a random chain of ones and zeros, lowers entropy by kN ln 2, which
must appear as heat, 0.6931 kT per restored bit. Conditions and hedges, all in §3–4: the paper
gives it as its belief, not a proof, that irreversible devices are essential to computing; it calls the figure a minimum
and says its reasoning gives no guarantee the minimum is achievable; when the bits reset are all
ONE or all ZERO no entropy change and no heat is involved, and the paper notes a computer seldom
works on random data. It also says its argument does not depend on the connections between entropy
and information made in other writings. `[sect][ocr]`

**Bennett 1982.** It calls von Neumann's 1949 statement (kT ln 2 per elementary act of
information) typical of early thinking and says it is now known that computers can in principle do
an arbitrarily large amount of reliable computation per kT dissipated (§1). What remains: a
logically irreversible step, the merging of two computation paths, needs kT ln 2 dissipated at
each merge (abstract). On the demon (§5): measurement can be done reversibly provided the
measuring apparatus is in a standard state beforehand; the essential irreversible act is restoring
the apparatus to the standard state, the forgetting of a previous logical state, a many-to-one
mapping that cannot be done without a corresponding entropy increase elsewhere. In the
one-molecule engine the demon extracts kT ln 2 of work per cycle and must then erase its record.
Also: a blank tape, or one holding a computable sequence, has *fuel value* and can do work as it
randomises; an algorithmically random tape does not; reversibility is approached only in the limit
of zero speed in Brownian models; the enzymes of DNA copying are said to dissipate 20–100 kT per
step. `[sect]`

**So, the bit-to-heat relation as these three state it** `[mine]`: Szilard puts the entropy cost
k log 2 on the measurement, by postulating the Second Law. Landauer puts a cost of about kT ln 2
on a logically irreversible operation applied to data that carry a full bit, as a lower bound he
does not claim is reachable. Bennett moves the necessary cost from measurement to erasure and
keeps the bound only for many-to-one operations, in the limit of slow operation.

### 7. Von Neumann's automata: description, threshold, mutation, conflict

**The two models.** Burks (Part II §1.1.2.3, pp. 93–94): the *kinematic model* treats movement,
contact, positioning, fusing and cutting and ignores force and energy; parts float in a reservoir.
The *cellular model*, prompted by Ulam, is an unlimited array of square cells each holding the same
29-state finite automaton and talking to its four neighbours. `[sect]`

**Choosing the parts.** Fifth Lecture (pp. 75–77): parts chosen too large define the problem away;
parts chosen too small sink it in questions about matter; the choice is said to be neither
rigorously nor unambiguously justifiable, and von Neumann says that axiomatising in this way
discards half of the problem, possibly the more important half. `[sect]`

**Why living things are there at all.** p. 78: organisms are by any reasonable theory of
probability or thermodynamics highly improbable; what removes or mitigates the miracle is that
they reproduce themselves; once one exists, he says, the rules of probability stop applying from there on,
if the milieu is reasonable. `[sect]`

**The complexity threshold.** pp. 78–80: *complication* is offered as a vague concept belonging to
information, with quasi-thermodynamical considerations relevant. Artificial automata suggest it is
*degenerative* (a maker is more complicated than what it makes); organisms suggest the reverse.
The conclusion drawn is that complication is degenerative below a certain minimum level; above it
synthesis, provided it is properly arranged, can become explosive, each automaton producing others more
complex than itself. Von Neumann says he does not know what complication is or how to measure it,
and guesses the minimum number of parts runs to millions, with a dozen or two kinds of part.
`[sect]`

**The description, copied and interpreted.** pp. 83–86: it is simpler to build from a description
than to copy an object. φ(X) is a chain encoding X. A is a general constructor that builds X from
φ(X) and consumes it; B copies any description; C controls them. C has B make two copies of φ(X),
has A build X from one, ties the other copy to the new X and cuts it loose. With X = A + B + C the
thing reproduces itself; von Neumann argues this is not a vicious circle because A, B, C were
defined before X was chosen. None of A, B, C alone is self-reproducing. Part II §1.6.3.1 (pp.
122–123) gives the reason for working from descriptions: the description is *quasi-quiescent*
while the original is live and reactive, and direct copying without a description would probably
lead to antinomies of the Richard type. `[sect]`

**Mutation.** pp. 86–87 and Part II §1.7.4.2: with a by-product D added, a random change in A, B
or C is usually lethal; a change in the description of A, B or C gives a sterile offspring; a
change in the description of D gives an offspring that reproduces and makes D′. Von Neumann
proposes to count inheritable mutation as part of what self-reproduction means, to exclude growing
crystals. `[sect]`

**Evolution and conflict.** Part II §1.1.2.1 lists question (E): can construction go from simpler
to more complicated types, and, given some suitable definition of efficiency, from less to
more efficient; §1.1.2.2 says an answer to (E) is limited by the need for a less ambiguous
question, especially the meaning of efficiency. §1.8 (p. 131): two remarks only. First, automata
could modify their own description areas according to outside stimuli, which he counts as progress that still needs much more analysis. Second, conflicts between independent organisms are
believed, by the theory of natural selection, to be an important mechanism of evolution; the
models lead to such conflict situations (end of §1.7.3: two constructions attempted at the same
place in the crystal, the second overriding the first or the first interfering with the second);
so this motive for evolution could, he says, also be considered within the models; he adds that
the conditions under which it can be effective may be complicated and are worth studying. Burks records
(§1.1.2.3) that von Neumann posed but never treated a probabilistic model of self-reproduction and
evolution. `[sect]`

**Information and thermodynamics in the lectures.** Third Lecture (pp. 57–62): automata should be
treated with probabilistic axioms because no automaton is reliable; von Neumann leans to the view
that probability is an extension of logic; Burks summarises that he discussed Boltzmann, Hartley,
Szilard and Shannon, and said of Shannon's theory that it measures the capacity of a channel; he
closes that a theory of information is needed, that little of it exists, and that it is likely to
resemble formal logic and thermodynamics. `[sect]`

### 8. Maynard Smith and Price 1973

`[full]` throughout.

**What it set out to do.** To ask whether *limited war* in contests within a species can be
favoured by selection on individuals, without appeal to group selection, which the paper says
cannot be ruled out but is likely to work only in special circumstances. A main stated reason for
simulating was to test whether this is possible "even in theory".

**One contest.** Two animals of one species make alternate moves. A move is C (*conventional*
tactics, unlikely to injure), D (*dangerous* tactics) or R (retreat). Each D carries a fixed
probability of seriously injuring the opponent; an injured animal always retreats; retreat ends
the contest and the other is the winner. A D on the first move or in reply to C is a *probe* or
*provocation*; a D in reply to a probe is *retaliation*.

**What each party knows.** A *strategy* is a set of rules giving probabilities of C, D, R as
functions of what has happened so far in the current contest. The paper states that no memory of
earlier contests, with the same or other opponents, is assumed. The contestants were programmed
with identical fighting prowess, differing only in strategy.

**The strategies.** Five were programmed, each said to be one that might be thought optimal a
priori in some circumstances: *Mouse* (never D; retreats at once on receiving D; otherwise C up to
a preassigned number of moves), *Hawk* (always D until injured or the opponent retreats), *Bully*
(D first and in reply to C; C in reply to D; retreats on a second D), *Retaliator* (C; replies to
D with D with high probability), *Prober-Retaliator* (mostly C with a small probability of
probing; reverts to C if the probe is answered, presses on if it is not; replies to a probe with
D).

**The simulation.** Five strategies give fifteen pairings; 2,000 contests of each were simulated
with pseudo-random numbers. Probability of serious injury from one D: 0.10. Probability that
Prober-Retaliator probes: 0.05. Probability of retaliation by Retaliator or Prober-Retaliator:
1.0.

**What comes out of one contest, and where the numbers came from.** Payoffs, described as measures
of the contribution of the contest to reproductive success: +60 for winning, −100 for serious
injury, −2 for each D received that does not injure, and from 0 to +20 for saving time and energy.
The numbers are the authors' choice; they say +60, 0, −100 represents a species whose males have
more than one chance to gain a mate, that +60, −100, −100 would make Hawk optimal, and that
raising the injury probability from 0.10 to 0.90 would make Hawk an ESS. They say moderate changes
would not alter the general result and very large ones would.

**The result.** Table 1 gives the average payoff to each strategy against each. Reading down the
column for a population almost wholly of one strategy: Hawk is not an ESS (Mouse and Bully do
better against Hawk), Mouse is not, Bully is not, Retaliator is an ESS because nothing does better against it
(the paper notes Mouse does as well), and Prober-Retaliator is said to be nearly one. The
expected population is mainly Retaliators or Prober-Retaliators with the rest held at low
frequency by mutation; with the table's values Prober-Retaliator replaces Retaliator as the main
type if Mouse exceeds 7%.

**ESS as first given.** Roughly: a strategy such that, if most of the population adopt it, no
mutant strategy would give higher reproductive fitness. More precisely, with E_J(I) the expected
payoff to I played against J: I is an ESS if for all J, E_I(I) > E_I(J); and if for some J,
E_I(I) = E_I(J), then E_J(I) > E_J(J) is required. The reason given for the second clause: such a
J would increase by drift until J meets J often. The concept is said to derive in part from the
theory of games and in part from MacArthur's and Hamilton's work on the sex ratio. (The printed
subscripts are damaged in my copy; the conditions as written here are my reconstruction and agree
with the paper's verbal explanation.) `[mine]` for the reconstruction.

**The second model.** Where injury is impossible and the longer stayer wins: prize v, each chooses
a cost m it will bear; no fixed m is an ESS; a mixed strategy choosing m with density
(1/v) exp(−m/v) is stated, without the proof, to be an ESS; so a stable population is either
genetically polymorphic or made of individuals who vary from contest to contest.

**Information in the paper.** The section on real animals says conventional fighting gives each
animal information about how the opponent would do if the contest escalated, so an animal would
probe more against a weaker opponent; that if animals avoid reckless fighters it pays to simulate
rage; that if most simulate, selection favours those who discount the display and "call the
bluff"; and suggests, as a possibility, signs that cannot be counterfeited, with musth in
elephants as a possible instance.

**Taken as given** `[mine]`: the five strategies, the move alphabet, the payoff numbers and the
injury probability, equal prowess, pairwise contests, payoff identified with reproductive success,
and the reading of a column of averages as a population's fate.

### 9. Axelrod's tournaments and what was said later

Axelrod's two 1980 articles were not obtained. What follows is from Axelrod and Hamilton 1981
`[sect]`, and Rapoport, Seale and Colman 2015 `[sect]`, and Press and Dyson 2012 `[sect]`.

**The tournament as described in 1981.** "Robustness" (p. 1393): strategies for the iterated
Prisoner's Dilemma were submitted by game theorists from several disciplines; the rules implied a
fixed payoff matrix and a game length of 200 moves; the 14 entries and a random strategy were
paired with each other in a round robin; the highest average score went to the simplest entry,
TIT FOR TAT (cooperate first, then do what the other did last). The results were circulated and a
second round drew 62 entries from six countries; TIT FOR TAT was submitted again and again came first.
An analysis of the 3 million choices is said to have tied its robustness to three features: never
first to defect, provocable, forgiving after one retaliation.

**One encounter there** `[mine]`: two programs, 200 moves; each knows the history of that game
and, in round two, the published analysis of round one; what comes out is a point total for each;
given are the matrix, the length, the list of entrants and the scoring by average points.

**The ecological rerun.** Same section: the *ecological approach* starts from the varieties
already present and asks how they do over time. Each strategy of the second round was entered
in a hypothetical next round in proportion to its success in the previous one, and the process
repeated. Less successful rules were displaced and in the long run TIT FOR TAT displaced all the others.
No new strategies enter in this procedure.

**The frame around it.** The paper separates three questions: *robustness* (thriving among varied
strategies), *stability* (resisting invasion once established) and *initial viability* (getting a
foothold among non-cooperators). It says TIT FOR TAT resists invasion provided the probability w
of meeting again is large enough, that unconditional defection is evolutionarily stable for any w,
and that when w is large there is no single best strategy regardless of the others. It says an
organism needs no brain to employ a strategy, with bacteria as the case.

**Rapoport, Seale and Colman 2015.** Abstract: by re-analysing the first tournament and later data
they find the efficacy of tit-for-tat contingent on the design of the tournament, the criterion of
success, and the particular payoff values, and argue that this casts doubt on the generality of the
results. Reanalysis: scoring the first tournament by number of wins against co-players (ties
averaged, self-play removed), tit-for-tat did not score a single win, since by its nature it
cannot outscore a co-player, and ranked last; the rank correlation between the points ranking and
the wins ranking was ρ = −0.103, not distinguishable from zero. They also report that the order
among the eight *nice* programs was largely set by two *kingmaker* programs that were not nice, a
concept they credit to Axelrod.

**Press and Dyson 2012.** Abstract: it is generally assumed no simple ultimatum strategy lets one
player enforce an unfair share; such *zero-determinant* strategies exist. A player who knows them
can set the opponent's score regardless of his play, or enforce an *extortionate* linear relation
between the two scores. Against such a player an *evolutionary player* (one who adjusts his own
strategy to raise his own score without otherwise considering hers) does best by acceding; only a
player with a *theory of mind* about the opponent can do better, and then the game is an Ultimatum
Game. Also stated: a player with longer memory of the game has no advantage over one with shorter
memory when the same game is indefinitely repeated. The paper notes that true Darwinian evolution
in a population is not strictly "evolutionary" in its loose sense.

### 10. Price 1970 and Lewontin 1970

**Lewontin 1970** (pp. 1–2) `[sect]`. Darwin's scheme is said to embody three principles:
individuals in a population vary in form, physiology and behaviour; different phenotypes have
different rates of survival and reproduction in different environments; and there is a correlation
between parents and offspring in their contribution to future generations. While these hold a
population will change. The paper stresses that the principles name no mechanism of inheritance and no
reason for the differential rate, and that competition for a scarce resource is no
necessary part of the argument (two bacterial strains with different division times in excess broth
are selected). Hence, it says, anything in nature with variation, reproduction and heritability can
evolve, from prebiotic molecules to ecosystems. It also says that for units other than the
individual there was at that time virtually no direct verification. The closing paragraph speaks
of selection between species and phyla under environmental change.

**Price 1970** `[ocr]`, poor scan. Readable: the set-up (a parent population and its offspring
population, each parent's gene frequency and its number of successful gametes), and a remark that
the equation can be applied to non-genetical selection, with students passing a course as the
example. The equation and its conditions could not be verified from this copy. Price's 1972
"Extension of covariance selection mathematics" was not obtained; the file found under that name
was his other 1972 paper, on Fisher's theorem, and was not read.

### 11. "Rabbit fox", Thomas' Calculus

Evidence: the text layer of a scan on archive.org whose title page reads Twelfth Edition, revised
by Weir and Hass. `[search][ocr]` I did not see the page images.

- The preface says Chapter 9 includes a section on systems and phase planes, which it calls new,
  with applications to the *competitive-hunter* and *predator-prey* models. Contents: §9.5 "Systems of
  Equations and Phase Planes", p. 523.
- The body of §9.5 works a *competitive-hunter model*: trout and bass in a pond, each growing in
  proportion to its size and each reduced in proportion to the product xy. It finds *rest points*
  and draws trajectories in the *phase plane*, and concludes that under the model's assumptions it
  is unlikely both species reach equilibrium levels, the starting point deciding which is likely
  to survive. It then has a short passage on limitations of the phase-plane method.
- Rabbits and foxes are in the exercises of §9.5, under the heading "Lotka-Volterra Equations for
  a Predator-Prey Model", exercises 9–13. x(t) is the number of rabbits, y(t) of foxes. Rabbits
  increase in proportion to their number and decrease in proportion to encounters; foxes increase
  in proportion to encounters and decrease in proportion to their number; encounters are assumed
  proportional to the product. The system is dx/dt = (a − by)x, dy/dt = (−c + dx)y with positive
  constants. The exercises ask: what happens to each population without the other; show (0, 0)
  and (c/d, a/b) are equilibrium points; show C(t) = a ln y − by − dx + c ln x is constant along
  solutions. The text between exercises calls C a conserved quantity, says the trajectories
  are closed curves that neither spiral in nor out, that the populations oscillate through repeated
  cycles along a fixed trajectory, shown in Figure 9.37, and (exercise 13) that each trajectory is
  traversed counterclockwise; the rabbit maximum and minimum fall on the line y = a/b and the fox
  ones on x = c/d.
- A second, unrelated place: Chapter 3 (derivatives), exercises 93–94, with graphs of rabbit and
  fox numbers in a small arctic population over 200 days (initial 1000 rabbits, 40 foxes) and of
  the derivative of the rabbit population. Which section of Chapter 3 was not established.
- The 14th edition text has the same §9.5 exercise block. The 11th edition text has the Chapter 3
  exercise (Figure 3.53) and a section "15.6 Systems of Equations and Phase Planes", but a search
  for "Lotka", "Volterra" and "predator" finds nothing beyond the Chapter 3 caption; with the
  preface's word "new" this suggests the rabbit–fox Lotka–Volterra exercises entered with the 12th
  edition, not established beyond that.

**One encounter in that model** `[mine]`: there is none individually; "encounters" enter only as a
rate proportional to xy. Nobody knows anything; the quantities are population sizes; what comes
out is a closed curve fixed by the starting point; given are the four constants and the product
law.

## Part II. Beside his words

Everything set beside is `[mine]`. Nothing here says what he meant.

**His sentence (2026-11-15, as supplied by the head agent from his archive):** "lo and behold it is
the most foundational theory of everything of our time. it's a good trend to hop on, just like he
hopped on gibbs/von neuman wave, because lo and behold the game theory primitive is indeed a
theory of everything, which is that simulations are on loop everywhere all the time. for von
neuman i suppose the leap was that information symmetry was the mechanism and that hadn't yet been
generalized?"

**His next message:** "no, it does not run the other way. the asymmetries are the signals. the
symmetry is the substrate."

Beside "he hopped on gibbs/von neuman wave" (the head agent says "he" is Shannon):
- `[mine]` Shannon 1948 §6 says the form of H will be recognised as that of entropy in statistical
  mechanics and names Boltzmann's H theorem and Tolman; it does not name Gibbs or von Neumann
  there.
- `[mine]` Von Neumann 1927 has S = −Nk Spur(U ln U) and calls it a counterpart of Boltzmann's
  formula; on a diagonal U it is k times Shannon's form.
- `[mine]` Von Neumann in 1949 placed Shannon in a line Boltzmann, Nyquist and Hartley, Szilard,
  himself (1932), Shannon.
- `[mine]` The story that von Neumann gave Shannon the name rests on Tribus and McIrvine 1971.
  Shannon in 1982 denied that it happened between him and von Neumann (his line is quoted in Part I
  §4). Price in the same interview says the word is already in Shannon's 1945 cryptography report.
- `[mine]` Shannon 1949 cites von Neumann and Morgenstern twice: for the assumption that the
  opponent *finds out* one's strategy, and for the *virtual existence* of unrealised imputations.

Beside "the game theory primitive ... simulations are on loop everywhere all the time":
- `[mine]` 1928, p. 295: any event with given conditions and free actors "kann ... als
  Gesellschaftsspiel angesehen werden".
- `[mine]` The 1928 paper and the 1944 book analyse one play. The book calls its theory
  static through and through (§4.8.2) and says it discusses one play, not a sequence (§17.3.1). Their word
  is *play*; neither uses "simulation" in what I read.
- `[mine]` Maynard Smith and Price 1973 use the term *computer simulation* for 2,000 contests of each of
  fifteen pairings. Axelrod and Hamilton 1981 describe a round robin and then a repeated
  hypothetical next round in proportion to success.
- `[mine]` Spence 1973 describes repeated cycles round a loop of beliefs, wages, signals and new
  data.

Beside "for von neuman i suppose the leap was that information symmetry was the mechanism":
- `[mine]` In the 1928 definition, what each player knows at each step is part of the rules (item
  δ, p. 296).
- `[mine]` The strategy concept takes all of that inside the strategy, after which every player
  chooses "in absoluter Unkenntnis" of the others' choices (p. 300). In that form every player is
  in the same state of knowledge about the others' choices: none.
- `[mine]` The paper identifies the gap Max Min < Min Max with one player seeing through the other
  ("durchschauen"), and says of equality that it does not matter which is the finer psychologist.
  The book makes this a number, Δ, the advantage of finding out over being found out, equal for
  both players.
- `[mine]` The device that closes the gap is a random draw whose outcome nobody, "selbst er
  nicht", can predict. The book's phrase is that the player does not know his strategy himself.
- `[mine]` The paper's word *symmetrisch* is used for something else: the two players having the
  same roles (skew-symmetric payoff), with value zero. The book keeps that sense (§17.11.2).
- `[mine]` The paper credits Borel with posing the bilinear-form question for the symmetric
  two-person game and says its theorem answers it.

Beside "and that hadn't yet been generalized?":
- `[mine]` Within the 1928 paper: the theorem is for two players; for three the paper gives values
  that depend on which coalition forms; for more it offers a conjecture and says a general theory
  is lacking.
- `[mine]` The 1944 book says it assumes *complete information* and ventures to question the
  importance usually given to incomplete information (§3.8.1).
- `[mine]` Nash 1951 drops zero-sum and coalitions. Harsanyi 1967 calls the restriction to complete
  information a major deficiency and treats ignorance of the rules as ignorance of a chance move.
  Aumann 1976 defines common knowledge. Akerlof 1970 writes of "an asymmetry in available
  information". Spence 1973 treats alterable signals with costs.

Beside "the asymmetries are the signals. the symmetry is the substrate.":
- `[mine]` Book §6.4.3: a *signal* is defined where one move is seen and an earlier move that
  influenced it is not, that is, where preliminarity fails to be transitive; *direct* between
  partners, *inverted* between opponents.
- `[mine]` Book §21.3 and paper p. 313: the rules of the three-person game are symmetric and the
  outcome is not; the paper says the value then depends on which coalition formed.
- `[mine]` Book §18.7.1: lack of information is named as the necessary condition for producing a
  chance from personal moves.
- `[mine]` Shannon 1949: the only difference between the decipherer's knowledge and the enemy's is
  the key; perfect secrecy is when interception leaves the enemy's probabilities unchanged.
- `[mine]` Maynard Smith and Price 1973 programmed contestants of identical prowess differing only
  in strategy, and separately discuss displays, bluff and signs that cannot be counterfeited.
- `[mine]` Spence 1973: a signal does not distinguish unless its cost is negatively correlated with
  capability.

**His words (2026-11-25):** "let's talk about rabbit fox thomas calculus as a way to sort of
position things in expressionspace. it should be game theoretical, evolutionary, with the
deterministic substrate following from A"
- `[mine]` *Thomas' Calculus* 12th ed. §9.5 exercises 9–13: rabbits x, foxes y, dx/dt = (a − by)x,
  dy/dt = (−c + dx)y, equilibria (0, 0) and (c/d, a/b), a conserved quantity, closed trajectories
  in the phase plane traversed counterclockwise.
- `[mine]` The same section's worked model is two competitors (trout and bass), not predator and
  prey, and its conclusion is different in kind: coexistence at equilibrium unlikely, the start
  deciding the survivor.
- `[mine]` The textbook system is deterministic; the 1928 paper says the chance element enters a
  game even when the rules contain none.

**His words (2026-11-26):** "i do know that it is both deterministic and thermodynamic. it is
information-theoretical, the way a bit is causally related to thermodynamics."
- `[mine]` Szilard 1929: k log 2 of entropy per two-way measurement, derived by postulating the
  Second Law. Landauer 1961: about kT ln 2 of heat per logically irreversible operation on a bit
  that carries information; none when the bits are all alike; a minimum not shown reachable.
  Bennett 1982: measurement can be reversible; the cost attaches to erasure.
- `[mine]` Landauer's argument rests on a statement about determinism: the laws of mechanics are
  deterministic, so one force law cannot send two starting states to one end state without
  dissipation.
- `[mine]` Von Neumann (1949 review): he held, with reasons, that the degeneration laws of entropy
  have analogues for information; a theory of information would resemble formal logic and
  thermodynamics.

**His words (2026-11-27):** "these are just instances of [expression] v [expression] simulations.
there is no conflict. there is no 'resolution'. there is only evolutionary game theoretical
simulations." and "we are trying to have expressions naturally evolve in the system's environment,
subjected to many natural probes and tests through essentially ongoing warfare."
- `[mine]` The words the sources use: 1928 "Kampf" (for three players, and said to be foreign to
  the two-person game); the book *tug-of-war*, then a footnote that it is not one; Maynard Smith
  and Price *contest*, *conflict*, *limited war*, *total war*, *probe*; Axelrod and Hamilton
  *tournament*, *invasion*; von Neumann's automata, conflict between organisms that are
  independent of one another.
- `[mine]` Maynard Smith and Price's ESS is a condition on average payoffs across many contests,
  not on the outcome of one.
- `[mine]` Lewontin 1970 says competition for a scarce resource is not integral to selection.

**His words (2026-11-26):** "who is the judge? ... it's a question of, in the toy world we build,
what is evolutionarily adaptive?"
- `[mine]` Where the number that decides comes from, in each source: in the 1928 and 1944 games,
  payoff functions that are part of the rules; the book also has an *umpire* who makes the chance
  choices (§11.1.2), and Nash an umpire who enforces coalitions. In Maynard Smith and Price, payoff
  numbers the authors chose and say would change the result if changed greatly. In Axelrod's
  tournament, average points; Rapoport, Seale and Colman report that scoring the same games by
  wins puts tit-for-tat last. In von Neumann's automata, question (E) is said to wait on a
  definition of "efficiency".

**His words (2026-11-27):** "Did you get anything on merging? Deep intuition is that the winner
should maybe get a tag, or maybe be able to acquire certain constituent parts of the loser, idk.
Maybe both/neither. Idk"
- `[mine]` The book (§25.2.1) lists coalitions merging or fighting among the things it
  expects the characteristic function to settle; in its theory a coalition's members keep their
  identities and divide v(S) by an imputation.
- `[mine]` Von Neumann's cellular model (end of Part II §1.7.3): two constructions at one site;
  the second may override and destroy the first, or the first may interfere with the second and
  corrupt reproduction.
- `[mine]` Bennett 1982: of seven identical random tapes six can be cancelled against one another
  reversibly and one cannot.

**His words (2026-11-19):** "What I want is for a stable environment outside timespace to be able
to have the SIMULATIONS THEMSELVES be the tests for what rules etc. the geometry is the invariant"
and (2026-11-27) "rules do not exist."
- `[mine]` Book §6.1: the rules of a game are fixed in advance and distinguished from strategies,
  which the players choose. Book §4.6: a *standard of behavior* is not a rule of the game but a set
  of imputations stable only if generally accepted, and several can exist on the same background.

**His words (2026-11-25):** "within units there is also simulation ... traversing counterfactuals
with the internal goal of fleshing out where an internal truth may/may not be preserved"
- `[mine]` Book §11.1.1: a strategy is a plan for every contingency though only one play occurs.
  Book §4.3.3 and Shannon 1949 §2: the alternatives that are not realised have a "virtual
  existence" and shape what is. Shannon 1950: a type A strategy examines all variations to a fixed
  depth before moving.

## Looked for and not found

- A statement about perfect information, or a treatment of chess, in the 1928 paper. Not found
  (`[ocr]`).
- The words "symmetry" or "asymmetry" applied to information in the 1928 paper or in the sections
  of the 1944 book that I read. Not found. "Symmetric" there qualifies games and roles.
- The name Gibbs in Shannon 1948 and in von Neumann 1927. Not found in either text.
- Any place where von Neumann himself tells the naming story. Not found; the only source found is
  Tribus and McIrvine.
- The term "information set" in the book sections read. Not found; the book's term is a set of an
  information partition.
- Shannon's 1953 mind-reading memorandum. The links tried returned no document.
- Axelrod's two 1980 Journal of Conflict Resolution articles in an open, reliable copy. Not found.
- Price 1972, "Extension of covariance selection mathematics". Not found; a different Price 1972
  paper came back under that name.
- A legible copy of Price 1970. The one found is too damaged to verify the equation.
- A Lotka–Volterra rabbit–fox passage in the 11th edition text of Thomas. Not found by search.
- Nash 1950 (PNAS). Publisher and archive both refused.

## Not read

- The 1944 book outside the sections listed: in particular §3 on utility and the appendix, §10 (the
  axioms), §16 (convexity), §17.8–17.10, the whole of the poker solution (§19.3 onward), §22–24,
  §26–29, §30.2 onward, and everything after §30 (four-person games, simple games, general
  non-zero-sum games, §33.1 on discrimination which §3.8.1 points to).
- The proof of the minimax theorem in either the paper (§3 skimmed) or the book.
- Borel's notes of 1921–1927. Zermelo 1913. Ville 1938.
- Von Neumann, *Mathematische Grundlagen der Quantenmechanik* (1932), Ch. V. His review of
  Wiener (1949) except as quoted by Burks. His "Probabilistic Logics".
- *Self-Reproducing Automata*: Burks's introduction, First, Second and most of the Fourth Lecture,
  and Part II Chapters 2–5 (the 29-state construction).
- Nash's thesis (the "mass-action" reading of equilibrium is said to be there; `[memory]`, not
  checked). Nash 1950. Nash 1951 Theorems 3–5 and the poker example.
- Harsanyi Parts II and III, and Part I §2–7. Aumann's proof and example.
- Shannon 1948 beyond the passages named; Shannon 1949 beyond the passages named; Shannon 1950
  beyond §2–5. Shannon's 1945 report. Tolman 1938. Gibbs 1902.
- Szilard's German original and the second half of the translation. Landauer §5–6. Bennett §2–4
  and §6. Brillouin.
- Maynard Smith, *Evolution and the Theory of Games* (1982). Maynard Smith 1974.
- Axelrod 1980a, 1980b; Axelrod 1984. Axelrod and Hamilton's sections on applications. Press and
  Dyson's appendices. Most of Rapoport, Seale and Colman's later sections.
- Lewontin pp. 3–15 except by search. Price 1972 (both papers).
- Akerlof §III–V. Spence §5–6 and conclusions.
- Thomas' Calculus page images; editions other than the 11th, 12th and 14th.

**From memory, marked where used:** the later names "information set" and "type"; the form of
Szilard's inequality; the attribution of the classical −k Σ p ln p to Gibbs; that Nash's thesis has
the mass-action reading.
