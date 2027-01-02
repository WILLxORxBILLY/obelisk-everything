# D. Biology: development, evolution and ecology

Researcher D, 2026-11-26. Lens: when does a general unit get bound to a particular context,
before or after it is assembled into a larger whole? Six forks, then seams. No pole is ranked.

## How to read the source marks

- `[read]` the page was fetched in full (up to the first 100000 characters) and the claim was
  taken from it. The fetch tool reads the page through a small model, so short quoted phrases
  are as that tool reported them.
- `[abstract]` only the abstract was read (PubMed record).
- `[summary]` a search-result summary only.
- `[memory]` not read today. Treat as a pointer, not a fact.

Not obtained today, and marked where it matters: the text of the 2014 Nature exchange (paywall),
Gilbert's textbook chapter on NCBI Bookshelf (bot check), the full text of Levis and Pfennig 2016,
West-Eberhard 2005 beyond its abstract, Lawrence and Levine 2006 beyond its title, and Lewontin's
1983 essay (only a scanned image file was reachable). PubMed-sourced abstracts are attributed as
such and their DOIs are in the source list.

Terms used once and defined here. *Germline*: the cell line that makes eggs and sperm. *Soma*: the
rest of the body. *Phenotype*: the organism as built and behaving. *Genotype*: its inherited DNA.
*Plasticity*: one genotype making different phenotypes in different surroundings. *Pleiotropy*: one
gene affecting several traits.

---

## Fork 1. Does a cell get its character before it joins the tissue, or from where it sits?

**Pole A, character first (autonomous or "mosaic" specification).** "A cell carries its fate
inside it. Put it anywhere, or alone in a dish, and it makes what it was going to make."

**Pole B, position first (conditional or "regulative" specification).** "A cell's fate is set by
its neighbours and its place. Move it and it becomes something else. Remove a part and the rest
re-forms the whole."

**What each buys and gives up.**
- A buys independence from the surroundings: the part needs no signal to know what it is. It gives
  up repair. Remove a cell and its structure is simply missing; nothing compensates `[read,
  secondary]` (Wikipedia, "Cell fate determination", citing Gilbert 2000 and Whittaker 1973,
  https://en.wikipedia.org/wiki/Cell_fate_determination).
- B buys repair and scaling: half an embryo can make a whole, smaller animal `[read]` (De
  Robertis 2006, https://pmc.ncbi.nlm.nih.gov/articles/PMC2464568/). It gives up self-sufficiency.
  The unit means nothing without the field it sits in, and a wrong signal makes a wrong part: a
  grafted organizer makes the host build a second body axis `[read]` (same).

**Who chose which, when, what happened.**
- 1883/1888, Roux killed one of two frog cells and got half an embryo. He read this as mosaic. 1891,
  Driesch separated two sea-urchin cells and each made a whole larva. 1895, Morgan showed that the
  frog also regulates if the dead cell is removed and not left attached. So Roux's own result
  reversed once the method changed `[read]` (De Robertis 2006).
- 1887, Chabry: isolated tunicate cells still made their expected structures. This is the type
  case for pole A `[read, secondary]` (Wikipedia page above). Even tunicates build their nervous
  system by cell interaction `[summary]` (search result on Gilbert's text).
- 1924, Spemann and Hilde Mangold moved the dorsal lip of one salamander embryo to the belly side
  of another. The graft itself made notochord. The host cells around it changed fate and built a
  second nervous system, somites and kidney, correctly ordered `[read]` (De Robertis 2006).
- 1969, Wolpert's positional information: cells read a value from a gradient across the field, and
  fates are set at thresholds, so the pattern keeps its proportions when the field is cut or
  grows `[read]` (Sharpe 2019, https://journals.biologists.com/dev/article/146/24/dev185967/222972/).
  Wolpert's second step, that each cell then interprets its position by its own genome and history,
  is `[memory]`; the page read did not state it.
- 2006, the molecular account: the organizer mostly secretes blockers of signals, and two opposed
  signalling centres balance each other, so the field corrects itself after loss `[read]` (De
  Robertis 2006).

**How to tell which pole a design is on.** Two classical tests. Isolation: take the unit out and
grow it alone. If it still makes its part, pole A. Transplantation: move it to a new place. If it
takes on the new place's fate, pole B. Biology adds a three-step scale: *specified* (biased, still
reversible), *determined* (not reversible), *differentiated* (actually built) `[read, secondary]`
(Wikipedia page above).

**True either/or? No. Three hybrids, each with its own cost.**
1. *Mixture.* Embryos use more than one mode; inductive interaction is called the commonest
   `[read, secondary]` (Wikipedia page above); sea urchins use both to set one axis `[summary]`.
   Lawrence and Levine's 2006 title calls the two modes "two faces of one coin" `[abstract: title
   only]` (https://doi.org/10.1016/j.cub.2006.03.016). Cost: the same cell is fixed in some
   respects and open in others, so no single test classifies it.
2. *The community effect (Gurdon 1988).* A cell responds to an inducing signal by becoming muscle
   only if neighbours of the same kind are doing the same at the same time `[abstract]`
   (https://doi.org/10.1038/336772a0). Fate is fixed neither before joining nor by an outside
   context, but by the assembled group itself. A 1993 review says its role is to turn a smooth
   gradient of potential into uniform, sharply bounded blocks `[abstract]`
   (https://doi.org/10.1016/0959-437x(93)90104-w). Cost: below some number of like neighbours
   the unit does not commit at all.
3. *Self-organisation with no outside context (organoids).* 2011, Eiraku and Sasai: a uniform
   clump of mouse stem cells formed an optic cup, with two tissue types and the right folding, by
   an "intrinsic self-organizing program" `[abstract]` (https://doi.org/10.1038/nature09941). So
   order can arise from the units and their mutual interaction alone. Cost, stated by the field
   ten years later: "high variability of self-organizing growth" and poor access block real use,
   and engineers now add designed matrices, shape guidance and fluid flow to get reproducibility
   `[abstract]` (Hofer and Lutolf 2021, https://doi.org/10.1038/s41578-021-00279-y).

**Settled or disputed.** Settled: both modes exist; regulation is real; the organizer result
replicates. Disputed: whether gradient reading or self-organisation is the general mechanism of
regional patterning. Sharpe 2019 says gradients underlie the well-studied cases and evidence for
self-organised regionalisation is "more elusive", and warns that the gradient picture may have
delayed the search for alternatives `[read]`. Also open: how to integrate genetic and physical
(mechanical) explanation of form `[read]` (SEP "Developmental Biology",
https://plato.stanford.edu/entries/biology-developmental/).

---

## Fork 2. Does the response to a context come first and the fixed record follow, or the reverse?

**Pole A, record first.** "A new trait starts as a change in the inherited record (a mutation).
The response an organism can make to its surroundings is itself written in that record and was
filtered by past selection. Change in the record causes, and comes before, change in the built
organism."

**Pole B, response first ("plasticity-first", genetic accommodation).** "A new surrounding first
draws out a new response from many individuals at once. Selection then adjusts the inherited
record so the response becomes reliable. The record follows."

**Sources for the poles.** Laland and seven co-authors 2015 state both as rival predictions:
traditional, genetic change comes first; theirs, built-organism adjustment "can precede" it, and
new variants are often induced in many individuals at once `[read]`
(https://pmc.ncbi.nlm.nih.gov/articles/PMC4632619/). West-Eberhard 2005: genes are "more often
followers than leaders", and environment-started novelties may have more evolutionary potential
than mutation-started ones `[abstract]` (https://doi.org/10.1073/pnas.0501844102). The same 2015
paper reports pole A's answer: a plastic response is a genetically specified *reaction norm* (the
curve of phenotype against environment for one genotype) that evolved under selection, so
plasticity is already in the record `[read]`.

**What each buys and gives up.**
- A buys a single line of cause that can be counted: change in gene frequencies. It gives up an
  account of where well-fitted new forms come from on first appearance.
- B buys speed and numbers: the new form appears in many individuals in one generation. It gives
  up the guarantee that the response points the right way. See Ghalambor below. It also gives
  up, once the record catches up, the flexibility that started the process: in the guppy study the
  most plastic gene transcripts evolved *reduced* plasticity `[abstract]`.

**Who chose which, when, what happened.**
- 1909, Woltereck's norm of reaction in *Daphnia*; Johannsen first equated genotype with it, then
  in 1926 separated them `[read]` (SEP "The Genotype/Phenotype Distinction",
  https://plato.stanford.edu/entries/genotype-phenotype/).
- 1953-1957, Waddington: *canalization* (development buffered so that hidden genetic variation
  does not show) and genetic assimilation. The SEP entry cites the 1953 paper but does not describe
  the experiment `[read]`; the heat-shock fly experiment itself is `[memory]`.
- 2003/2005, West-Eberhard states pole B in full `[abstract]`.
- 2006, Pigliucci, Murren and Schlichting: much of the quarrel rests on "misunderstandings",
  including fear of an attempt to overthrow the Modern Synthesis `[abstract]`
  (https://doi.org/10.1242/jeb.02070).
- 2014, Nature printed both sides. Yes: Laland, Uller, Feldman, Sterelny, Müller, Moczek,
  Jablonka, Odling-Smee. No: Wray, Hoekstra, Futuyma, Lenski, Mackay, Schluter, Strassmann.
  The No side's line, per its abstract, is that theory takes in new evidence through "relentless
  synthesis" `[summary]` (https://doi.org/10.1038/514161a). SEP reports the defenders' position
  as: the phenomena are of minor importance and/or fit the existing theory `[summary]`.
- 2015, Ghalambor and five co-authors moved guppies to predator-free streams. After three to four
  generations 135 transcripts had evolved in parallel. For 89% of them the first plastic response
  had pointed the *opposite* way to the later evolved change. Their reading: plasticity that helps
  slows evolution; plasticity that hurts speeds it by strengthening selection `[abstract]`
  (https://doi.org/10.1038/nature15256). Here the response came first and was wrong, and the
  record corrected it.
- 2016, Levis and Pfennig: the hypothesis "remains controversial" mainly because full tests in
  wild populations are lacking; they set out criteria `[abstract]`
  (https://doi.org/10.1016/j.tree.2016.03.012). Spadefoot toad species are offered as stages from
  first induction of a meat-eating tadpole form to its refinement `[summary]`.

**How to tell which pole a case is on.** Rear a stand-in for the ancestor in the new surroundings.
If the new trait shows up at once, only when induced, pole B is possible (first criterion of Levis
and Pfennig `[summary]`). Then compare direction: does the induced change point the same way as
the later evolved change (West-Eberhard's case) or the opposite way (Ghalambor's case)?

**True either/or? No.** Genetic accommodation is itself the hybrid: response, then record. Its
cost that neither pole carries: an interval in which the trait exists only while the context keeps
recurring, with nothing in the record to hold it. A second hybrid is the reaction norm read as
pole A reads it: the record already contains a response for each context. Its cost: the record
must have met those contexts before; it has nothing for a truly new one.

**Settled or disputed.** Settled: plasticity is everywhere; assimilation can be produced in the
laboratory; both orders are logically possible. Disputed: how often response-first happens in
nature and whether it needs a change of theory. Named above.

---

## Fork 3. Is the fixed record sealed off from use, or written by use?

**Pole A, sealed (the Weismann barrier).** "The inherited record is kept apart from the working
body. What the body does and suffers is not written back. The record changes only by copying
error and selection."

**Pole B, written by use.** "Experience writes into the record that is passed on."

**What each buys and gives up.**
- A buys protection: errors in the working body cannot enter the record, and the record can be
  copied seldom and kept away from damage. Body and record can then run at different error rates
  `[read]` (Lanfear 2018, https://pmc.ncbi.nlm.nih.gov/articles/PMC5973621/). It gives up
  everything learned in one lifetime.
- B buys fast, specific memory. It gives up protection: whatever happens in use, good or bad,
  goes into the record. Lanfear: late separation ties a high body error rate to a high inherited
  error rate, "usually disadvantageous" `[read]`.

**Who chose which, when, what happened.**
- Animals, pole A, enforced twice. In mammals nearly all chemical marks on DNA are wiped once just
  after fertilisation and again in the early germline. About 4,730 sites escape, mostly repeats,
  plus 233 single-copy sites `[read]` (Heard and Martienssen 2014,
  https://pmc.ncbi.nlm.nih.gov/articles/PMC4020004/).
- Plants, long said to have no separate germline. Lanfear found 42 papers saying so and argues the
  evidence is thin. Dye and cell-count studies in *Arabidopsis* and tomato (2016) show very few
  cell divisions per generation. He proposes a "functional germline": not separated, but slow
  dividing `[read]`. A textbook claim under revision.
- Worms, flies, plants: marks and small RNAs do pass down, for more than 20 generations (worm RNA
  silencing), more than 40 (worm odour imprinting), more than 50 (fly) and 8 or more (plant lines)
  `[read]` (Heard and Martienssen 2014).
- Bacteria, pole B outright. The CRISPR-Cas system cuts a piece of an invading virus's DNA into
  the cell's own genome and uses it to destroy that virus later. Koonin and Wolf 2009 call this
  a "bona fide Lamarckian mechanism" `[abstract]` (https://doi.org/10.1186/1745-6150-4-42).
  Whether that label is right is listed as disputed in the SEP entry on immunology `[read]`
  (https://plato.stanford.edu/entries/immunology/). Szathmáry 2015 argues early evolution was not
  Lamarckian `[read]` (https://pmc.ncbi.nlm.nih.gov/articles/PMC4547294/).
- Theory. Sealed-record side: Weismann, Johannsen, Williams 1966, Dawkins 1976. Several-channels
  side: Jablonka and Lamb 1995/2005, with four systems: genetic, epigenetic, behavioural,
  symbolic. No-channels side (developmental systems theory): Oyama 2000, Griffiths and Gray 1994:
  everything reliably present in development is inherited, and DNA has no special standing
  `[read]` (SEP "Inheritance Systems", https://plato.stanford.edu/entries/inheritance-systems/).

**How to tell which pole a design is on.** Follow one change made during use and ask whether it
shows in descendants that never met the cause. Heard and Martienssen's rule: for an exposed
pregnant female only the third generation counts, because the fetus and its germ cells were both
exposed directly `[read]`.

**True either/or? No. Three hybrids.**
1. *Two records with different lifetimes (vertebrate immunity).* An older set of defences is
   inherited ready-made. A newer set is built in each body: receptors made by cutting and joining
   gene segments in body cells, a system that arose about 500 million years ago in jawed fish, and
   a second time by other means in jawless fish `[abstract]` (Flajnik and Kasahara 2010,
   https://doi.org/10.1038/nrg2703). Burnet's clonal selection (1957-1959): the repertoire is made
   before exposure; exposure only picks and multiplies what fits; memory is the enlarged clone
   `[read]` (SEP "Philosophy of Immunology"). This memory is not inherited. Cost that neither pole
   carries: a blind-made repertoire includes receptors against the body itself, so a purge of
   self-reactive cells is needed during development `[read]` (same). The older rival, that the
   antigen instructs the antibody's shape directly, is `[memory]`; the entry does not cover it.
2. *Unsealed but rarely copied* (Lanfear's functional germline). Cost: protection is a matter of
   degree and must be measured species by species.
3. *Sealed with leaks* (escape sites in mammals). Cost: the leaks are mostly repeats, not
   adaptive responses.

**Settled or disputed.** Settled: reprogramming in mammals; multi-generation epigenetic
inheritance in plants, worms and flies; CRISPR mechanism; clonal selection. Disputed: whether
environment-induced inherited marks are ever adaptive. Heard and Martienssen: rarely inherited
and "even less often adaptive", plants included; human evidence weak; the vinclozolin rat effect
vanished in inbred rats, pointing to hidden genetic variation `[read]`. They also note that human
cultural transmission is Lamarckian in character `[read]`. Disputed too: when plants set the
germline aside.

---

## Fork 4. Is the context there before the unit, or made by the unit?

**Pole A, context given.** "The surroundings change by their own causes. They set the problem.
The organism is the solution, shaped by selection to fit. What organisms do to their surroundings
is one more trait."

**Pole B, context made.** "Organisms choose, alter and define their surroundings. The modified
surroundings are handed down. Fit comes from repeated rounds of making and being selected, with
cause running both ways."

**Sources for the poles.** Laland et al. 2015: traditional view treats the changed environment as
a "background condition" or an "extended phenotype"; their view calls it reciprocal causation
`[read]`. Lewontin (1982, 1983) is cited by both sides as the source of pole B `[read]`
(Scott-Phillips et al. 2014, https://pmc.ncbi.nlm.nih.gov/articles/PMC4261998/). Lewontin's own
pair of linked equations for organism and environment, and his attack on the lock-and-key picture
of adaptation, are `[memory]`; no readable copy was reached.

**The same fork in ecology (the niche).** Grinnell and Elton attached niches to places: a niche
could stand empty. Hutchinson 1957 attached the niche to the species: no species, no niche.
Hutchinson then split it. The *fundamental niche* is every condition where the species could
persist with no other species in the way. The *realized niche* is what it actually holds, cut
down by other species, by failure to reach suitable places, and by conditions that do not exist
anywhere at present `[read]` (Colwell and Rangel 2009,
https://pmc.ncbi.nlm.nih.gov/articles/PMC2780946/). Mapped onto the question: the unit has a
range of contexts it could work in, as a property of the unit alone; which part of that range it
occupies is set by the company it keeps.

**The same fork in the idea of fitness.** "Survival of the fittest" is empty if fitness just
means leaving more offspring. The propensity reply (Brandon 1978; Mills and Beatty 1979): fitness
is a disposition, like fragility, so it can be had without being shown. The entry's alternative,
"ecological fitness" (Dennett 1995), is how well traits solve the *environment's* design
problems. Abrams 2009 then asks which environment is the reference. Sober 2013: fitness belongs
to traits or populations, not to individuals. Ariew and Ernst 2007: trait fitness depends on
population structure, which is outside the individual `[read]` (SEP "Fitness",
https://plato.stanford.edu/entries/fitness/). No reading on offer makes fitness a property of the
unit with the context left out.

**What each buys and gives up.**
- A buys a clean test and a clean cause: hold the surroundings as given, measure fit. Skeptics:
  only selection explains adaptation; calling niche construction a process is a "category error"
  `[read]` (Scott-Phillips et al. 2014). It gives up the history of how the surroundings came to
  be so, and with it time lags and momentum that feedback models show `[read]` (same).
- B buys that history. It gives up a general prediction: skeptics say it makes none about
  organism design; and unit and context can no longer be assessed apart `[read]` (same).

**Who chose which, when, what happened.**
- 2014, a joint paper by one advocate (Laland) and four skeptics (Scott-Phillips, Shuker, Dickins,
  West). Agreed: niche construction happens and standard theory can study it. Not agreed: whether
  it is a process on a par with selection; whether it is biased toward the builder's good.
- Dairying. The standard account once had the milk-digesting gene variants spreading before
  farming. Evidence showed farming came first and the gene change followed. Both sides accept the
  corrected order; the skeptics say the old framework still explains it, the advocate says only
  "in an impoverished way" `[read]` (same). A dated case of use first, record after.
- Knapweed: whether invaders gained a new fundamental niche or had a hidden one all along
  "remains unsettled" `[read]` (Colwell and Rangel 2009).

**How to tell.** Laland et al. 2015, prediction (x): under pole A, surroundings changed by
organisms do not differ in any systematic way from surroundings that change on their own; under
pole B they are biased toward what suits the builder or its descendants `[read]`. Both sides in
2014 accept this as testable `[read]`.

**True either/or?** Partly. Hutchinson's split is a real hybrid: a unit-side range plus a
context-side cut. Its cost: the unit-side range cannot be read off from where the species lives;
it takes experiment or physiology `[read]` (Colwell and Rangel 2009). So the "uncoloured"
description of the unit is the one that is hardest to observe.

---

## Fork 5. Keep the part general and reusable, or fit it to one job?

**Pole A, general parts, cheap binding.** "Keep a fixed stock of well-tested parts. Make them
easy to switch on in new places and combinations. Novelty is new wiring, not new parts."

**Pole B, fitted parts.** "A part shaped for one setting beats a part that must serve many. The
jack of all trades is master of none."

**What each buys and gives up.**
- A (Gerhart and Kirschner 2007): new traits contain "very little that is new"; about 79% of
  mouse genes trace back before the Cambrian. The key is *weak linkage*: a signal only releases a
  response the part already knows how to make, so the signal "need not inform the response".
  Compartments keep a change in one region from disturbing another. Named costs: the core parts
  are "constrained in their own change of function" and "cannot be tinkered with"; and
  exploratory processes waste most of what they produce `[read]`
  (https://pmc.ncbi.nlm.nih.gov/articles/PMC1876433/).
- B buys peak performance in the one setting. It gives up range, and may lock in. Remold 2012:
  with interacting genes a specialist sits on a peak and can reach generalism only by crossing a
  valley of lower fitness `[read]` (https://pmc.ncbi.nlm.nih.gov/articles/PMC3497242/).

**A point that bears on "uncoloured".** Gerhart and Kirschner hold that the general parts were
not built for future reuse. Robustness, switch-like states and weak linkage were most likely
selected because they keep the part working during one lifetime under varying conditions; ease
of later rewiring is a by-product `[read]`. On this account the reusable unit was shaped by use
in real conditions, though not by the later uses it came to serve.

**Who chose which, when, what happened.**
- 1996, Wagner and Altenberg: adaptation needs a map from gene to trait in which gene effects
  stay mostly inside one functional group (*modularity*), so that improving one function does not
  spoil another. They link this to the representation problem in evolutionary computing, and say
  knowledge is "insufficient" to judge models of how such a map evolves `[read: abstract page]`
  (https://dynamics.org/Altenberg/PAPERS/CAEE/).
- 2011, Wagner and Zhang: the old claim of "universal" pleiotropy fails on measurement;
  pleiotropy is "highly restricted" and fits modularity `[abstract]`
  (https://doi.org/10.1038/nrg2949). A reversal of a century-old assumption.
- 1999-2010, virus experiments. Generalists evolved on two host types matched or beat specialists
  on each (Novella 1999; Turner and Elena 2000; Smith-Tsurkan 2010). Costs were found elsewhere
  (phage φ6, Duffy 2006; dengue, Hanley 2003; canine parvovirus, Hueffer 2003). Generalist-bred
  virus also did better on hosts it had never met (Turner 2010) `[read]` (Remold 2012).

**How to tell.** Evolve lines from one ancestor on one setting and on several, then compete them
in each shared setting. A cost shows as the many-setting line losing everywhere. A second test:
does a change to the part alter one function or many?

**True either/or? No.** Modularity is the hybrid: general inside a boundary, specific across it.
Cost: someone must draw the boundary, and Wagner and Altenberg say how it gets drawn is not known.
Remold's finding is a second answer: the cost of generality is real in some systems and absent in
others, and the field has no rule yet for which.

**Settled or disputed.** Settled: deep conservation of core parts; restricted pleiotropy; no-cost
generalists exist. Disputed: whether facilitated variation is a testable theory or, in its
authors' own words, "merely a post hoc rationalization" `[read]`; why specialists persist.

---

## Fork 6. When units are built into a whole, do they stay units?

**Pole A, parts give up standing.** "After the step, the parts can reproduce only as part of the
whole. The whole is what succeeds or fails. One shared record holds it together."

**Pole B, parts keep standing.** "Unlike partners join and each keeps its own reproduction. The
whole holds because the partners' shares are kept fair."

**Sources.** Maynard Smith and Szathmáry 1995: what could replicate alone before can replicate
only within the whole after; the puzzle is why selection among parts did not break the whole
`[read]` (SEP "Units and Levels of Selection",
https://plato.stanford.edu/entries/selection-units/). Queller's two kinds, as used by Szathmáry
2015: *fraternal* (like units stay together; kinship controls conflict; example, complex
many-celled life) and *egalitarian* (unlike units join; fairness in reproduction controls
conflict; example, the cell with its mitochondria) `[read]`.

**What each buys and gives up.**
- A buys division of labour including a split between parts that reproduce and parts that do not,
  with "very limited realized conflict". The parts lose independent reproduction and are
  "de-Darwinized" `[read]` (Szathmáry 2015); they lose autonomy through mutual dependence `[read]`
  (SEP "Biological Individuals", citing Godfrey-Smith 2009,
  https://plato.stanford.edu/entries/biology-individual/).
- B buys the joining of different abilities with no long shared history needed. It gives up the
  reproductive split: egalitarian wholes never reach the stage where the whole's fitness is
  independent of the parts' `[read]` (Szathmáry 2015, on Okasha's three stages).

**What holds the whole together (the record question).** Kinship from a one-cell start; linking
genes on one chromosome so that they copy together; a germline set aside early; policing and
punishment; and, in human groups, language, traditions and rules `[read]` (Szathmáry 2015).
Clarke 2013: a thing is an evolutionary individual if it has *policing* mechanisms (damp
selection among parts) and *demarcating* mechanisms (sharpen selection between wholes) `[read]`
(SEP "Biological Individuals"). Buss 1987 on germline sequestration is `[memory]`; the entry
names him without detail.

**Who chose which, when, what happened.**
- Volvocine algae (Michod 2007). Kinship is high in all of them, yet only the larger ones have
  body cells that do not reproduce. His account: the cost of reproducing rises with group size,
  and the gene for the non-reproducing cell was co-opted from a trade-off gene already present in
  the one-celled ancestor `[abstract]` (https://doi.org/10.1073/pnas.0701489104). Order in this
  case: grouping first; specialisation of the part after, and only above a size; built from a
  switch the free-living unit already had.
- Szathmáry 2015 splits every transition into origin, maintenance and transformation of the
  whole, and cut two items from the 1995 list `[read]`. The authors revised their own scheme.
- Most many-celled organisms keep several reproductive cells, so parts are only "progressively"
  stripped `[read]` (same).

**How to tell.** Okasha's stages: is the whole's success (1) the average of the parts', (2)
proportional to it, or (3) neither? Stage 3 is pole A. Queller and Strassmann 2009: measure
cooperation against conflict among the parts `[read]` (SEP "Biological Individuals").

**True either/or? No, a scale.** The middle of the scale has a cost neither end has: parts that
can still gain at the whole's expense (cancer is the entry's example of "deunification" `[read]`,
SEP immunology), so policing must be paid for continuously.

**Settled or disputed.** Settled: the transitions happened; conflict control is needed.
Disputed: whether a one-cell bottleneck is required (Godfrey-Smith for; Clarke, Ereshefsky and
Pedroso 2013/2015 against); whether the mark of a transition is fitness transfer (Michod) or
"tradeoff breaking" with ecological scaffolding (Bourrat 2019, 2022); whether hosts plus their
microbes are individuals (Pradeu for; Moran and Sloan 2015, Douglas and Werren 2016 against)
`[read]` (SEP "Biological Individuals"); kin against group selection accounts `[read]`
(Szathmáry 2015).

---

## How the forks sit against the three research questions (alternatives only)

**Order.** Biology shows at least five arrangements, each in use somewhere.
1. Bound before assembly (Fork 1 A; tunicate cells).
2. Bound by position after assembly (Fork 1 B; the organizer).
3. Bound by the assembled group itself, above a threshold number (community effect; Michod's
   algae).
4. Used in context first, record fixed after (Fork 2 B; dairying; CRISPR).
5. A unit-side range fixed in advance, cut down by context on arrival (Hutchinson; clonal
   selection, where a blind-made repertoire is selected by exposure).

**Stage or axis.** The animal germline is the type case of an axis: every stage of the body reads
from it and none writes to it. The plant record, on the traditional reading, is a stage: reproductive
cells are set aside late from working tissue. CRISPR and culture are a loop: use writes the record
that later use reads. What distinguishes them in practice is Fork 3's test: does a change made in
use ever appear downstream of the record?

**Purpose.** The costs line up with aims as follows, without ranking. Protecting the record from
error is paid for with loss of everything learned in use (Fork 3 A). Repair after loss is paid
for with dependence on context (Fork 1 B). Reuse across settings is paid for with frozen core
parts (Fork 5 A). A whole that acts as one is paid for with the parts' standing (Fork 6 A).
Speed of fit to a new setting is paid for with responses that may point the wrong way (Fork 2 B).

---

## Seams

1. **How often does the response lead?** Unknown in nature (Levis and Pfennig 2016). Would
   settle it: many cases in which an ancestor stand-in is reared in the new setting, scored for
   whether the induced change matches the later evolved change in direction. One such count
   exists (guppies, 89% opposite) and it cuts against the simple version of pole B.
2. **Is context-making biased toward the maker's good?** Both camps call it testable and
   disagree on how hard (Scott-Phillips et al. 2014). Would settle it: compare organism-changed
   and independently changed surroundings for systematic difference in their effect on the
   changers' descendants.
3. **When is the plant germline set aside?** Unknown for most species. Would settle it:
   sequence paired body and reproductive tissue from several branches of one plant; early
   separation groups the reproductive samples together, late separation pairs each with its own
   branch (Lanfear 2018).
4. **Are use-written inherited marks ever adaptive?** No firm case (Heard and Martienssen 2014).
   Would settle it: a mark induced by a condition, present in generations never exposed, raising
   success under that condition, with DNA-sequence causes excluded by inbred lines.
5. **Can regional pattern arise with no gradient to read?** "More elusive" (Sharpe 2019). Would
   settle it: a patterned field shown to scale and regulate with the candidate gradients removed.
6. **How did reusable, loosely linked parts come about?** By-product of lifetime robustness
   (Gerhart and Kirschner) or shaped by some selection on the map itself (open in Wagner and
   Altenberg). Would settle it: evolved lines in which robustness to conditions is selected and
   ease of rewiring is then measured, and the reverse.
7. **What makes the cost of generality appear or vanish?** Remold proposes gene interaction
   plus history and says direct tests of whether the relevant mutations interact are missing.
8. **Does a higher-level whole need a single shared starting record (a bottleneck)?** Disputed
   by name above. Would settle it: a stable whole with division of labour and low conflict that
   forms by aggregation of unrelated units and persists across generations; biofilms are the
   contested candidate.
9. **Whose property is fitness?** Individual, trait or population; and which environment is the
   reference (SEP "Fitness"). This is a conceptual seam; the entry lists it as unresolved and no
   experiment is named that would close it.
10. **Is mosaic against regulative a difference in kind?** The 2006 claim that they are one
    mechanism seen at different times could not be read today beyond its title. Would settle it:
    the same molecular steps shown to be fixed early in one species and late in another.
11. **Does self-organisation suffice for function?** Organoids form without outside pattern but
    vary too much for use (Hofer and Lutolf 2021). Not known: whether the variability is a
    property of self-organisation as such or of present culture methods. Would settle it:
    reproducible organoids obtained with no imposed geometry or gradient.

---

## Sources

Read (fetched page):
- De Robertis 2006, Nat Rev Mol Cell Biol 7:296. https://pmc.ncbi.nlm.nih.gov/articles/PMC2464568/
- Sharpe 2019, Development 146:dev185967. https://journals.biologists.com/dev/article/146/24/dev185967/222972/
- Gerhart and Kirschner 2007, PNAS 104:8582. https://pmc.ncbi.nlm.nih.gov/articles/PMC1876433/
- Laland et al. 2015, Proc R Soc B 282:20151019. https://pmc.ncbi.nlm.nih.gov/articles/PMC4632619/ (https://doi.org/10.1098/rspb.2015.1019)
- Scott-Phillips et al. 2014, Evolution 68:1231. https://pmc.ncbi.nlm.nih.gov/articles/PMC4261998/ (https://doi.org/10.1111/evo.12332)
- Lanfear 2018, PLoS Biol 16:e2005439. https://pmc.ncbi.nlm.nih.gov/articles/PMC5973621/ (https://doi.org/10.1371/journal.pbio.2005439)
- Heard and Martienssen 2014, Cell 157:95. https://pmc.ncbi.nlm.nih.gov/articles/PMC4020004/ (https://doi.org/10.1016/j.cell.2014.02.045)
- Colwell and Rangel 2009, PNAS 106:19651. https://pmc.ncbi.nlm.nih.gov/articles/PMC2780946/ (https://doi.org/10.1073/pnas.0901650106)
- Remold 2012, Proc R Soc B 279:4861. https://pmc.ncbi.nlm.nih.gov/articles/PMC3497242/ (https://doi.org/10.1098/rspb.2012.1990)
- Szathmáry 2015, PNAS 112:10104. https://pmc.ncbi.nlm.nih.gov/articles/PMC4547294/ (https://doi.org/10.1073/pnas.1421398112)
- Stanford Encyclopedia of Philosophy: Fitness; Inheritance Systems; Developmental Biology; The
  Genotype/Phenotype Distinction; Units and Levels of Selection (characters 100000-200000);
  Biological Individuals; Philosophy of Immunology. URLs in the text.
- Wikipedia, "Cell fate determination" (secondary; relies on Gilbert's textbook).
- Wagner and Altenberg 1996, abstract page. https://dynamics.org/Altenberg/PAPERS/CAEE/

Abstract only (according to PubMed):
- Gurdon 1988, Nature 336:772. https://doi.org/10.1038/336772a0
- Gurdon, Kato, Lemaire 1993. https://doi.org/10.1016/0959-437x(93)90104-w
- Eiraku et al. 2011, Nature 472:51. https://doi.org/10.1038/nature09941
- Sasai 2013, Nature 493:318. https://doi.org/10.1038/nature11859
- Hofer and Lutolf 2021, Nat Rev Mater 6:402. https://doi.org/10.1038/s41578-021-00279-y
- West-Eberhard 2005, PNAS 102 Suppl 1:6543. https://doi.org/10.1073/pnas.0501844102
- Pigliucci, Murren, Schlichting 2006, J Exp Biol 209:2362. https://doi.org/10.1242/jeb.02070
- Ghalambor et al. 2015, Nature 525:372. https://doi.org/10.1038/nature15256
- Levis and Pfennig 2016, Trends Ecol Evol 31:563. https://doi.org/10.1016/j.tree.2016.03.012
- Wagner and Zhang 2011, Nat Rev Genet 12:204. https://doi.org/10.1038/nrg2949
- Koonin and Wolf 2009, Biol Direct 4:42. https://doi.org/10.1186/1745-6150-4-42
- Flajnik and Kasahara 2010, Nat Rev Genet 11:47. https://doi.org/10.1038/nrg2703
- Michod 2007, PNAS 104 Suppl 1:8613. https://doi.org/10.1073/pnas.0701489104
- Lawrence and Levine 2006, Curr Biol 16:R236 (title only; no abstract). https://doi.org/10.1016/j.cub.2006.03.016

Search summary only:
- Laland et al. / Wray et al. 2014, Nature 514:161. https://doi.org/10.1038/514161a

Memory only (not read; flagged in the text): Wolpert's interpretation step; Waddington's
heat-shock experiment; Lewontin's coupled equations and "The Triple Helix"; Buss 1987; the
instruction theory of antibody formation; Hutchinson 1957 in the original.
