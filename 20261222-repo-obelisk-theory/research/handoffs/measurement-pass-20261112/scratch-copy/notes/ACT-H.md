# ACT-H: obtaining activation in systems whose actors are human (reader notes, agent-written, 2026-11-11)

Scope: surveys, text, behaviour and institutions. Activation as settled in the brief, section 1: one degree per window for
the whole system; high for committed opponents and for supporters of A alike; zero when A does not figure in actors'
engagement within the system; not reducible to mentions, endorsement, compliance, effort, resources or success; and with a
second-order flavour ("a guiding reference for co-actors"). Nothing below redefines it. Read-depth marks follow the brief.
"Construction" marks something I am proposing, not something a source did.

## Findings

1. **The closest established construct is "attitude importance" (Krosnick and co-authors), aggregated over a population,
   which is what political science calls issue salience in its proper sense (Wlezien's "importance" weight).** Importance
   is the psychological significance a person attaches to an attitude, asked as "how important is X to you personally /
   how much do you care". Unlike extremity it is by construction independent of the direction of the attitude: people at
   both ends of abortion attach importance, and importance (not knowledge) drives selective information seeking,
   attitude-expressive action and upset when policy goes against them (Visser, Bizer & Krosnick 2006 [PART]). It differs
   from activation in three ways: it is personal rather than "for the system", it is self-report, and the voting-model
   version (salience weights that sum to 1 across issues) is relative across issues, while activation is a degree per A.

2. **The standard salience instrument, the "most important problem" question, should not be used as it stands.** Wlezien
   (2005; working paper [PART]) shows formally that MIP = the issue with the largest (importance x problem status), and
   empirically that 60-73% of the variance in US Gallup MIP series 1973-2000 is problem status (economy, security threat),
   that gains in one category come out of other categories (crowd-out: the total is roughly fixed), and that the residual
   "importance" part did not moderate opinion-policy responsiveness in defence. For activation this means MIP is (a)
   zero-sum across references, (b) driven by how badly things are going, which is a success/failure signal the definition
   excludes. A rating-scale importance item for each issue separately (as in the 2026 EJPR note [PART]) avoids the crowd-out.

3. **There is a ready-made sign-blind quantity in attitude measurement: Kaplan's "total affect".** Kaplan (1972 [ABSTRACT])
   split the bipolar scale into separate "how positive" (P) and "how negative" (N) ratings and defined non-directional
   variables, total affect (P+N) and ambivalence, from them; the later Thompson-Zanna-Griffin index [MEMORY] separates
   ambivalence (both high) from indifference (both low). This is exactly the distinction the definition needs: apathy is
   P=N=0, while committed support, committed opposition and torn engagement all have high P+N. Bipolar single items
   cannot tell indifference from ambivalence, and the scale midpoint and "don't know" are used by a minority as an escape
   or a "don't know" in disguise (Kankaraš et al. 2024 [ABSTRACT]; Kowalski et al. 2023 [ABSTRACT]).

4. **Moral conviction and sacred values capture the "existential" flavour and are sign-blind, but they are the tail, not
   the degree.** Moral conviction about a position predicts voting and activism equally on left and right (Skitka et al.
   2008 [ABSTRACT]; 2020 review [ABSTRACT]). Sacred values, screened by refusal to trade them for money, make material
   offers backfire on both sides of a conflict (Ginges et al. 2007 [ABSTRACT]; full text not reachable). Good for marking
   the top of the scale; they say little about the large middle.

5. **Controversy measures are sign-blind by construction but measure only the contested part of activation.** The
   Wikipedia measure M (Sumi/Yasseri et al. [PART, nearly full]) sums mutual reverts between experienced editors, weighted
   by the lesser editor's edit count and by the number of mutually reverting editors; validated against human judgement in
   six languages; under 1% of articles exceed M = 1000. The retweet-graph Random Walk Controversy score (Garimella et al.
   2018 [PART]) measures how rarely random walks cross between two sides; it separates controversial from
   non-controversial hashtags well. Both read near zero for an A that everyone recognises and nobody contests (the RWC of a
   disaster or a holiday is low however many people are engaged), so they cannot be activation alone. M is also cumulative
   (never decreases), so a windowed increment is needed; and in Wikipedia much of the war is a few pairs of editors.

6. **Attention and contestation co-move.** Over 2011-2016, spikes in the number of users discussing gun control,
   abortion, Obamacare and fracking came with higher network polarization and more concentrated sides, as casual users
   joined and endorsed their own side's core (Garimella et al. 2017 [PART]). Movement and countermovement event counts
   respond to each other and to policy change (Banaszak & Ondercin 2016 [ABSTRACT]); large counter-demonstrations go with
   larger later protests by the opposed movement (Vüllers & Hellmeier 2021 [ABSTRACT]). Hostility toward the other party
   now outweighs liking for one's own as a motive for participation (Iyengar & Krupenkin 2018 [ABSTRACT]; Bankert 2022
   [ABSTRACT]). The literature is unanimous that opposition is engagement, which supports the definition.

7. **Second-order measurement exists and can be incentive-aligned.** Krupka & Weber (2013; working paper [PART]) pay
   respondents for matching the modal rating of others, which elicits what the group jointly takes to be appropriate
   rather than private opinion; Bicchieri's method elicits normative expectations as incentivised predictions of others'
   reports (Aycinena et al. 2024 [ABSTRACT] find little social-desirability distortion). Both measure the content of a
   norm (signed appropriateness), not how much it matters; but the coordination-game device itself transfers directly to
   a sign-blind question (Construction, test T4). Main known distortion: second-order beliefs are biased; partisans think
   the other side's hostility is about twice what it is (Moore-Berg et al. 2020 [ABSTRACT]).

8. **Stated importance and costly action diverge, but the divergence is informative.** Among people saying climate is
   very important, 9-32% did each costly action (Latkin et al. 2022 [ABSTRACT]); hypothetical bias in stated choice is
   pervasive and only partly mitigated (2102.02945 [ABSTRACT]). Quadratic voting in surveys (a budget whose price per vote
   rises quadratically, votes may be for or against) separated intense from weak preferences better than Likert
   importance when validated against small real tasks, and the authors argue it resists partisan lip service (Cavaillé,
   Chen & Van der Straeten [ABSTRACT, via search summary; the paper's site blocked automated reading]).

9. **Text: stance is not sentiment, and "no stance found" is not "neutral".** In the SemEval-2016 stance data (Mohammad et
   al. [PART]) favour/against toward a fixed target can be expressed in positive or negative language and the target need
   not be mentioned; annotators agreed 73-82%; the authors stress that absence of evidence for a stance does not mean the
   writer is neutral. Arousal, not valence, predicts sharing (Berger & Milkman 2012 [ABSTRACT]). So a text stand-in should
   count stance-taking toward A of either sign (not mentions, not sentiment), and treat the remainder as "unknown", not 0.

## Stand-ins

| model variable | source family | the observable | method that extracts it | evidence it measures what it claims (read depth) | main distortion | time grain and history | works outside human systems? | test it makes possible |
|---|---|---|---|---|---|---|---|---|
| activation | surveys | mean personal importance of A over all sampled actors (DK and "no opinion" scored 0), separately for those for, against, neither | Krosnick importance item per A, not MIP; report the three subgroup means | importance is direction-free and drives information seeking and expressive action on both sides (VBK 2006 [PART]); predictors differ from predictors of position (EJPR 2026 [PART]) | self-report inflation; personal not systemic; partisan lip service | panel waves, months to years; national election studies since the 1980s [MEMORY] | no respondents, no; analogue is unsigned sensitivity (row 7) | T1, T2 |
| activation | surveys | split positive and negative ratings of "how much A bears on this system" (help and threat asked separately); activation stand-in = total (P+N) | Kaplan split scale; TZG index to separate torn from indifferent | Kaplan 1972 [ABSTRACT]; TUNA database separates neutral from ambivalent at scale (Hahn et al. 2024 [ABSTRACT]) | needs new fielding; respondents may treat "bears on" as approval | any wave design | no | T1, T3 |
| activation, second-order part | surveys / lab | incentivised guess of the modal rating others give to "how much does A guide what people here do" | Krupka-Weber coordination game applied to an unsigned item (Construction) | method validated for signed norms, predicts dictator-game shifts (KW [PART]) | meta-perceptions biased (Moore-Berg 2020 [ABSTRACT]); focal answers | per fielding | no; analogue is common-signal coupling | T4 |
| activation, intensity | surveys | votes bought for plus votes bought against A under quadratic cost, summed regardless of sign | quadratic voting for survey research | better than Likert against real tasks (Cavaillé et al. [ABSTRACT]) | budget makes it relative across items on the ballot | per fielding; recent only | no | T2 |
| activation, top tail | surveys | share holding A-related positions with moral conviction or as sacred (refuses any trade) | Skitka item; Tetlock/Atran trade-off screen | both sides equally (Skitka 2008 [ABSTRACT]); backfire of material offers (Ginges 2007 [ABSTRACT]) | rare; extreme groups; context-dependent | per fielding | no | T5 |
| activation (not recommended as is) | surveys | share naming A-related problem as most important | Gallup MIP, MIPD coding 1939-2015 [ABSTRACT] | 60-73% of variance is problem status; zero-sum crowd-out (Wlezien [PART]) | success/failure signal; zero-sum across As | monthly-ish since 1940s | no | T2 (as the rival) |
| activation, incidence | text (forums, Reddit, legislative speech) | share of within-system posts/speeches that take a stance on A, for or against, among all posts by engaged actors in the window | fixed stance classifier, frozen version, target = A; "neither" kept as unknown | stance distinct from sentiment and mention, agreement 73-82% (Mohammad et al. [PART]) | classifier drift; a few loud actors; "neither" is not neutrality; platform composition | daily; years | yes in form: fraction of units whose state is conditioned on the A-signal | T2, T3 |
| activation, contested part | Wikipedia edit history | windowed increment of M on the set of articles that state A | Sumi/Yasseri M per window (dM over the window) | human-judged in six languages (Yasseri [PART]) | zero when A is uncontested; few pairs dominate; vandalism | edit-level since 2001 | no | T5 |
| activation, contested part | social media graphs | RWC on the endorsement graph of the A-topic, times the number of engaged users | Garimella pipeline | separates controversial from non-controversial topics (Garimella 2018 [PART]) | ratio is size-free, so must be paired with volume; endorsement graph only; Twitter access now costly [MEMORY] | daily | partly: two-cluster coupling exists in animal groups [MEMORY] | T5 |
| activation, costly two-sided | protest event data / institutions | pro-A plus anti-A event counts (or participants) per window | newspaper-coded event data; PAR count models | movements and countermovements co-respond (Banaszak & Ondercin [ABSTRACT]) | media selection bias; counts are effort (excluded by itself) | quarterly; decades [MEMORY] | no | T5 |
| activation, incidence among the engaged | institutions (ballots, legislatures) | ballot roll-off: share of people who cast a ballot who also mark the A-measure; in legislatures, share of present members voting rather than abstaining on A-votes | official returns (Construction; roll-off literature [MEMORY]) | conditions on engagement already happening, so it asks "does A figure within engagement" | ballot position, fatigue, information costs | per election; decades | analogue: response rate of already-active units to an A-stimulus | T3 |

## Candidate tests

**T1. Sign-blindness of the survey stand-in.** Hypothesis: the population mean of importance for A is unrelated to net
support for A, and rises when either side grows in commitment. Prediction: across waves, mean importance moves with
the sum of committed-for and committed-against shares, and its correlation with (for minus against) is near zero; the
"against" subgroup's importance enters the aggregate as much as the "for" subgroup's. Rival: the index is in practice a
proxy for support (rises and falls with net support) or for one side only. Data: any panel asking both position and
importance on the same A over several waves (abortion and global warming were used by Krosnick's group). Testable without
any placement of things into the cone. Human only.

**T2. Absolute versus zero-sum.** Hypothesis: activation for different references behaves as separate degrees, not as
shares of a fixed attention budget. Prediction: per-issue importance ratings, stance-share in text and QV vote totals do
not show the negative cross-issue correlation that MIP shows. Rival (Wlezien's finding generalised): every stand-in shows
crowd-out, meaning human measures can only give relative activation, and an absolute degree per A needs a different
anchor. Data: Gallup MIP series against a multi-issue importance battery and a stance-share series over the same years.
No hand placement. Human only.

**T3. The zero point.** Hypothesis: a stand-in reads near zero when A does not figure. Prediction: for a placebo
reference that is not in force in the system (a rule of another country or another community, worded identically),
stance-share, roll-off and importance are near zero; for A they are not. Rival: the stand-ins have a floor set by
mentions, curiosity or measurement noise, so "zero" must be estimated from placebos and subtracted. Data: the same
classifier and survey instrument applied to A and to placebos. No hand placement. The text form transfers to non-human
systems (fraction of units whose state carries information about a signal they are not exposed to should be zero).

**T4. Second-order beats first-order (or not).** Hypothesis: because activation is "a guiding reference for co-actors",
the incentivised estimate of how much others treat A as consequential predicts next-window costly two-sided action
(protest, donations, roll-off) better than the mean of first-order importance. Prediction: second-order adds predictive
power; the gap between the two (pluralistic-ignorance-style) is itself informative. Rival: second-order estimates are
only inflated echoes of first-order (Moore-Berg's doubling) and add nothing. Data: one survey with both items plus
behavioural follow-up. No hand placement. Human only.

**T5. Friction counts as activation.** Hypothesis: after a shock that favours one side (a court ruling, a statute), the
activation stand-ins rise and stay up while valence measures split. Prediction: pro plus anti event counts, windowed dM on
A-articles, and RWC times volume all rise after the shock; a valence measure (net support) moves one way. Rival: only the
losing side mobilises (backlash) and the aggregate is flat because the winning side demobilises, in which case the
two-sided sum is not a good activation measure without weighting. Data: movement-countermovement event series; Wikipedia
histories. No hand placement. Human only.

**T6. A non-human analogue of the same test (flagged: outside human society).** Construction: in a collective of
units responding to a shared cue, define the stand-in as the fraction of units whose behaviour carries information about
the cue (mutual information or transfer entropy from cue to unit), which is unsigned (attraction and avoidance count
alike). Prediction: it is zero when the cue is absent or irrelevant and high both for approach and for avoidance
responses. Rival: the measure confounds cue strength with response, so it has to be computed at fixed cue amplitude.
Data: published tracking of animal groups or cell populations (not collected here). Gives activation a definition-level
twin that needs no respondents.

## What should change how the theory is built

- **Write the obtaining rule as incidence times intensity.** Every human stand-in that respects the zero point splits into
  "does A figure in this actor's engagement in this window" (stance taken, measure voted, importance above zero) and "how
  strongly, when it does" (importance level, P+N, QV votes, conviction). The literature's main failure, MIP, comes from
  fusing these with problem status and making them compete across issues. This is a rule for obtaining the degree, not a
  new meaning.
- **State that activation is a degree per A, not a share.** Wlezien's crowd-out result shows that any instrument asking
  actors to choose among references produces shares; if the model wants an absolute degree, instruments must rate A on
  its own, and test T2 should be run before any series is fed in.
- **Treat contested and uncontested activation as two parts that must both be observed.** Controversy measures see only
  the first; survey importance and roll-off see both. A system where everyone orients to A without dispute would be read
  as inactive by every conflict-based measure.
- **Record the second-order part separately.** The definition's "for co-actors" has a measurable counterpart
  (coordination-game elicitation), with a known upward bias; keeping first- and second-order series apart lets the owner
  decide later which one the model takes.

## Sources

- Visser, Bizer & Krosnick 2006, "Exploring the latent structure of strength-related attitude attributes" (author PDF, Stanford) [PART: definitions, structure review, importance vs knowledge, certainty, accessibility, dimensionality, general discussion] - importance is direction-free, has origins in self-interest, values and reference groups, and drives expressive behaviour.
- Wlezien 2005, Electoral Studies; Nuffield working paper 2003 "On the salience of political issues" [PART: theory, MIP analysis, opinion-policy analysis through policymaker section] - MIP = max(importance x problem); crowd-out; most variance is problem status.
- Jennings & Wlezien 2011, POQ, MIP vs MII [ABSTRACT]. Yeager, Larson, Krosnick & Tompson 2011, POQ, new MIP version [ABSTRACT]. Heffington et al. 2017 MIPD dataset 1939-2015 [ABSTRACT]. Edy & Meirick 2018 fragmenting agenda [ABSTRACT].
- "Who prioritises what? Determinants and measurement of voters' issue prioritisation", European Journal of Political Research 2026 [PART: abstract, state of the art] - per-issue priority ratings; salience predictors differ from attitude predictors; cites newer instruments.
- Dennison 2019, Political Studies Review, review of issue salience [ABSTRACT via catalogue] - salience loosely defined.
- Kaplan 1972, Psychological Bulletin [ABSTRACT] - split semantic differential; total affect as non-directional variable.
- Thompson, Zanna & Griffin 1995 ambivalence index [MEMORY].
- Hahn et al. 2024 TUNA database, PLOS ONE [ABSTRACT]; Kankaraš et al. 2024 METRON [ABSTRACT]; Kowalski et al. 2023 Quality & Quantity [ABSTRACT] - neutral midpoint partly used as escape or hidden DK.
- Skitka, Bauman & Sargis 2005 JPSP [ABSTRACT title only]; Skitka & Bauman 2008 Political Psychology [ABSTRACT]; Skitka et al. 2020 Annual Review [ABSTRACT]; Skitka & Morgan 2014 [ABSTRACT] - moral conviction drives engagement on both sides.
- Ginges, Atran, Medin & Shikaki 2007 PNAS [ABSTRACT; full text 403 / not in PMC text]; Atran & Ginges 2012 Science [ABSTRACT]; Sheikh et al. 2013 [ABSTRACT] - sacred values.
- Petty & Krosnick 1995 Attitude Strength; Krosnick et al. 1993 JPSP; Bassili 1996; Pomerantz et al. 1995 [title records only, not read].
- Howe & Krosnick 2017 Annual Review, attitude strength [NOT READ: no open copy found].
- Krupka & Weber, IZA DP 3860 / JEEA 2013 [PART: abstract, sec. II definition, experiment 1 design, tables 1-2] - coordination-game norm elicitation.
- Aycinena et al. 2024 JEBO [ABSTRACT]; Bicchieri & Xiao 2009 [ABSTRACT]; Huebner 2018 review of Bicchieri, Norms in the Wild [ABSTRACT-length review].
- Thomas, DeScioli, Haque & Pinker 2014 JPSP [ABSTRACT]; De Freitas et al. 2019 PNAS [ABSTRACT] - common vs shared knowledge.
- Moore-Berg et al. 2020 PNAS [ABSTRACT]; Kteily et al. 2016 JPSP [ABSTRACT] - meta-perceptions roughly double actual hostility.
- Sumi et al. 2011 "Edit wars in Wikipedia" (1107.3689) [listing only]; Yasseri, Sumi, Rung, Kornai & Kertész 2012 "Dynamics of conflicts in Wikipedia" (1202.3643) [PART: methods, controversy measure, results, talk pages, conclusion] - M definition and behaviour.
- Borra et al. 2015 Contropedia (1904.08721) [ABSTRACT].
- Garimella, De Francisci Morales, Gionis & Mathioudakis 2018 "Quantifying controversy on social media" (1507.05224) [PART: intro, related work, sec. 6 RWC, sec. 8.1-8.2, 10] - RWC.
- Garimella et al. 2017 "The effect of collective attention on controversial debates" (1705.05908) [PART: abstract, intro, related work, conclusion] - attention spikes raise polarization.
- Mohammad, Sobhani & Kiritchenko 2016 "Stance and sentiment in tweets" (1605.01655) [PART: intro, annotation, agreement] - stance vs sentiment; "neither" is not neutral.
- Berger & Milkman 2012 JMR [ABSTRACT] - arousal not valence drives sharing.
- "Polarity and intensity" (1807.01466) [ABSTRACT]; "Ideological differences in engagement" (2009.01666) [ABSTRACT] - unequal propensity of groups to engage, a distortion for text stand-ins.
- Mellon 2014 JEPOP [ABSTRACT] - search volume valid against MIP for only 4 issues; Ripberger 2011 [ABSTRACT].
- Abramowitz & Webster 2016 [ABSTRACT]; Iyengar & Krupenkin 2018 [ABSTRACT]; Bankert 2022 [ABSTRACT] - negative partisanship.
- Banaszak & Ondercin 2016 Social Forces [ABSTRACT]; Vüllers & Hellmeier 2021 EJPR [ABSTRACT]; Hager et al. 2021 APSR [ABSTRACT]; Gause 2020 BJPolS [ABSTRACT] - movement/countermovement, costly protest reveals salience.
- Latkin et al. 2022 [ABSTRACT]; Hypothetical bias in stated choice, Part II (2102.02945) [ABSTRACT]; Cavaillé, Chen & Van der Straeten, QV for survey research [ABSTRACT via search summary].
- Emergent Mind listings: ../raw/em_D_activation.out (read in full as listing), ../raw/em_acth.out and ../raw/em_acth2.out (30 queries of mine), ../raw/em_A_reference.out (headings only). Most arXiv hits outside the papers named above were off-topic (attitude = spacecraft orientation, salience = vision).

## Not done

- Full texts of Howe & Krosnick 2017, Skitka's moral-conviction papers, Tetlock's protected-values work, Baron & Spranca
  1997, Ginges et al. 2007, Jennings & Wlezien 2011, Mellon 2014, Cavaillé et al. (bot check), Bicchieri's book,
  Prentice & Miller on pluralistic ignorance: not read; marked as abstract or memory above.
- Latent-class / mixture models separating indifferent from opposed respondents, and IRT models with "don't know":
  not reached beyond the midpoint-escape papers.
- Ballot roll-off literature: proposed from memory as a construction; not checked.
- Did not check current access conditions or costs for any platform (Reddit, X, Wikipedia dumps); no data touched.
- Used 30 of 40 Emergent Mind queries.
