# SURF: surface exchange, threshold release, removal versus smearing (reader notes, agent-written, 2026-11-11)

Cluster: the candidate "surface exchange" dynamics (brief section 1): arrives = sent back + taken in; taken in reworks a slow interior; soft parts reworked first and harden; possible threshold release ("burn"); medium removes or smears with distance.
Searches: 25 further Emergent Mind queries (`../em/q_surf.txt`, output `../raw/em_surf.out`, `../raw/em_papers_surf.json`); Consensus (about 20 calls), OpenAlex, PubMed, alphaXiv, WebFetch. Two PDFs were read as text through macOS PDFKit from the tool-result cache. No datasets touched.

## Findings

1. **The conservation line can be checked, not assumed, in a handful of real records, and the cleanest are not human.** Earth's top-of-atmosphere energy budget measures incoming, reflected and absorbed sunlight separately. The absorbed part has an independent interior check: ocean heat content from Argo floats, and from altimetry plus gravimetry. Loeb et al. 2021 report that the satellite and in-situ estimates agree on the 2005 to 2019 trend (0.50 ± 0.47 W m⁻² per decade). Instrumented indentation and cyclic loading of solids split total work into recovered elastic work (sent back) and plastic work (taken in). Calorimetry then splits the plastic work into heat and stored cold-work energy (the Taylor–Quinney split, measured fraction to heat 0.1 to 1). Lakes split phosphorus input into outflow (sent back) and sediment retention (taken in). The sediment store is the textbook slow variable, and it later releases phosphorus internally. In human records, Wikipedia edits (reverted versus surviving, with word persistence) are the cleanest, then pull requests (merged versus closed) and bills (introduced versus enacted).

2. **What the punctuation literature has actually established is an ordering, not just fat tails.** Jones, Sulkin & Larsen 2003 (read) pooled annual percentage changes across topics. Average sample kurtosis is 6.37 for "input" series (elections, news, Dow-Jones), 22.84 for "process" series (hearings, statutes, executive orders) and 72.42 for budgets (Budget Authority 85.3, Outlays 59.6). A Gaussian would give 3. Their friction model is R = βS − C: a response happens only once a cost is recovered. It predicts that a Gaussian input turns into a peaked, heavy-tailed output, with kurtosis rising the more costly the stage. The rival "proportional response" (R = βS) maps Gaussian input to Gaussian output and predicts no ordering by stage. Baumgartner et al. 2009 found the same stage ordering in the US, Belgium and Denmark (abstract). Jones et al. 2009 found Paretian budget tails, more punctuated increases than decreases, and local budgets less punctuated than national ones (abstract).

3. **The punctuation evidence is weaker than its reputation in three specific ways.** (a) Kurtosis is a tail measure dominated by a few outliers. Kaplaner & Steinebach 2021 (read) show that removing three points moves it massively, and that L-kurtosis at the usual sample size (n≈250) has a coefficient of variation of 0.15 and inflated false rejections. They propose the Gini coefficient of absolute changes. (b) Jones 2003 itself found that most policy series fit a double exponential, not a power law, and flagged cascades as a second, non-friction cause of heavy tails. (c) Pooling percentage changes across categories of very different size and volatility makes a leptokurtic mixture with no friction at all. This is my statistical point, not a cited result; it means "fat tails" alone cannot pick friction over heterogeneity. The discriminating test is the *ordering across stages applied to the same inputs*, not the tail shape.

4. **The thermostatic literature is the best-developed record of "sent back" in a social system.** Wlezien 1995 found that relative preference ("more" minus "less" spending) falls when appropriations rise, a negative feedback of what was taken in on the next arrival (abstract). Caughey & Warshaw 2018, over eight decades and 148 policies, found responsiveness real but gradual: large policy shifts are accumulations of small yearly responses (abstract). Together with item 2, two regularities coexist: smooth, slow, proportional-looking responsiveness in levels, and punctuated changes in first differences. A surface-exchange model must reproduce both.

5. **There is an exact, measured non-human counterpart of "soft patches reworked first, then harden; hard ones hold until a sudden release whose size grows with stored order."** Bhaumik, Foffi & Sastry 2019/2021 (read in full) cycled model glasses at fixed strain amplitude. Poorly annealed (soft) glasses lose energy cycle by cycle and converge on a common threshold energy before yield. Well-annealed (hard) glasses do not change at all below yield, then yield discontinuously, and the energy and stress jumps grow with the degree of annealing. The threshold matches a known crossover temperature of the liquid. Barbot, Patinet et al. 2018 (read, figures only for some numbers) measured local yield stress directly: the first ten plastic events fall in the softest 8.5 to 23 percent of sites, and the softness signal decays with strain as soft zones are used up. Keim & Medina 2022 show the same annealing-to-steady-state in experiments (abstract). This is the closest exact match to the candidate dynamics found in this pass. It is simulation-led, with experimental support.

6. **Neural plasticity gives a measured sliding threshold, but it contradicts "below threshold leaves no change."** In BCM theory and in the experiments, weak activation produces *depression* (LTD) and strong activation produces potentiation (LTP). The crossover θm slides with the recent activity history: dark-reared visual cortex shifts toward LTP, and two days of light reverses it (Kirkwood, Rioult & Bear 1996, abstract; Cooper & Bear 2012, abstract). Only very weak input leaves no change. So the measured picture has two thresholds and a signed response, and the threshold itself is a slow variable set by past intake.

7. **Outside ecology and climate, early-warning signals have a poor record, for known reasons.** They worked in replicated or controlled cases: whole-lake food-web manipulation with a reference lake, a year ahead (Carpenter et al. 2011; Pace 2013), and lab populations. They failed in long multichannel recordings of 105 epileptic seizures, judged against surrogates (Wilkat et al. 2019). Before financial crashes, autocorrelation did not rise in five indices, although variance did (Guttal et al. 2016); Diks et al. 2018 found slowing down before 1987 only. In psychology they turn out system-specific and noise-sensitive in simulation (Dablander et al. 2020), despite positive mood-diary reports (van de Leemput 2014). Two generic failure modes are worked out: selecting cases *because* they tipped manufactures false positives (Boettiger & Hastings 2012, read in full), and transitions without a smooth potential, or noise-driven ones, give no warning (Hastings & Wysham 2010). Verdict: in social and financial data, a rise in variance is common and uninformative alone. Rising autocorrelation is rarely found, and no study outside controlled designs has shown both sensitivity and specificity against surrogates.

8. **Removal and smearing are separated routinely in two physical sciences, and the method carries over.** Seismology splits attenuation into intrinsic absorption Qi⁻¹ (removal) and scattering Qs⁻¹ (smearing: energy conserved but moved into the late coda). The split is done by fitting energy in several time windows against distance (Hoshiba 1993). The "seismic albedo" B0 = Qs⁻¹/(Qs⁻¹+Qi⁻¹), 0.2 to 0.7 at 1 to 2 Hz in Japan, is exactly the brief's removal-versus-smearing share. Tissue optics does the same with integrating spheres (absorption versus scattering coefficients) [MEMORY]. The observable in both: total energy integrated over the whole arrival window and the arrival's spread in time. Under smearing the total holds and the late share grows with distance.

9. **In human transmission chains both happen, and to different parts of a message.** Over ten-person chains, messages get shorter and less accurate, which is removal of content. They also grow more unlike between chains, which is smearing across replicates. Meanwhile a low-dimensional judgment (perceived risk) survives with higher fidelity and gets amplified (Moussaïd et al. 2015, abstract). A crowdsourced control design ("cascade versus direct compression to the same length", arXiv 1902.09197, 2019, read in part) separates loss forced by length from loss that accumulates: the conclusion of a study is kept about 25 points less often in cascades than in controls. On Facebook, edit distance between meme variants grows with cascade depth (Adamic et al. 2016, abstract). Judgment propagation in lab chains rarely reaches past three to four steps, and its speed decays exponentially with distance (Moussaïd et al. 2017, abstract).

10. **Semantic-change "laws" that would support "core resists, periphery changes" are mostly artefacts.** The frequency effect (frequent words change more slowly) and the polysemy effect reported by Hamilton et al. 2016 largely disappear against a shuffled-corpus control (Dubossarsky et al. 2017, abstract). Language change does show a measurable latency-then-S-curve, read as passage near a saddle-node (Feltgen et al. 2017, abstract). Lexicon norm changes split into three shapes depending on whether a formal institution, an informal authority or nothing drove them (Amato et al. 2018, abstract).

## Stand-ins

| model variable | source family | observable | extraction method | evidence it measures what it claims (read depth) | main distortion | time grain, history | outside human systems? | test it enables |
|---|---|---|---|---|---|---|---|---|
| arrival / sent back / taken in at one patch | Earth radiation budget | incoming, reflected, absorbed shortwave; outgoing longwave; ocean heat content | CERES fluxes; Argo / altimetry-gravimetry heat content | Loeb 2021 agreement of two independent routes [ABSTRACT]; Marti 2021 [ABSTRACT] | absolute calibration error larger than the imbalance; only the trend is well measured | monthly, 2000 on (CERES), 2005 on (Argo) | yes (entirely) | conservation check with an independent interior read-out; regional patches with different "softness" (cloud, ice) |
| same, plus the split of what is taken in | instrumented indentation, cyclic loading, calorimetry of metals | total, elastic-recovered and plastic work; heat versus stored cold work (Taylor–Quinney) | integrate load-displacement curves; infrared thermography | standard method; TQC 0.1 to 1, about 0.7 in CoCrNi alloys [ABSTRACT, Kositski 2021; Qiao 2024] | plastic work is partly a difference, not independent; heat losses | per test; lab | yes | three-way split; does the stored fraction fall as the material hardens? |
| arrival / sent back / taken in, slow interior, internal release | lake phosphorus budgets | external load, outflow export, sediment retention, internal loading | mass balance; sediment cores and fractionation | internal release about equal to external load in some lakes [ABSTRACT, Yang 2021; Marković 2019]; slow-variable framing [MEMORY, Carpenter 2005] | retention often computed as a residual; seasonal snapshots | seasonal to decades | yes | does the store fill and then release? hysteresis under load reduction |
| sent back versus taken in for discrete arrivals | Wikipedia revision history | identity reverts (exact checksum match); word persistence over later revisions | deterministic revert detection; diff-based token survival | Halfaker 2013, rising rejection of good-faith newcomers [ABSTRACT]; replicated across hundreds of wikis (TeBlunthuis 2018) [ABSTRACT]; persistence metrics [ABSTRACT, Wöhner 2009; Biancani 2014] | partial reverts and later rewrites blur "sent back"; bots | per edit, 2001 on | no | sent-back share as a function of article maturity (does the "surface" harden?) |
| same | code review (pull requests, Gerrit) | merged / closed / abandoned, with revision rounds | platform state fields | large empirical literature [ABSTRACT, e.g. 1908.09321, 2003.01153] | off-platform merges; duplicates; silent abandonment | per item, about 2010 on | no | sent-back share against project age and code centrality |
| same | legislatures | bills introduced versus enacted; amendments | public bill-status records | used in agenda studies [PART, Jones 2003] | bills die without an explicit return; many bills are messaging | per session, decades | no | friction ordering by stage |
| punctuation / friction | budgets and agenda series (Comparative Agendas Project) | yearly percentage change by topic | pooled distributions; kurtosis, L-kurtosis, Gini; double-exponential vs Pareto fits | stage ordering 6.4 → 22.8 → 72.4 [PART, Jones 2003]; three-country replication [ABSTRACT, Baumgartner 2009] | outlier-driven kurtosis; pooling heterogeneity; definitional changes of categories | yearly, 1946 on (US), 1800 on (outlays) | no | stage-ordering test with same inputs; Gini instead of kurtosis |
| what comes back to the boundary (feedback) | spending-preference surveys | net "spend more" minus "spend less" | thermostatic time-series regression | Wlezien 1995 [ABSTRACT]; Caughey & Warshaw 2018 [ABSTRACT] | stated, not revealed; question wording | yearly, 1970s on | no | sign and lag of feedback of taken-in on next arrival |
| softness of a patch; hardening by working | amorphous solids, cyclic shear | energy per cycle; local yield stress map; stress-drop size at yield | atomistic simulation; colloid / bubble-raft experiment | Bhaumik 2019 [FULL]; Barbot, Patinet et al. 2018 [PART]; Keim & Medina 2022 [ABSTRACT] | mostly simulation; athermal quasi-static limit | per cycle | yes | soft-first rework and hardening; release size rising with stored order |
| threshold that slides with intake | synaptic plasticity | LTD/LTP crossover frequency θm before and after deprivation | slice electrophysiology | Kirkwood 1996 [ABSTRACT]; Cooper & Bear 2012 [ABSTRACT] | slice versus intact; in-vitro protocols | hours to days | yes | does threshold track recent intake? |
| removal versus smearing | seismic coda | energy in successive time windows against distance; seismic albedo B0 | multiple lapse time window analysis | Hoshiba 1993 [ABSTRACT]; Mahanama 2024 [ABSTRACT] | assumes uniform scattering; source/site corrections | per earthquake, decades of networks | yes | total-holds-versus-total-drops test, directly |
| removal versus smearing | transmission chains, meme variants | message length, fact retention per step, between-chain dissimilarity, edit distance by depth | coded propositions; edit distance; cascade-versus-control design | Moussaïd 2015 [ABSTRACT]; 1902.09197 [PART]; Adamic 2014 [ABSTRACT] | coding is hand-made in lab studies; online cascades conflate selection with mutation | per step | no | total retained versus spread, by depth |
| endogenous release versus driven surge | attention and markets | shape of activity around large bursts (abrupt rise and fast decay versus accelerating rise and slower decay) | fit power-law relaxation to individual profiles | Marcaccioli et al. 2022 on 300 stocks with news feed [ABSTRACT]; Crane & Sornette 2008 [MEMORY] | needs an exogenous-event feed to validate | seconds to days | partly (earthquake foreshock/aftershock analogues) | is a "burn" preceded by acceleration? |
| tipping in a convention | lab coordination games | minority size that overturns a convention | controlled experiment | Centola et al. 2018, about 25 percent [ABSTRACT] | small artificial groups | per round | no | threshold existence; not a field stand-in |
| threshold heterogeneity | product adoption on a network | fraction of adopting neighbours at adoption | time-stamped adoption on contact network | Karsai et al. 2016 (Skype) [ABSTRACT] | spontaneous adopters dominate global spread | daily, years | no | whether thresholds or spontaneous arrivals drive spread |

## Candidate tests

**T1. Conservation with an independent interior read-out (no hand placement; outside human society).**
Hypothesis: at a patch, the taken-in share (arrival minus sent back) equals the rate of change of a separately measured interior store.
Prediction: absorbed minus emitted radiation tracks ocean heat uptake, globally and by basin.
Rival: the residual is noise or calibration drift, and the interior store follows something else (for example, mixing changes that redistribute heat without new intake).
Data: CERES energy-balance products; Argo and altimetry-gravimetry heat content, from 2005.
Geometric meaning: this is the only record found where all three terms of "arrives = sent back + taken in" and the interior change are measured independently.

**T2. Softness predicts who takes in first (no hand placement; outside human society, plus one human analogue).**
Hypothesis: patches with less stored structure take in a larger share of arrivals and harden. Hardened patches stay inert until a discontinuous release whose size grows with stored structure.
Prediction (glasses): energy per cycle decreases only in poorly annealed samples. The yield-jump size rises with annealing.
Rival (plain proportional response): every patch's change is proportional to its arrival, with no dependence on prior state.
Data: published simulations (already shown in Bhaumik 2019); the human analogue is the Wikipedia revert share against article age or edit count, which needs no placement into the cone.
Geometric meaning: it puts a sign on "soft" (low interior support) and asks whether the sent-back share rises with interior structure.

**T3. Friction ordering by stage on matched inputs (no hand placement).**
Hypothesis: each added cost between arrival and structural change raises the concentration of change into rare large events.
Prediction: the Gini of absolute changes, and the Paretian versus exponential tail, rise monotonically from inputs to process to final outputs on the *same* topics.
Rival 1 (proportional): no ordering. Rival 2 (heterogeneity): the ordering disappears once each series is standardised within category before pooling.
Data: Comparative Agendas Project series (budgets, hearings, laws) by topic.
Geometric meaning: it gives a testable reading of "work needed before interior change", and the heterogeneity control is the step the literature mostly skips.

**T4. Removal versus smearing from total and spread (no hand placement; outside human society).**
Hypothesis: the medium either removes (total falls with distance) or smears (total holds, sharpness falls).
Prediction: energy integrated over a long window falls with distance under removal, but stays flat with a growing late share under smearing.
Rival: both at once, with the share (the seismic albedo) estimable.
Data: seismic coda analyses already published; for human chains, published transmission-chain coding (length, retained facts, between-chain dissimilarity).
Geometric meaning: this is exactly the brief's distinguishing observable.

**T5. Endogenous burn versus driven surge (partly outside human society).**
Hypothesis: a "burn" releases stored structure; a driven surge follows an arrival.
Prediction: a burn is preceded by accelerating activity and followed by slower relaxation; a driven surge rises abruptly and decays faster.
Rival: a single relaxation shape for both.
Data: news-tagged volatility events (Marcaccioli et al.); foreshock and aftershock sequences.
Geometric meaning: it separates release from intake without needing a cone placement.

**T6. Early-warning check with surrogates and replicates (only as a negative control).**
Run any warning statistic on all comparable series, not only those that tipped, and score against surrogates. Expect a null outside controlled designs (Boettiger & Hastings 2012; Wilkat 2019).

## What should change how the theory is built

- Write "taken in" as *two* terms where it matters. In solids, plastic work splits into heat (lost) and stored structure (Taylor–Quinney). In lakes, retained phosphorus splits into buried and recyclable. In every measured case the share that becomes lasting structure is a fraction, often well below one.
- Below the threshold, allow a signed response, not zero. The plasticity record shows weak drive weakening structure (LTD), with the threshold set by past intake.
- Do not lean on fat tails alone as a sign of the threshold mechanism. Specify the stage ordering, or the shape of the run-up before a release, as the test.

## Sources

- Jones, Sulkin & Larsen 2003, APSR, "Policy punctuations in American political institutions" [PART: model, Tables 1–2, findings, caveats]: stage ordering of kurtosis; R = βS − C; exponential versus Paretian fits.
- Jones et al. 2009, AJPS, "A general empirical law of public budgets" [ABSTRACT]: Paretian budget tails; more punctuated increases; local governments less punctuated.
- Baumgartner et al. 2009, AJPS, "Punctuated equilibrium in comparative perspective" [ABSTRACT]: stage ordering in the US, Belgium and Denmark.
- Breunig & Jones 2011, Political Analysis [ABSTRACT]: stochastic process methods.
- Kaplaner & Steinebach 2021, Political Analysis [FULL, short letter]: kurtosis and L-kurtosis imprecision; Gini.
- Segal et al. 2024, Policy Sciences [ABSTRACT]: multi-year super-trends carry much budget change.
- Brock et al. 2023, PSJ [ABSTRACT]: budget kurtosis rising 1948 to 2020; laws falling.
- John & Margetts 2003 [ABSTRACT]: UK replication.
- Jones & Baumgartner 2012, PSJ [ABSTRACT]: general punctuation thesis overview.
- Wlezien 1995, AJPS [ABSTRACT]: thermostatic negative feedback.
- Caughey & Warshaw 2018, APSR [ABSTRACT]: gradual dynamic responsiveness.
- Busemeyer et al. 2019, BJPS [ABSTRACT]: typology of feedback.
- Halfaker et al. 2013, ABS [ABSTRACT]: quality control and newcomer rejection.
- TeBlunthuis et al. 2018, CHI [ABSTRACT]: replication across wikis.
- Wöhner & Peters 2009; Biancani 2014 [ABSTRACT]: persistence-based edit quality.
- Bhaumik, Foffi & Sastry 2019 (arXiv 1911.12957) [FULL]: soft samples anneal to a threshold, hard ones yield discontinuously.
- Barbot, Patinet et al. 2018 (arXiv 1802.05796) [PART: methods and results via summary]: local yield stress maps; soft-site prediction.
- Leishangthem, Parmar & Sastry 2017 (arXiv 1612.02629) [ABSTRACT]: sharp yielding under cyclic shear.
- Fiocco, Foffi & Sastry 2013 (arXiv 1302.6518) [ABSTRACT]: diffusive versus localized transition.
- Keim & Medina 2022 (arXiv 2112.07008) [ABSTRACT]: experimental mechanical annealing and memory.
- Kirkwood, Rioult & Bear 1996, Nature [ABSTRACT]: sliding θm.
- Cooper & Bear 2012, Nat Rev Neurosci [ABSTRACT]: BCM review.
- Boettiger & Hastings 2012, "Early warning signals and the prosecutor's fallacy" (arXiv 1210.1204) [FULL].
- Boettiger & Hastings 2012, J R Soc Interface (arXiv 1204.6231) [ABSTRACT]: error rates.
- Hastings & Wysham 2010, Ecol Lett [ABSTRACT]: regime shifts with no warning.
- Carpenter et al. 2011, Science [ABSTRACT]: whole-lake experiment.
- Pace et al. 2013; Cline et al. 2014 [ABSTRACT]: zooplankton and spatial indicators.
- Wilkat, Rings & Lehnertz 2019 (arXiv 1908.08973) [ABSTRACT]: no slowing down before seizures.
- Guttal et al. 2016, PLoS One [ABSTRACT]: no slowing down before crashes; variance rises.
- Diks et al. 2018, Empirical Economics [ABSTRACT]: slowing down before 1987 only.
- Dablander et al. 2020/2023, Psych Methods [ABSTRACT]: system-specific, noise-sensitive.
- van de Leemput et al. 2014, PNAS [ABSTRACT]: mood diary slowing down.
- Kuehn et al. 2013 (arXiv 1307.8250) [ABSTRACT]: variance and autocorrelation before known events in social data.
- Clauset, Shalizi & Newman 2009 (arXiv 0706.1062) [ABSTRACT]: power-law testing method.
- Marković & Gros 2014 (1310.5527) [ABSTRACT]: SOC model classes.
- Levina & Priesemann 2017 (1701.04277) [ABSTRACT]: subsampling biases avalanche statistics.
- Villegas et al. 2019 (1902.10465) [ABSTRACT]: thresholding artefacts in avalanche sizes.
- Marcaccioli et al. 2022 (2106.07040) [ABSTRACT]: endogenous versus exogenous jumps.
- Centola et al. 2018, Science [ABSTRACT]: tipping at about 25 percent.
- Centola & Baronchelli 2015 (1502.06910) [ABSTRACT]: spontaneous conventions.
- Iacopini et al. 2021 [ABSTRACT]: group interactions shift critical mass.
- Karsai et al. 2016, Sci Rep [ABSTRACT]: empirical adoption thresholds.
- Granovetter 1978; Kuran 1991/1995 [MEMORY]: threshold model; preference falsification.
- Moussaïd, Brighton & Gaissmaier 2015, PNAS [ABSTRACT]: risk amplification in chains.
- Jagiello & Hills 2018, Risk Analysis [ABSTRACT]: negative statements accumulate.
- "Message distortion in information cascades" 2019 (arXiv 1902.09197) [PART: introduction, design, headline results]: cascade versus control.
- Adamic et al. 2016 (1402.6792) [ABSTRACT]: meme mutation grows with depth.
- Moussaïd et al. 2017 (1704.01381) [ABSTRACT]: three-to-four-degree reach; exponential decay.
- Hoshiba 1993, JGR [ABSTRACT]: scattering versus intrinsic attenuation; seismic albedo.
- Mahanama et al. 2024, BSSA [ABSTRACT]: regional maps of the same split.
- Loeb et al. 2021, GRL [ABSTRACT]; Marti et al. 2021, ESSD [ABSTRACT]; Allan et al. 2025 [ABSTRACT]: energy imbalance checks.
- Kositski et al. 2021; Qiao et al. 2024 [ABSTRACT]: Taylor–Quinney coefficient.
- Yang et al. 2021; Marković et al. 2019 [ABSTRACT]: lake internal phosphorus loading.
- Carpenter 2005, PNAS, soil phosphorus as slow variable [MEMORY].
- Hamilton, Leskovec & Jurafsky 2016 (1605.09096) [ABSTRACT]: laws of semantic change.
- Dubossarsky, Weinshall & Grossman 2017, EMNLP [ABSTRACT]: those laws mostly artefacts.
- Hamilton et al. 2016b (1606.02821) [ABSTRACT]: global versus local change measures.
- Feltgen, Fagard & Nadal 2017 (1703.00203) [ABSTRACT]: latency then S-curve.
- Amato et al. 2018 (1809.04328) [ABSTRACT]: three patterns of norm change.

## Not done

- The full text of Jones et al. 2009 was not opened (paywall/bot block); its exponents by country are not recorded.
- Kuran and Granovetter not re-read; the empirical threshold-estimation literature was touched only through Karsai 2016.
- Soroka & Wlezien "Degrees of Democracy" and Stimson, MacKuen & Erikson 1995 not opened.
- No pull-request acceptance numbers were checked (e.g. Gousios et al. 2014).
- Dictionary inclusion lag: nothing credible was found that records rejected candidate words; one sentence: no clean accept/reject record for dictionaries surfaced.
- Court challenges upheld versus struck: not searched.
- No self-organised-criticality social claims were read beyond abstracts; the critique side (subsampling, thresholding, Clauset) is abstract-level only.
- About 15 of the 40 allowed Emergent Mind queries unused.
