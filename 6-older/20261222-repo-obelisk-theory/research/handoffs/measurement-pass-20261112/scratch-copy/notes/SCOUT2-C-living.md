# Scout 2, family C: living communities and bodies receiving newcomers (agent-written, 12 November 2026)

Query file: em/q_scout2c.txt (8 queries, tag scout2c). That API returned only arXiv modelling papers, none useful here.
The findings below come from a semantic paper index (Consensus), web search and one full-text page (PMC).
Read depth is marked on each claim. [ABSTRACT] means abstract only, and that is most of what I read.

## Findings first

1. **The best existing record is the biocontrol release catalogues, not the bird records.** Each row is a deliberate release of a known agent on a known target in a known country and year, and each row has a recorded fate. Ordinary releases are sent back at mid-range rates: 67% fail for insects on insects and 37% fail for agents on weeds. The catalogues record both releases that failed and releases that established. That makes "an earlier arrival established" separable from "an earlier arrival merely came and failed" (criterion 5). One old analysis found the hardening sign. The store is not randomised.
2. **The cleanest experiments are seed additions into plots whose diversity was set at random by experimenters** (two long-running grassland experiments, one in Minnesota and one in Jena). The finding is consistent: a smaller share of the added species establishes as resident richness rises. In those experiments that is one sign only. The opposite sign appears only in observational data across larger areas, where seed supply confounds it.
3. **Bird introductions are the classic dispute, and it is unresolved.** On Hawaii and Saint Helena, later introductions failed more often when more introduced species were already present. A New Zealand analysis showed that the pattern is confounded with how many birds were released, and a counter-analysis argued that the release counts are themselves an effect of early success. The global atlas has fates but no structured field for release numbers.
4. **Failed arrivals are not traceless in microbes.** Soil experiments show that an invader that fails still shifts the residents in ways that could affect later invasions. Any test of "kept, not bounced" against "watching" has to allow for this.
5. **Forgetting.** Disturbance raising invasibility is well supported. I found no measured rate at which resistance decays with time since the residents arrived.

## 1. Historical introduction records

**Birds.**
- Global Avian Invasions Atlas [PART, read the data descriptor via PMC]: 27,723 records, 971 species, 230 countries and areas, from 6000 BCE to AD 2014.
  - Status categories are Established, Breeding, Unsuccessful, Died Out, Extirpated and Unknown.
  - At record level, 13,144 are Established (47%) and 9,141 are Unknown (33%).
  - At species level, 43% of species are established somewhere and 48% are unsuccessful somewhere.
  - Dates are kept "if known". The share with dates is not stated.
  - Release numbers appear only in free-text notes.
  - Access: Figshare, doi 10.6084/m9.figshare.4234850. Metadata are CC0 and the article is CC BY 4.0. I did not confirm the licence of the data file itself.
- The Hawaii dispute:
  - Gamarra et al. 2005 (Biological Invasions) [ABSTRACT]: 140 years of Hawaiian records. They support biotic resistance: the chance that a new arrival succeeds falls with richness, and the result depends on the order of introductions.
  - Allen et al. 2015 (Diversity) [ABSTRACT]: Oahu, 38 established and 37 failed introductions. When the number of species is counted at the time the failed species went extinct, it is higher for failures.
  - Moulton and Pimm 1983, and Simberloff and Boecklen 1991, are the original papers on each side [MEMORY].
- The rival, numbers released:
  - Duncan 1997 (American Naturalist) [ABSTRACT]: four New Zealand districts. The records fit both competition and introduction effort, but the two are confounded, and the competition effect may be an artefact of effort.
  - Green 1997 (Journal of Animal Ecology) [ABSTRACT]: 47 of 133 New Zealand species have release numbers. 83% established when more than 100 birds were released within ten years, against 21% when fewer were released.
  - Moulton et al. 2010 [ABSTRACT]: argue the cause runs the other way. Repeat releases followed early success. They also question how reliable the records are.
  - Moulton et al. 2012 [ABSTRACT]: across New Zealand, Australia and North America, a Monte Carlo test found no support for the numbers-released explanation.

**Biocontrol releases.**
- BIOCAT, insect agents on insect pests (Cock et al. 2016, BioControl) [ABSTRACT]: 6,158 introductions of 2,384 agents against 588 pests in 148 countries, up to 2010. 2,007 of them (32.6%) established.
  - Western Palearctic subset (Seehausen et al. 2021, NeoBiota) [ABSTRACT]: 780 introductions, 32% established.
  - Access: held by CABI. A 2016 promise of open access through the Plantwise knowledge bank is unconfirmed. I found no public download, so this is likely request-only.
- World catalogue of weed biocontrol (Schwarzländer et al. 2018) [ABSTRACT]: 1,555 releases of 468 agents against 175 weeds in 90 countries, up to 2012. 982 releases (63.2%) established.
  - Access: a searchable online catalogue at ibiocontrol.org/catalog, with releases current to the end of 2020 or 2021. The 5th edition (2014) exists as a PDF. I did not check the licence.
- **Hardening sign in biocontrol.** Ehler and Hall 1982 (Environmental Entomology) [ABSTRACT]: establishment rates of introduced natural enemies were inversely related to (1) how many species were released at the same time and place, and (2) how many exotic natural enemies were already established there. They read this as competitive exclusion. Effect sizes are not in the abstract. A later rebuttal (Keller 1984) exists [MEMORY, not checked].
- **Arrival-kind effects are documented.** Insect predators establish less often than parasitoids (Seehausen 2021) [ABSTRACT]. Success rises with the number of introductions of the same agent on the same target [ABSTRACT]. That is propagule pressure, and it is also a "watching" confound.

## 2. Experiments with identical probes

**Seed addition into plots (hardening sign).**
- Tilman 1997 (Ecology) [ABSTRACT]: seeds of up to 54 species were added to native grassland patches and followed for four years. The share of added species that established fell as the plots' initial richness rose. Seeded plots ended with 83% more species, and resident cover did not change ("empty sites" filled).
- Fargione, Brown and Tilman 2003 (PNAS) [ABSTRACT]: seed of four functional guilds was added to 147 plots whose composition was set in advance. Invaders did worse at higher richness and worst against residents of their own guild. The mechanism is that residents draw soil nitrate down.
- Fargione and Tilman 2005 (Ecology Letters) [ABSTRACT]: invader biomass fell across the long-term diversity gradient, through both sampling and complementarity effects.
- Levine 2000 (Science) and 2001 (Oikos) [ABSTRACT]: on assembled streamside tussocks, sown species established less on richer tussocks, and clearing the residents raised colonisation two- to three-fold. Across the whole river, the richest sites were the most invaded, because of seed supply. That is the "paradox".
- Jena Experiment: plots of 1 to 60 species. Planted invaders survived and grew less at higher richness (Roscher 2025, NeoBiota) [ABSTRACT]. A 15-year review reports resistance to invasion growing with diversity, but some cases go the other way under severe perturbation or extra resources (Weisser et al. 2017) [ABSTRACT].
- Meta-analysis: Levine et al. 2004 (Ecology Letters) [ABSTRACT]: resident competitors, diversity and herbivores all cut establishment substantially, but rarely repelled invaders completely.
- The paradox itself:
  - Fridley et al. 2007 [ABSTRACT]: a review.
  - Peng et al. 2019 (Ecology) [ABSTRACT]: 204 observational cases. The native-exotic richness relation rises with grain size, but its mean is not negative at any grain. This casts doubt on the small-scale negative sign in observational data.
  - Tomasetto et al. 2019 [ABSTRACT]: 161 relations. Plot size explains most of the variation, and much of the rest is study-specific.
- Open data: the Minnesota site posts experiment datasets through the EDI portal under a code of ethics that asks users to notify the scientists before publishing. I did not confirm the licence for the seed-addition packages. Jena data: not checked.

**Microbial invasion experiments.**
- Soil, hardening sign: van Elsas et al. 2012 (PNAS) [ABSTRACT]: a marked invader strain was added to soil communities of controlled diversity (dilution to extinction, and constructed communities). Invader survival fell as diversity rose, through resource competition. Xing et al. 2018 [ABSTRACT]: invader survival ranged from about 8 to 62 days depending on diversity and pH. In sterile soil it persisted up to 178 days.
- Priority effects in nectar yeasts:
  - Peay et al. 2012 (Proceedings B) [ABSTRACT]: late arrivals were strongly suppressed by early ones, and the effect was stronger between close relatives.
  - Grainger et al. 2019 (PNAS) [ABSTRACT]: pairwise invasion tests. Higher sugar made priority effects more likely.
  - Chappell et al. 2022 (eLife) [ABSTRACT]: an early bacterium lowers nectar pH and excludes the later yeast. Under repeated exposure, the yeast evolved resistance to this.
- **Failed invaders leave a trace (bears on criterion 5).**
  - Mallon et al. 2018 (ISME J) [ABSTRACT]: an invader that failed still changed the residents' composition and niche structure. The change was larger in less diverse communities, "likely" leaving a legacy for later invasions.
  - Xing et al. 2020 [ABSTRACT]: over 120 days, how well the residents recovered was inversely related to how long the invader persisted (R² = 0.487).
  - Liu et al. 2024 (Microbiome) [ABSTRACT]: 99% of the invading cells failed, yet the residents' succession changed.

**Facilitation ("meltdown", softening sign).**
- Braga et al. 2017 (150 studies) and 2018 (208 studies) [ABSTRACT]: positive interactions among non-native species are reported more often than negative ones.
- Simberloff 2006 [ABSTRACT]: an accelerating meltdown has not been conclusively demonstrated. Most cases are one partner helping another.
- I found no record where the chance of establishment was shown to RISE with the number already established under controlled arrivals. The softening sign is documented as pairwise facilitation, not as a store effect.

## 3. Forgetting
- Fluctuating-resource theory (Davis et al. 2000) [ABSTRACT]: invasibility rises when resources are released, for example by disturbance.
- Pearson et al. 2018 [ABSTRACT]: crossed disturbance with seed addition in 1 m² plots in two countries. Disturbance raised invasibility, and the residents' resilience predicted it.
- Li et al. 2011 [ABSTRACT]: in microcosms, the timing of a resource pulse relative to the invader's arrival mattered.
- None of these fits a decay rate of resistance against time since the residents established. In the biocontrol and bird records, time since the last establishment could be computed, but nobody has fitted it, as far as I found.

## 4. Bodies (kept short, not checked in this pass)
There are literatures in which a prior exposure, set by an experimenter, changes the chance that a later challenge takes hold, and some of them measure waning. They include controlled challenge designs in animals, immune priming in invertebrates, and the stored-fragment immunity of bacteria (spacer gain and loss). I did not read these in this pass, and I give no numbers. They belong under "Not checked".

## 5. "Kept, not bounced" against "watching"
- Biocontrol catalogues: for a given target and country, earlier releases that established and earlier releases that failed are both on record. That allows an observational contrast of the two.
- Bird records: the same split exists (established against unsuccessful species present at the time), but release effort confounds it.
- Microbial experiments: the soil results above say a failed invader is not inert. "Watching" therefore has a real mechanism in this family. A designed test would add a failed pre-invader and an established pre-invader (for example an invader that cannot persist, against one that can) before an identical probe.

## 6. Honest scoring on criteria 4 and 2
- Criterion 4 (fixed by a rule or hard capacity?): no statute anywhere. In plants and microbes, though, resistance acts through a finite pool of resources (nitrate, carbon sources). If the store is measured as resident biomass, the result is close to fixed by capacity. Richness gives a weaker, non-definitional version.
- Criterion 2 (store set by an experimenter?): yes in the seed-addition and microcosm work. No in the bird and biocontrol records, where earlier fates are not random and practitioners chose later releases in response to earlier failures.

## Top three candidates scored against the eight criteria

Key: Y = yes, P = partial, N = no.

**A. Biocontrol release catalogues (weed catalogue online; BIOCAT on request).**

| Criterion | Score | Note |
|---|---|---|
| 1. Identical probes | P | Agent identity varies; it can be controlled with fixed effects |
| 2. Store unrelated to next arrival | N | |
| 3. Mid-range | Y | 37% and 67% of releases fail |
| 4. Not fixed by a rule | Y | |
| 5. Both sides measured | Y | Releases and fates |
| 6. Time-resolved | P | Year of release; establishment is often judged once |
| 7. Many places | Y | Thousands of target-by-country cells |
| 8. Both signs occur | P | Hardening reported; facilitation possible, not shown |

Strongest objection: selection. Later agents are released because earlier ones failed to control the target. The outcome is also judged by practitioners, with uneven follow-up, which can manufacture or hide the sign.

**B. Seed addition into plots of randomised sown diversity (Minnesota and Jena).**

| Criterion | Score | Note |
|---|---|---|
| 1. Identical probes | Y | |
| 2. Store unrelated to next arrival | Y | Randomised diversity |
| 3. Mid-range | P | Share establishing not extracted |
| 4. Not fixed by a rule | P | Resource capacity |
| 5. Both sides measured | Y | |
| 6. Time-resolved | P | Annual censuses |
| 7. Many places | Y | About 150 plots |
| 8. Both signs occur | P | Only the hardening sign within experiments |

Strongest objection: the store is planted diversity, not a history of what was taken in. There is no sequence of arrivals, so hardening by intake (and forgetting) is not what is being varied.

**C. Microbial invasion microcosms (soil dilution gradients; nectar-yeast priority effects).**

| Criterion | Score | Note |
|---|---|---|
| 1. Identical probes | Y | |
| 2. Store unrelated to next arrival | Y | |
| 3. Mid-range | P | Outcome often survival time, not a yes/no fate |
| 4. Not fixed by a rule | P | Resource capacity |
| 5. Both sides measured | Y | |
| 6. Time-resolved | Y | |
| 7. Many places | Y | Replicates, resettable |
| 8. Both signs occur | P | Priority effects mostly suppress; facilitation exists |

Strongest objection: no existing open record of SEQUENCES of arrivals with fates. This is a design to run, not a record to analyse, and capacity (resource draw-down) sits close to definitional.

(Bird introductions rank fourth. They have the same strengths as A, but the propagule confound is worse and release numbers are not structured in the global atlas.)

## Smallest decisive analysis on the best (A, weed biocontrol catalogue)
Take every release in the online weed catalogue: agent, weed, country, year and established-or-not. For each release, count three things at its release year:
- S, the other agents on the same weed in the same country already recorded as established;
- F, earlier releases on that weed and country that failed;
- T, years since the last establishment there.

Fit establishment against S, F and T in a logistic model with agent fixed effects (kind of arrival) and weed-by-country random effects. Hardening predicts a negative effect of S and no effect of F. Watching predicts F about as strong as S. Softening predicts a positive effect of S. Forgetting shows as an S effect that weakens with T.

As a guard against selection, rerun on weeds where the agents were released as a planned package within two years. There, S is less shaped by earlier failures. The work is one catalogue export (a few thousand rows) and needs no download beyond what the site offers. Check the site's terms first.

## Not checked
- The full texts of Ehler and Hall 1982 and Keller 1984 (effect sizes, rebuttal).
- Moulton and Pimm 1983, and Simberloff and Boecklen 1991 (the original Hawaii numbers).
- The Figshare data licence for the global bird atlas.
- Whether BIOCAT can be obtained, and on what terms.
- The licence and terms of the weed catalogue site.
- The EDI packages and licences for Minnesota seed addition, and Jena data access.
- The actual share of added species establishing in Tilman 1997 and Fargione 2003.
- Gut colonisation resistance and the engraftment of introduced strains (not searched after a tool stop).
- All of section 4: controlled challenge studies, invertebrate priming, and spacer gain and loss in bacteria.
- Whether any study has fitted a decay rate of resistance against time since establishment.
