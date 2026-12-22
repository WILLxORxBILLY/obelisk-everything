# VERIFY-S: second reading of SURF.md claims in full text (agent-written, 2026-11-11)

This is a second reader's check of `SURF.md`. Full texts came through alphaXiv `answer_pdf_queries` (it returns the raw page text of a PDF, not a summary), PMC through WebFetch, and authors' or repository copies. No PDF was saved by me. No queries contained the owner's name, the project's name or the owner's sentences. Quotes are kept under 15 words. Read depth is marked on every source.

## Claim by claim

### 1. Punctuation and friction (Jones et al. 2003; Jones et al. 2009; Baumgartner et al. 2009)

**Jones, Sulkin & Larsen 2003, APSR 97(1) [FULL, author-hosted JSTOR scan, pp. 151–169; read pp. 151–158, 163, 167].**
- *Kurtosis ordering:* **CONFIRMED.** Table 2 on p. 158 gives the averages as Budgets (2) 72.42, Policy processes (5) 22.84, Input distributions (5) 6.37. Budget Authority is 85.29 and Outlays 59.55.
  - Caveats in the same table. Changes over 1000% were removed "because of the extraordinary sensitivity of the sample kurtosis to extreme values". The ordering has exceptions: executive orders (9.75) are closer to inputs, and statutes (23.81) sit below hearings (29.28/28.42). The authors call kurtosis "flawed as an empirical measure", yet use it as the best direct comparison available.
- *Friction model:* **CONFIRMED** (p. 155). Eq. 1 is R = βS. Eq. 2 is R = βS − C. Under friction the system will not act "until it recovers the costs". In the frictionless case, Gaussian input gives Gaussian output, because the normal is invariant under linear transformation.
  - Correction to SURF's wording. The paper does not derive analytically that R = βS − C turns Gaussian input into a peaked, heavy-tailed output. It argues this verbally. It also says that leptokurtic "news" alone makes even efficient institutions' outputs leptokurtic (p. 155). That is a second source of fat tails in the inputs themselves, which SURF did not mention.
- *Distribution fits:* **CONFIRMED.** The abstract says all distributions except budgets are best fit by the double exponential, and budgets are Paretian. Stock returns are exponential, with "upward curvature … suggestive of the stretched exponential" (p. 163). The cascades caveat is **CONFIRMED** (p. 163): heavy tails "can be caused by cascades".
  - Two further points SURF did not mention. (a) Pooling is a stated caveat (p. 167): pooling "may have resulted in a mixture of different stochastic processes", and a mixture of Paretians can yield an exponential (Padgett 1980). So SURF's point (3c) about heterogeneity is partly anticipated by the authors, who report only "rudimentary tests". (b) "Excepting positive change in government budgets", nothing as extreme as the natural-science Paretians was found (p. 167). The asymmetry is already visible in 2003.

**Jones, Baumgartner, Breunig, Wlezien, Soroka et al. 2009, AJPS 53(4) 855–873 [FULL for pp. 855–866 and 870; pp. 867–869 (friction-model section) not returned].** This closes SURF's "Not done" item.
- *Family fitted:* **CONFIRMED and sharpened.** Cumulative frequency is fitted as a power function y = a·x^b, two-tailed ("double Paretian"), by straight-line fits on log-log plots of cumulative frequencies. The paper warns that R² from log-log fits is unreliable and should be compared with semi-log (exponential) fits (fn 10, citing Clauset, Shalizi & Newman). It also mentions that a Generalized Extreme Value distribution may fit whole distributions better (fn 14).
- *Exponents by country (Table 2, p. 862; positive tail / negative tail, cumulative; L-K = L-kurtosis):*

  | Dataset | Positive tail | Negative tail | L-K |
  |---|---|---|---|
  | US long series | −0.911 | 1.396 | 0.509 |
  | France long series | −0.885 | 1.091 | 0.424 |
  | US pooled | −1.024 | 1.789 | 0.512 |
  | France pooled | −1.019 | 1.353 | 0.505 |
  | Germany | −1.387 | 1.629 | 0.456 |
  | Great Britain | −1.490 | 1.797 | 0.319 |
  | Belgium | −1.543 | 1.293 | 0.611 |
  | Denmark | −1.565 | 2.179 | 0.421 |
  | Canada | −1.245 | 1.549 | 0.379 |
  | US states | −1.926 | 2.007 | 0.403 |
  | Danish local | −1.810 | 2.000 | 0.363 |

- *Increases versus cuts:* **CONFIRMED.** "growth punctuations are more probable than cutback punctuations". The US negative tail "is not discernibly distinct from an exponential fit". Subnational budgets are "remarkably symmetrical" with flatter tails.
  - Two inconsistencies inside the paper. (i) The text says the right-tail exponent is the larger in absolute value. The table shows the opposite (0.911 < 1.396). For a cumulative power law the smaller magnitude means the fatter tail, so the table matches the conclusion and the sentence is a slip. (ii) The text names Canada as the exception to "harder to cut big than to raise big". By the table, Belgium is the one with the fatter negative tail (1.293 < 1.543), and Canada fits the pattern. Treat country-level claims with care.
- *Rival:* the paper says leptokurtic budgets "rule out the standard incremental model" (p. 857). That rival is the proportionate, Gaussian one.

**Baumgartner, Breunig, Green-Pedersen, Jones, Mortensen, Nuytemans & Walgrave 2009, AJPS 53(3) 603–620 [PART: pp. 603–604, 609–613, 615; Antwerp-hosted copy].**
- *Three-country stage ordering:* **CONFIRMED, with stated exceptions.** There are 32 series and "not a single one" is Normal (K > 3; LK > 0.123).
  - Inputs, processes and budgets cluster as low, higher and highest, but "each series is not precisely arranged according to order". US Senate bill introductions have K = 66.00 (an anomaly). Belgian TV news has K = 30.82, from only 10 annual changes. Budget LK is 0.48–0.54 (US), 0.43–0.49 (Denmark) and 0.64 (Belgium); input LK is about 0.14–0.30.
  - Also confirmed: on log-log cumulative plots, budgets lie on a straight line over several orders of magnitude. Process series are power-law only in the middle. Inputs drop off more sharply. "the negative tails of the distributions always have steeper slopes" (p. 615).
  - The stated rival is "Normal … if changes in government attention … were proportionate to changes in social inputs" (abstract). The central-limit argument is applied to the inputs (p. 615), yet the inputs themselves are not Normal. That undercuts the premise that the input is Gaussian.
  - SURF's point that the test should be "the ordering across stages on the same inputs" matches the paper's own design claim ("allows us to control for the nature of the policy inputs", abstract). But the paper only pools across all topics. It does not test the same topic stage by stage, and it does not standardise within category.

### 2. Kaplaner & Steinebach, "Why we should use the Gini coefficient to assess punctuated equilibrium theory" [FULL, LMU open-access copy; Political Analysis 30(3) 450–455, 2022; online 2021, DOI 10.1017/pan.2021.25]

**CONFIRMED, with corrections of detail.**
- *Kurtosis:* in a simulated t(df=4) sample of n = 10,000, "the first three values removed having an immense impact" (§3). This is a simulation, not real data.
- *L-kurtosis:* 10,000 samples of n = 250 from t(4) (n = 250 being "the typical sample size" in this literature). The standard deviation is 0.03 for τ4 and 0.02 for G. The coefficient of variation is 0.15 for τ4 and 0.05 for G. To match the CV of G, τ4 would need a sample about seven times larger. G and τ4 correlate at 0.9.
- *False rejections:* the null is standard normal, and "punctuated" is declared when a value exceeds the normal value by 0.05. That gives thresholds of τ4 > 0.173 and G > 0.464. Under this rule τ4 rejects wrongly up to "nearly 15%" near n = 50, falling with n. SURF's "inflated false rejections at n≈250" overstates the size at 250. The figure shows the τ4 rate falling well below 15% by then; the exact value is not tabulated.
- *Recommendation:* use the Gini of the absolute change values across time units (Lorenz curve of "cumulative percentage of absolute change values against the relative cumulative proportion of time units").
  - A point SURF missed: for a Normal, G ≈ 0.414, not 0. So the "no punctuation" baseline for G is 0.414.
  - They also say precision is worse for more punctuated empirical distributions, so comparisons between two punctuated series are the worst case. That matters directly for the stage-ordering test (SURF T3).

### 3. Bhaumik, Foffi & Sastry, arXiv 1911.12957 (PNAS 2021) [FULL, v1 text including appendix]; then the experiments

- *Soft (poorly annealed) samples are reworked and converge:* **CONFIRMED.**
  - Silica: for the three highest preparation temperatures, energies "converge to a common energy value of −1867 kJ/mol", corresponding to T_th = 3100 K.
  - Kob–Andersen mixture: samples with E_IS above −6.99 converge to −6.995 (T_th ≈ 0.435).
  - Appendix A5 (KA): "the energy always decreases with shear deformation cycles" for the poorly annealed glass.
- *Hard samples unchanged until an abrupt yield whose jump grows with annealing:* **CONFIRMED.** Below threshold, "the energies of the glasses do not change with γmax". At yielding, the energy jump has a size that "increases as one goes to lower temperatures". Both the energy jump and the stress jump grow below the threshold (Fig. 1, 2 insets).
  - Nuances SURF omitted. (a) In silica, "observable plasticity remains even in well annealed samples in the steady state". So "do not change" is about energy, not about the absence of plastic events. (b) The yield strain itself rises with annealing in KA (0.075 to 0.11). (c) Under uniform shear, the size of the discontinuity grows with system size only below the threshold (Fig. A8f). The jump is sharp in the large-system limit, not at every size. (d) The link between the threshold and the mode-coupling or fragile-strong crossover is called "merely an observation at present".
  - Everything here is athermal quasistatic simulation (N = 1728 to 64,000), and the energy is the inherent-structure energy.
- *Experimental support, Keim & Medina 2022 (arXiv 2112.07008) [FULL main text pp. 1–6, 14–16, methods].*
  - What it shows: a 2D monolayer of about 24,000 polystyrene particles at an oil–water interface, sheared at 0.05 Hz in an interfacial rheometer.
  - What is established by experiment:
    - cyclic shear below γ_irreversible ≈ 7% reaches repeating steady states;
    - a constant-amplitude anneal leaves a readable memory of the amplitude, through return-point memory;
    - a "ring-down" anneal leaves no discernible memory and removes the quenched shear anisotropy (b/c = 0.9993 ± 0.0024 over 14 trials);
    - exceeding the largest past amplitude causes rapid "damage", compared to the Mullins or Kaiser effects.
  - What it does **not** establish: the energy convergence to a threshold, or the annealing-dependent brittle jump. The experiment measures particle displacements and microstructure, not structural energy. It does not prepare well-annealed (deep) glasses. The energy picture is attributed to "Recent simulations (19, 21–23)", which includes Bhaumik et al.
  - So SURF's sentence "Keim & Medina 2022 show the same annealing-to-steady-state in experiments" is **CORRECTED** to this: the experiments show mechanical annealing to a reversible steady state, and memory, in a soft 2D solid. The soft-converges / hard-jumps dichotomy is still simulation-only in what I read.
  - Other experiments it cites (not opened, [MEMORY of citation only]): Royer & Chaikin 2015 (granular, precisely cyclic sand); Nagamanasa et al. 2014 (soft glass yielding); Mukherji et al. 2019 (memory strength maximal at yield). The material it calls brittle is bulk metallic glass, which "tend to start life as brittle … fail catastrophically" (intro, citing reviews). That fits the hard branch qualitatively but is not the same test.

### 4. Kirkwood, Rioult & Bear 1996, Nature 381:526–528 [FULL, course-hosted scan]

**CONFIRMED, with precision added.**
- The letter states it directly: LTD comes from low-frequency stimulation and LTP from high-frequency stimulation. The crossover θm "varies as a function of the history of cortical activity".
- Data are from rat visual cortex slices, layer III, animals 4–6 weeks old.
- 20 Hz × 120 pulses:
  - light-deprived 117.4 ± 2.3% (n = 26);
  - control 107.3 ± 1.5% (n = 25), p < 0.005;
  - the result was replicated blind.
- 1 Hz × 900 pulses:
  - control 84.3 ± 2.4%;
  - deprived 94.4 ± 2.3% (p < 0.02).
- After two days of light, LTD returns to 77.0 ± 3.6% (versus deprived 88.6 ± 3.2% in a submersion chamber).
- Theta-burst LTP did **not** differ by rearing.
- What was measured versus inferred:
  - The no-change point at about 0.07 Hz is inferred from baseline stimulation, not tested ("is inferred as baseline stimulation", Fig. 4).
  - The "crossover frequency" is a curve shift seen across about 1–40 Hz in Fig. 4, not a measured crossover value.
  - The two-day reversal was shown for LTD at 1 Hz only, not for the whole curve.
  - The paper also tests a "floor effect" alternative by inducing LTP first. LTD remained reduced, and it rules out the floor effect.
  - It is regionally specific: hippocampal LTD was unchanged.
- SURF's reading (weak drive depresses, strong drive potentiates, very weak does nothing, threshold set by recent intake) stands. "Two thresholds" is a fair gloss but not the paper's term.

### 5. Wikipedia rejection (Halfaker et al. 2013; Suh et al. 2009) and revert probability against accumulated work

**Suh, Convertino, Chi & Pirolli 2009, WikiSym [FULL, pp. 1, 4–9].**
- Share of edits reverted: **CONFIRMED.** 2.9% (2005), 4.2% (2006), 4.9% (2007), 5.8% (2008). Vandalism and bot edits are excluded.
  - Correction: reverts were detected from edit **comments** ("rv", "revert", "undid"), not checksums. The authors say this "cannot capture all relevant activities".
- Occasional versus prolific editors: **CONFIRMED qualitatively only.** Since 2003, occasional editors' edits have been reverted at a higher rate, and the gap "has been widening steadily". Class-specific numbers appear only in Fig. 10, which I could not read numerically.
- The share of new pages surviving fell from 78% (2005) to 72% (end 2007), then stabilised in 2008. The proposed explanations are resource limits, coordination overhead, bureaucracy and tools.

**Halfaker, Geiger, Morgan & Riedl 2013, ABS 57(5) 664–688 [FULL main text, author-hosted].**
- Newcomers: among desirable (good-faith or "golden") newcomers, the share with at least one reverted first-session edit went from 6.1% to 18.2% between the first semester of 2006 and the first of 2007. Survival fell from 25.6% to 11.7% within a year. Newcomer quality was steady from 2006 (hand-coded, 100 per semester). Reverts are identity reverts.
- Tools: tool-based rejection of desirable newcomers went from 0% (2006) to 40% (2010). Huggle users answered talk-page initiations 7% of the time, against about 56–67% for manual reverters. In the survival logit, a tool revert has coefficient −2.16 for desirable newcomers (p = .047).
- Rules: "calcification". The growth of policies and guidelines slowed from 2006, and rejection of norm-page edits rose, especially for newer editors.
  - One inconsistency: Table 2 is labelled "Predicting Success (i.e., not reverted)", but its tenure coefficient (−0.29) only matches the text if the outcome is *reverted*. The label or the sign is wrong.
- SURF's "rising rejection tied to rules and automated quality control" is **CONFIRMED** as the authors' causal claim. It is supported by regression and timing, not by an experiment.
- Bearing on "a patch hardens": the paper cites an analysis by Halfaker showing that newcomers edit longer articles (4 times longer in 2009 than 2004), and that "the length of the article at the time of contribution was a significant predictor of rejection" (footnote, unpublished).

**Halfaker, Kittur, Kraut & Riedl 2009, "A jury of your peers", WikiSym [FULL, pp. 1–2, 5–6, 8–9]. This is the study SURF asked for and did not find.**
- An edit is more likely to be reverted the longer the words it removes have persisted. The figure is roughly log-linear, from about 0.016 to 0.25 across 1 to 2048 revisions survived. The regression coefficient is +0.164 per s.d. (p < .0001), controlling for words added and removed.
- An independent "stepping on toes" effect: each active editor whose words are removed raises the probability of a revert (+0.231 per s.d.). The authors read this as ownership, not quality.
- Experience does not reduce rejection once later dropout is controlled.
- This is the cleanest published evidence that **accumulated accepted work resists change**, measured per word rather than per article.

**"Newbie reverts and article length", Wikimedia Summer of Research 2011 [PAGE, meta.wikimedia.org, fetched 2026-11-11; not peer-reviewed].** About 131k newcomer edits were examined. Longer article text gives higher odds of a newcomer edit being reverted (standardised coefficient +0.23). Later cohorts are reverted more (+0.41). The interaction is negative (−0.029).

**Not found:** no study of revert probability against article *quality class* or *age* as such.

### 6. Seismology: separating intrinsic absorption from scattering

**PART.**
- *Method (CONFIRMED from Iqbal, Chung, Nam & Yoshimoto 2021, Sci. Rep. 11:11260 [FULL]):*
  - Seismograms are cut into three successive 15 s windows after the S arrival.
  - The energy integrated in each window is normalised by coda energy at 45 s, multiplied by 4πr², and plotted against hypocentral distance.
  - This is fitted to multiple-scattering Monte Carlo curves to get ηs and ηi.
  - Qs⁻¹ "redistributes seismic energy without loss". Qi⁻¹ converts wave energy "into frictional heat".
  - The method assumes uniform isotropic scattering and a uniform medium.
  - Originators cited: Hoshiba 1991, Fehler, Hoshiba, Sato & Obara 1992 (GJI 108:787) and Hoshiba 1993 (JGR 98:15809).
- *Observable:* the discriminant is how energy in the **early** window versus the **later** windows changes with distance, not one integrated total. Scattering moves energy from the direct window into the later windows. Absorption removes it from all windows. SURF's phrase "total energy integrated over the whole window" is a fair simplification, but the method needs the time partition.
- *Albedo values:* **NOT VERIFIED in full text.** Hoshiba 1993 (JGR) and Fehler et al. 1992 (GJI) would not open, and the GJI and Wiley PDFs failed to fetch. Abstract-level search snippets give B0 ≈ 0.2–0.7 at 1–2 Hz and 0.1–0.3 at 4–8 Hz across 16 Japanese stations. At 1–2 Hz scattering is comparable to absorption; at higher frequency absorption dominates [ABSTRACT, via search snippet]. Treat SURF's "0.2–0.7 at 1–2 Hz" as abstract-level.
- *New and relevant:* Iqbal et al. 2021 measured Qs⁻¹ and Qi⁻¹ before and after three 2016 earthquakes (Kumamoto M7.3, Tottori M6.6, Gyeongju M5.8).
  - Attenuation rose in high-shaking basin areas, read as new cracks, and fell in a surrounding ring.
  - The rise came within two years and later partly reversed ("rebound phase").
  - Post-event change correlated with the length of the preceding quiet period.

### 7. Loeb et al. 2021, GRL 48 e2021GL093047 [FULL, NOAA repository copy]

**Trend CONFIRMED. "Level agreement" CORRECTED.**
- *Trend:* the trend of the net CERES top-of-atmosphere flux is 0.50 ± 0.47 W m⁻² per decade. The trend of the 0–2000 m ocean heat uptake flux is 0.43 ± 0.40. The trend of their difference is 0.068 ± 0.29 (5–95%, autocorrelation-adjusted).
- *Year-to-year:* the correlation between year-to-year rates is 0.70.
- *Level:* the in-situ total is 0.77 ± 0.06 W m⁻² for mid-2005 to mid-2019. Of this, 0.62 is ocean 0–2000 m, 0.062 deep ocean, 0.037 land, 0.031 ice and 0.014 atmosphere. The CERES trend line implies 0.42 W m⁻² in mid-2005 and 1.12 in mid-2019.
- *The correction:* the level is **not** independent. Satellite fluxes cannot resolve the imbalance absolutely, so the authors "adjust the satellite EEI to the in situ value by applying an offset". Only the year-to-year variations and the trend are independent.
- *Consequence for SURF T1:* T1 can test the *change* in what is taken in against the change in the interior store, not the absolute three-way split.
- *Attribution (2002–2020):* absorbed solar +0.65 ± 0.17; emitted thermal −0.24 ± 0.13. Of the absorbed-solar trend, 62% is clouds and 27% surface albedo. After the 2014 shift in the Pacific Decadal Oscillation (PDO, a decades-long Pacific temperature pattern), the absorbed-solar trend quadrupled.

### 8. Moussaïd, Brighton & Gaissmaier 2015, PNAS 112:5631 [PART: full text through the PMC page via WebFetch, so its own summary layer; the PDF failed to fetch]

**CONFIRMED in substance; the decay is quantified differently than SURF implies.**
- *Design:* 15 chains seeded with six media articles on an antibacterial agent. Up to 10 analysed positions (mean chain length 10.1). Open spoken discussion with the next person.
- *Content decay:* the number of statements decays as a power function, with exponents 0.57 (all), 0.62 (negative) and 0.96 (positive). The probability that an information unit disappears is high at the first two positions, then levels at about 0.2 per step. In the example chain, units go 30 → 13 → 3. Surviving units become distorted at a roughly constant rate.
- *Between-chain dissimilarity:* rises from 0.53 (position 1) to 0.87 (position 10), fitted as p1·x/(x + p2) with p1 = 0.86 and p2 = 0.61.
- *Preserved or amplified:* negative statements were amplified and positive ones attenuated (p < 0.001). Perception change correlated with the message signal (c = 0.55; influence factor s = 0.45).
- *Simulation:* over 500 runs and 50 steps, signals go to extremes, polarising even from neutral seeds.
- I did not see message length in words reported.

### 9. Centola, Becker, Brackbill & Baronchelli 2018, Science 360:1116 [ABSTRACT only; paywalled, no open copy found]

**COULD NOT OPEN.** OpenAlex marks it closed. The abstract confirms the design (an artificial coordination system with human subjects) and the existence of a critical mass. The roughly 25% figure, the group sizes and the sharpness of the transition are **unverified** by me. They remain [MEMORY or ABSTRACT] in SURF.

### 10. Boettiger & Hastings 2012, "Early warning signals and the prosecutor's fallacy", arXiv 1210.1204 (Proc. R. Soc. B) [FULL]

**CONFIRMED.**
- The setup: an individual-based birth–death process with an Allee threshold and constant parameters, so there is no bifurcation. Of 1,000 replicates, 266 collapsed by chance.
  - The text also says "20,000 replicates" in one place, an internal inconsistency.
- Windows ending just before collapse show elevated Kendall's τ for variance and autocorrelation compared with unconditioned replicates (Fig. 2). Same result in a May (1977) two-state model (Fig. 3).
- Mechanism: a chance excursion has to move away "rather quickly by a string of events". This looks like rising autocorrelation and variance.
- A model-based saddle-node estimate showed no bias across the 266 cases. The authors warn this is not immunity.
- Remedy: "experimental studies with replicates avoid this pitfall entirely".

## Bearing on the three mechanisms (things SURF missed, and what undercuts)

**(i) A boundary that splits arrivals into returned and retained, with the retained part changing a slow store.**
- Loeb 2021 is the clean example, but its absolute split is calibrated by the store itself. Only *changes* are independently closed, so a model that predicts levels cannot be tested on it.
- Kaplaner & Steinebach show that the yardstick for "concentration of change" has a non-zero floor under pure Gaussian noise (G ≈ 0.414). Any surface-exchange prediction about punctuation must beat that floor, not zero.
- Jones 2003 itself says leptokurtic inputs give leptokurtic outputs even without friction. A punctuated output is therefore not evidence of a costly boundary unless the input's shape is measured too.
- Baumgartner 2009 measured the inputs, and they are not Normal (LK up to about 0.30).

**(ii) Hardening with accumulated intake.**
- Halfaker et al. 2009 is the missing human-system test, at word level. Text that has survived more revisions is harder to remove: reverts of its removers rise roughly log-linearly with persistence.
  - It comes with a confound the model should name: ownership. The number of active editors whose words are removed predicts reverts independently of quality.
  - The 2011 Meta analysis adds that article length raises newcomer revert odds.
- Kirkwood 1996 shows the *threshold* itself moves with recent intake within two days.
  - Direction: less intake (dark) makes potentiation easier; more intake makes depression easier.
  - That is a sliding set-point, which is homeostatic, not monotone hardening. A system with this rule is pulled back toward a target activity rather than stiffening without limit.
- Keim & Medina add that annealed solids keep a memory of the *largest* past drive, and that exceeding it causes rapid damage (Mullins/Kaiser-like). Hardening here is bounded by, and indexed to, the past maximum amplitude.

**(iii) A threshold with sudden release.**
- In Bhaumik et al., the release is sharp only in the large-system limit and only for samples prepared hard. Soft samples instead converge to a common state with a "relatively modest" jump.
- In budgets, the release is asymmetric: increases burst, cuts are near-exponential. That is a specific shape a "burn" model would have to produce or explain.
- Iqbal et al. 2021 show the medium changing after a release: attenuation rises where shaking was strong, then partly rebounds. The quiet period beforehand predicts the size of the change. This is a measured case of release reworking the medium, outside human systems.
- Boettiger & Hastings is a warning for any test that selects cases because they "burned".

**What most undercuts SURF's picture.**
- (a) The Loeb level is not independent.
- (b) The stage ordering of kurtosis has named exceptions in every country, and the inputs are themselves non-Normal.
- (c) The glass dichotomy has no experimental energy measurement yet.
- (d) Centola's 25% is unverified.
- (e) Suh's revert counts come from edit comments and undercount.

## Sources (read depth)
- Jones, Sulkin & Larsen 2003, APSR [FULL scan; pp. 151–158, 163, 167 returned]
- Jones et al. 2009, AJPS 53(4) [PART: pp. 855–866, 870]
- Baumgartner et al. 2009, AJPS 53(3) [PART: pp. 603–604, 609–613, 615]
- Kaplaner & Steinebach 2021/2022, Political Analysis [FULL]
- Bhaumik, Foffi & Sastry, arXiv 1911.12957v1 [FULL]
- Keim & Medina, arXiv 2112.07008v1 [PART: pp. 1–6, 14–16, methods, references]
- Kirkwood, Rioult & Bear 1996, Nature [FULL]
- Suh, Convertino, Chi & Pirolli 2009, WikiSym [FULL, pp. 1, 4–9]
- Halfaker, Geiger, Morgan & Riedl 2013, ABS [FULL main text]
- Halfaker, Kittur, Kraut & Riedl 2009, WikiSym "A jury of your peers" [PART: pp. 1–2, 5–6, 8–9]
- Meta-Wiki "Research:Newbie reverts and article length" [PAGE, https://meta.wikimedia.org/wiki/Research:Newbie_reverts_and_article_length, 2026-11-11]
- Iqbal, Chung, Nam & Yoshimoto 2021, Sci. Rep. 11:11260 [FULL]
- Hoshiba 1993 JGR; Fehler et al. 1992 GJI [ABSTRACT via search snippet; could not open]
- Loeb et al. 2021, GRL [FULL]
- Moussaïd, Brighton & Gaissmaier 2015, PNAS [PART: PMC full text through a fetch summary layer]
- Centola et al. 2018, Science [ABSTRACT; closed access]
- Boettiger & Hastings 2012, arXiv 1210.1204 [FULL]

## Not done
- Centola 2018 full text (closed); Hoshiba 1993 and Fehler 1992 full text (fetch failed).
- Jones et al. 2009 pp. 867–869 (friction-model derivation and the cross-national friction ranking) not returned.
- Moussaïd 2015 read through a fetch layer, not the raw PDF, so the numbers are as relayed.
- No experiment on deep-annealed glasses under cyclic shear with energy measured was searched beyond Keim & Medina's citations.
