# ACT-M: financial and prediction markets as sources of stand-ins (agent-written, 2026-11-11)

Reader ACT-M. Cluster: all financial markets and prediction markets. Repository untouched. No data
downloaded; documentation and pricing pages only. 40 Emergent Mind queries used (`../em/q_actm.txt`,
`../em/q_actm2.txt`; listings in `../raw/em_actm.log`, `../raw/em_actm2.log`, records in
`../raw/em_papers_actm.json`). Most journal sources were seen at abstract level only; read depth is
marked per source in section 5 and should be taken literally.

## Findings

1. **Markets record recognition through prices, but what they hold is resources, and resources are
   not activation by themselves.** Every market stand-in below is an amount staked, a price paid
   for protection, or a quantity traded. Under the settled meaning these are at best *evidence* of
   recognition. The usable market stand-ins are therefore the ones that are **sign-blind** (they
   rise whether actors push for A or against it) and that **vanish when nobody cares**. Event
   variance from options, the absolute repricing of assets per unit change in A's probability, and
   participation breadth on both sides of a resolvable question all meet those two conditions.
   Raw volume and dollar stakes do not meet them cleanly.

2. **Option prices give the cleanest sign-blind reading of "this outcome matters".** Options whose
   lives span a scheduled political event are more expensive (Kelly, Pástor & Veronesi, [ABSTRACT]).
   For firm events, option prices separate announcement-day uncertainty from ordinary volatility,
   and the separated part forecasts realized moves (Dubinsky et al., [ABSTRACT]). Implied-volatility
   curves turn concave (two-humped outcome distribution) before announcements and this forecasts
   larger absolute moves (Alexiou et al., [ABSTRACT]). For a yes/no event with price jump D and
   probability p, the event variance is p(1-p)D². This is a product of how uncertain the outcome is
   and how much it matters. It is zero if either is zero, and it does not care about the jump's
   sign. That makes it a candidate for activation-weighted-by-uncertainty, not activation itself.

3. **Combining a prediction-market probability with option event variance isolates the
   "how much it matters" factor.** With p from a prediction market and event variance V from
   options, |D| = sqrt(V / (p(1-p))). An independent estimate of |D| exists. It is the slope of
   asset prices on the event probability in high-frequency windows (Snowberg, Wolfers & Zitzewitz,
   [ABSTRACT]; method described in their event-study review, [ABSTRACT]), equivalently
   |E[X | A] − E[X | not A]|. Two routes to the same number make a falsifiable cross-check (test T1).
   I found no paper that runs this exact cross-check; the pieces exist separately.

4. **The "consequentiality" reading from conditional prices is sound only as a measure of how much
   the holders of asset X treat A as consequential *for X*.** It is the best-established piece. It
   rests on election-night and close-election designs with near-exogenous shifts in probability
   (Snowberg et al.; Girardi, a regression-discontinuity design over 758 elections, [ABSTRACT]). It
   fails in three ways. First, other news moves in the same window. Second, near p = 0 or 1 the
   probability barely moves, so the slope cannot be identified. Third, it measures consequence
   priced through one asset class, not recognition across the system's actors. Data exist today:
   Polymarket and Kalshi probability histories (free) plus futures or ETF prices (free daily;
   intraday is paid).

5. **Volume separates "both sides care" from "nobody cares" only partly, and it is blind to
   consensus.** Trading-volume theory treats volume as the trace of differing interpretations of
   the same public news (Kandel & Pearson; Kim & Verrecchia; Hong & Stein, all [ABSTRACT]).
   High-frequency evidence fits the "agree to disagree" pattern: the elasticity of volume to
   volatility is below one and falls as disagreement rises (Bollerslev, Li & Xue, [ABSTRACT]). The
   failure is structural. Under the no-trade logic [MEMORY: Milgrom & Stokey], actors who all agree
   that A matters, and agree on how, generate no volume. Volume reads high activation with
   disagreement, and it misses high activation with consensus. Event variance (finding 2) does not
   have that blind spot. Volume also carries rebalancing, liquidity trading and wash trading.

6. **Prediction markets are faithful about direction and broadly calibrated, and distorted in
   known, structured ways.** On the accuracy side, Kalshi prices are informative and sharpen
   toward close (Bürgi et al., [ABSTRACT]). Replication-forecasting markets were about 73% accurate
   (2102.00517, [ABSTRACT]). Large-sample studies find a structured calibration error. Political
   contracts are chronically compressed toward 50% on both Kalshi and Polymarket (2602.19520,
   [ABSTRACT]). A favourite-longshot bias is present, and its size depends on how contracts are
   grouped (Polymarket, 588M trades, [ABSTRACT]; Kalshi, [ABSTRACT]). Calibration also breaks down in
   the last minutes before expiry (2607.14430, [ABSTRACT]). In theory, the price bounds the mean
   belief but says nothing about how spread out beliefs are (Manski, [ABSTRACT]; Wolfers & Zitzewitz,
   [ABSTRACT]).

7. **On-chain prediction markets contain a total that is conserved by construction, and their
   headline "volume" is inflated by it.** On Polymarket, 1 unit of collateral mints one YES and one
   NO share, and merging a pair releases the unit. Naive volume therefore counts minting and
   burning as trading. A decomposition of the complete settlement ledger gives 391M versus 958M
   naive for October 2024 in one market. Net new collateral (mint minus burn) is a separate,
   signed series, and capital entered both sides through the month (Tsang & Yang, [PART: full HTML
   via summarizer]). Their price-impact measure (Kyle's lambda) fell by about two orders of
   magnitude once daily volume passed about 1M. The young market was easy to move and then
   "hardened".

8. **Manipulation is real but fades, and it is worse in thin and play-money markets.** A
   randomized field experiment shocked prices in 817 markets on a play-money platform. Effects
   were still visible 60 days later, though they decayed. Markets with more traders, more volume
   and an outside reference forecast resisted better (Rasooly & Rozzi, [ABSTRACT + search
   summary]). In laboratory decision settings, merely suspecting manipulation made people
   under-use prices (Choo et al., [ABSTRACT]). For the model: use a question's price only above a
   liquidity floor, and treat thin young markets as unreliable.

9. **Market microstructure already measures something close to "what arrives = what is sent back
   + what is taken in".** Arriving order flow moves price. Part of the move persists (permanent
   impact, read as information taken into the price) and part reverts (transitory impact, read as
   sent back). Hasbrouck's decomposition and Kyle's lambda are the standard tools [MEMORY]. Two
   cautions. The split is model-dependent: impact decays slowly, close to a power law, rather than
   splitting cleanly into two parts (1407.3390, [ABSTRACT]). Price-discovery shares mix
   "first to take in news" with "less noise" (Putniņš, [ABSTRACT]). The analogy is good enough to
   build a test on (T4). It is not an identity.

10. **Thresholds and crashes: the credible core is small.** Clustering of large moves and
    aftershock-like decay after crashes are robust [ABSTRACT: 1006.1882, 2012.03012]. Three other
    claims are weak. Bubble-timing fits (log-periodic power law) have a mixed ex-ante record, and
    their authors call the trigger unpredictable (Wheatley et al., [ABSTRACT]; Shu et al. review,
    [ABSTRACT]). Critical slowing down appears before the 1987 crash but is mixed or absent before
    1997, 2000 and 2008 (Diks et al., [ABSTRACT]). The "near-critical" self-excitation index sits
    near 1 throughout 1998 to 2011 (1302.1405, [ABSTRACT]), and the same group shows regime
    shifts produce spurious values near 1 (1308.6756, [ABSTRACT]). The surface-exchange "burn"
    threshold should not be tested on crash prediction. Testing it on aftershock shape after a
    surge is more defensible.

## Stand-ins

| model variable | source family | observable | extraction method | evidence it measures what it claims (read depth) | main distortion | time grain, history | outside human systems? | test it enables |
|---|---|---|---|---|---|---|---|---|
| Activation (recognition × uncertainty; sign-blind) | Equity, index, rate, FX options | Event variance: extra implied variance for options spanning a scheduled event over those that do not | Term-structure difference across expiries straddling the date (Dubinsky et al. style) | Spanning options cost more around elections and summits (Kelly-Pástor-Veronesi [ABSTRACT]); earnings event variance forecasts realized moves (Dubinsky [ABSTRACT]); concave IV before events (Alexiou [ABSTRACT]); hedging election risk got dearer over 1986–2020 (Saiegh [ABSTRACT]) | Mixes "how much it matters" with "how uncertain"; includes a risk premium (protection is overpaid); only for scheduled, resolvable events; only where options trade | Daily; US options from 1996 (OptionMetrics, paid); CBOE indices free [MEMORY] | No (but the mathematics is generic) | T1, T2 |
| Consequentiality \|E[X\|A]−E[X\|¬A]\| | Prediction market + any liquid asset | Slope of asset price on event probability in a narrow window | High-frequency regression or IV on probability moves (Snowberg-Wolfers-Zitzewitz [ABSTRACT]); RD on close elections (Girardi [ABSTRACT]) | Partisan effects on equities, yields, oil, dollar recovered consistently 2000 and 2004 and back to 1880 [ABSTRACT] | Confounded news in window; unidentified near p=0/1; consequence *for X's holders*, not system-wide; risk premia | Minutes to days; prediction-market histories from ~2020 at scale (Polymarket, Kalshi), IEM since 1988 [MEMORY] | No | T1 |
| Activation (disagreement part) | Exchange-traded anything | Abnormal volume relative to \|return\| around a public event | Volume–volatility elasticity (Bollerslev-Li-Xue [ABSTRACT]); abnormal turnover | Volume tracks differing interpretations (Kandel-Pearson, Kim-Verrecchia [ABSTRACT]) | Blind to consensus recognition; rebalancing, index flows, wash trading (2108.10984 [TITLE ONLY]) | Tick to daily; decades (CRSP paid; Stooq free daily [MEMORY]) | Partly: algorithmic agents | T2 |
| Activation (participation breadth, sign-blind) | On-chain prediction markets | Count of distinct addresses with non-zero stake on *either* side of a question, over time | Read settlement events (OrderFilled, split/merge) per address (Tsang-Yang [PART]) | Ledger is complete for settlement; capital entered both sides in Oct 2024 (Tsang-Yang [PART]); per-address leaning scores built on 15k addresses (2407.14844 [ABSTRACT]) | Bettors are self-selected, not the system's actors; one person many addresses; bots; stake = resources | Per block; Polymarket from ~2020 | Bots and automated market makers are non-human actors | T3 |
| "A figures at all" (zero point) | Prediction platforms | Whether a market on A exists, its open interest, number of traders | Platform API listings (Gamma, Kalshi `/markets`, Manifold `/v0/markets`) [PAGE] | Market creation follows monetizable interest; not validated as recognition anywhere I found | Strong topic selection (sports, crypto, US politics); platforms create markets themselves | Daily; 2020– | No | Zero-point check in T3 |
| Attention (not activation) | Search, news, terminal reading | Search volume index; news-count indices (EPU, GPR); institutional news-reading | Keyword counts (Baker-Bloom-Davis; Caldara-Iacoviello [ABSTRACT]); Da-Engelberg-Gao search [via review ABSTRACT]; Ben-Rephael et al. [ABSTRACT] | EPU validated by human reading of 12,000 articles [ABSTRACT]; but switching to classifiers gives low correlation with keyword index (2010.04706 [ABSTRACT]); search volume = retail attention mostly (Smales, review [ABSTRACT]) | Counts mentions, which the meaning excludes; keyword choice drives result | Daily/monthly; EPU from 1900, GPR from 1900 [ABSTRACT] | No | Control series in T2 |
| Surface exchange: sent back vs taken in | Order books (equities, futures, crypto, prediction markets) | Permanent vs transitory price impact per unit signed flow | Hasbrouck VAR [MEMORY]; propagator kernels (1407.3390, 1609.02395 [ABSTRACT]); Kyle lambda (Tsang-Yang [PART]) | Impact decays slowly, possibly power-law (1407.3390 [ABSTRACT]); lambda falls as depth grows (Tsang-Yang [PART]) | Two-part split is model-imposed; trade-sign inference; latency | Tick; years (paid: Databento ~$199/mo standard, 1 month MBO; deep MBO on $4,500/mo plan [PAGE]); on-chain free | Partly (AMMs are mechanical counterparties) | T4 |
| Removal vs smearing over distance | Futures curves; cross-market networks | Cumulative response at maturity or network distance k to a shock at the front contract / node | Impulse responses summed over horizon; cross-impact propagator | Temporal distance between closing hours governs spillover (1408.2985, 1507.06242 [ABSTRACT]); Diebold-Yilmaz FEVD shares (2008 [ABSTRACT]) | Diebold-Yilmaz rows sum to 100% *by construction*: unusable for a conservation test | Daily; decades for futures (exchange data paid; CFTC COT weekly free) | No | T5 |
| Conservation | On-chain markets; secondary markets | Collateral locked = complete sets outstanding; shares outstanding | Mint/burn accounting (Tsang-Yang [PART]) | YES+NO pair minted per unit collateral [PART] | Conserved by mechanism, so not a finding; secondary markets conserve shares trivially (every buy is a sell) | Per block | Yes in the sense that the rule is mechanical | Guard rule (section 4) |
| Threshold / burn | Index futures; crypto | Aftershock decay of activity after a surge; self-excitation share | Omori-type fits (1006.1882 [ABSTRACT]); Hawkes branching ratio (1201.3572 [ABSTRACT]) | Aftershock laws robust [ABSTRACT]; branching ratio estimates biased toward 1 by regime shifts (1308.6756 [ABSTRACT]) | Spurious criticality; timestamp quality | Tick; 1998– for E-mini | Algorithmic | T6 |

## Candidate tests

**T1. Two routes to "how much A matters".**
- Hypothesis: for a scheduled, resolvable A, the size of the consequence |D| implied by option event
  variance and a prediction-market probability (|D| = sqrt(V/(p(1−p)))) equals the size read from
  the slope of the asset on the probability in narrow windows.
- Prediction: the two estimates agree within sampling error across events (elections, rate
  decisions, referendums), after allowing a constant risk-premium factor.
- Rival: they disagree in a way that tracks liquidity or the risk premium. If so, at least one
  route measures something other than consequence.
- Data: Polymarket or Kalshi probability histories (free API, no key for market reads [PAGE]); daily
  or intraday index futures or ETF prices; option implied volatilities around the dates
  (OptionMetrics or Databento OPRA, paid; CBOE index-level data partly free [MEMORY]).
- Geometric meaning: none yet. This is a measurement-validity test for one factor of an
  activation reading. **No hand placement into the cone is needed.** It is human-market only.

**T2. Separating consensus recognition from disagreement.**
- Hypothesis: the activation stand-in must rise in two cases, when traders agree A matters (event
  variance up, volume flat) and when they disagree (both up). It must fall to zero only when
  neither moves.
- Prediction: across scheduled events, event variance and abnormal volume are positively but
  imperfectly related. Some events have high event variance with low abnormal volume (consensus
  recognition). Volume alone misclassifies those events as low activation.
- Rival: volume and event variance are near-collinear. If so, volume alone would do, and the
  consensus blind spot is empirically small.
- Data: as T1, plus daily volume (free). A search or EPU series serves as a control for mentions.
- Testable, and it directly checks the settled meaning's "opposition counts, apathy is zero". **No
  hand placement is needed.**

**T3. Breadth on both sides as an activation stand-in, with a known zero.**
- Hypothesis: the number of distinct accounts holding any stake on a question, either side
  (sign-blind), tracks outside markers of recognition (scheduled decision points, the event
  variance from T1). It falls to the platform's baseline for questions that the system's actors
  ignore.
- Prediction: breadth rises before resolution points and is unchanged by one-sided whale entries,
  which raise stake but not breadth.
- Rival: breadth just tracks platform-wide user growth or airdrop farming. A cross-question
  normalisation (breadth on A divided by platform active accounts) should remove that.
- Data: Polymarket settlement events on-chain (free, public). A licence or terms check is needed
  before any collection; none was done here.
- Caveat: bettors are not the system's actors. This measures recognition *among people with money
  on A*. **No hand placement is needed.** Partly non-human, since bots and AMMs appear as accounts
  and should be reported separately.

**T4. Surface exchange in an order book.**
- Hypothesis: the share of arriving flow that is "taken in" (permanent impact) is larger where
  supporting depth is thin, and that share falls as depth accumulates ("soft patches reworked
  first, then harden").
- Prediction: in new prediction markets, and in newly listed contracts, the permanent share of
  impact and Kyle's lambda both decline with cumulative volume. The decline should be steeper than
  depth alone predicts if structure is being built.
- Rival: the decline is fully explained by mechanical depth (more resting orders) with no change in
  the permanent/transitory split. Then there is no "hardening" beyond liquidity.
- Data: Polymarket on-chain fills (free); Kalshi trades endpoint (not checked); for equities, full
  order book (Databento, paid).
- Geometric meaning: it maps to the surface-exchange balance. The mapping "permanent impact =
  taken in" is an interpretation that would need Will's agreement. Hand placement is limited to
  calling one contract one surface patch.

**T5. Removal versus smearing along a futures curve.**
- Hypothesis: a shock to the front contract reaches deferred maturities either diminished in total
  (removal) or whole but spread over time (smearing).
- Prediction (removal): the cumulative response summed over a long horizon falls with maturity
  distance. Prediction (smearing): the cumulative response is roughly constant across maturity
  and only its peak falls and widens.
- Rival: neither. The response is set by storage and carry economics (the Samuelson effect: deferred
  contracts are less volatile), so "distance" is not the right axis.
- Data: daily settlement prices along a commodity curve (exchange data, paid; some free via
  Stooq/FRED for front months only [MEMORY]). Do not use Diebold-Yilmaz shares for this: they are
  normalised to sum to one.
- Geometric meaning: it tests the medium rule directly on a fixed ordered lattice of places
  (maturities). **It needs no hand placement beyond declaring maturity as distance.**

**T6. Burn shape after surges.**
- Hypothesis: after a surge of activity, decay follows one law if the surge was triggered from
  outside and another if it was internally generated.
- Prediction: exogenous shocks decay faster, and endogenous surges decay as a slower power law
  (the Sornette-school "exo/endo" signature [MEMORY]).
- Rival: one decay law for all surges.
- Data: index futures tick data (paid) or crypto exchange trades (often free).
- Caveat: the self-excitation index is biased by regime shifts (1308.6756), so test the decay
  shape, not the "near-critical" level. It is testable and partly algorithmic (non-human). The
  link to "burn" is only by analogy.

## What should change how the theory is built

1. **A has to be resolvable, or carry an exposure, before markets can say anything about it.**
   Every price-based stand-in needs A to be either a question that resolves (prediction markets,
   event options) or a proposition that moves some traded payoff. A reference statement that never
   resolves and touches no payoff is invisible to markets. A rule for "which statement is A" could
   therefore include an optional *market-observable* class, and those are the A's for which
   activation can be checked from outside today. This is a scoping note, not a redefinition.
2. **Whether A is in force could itself be priced.** A question of the form "is A operative at
   date t" can be a prediction market. Its probability path gives a stand-in for the on/off switch
   that is not hand-stipulated. Its quality is limited by findings 6 and 8.
3. **Do not test the exp(strength × field) settling form on log-market-scoring-rule markets.** That
   pricing rule sets prices to the exponential-share (softmax) form by construction [MEMORY:
   Hanson's LMSR; 1206.5252 [ABSTRACT]]. Prices summing to one is likewise enforced by arbitrage
   (Tsang-Yang δ = P_YES + P_NO − 1 [PART]). A test of candidate (a) on such a market would be
   circular. Use continuous order-book markets instead.
4. **In markets, the conserved quantity and the expressed quantity are different things.** Shares
   and collateral are conserved by mechanism. Price is not conserved, and it is set "where it is",
   closer to candidate (c). If expression is mapped to price, the conservation question is
   answered by design rather than by data. If expression is mapped to holdings, the conservation
   question is trivially yes. Deciding which one "expression" corresponds to is a choice for Will.
5. **An activation reading built from markets will be a product unless it is factored.** The event
   variance is uncertainty × consequence². Finding 3 shows one way to factor it. Without that
   step, an "activation" series would fall whenever the outcome becomes nearly certain, even if
   recognition is unchanged.

## Sources

- Kelly, Pástor & Veronesi, "The Price of Political Uncertainty: Theory and Evidence from the Option Market", J. Finance 2016 / NBER w19812 [ABSTRACT; NBER page, PAGE 2026-11-11]. Options spanning elections and summits are dearer.
- Dubinsky, Johannes, Kaeck & Seeger, "Option pricing of earnings announcement risks", RFS 2019 [ABSTRACT]. Separates event variance from normal volatility.
- Alexiou et al., "Pricing Event Risk: Evidence from Concave Implied Volatility Curves", 2025 [ABSTRACT]. Concavity flags a two-humped outcome.
- Saiegh, "Political Fear and Loathing on Wall Street", 2023 [ABSTRACT]. Option-implied election risk 1986–2020.
- Snowberg, Wolfers & Zitzewitz, "Partisan Impacts on the Economy", QJE 2007 (SSRN 2006) [ABSTRACT]. Asset slope on election probability.
- Snowberg, Wolfers & Zitzewitz, "How Prediction Markets Can Save Event Studies", 2011 [ABSTRACT]. Window, prior and confounding biases.
- Girardi, "Partisan Shocks and Financial Markets: Evidence from Close National Elections", AEJ Applied 2020 [ABSTRACT]. RD event study, 758 elections.
- Goodell et al., "Election uncertainty, economic policy uncertainty and financial market uncertainty", JBF 2020 [ABSTRACT]. Incumbent probability drives financial uncertainty.
- Kandel & Pearson, JPE 1995 [ABSTRACT]; Kim & Verrecchia, JAR 1991 [ABSTRACT]; Hong & Stein, JEP 2007 [ABSTRACT]. Volume as differing interpretation.
- Bollerslev, Li & Xue, "Volume, Volatility, and Public News Announcements", REStud 2018 [ABSTRACT]. Volume–volatility elasticity below one, falls with disagreement.
- Huang et al., "Are disagreements agreeable?", JFE 2019 [ABSTRACT]. Aggregated disagreement index.
- Manski, "Interpreting the Predictions of Prediction Markets", Econ. Letters 2006 [ABSTRACT]. Price bounds the mean belief and says nothing about dispersion.
- Wolfers & Zitzewitz, "Interpreting Prediction Market Prices as Probabilities", NBER w12200 [ABSTRACT; PAGE 2026-11-11]. Prices are usually close to mean beliefs.
- Wolfers & Zitzewitz, "Prediction Markets", JEP 2004 [MEMORY; fetch refused 403]. Contract types, conditional markets.
- Arrow et al., "The Promise of Prediction Markets", Science 2008 [MEMORY]. Policy case.
- Berg, Nelson & Rietz on Iowa Electronic Markets accuracy [MEMORY]. Long-run vote-share accuracy.
- Bottazzi & Giachini, "Far from the madding crowd", Quant. Finance 2019 [ABSTRACT]. Prices are not ML estimates, but beat individual beliefs.
- Bürgi, Deng & Whelan, "Makers and Takers: The Economics of the Kalshi Prediction Market", CESifo 2026 [ABSTRACT]. Informative prices, favourite-longshot bias.
- Cardozo et al., "The Favorite-Longshot Bias in Prediction Markets: Evidence from Polymarket", 2026 [ABSTRACT]. FLB depends on grouping; 588M trades.
- Qiu et al., Polymarket weather markets FLB, 2026 [ABSTRACT]. Horizon-dependent bias.
- arXiv 2602.19520, "Decomposing Crowd Wisdom", 2026 [ABSTRACT]. Political contracts compressed toward 50% on both platforms.
- arXiv 2607.14430 / Moshrefi, "Prices, Probabilities, and Parlays", 2026 [ABSTRACT]. Calibration breaks near expiry.
- Tsang & Yang, "The Anatomy of Polymarket" (arXiv 2603.03136), 2026 [PART: full HTML read through a summarizer; figures as reported]. Mint/burn decomposition, lambda falls with volume, both-side inflows.
- arXiv 2510.15612, "SoK: Market Microstructure for Decentralized Prediction Markets", 2025 [ABSTRACT]. Seven-stage design workflow incl. resolution.
- arXiv 2407.14844, "Political Leanings in Web3 Betting", 2024 [ABSTRACT]. Per-address leaning scores on Polymarket.
- Rasooly & Rozzi, "How manipulable are prediction markets?" (arXiv 2503.03312), 2025 [ABSTRACT + search summary]. 817-market randomized manipulation on a play-money platform.
- Choo et al., "Manipulation and (Mis)trust in Prediction Markets", Mgmt Sci 2022 [ABSTRACT]. Suspicion alone degrades use.
- arXiv 2102.00517, prediction markets on replication outcomes [ABSTRACT]. 73% accuracy, n=103.
- arXiv 1702.07810, "A Decomposition of Forecast Error in Prediction Markets" [ABSTRACT]. Sampling, market-maker bias, convergence error.
- arXiv 2205.08913, "Price Interpretability of Prediction Markets" [ABSTRACT]. Limit price is a geometric or power mean of beliefs, depending on utility.
- arXiv 1703.06351, Taleb, "Election Predictions as Martingales" [ABSTRACT]. Forecast volatility constraints.
- Baker, Bloom & Davis, "Measuring Economic Policy Uncertainty", QJE 2016 [ABSTRACT]. News-count index; human audit.
- arXiv 2010.04706, "Uncertainty over Uncertainty" [ABSTRACT]. Classifier versus keyword versions correlate poorly.
- Caldara & Iacoviello, "Measuring Geopolitical Risk" [ABSTRACT]; Alonso-Alvarez et al. 2025 bilateral GPR [ABSTRACT].
- Barber & Odean, "All that Glitters", RFS 2008 [ABSTRACT]. Attention-driven buying.
- Ben-Rephael, Da & Israelsen, "It Depends on Where You Search", RFS 2017 [ABSTRACT]. Institutional attention measure.
- Ayala et al., GSVI systematic review, Financial Innovation 2024 [ABSTRACT]; Smales 2020 [ABSTRACT]. Search volume relates to volume and volatility; mostly retail.
- arXiv 1110.4784, "Web search queries can predict stock market volumes" [ABSTRACT].
- arXiv 2205.05985, attention and the 2022 invasion [ABSTRACT]. Attention effect larger with proximity and openness.
- Diebold & Yilmaz, Economic Journal 2009 [ABSTRACT]; arXiv 2211.04184 retrospective [ABSTRACT page only]. Variance-decomposition connectedness.
- arXiv 1408.2985, 1507.06242, Granger spillover networks [ABSTRACT]. Temporal proximity governs spillover.
- arXiv 1609.02395, "Dissecting cross-impact" [ABSTRACT]. Multivariate propagator.
- arXiv 1407.3390, "Slow decay of impact in equity markets" [ABSTRACT]. Impact decays slowly, possibly as a power law.
- arXiv 1305.0413, "Permanent market impact can be nonlinear" [ABSTRACT].
- Putniņš, "What Do Price Discovery Metrics Really Measure", 2013 [ABSTRACT]. Information share mixes speed and noise.
- Lien & Shrestha 2009; Shen et al. 2024, information-share variants [ABSTRACT].
- Hasbrouck (1991, 1995); Kyle (1985); Glosten & Harris (1988) [MEMORY]. Permanent/transitory decomposition, lambda.
- arXiv 1201.3572 and 1302.1405, Hawkes endogeneity of E-mini [ABSTRACT]; arXiv 1308.6756, spurious criticality [ABSTRACT].
- Diks, Hommes & Wang, "Critical slowing down as an early warning signal for financial crises?", Empirical Econ. 2018 [ABSTRACT]. Only 1987 shows CSD.
- Shu et al., LPPLS review, WIREs 2024 [ABSTRACT]; Wheatley et al., Bitcoin LPPLS, RSOS 2019 [ABSTRACT].
- arXiv 1006.1882, Omori-type laws around shocks [TITLE ONLY]; 2012.03012 aftershocks of crashes [TITLE ONLY].
- arXiv 2104.06254, "Loss of structural balance in stock markets" [ABSTRACT]. A network-level transition in 2011.
- Milgrom & Stokey no-trade theorem [MEMORY]; Sims rational inattention [MEMORY]; Hanson LMSR / decision markets [MEMORY]; arXiv 1206.5252 bounded-loss market makers [ABSTRACT].
- Access pages, all [PAGE 2026-11-11]:
  - Polymarket docs (docs.polymarket.com; getting-started/api.md): Gamma API public with no credentials; CLOB and Data API read terms not stated.
  - Kalshi docs (docs.kalshi.com quick_start_market_data): market, event, series and orderbook reads need no auth; use binds to a Developer Agreement.
  - Manifold API docs: reads need no auth; 500 requests/min/IP; commercial ML use needs a licence; play money ("mana") plus a CASH token.
  - CFTC Commitments of Traders page: weekly, free; legacy from 1986, disaggregated/TFF from 2006; API with no token needed for light use.
  - Databento pricing: $125 starter credit; Standard $199/mo with 1 month of order-book (MBO) history; 16+ years on Unlimited at $4,500/mo.
  - Metaculus API page returned empty; not checked.
  - FRED (free, API key), Stooq (free daily CSV), WRDS/CRSP/OptionMetrics (institutional subscription), Bloomberg/Refinitiv (terminal licence) [MEMORY, not re-checked].

## Not done

- No full-text reading of the core journal papers (Kelly-Pástor-Veronesi, Snowberg-Wolfers-Zitzewitz, Dubinsky et al., Bollerslev-Li-Xue). All of their claims above are at abstract level.
- Did not check whether anyone has run the T1 cross-check (option event variance against prediction-market slope). I found no instance, but I did not search exhaustively.
- Conditional and decision markets with real money (futarchy-style on-chain markets): no empirical study found in 2 queries; not pursued further.
- Fund flows and asset-class rotation (ICI flows, EPFR): not reached beyond the point that secondary-market trading conserves shares by construction.
- Rational inattention empirics (e.g., attention allocation over the business cycle): memory only.
- Kalshi trades/candlesticks endpoints, Polymarket CLOB/Data API read terms and the terms of service of all platforms were not checked; any collection would need that first.
- Metaculus API terms not read (page empty).
- Non-human markets (e.g., biological "markets" in mutualism) were outside this cluster and not searched.
