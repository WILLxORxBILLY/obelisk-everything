# VERIFY-M: second reading of ACT-M against full texts (agent-written, 2026-11-11)

Second reader for ACT-M. Repository untouched. No data downloaded. No outside query contained the
owner's name, the project's name or any of the owner's sentences. Read depth is given per source.
Quotes are short and taken from the opened text. Paper texts were saved only as plain text in the
scratchpad (`../vm/`) for reading.

## Read depth of what I opened

- Tsang & Yang, arXiv 2603.03136 v3 (14 Sep 2026; retitled "The Anatomy of a Blockchain Prediction
  Market: Polymarket in the 2024 U.S. Presidential Election") [FULL: whole text incl. tables and
  appendices A to D].
- Le, "Decomposing Crowd Wisdom", arXiv 2602.19520 v2 [FULL main text, sections 1 to 10; appendices
  checked by keyword only].
- Rasooly & Rozzi, arXiv 2503.03312 v1 [PART: sections 1 to 5 in full; section 6 (Sweepcash
  follow-up) design part only; section 7 and appendices not read].
- Kelly, Pástor & Veronesi, NBER w19812 [PART: pp. 1 to 5, 8, 10, 17 to 22, Tables 3, 7, 10; the
  theory sections 4 and 5 not read].
- Dubinsky, Johannes, Kaeck & Seeger, RFS 2019: published paper COULD NOT OPEN (paywall; Sussex
  repository blocked by a bot check). Read instead the authors' own 2017 NYU Stern conference slides
  for the paper [FULL slides, 24 pages]. Everything below on this paper is from the slides.
- Snowberg, Wolfers & Zitzewitz, NBER w12073 (rev. Oct 2006; QJE 2007 version not opened)
  [PART: pp. 1 to 8, 10, 12 to 13, Tables 1 to 5, Appendix table].
- Wolfers & Zitzewitz, "Interpreting Prediction Market Prices as Probabilities", NBER w12200
  [FULL main text and Appendix A].
- Wolfers & Zitzewitz, "What do financial markets think of the 2016 election?", Brookings draft of
  20 Oct 2016 [PART: pp. 1 to 9, 13 to 14, 22 to 31, Tables 1 to 4]. Not in ACT-M; found while
  checking claim 4.
- Hanke, Poulsen & Weissensteiner, "Event-related exchange-rate forecasts combining information
  from betting quotes and option prices", JFQA 53(6) 2018 [ABSTRACT only; open copies on core.ac.uk
  failed to load]. Not in ACT-M.
- Kandel & Pearson, JPE 1995: COULD NOT OPEN (paywall; no working-paper copy found) [ABSTRACT via
  RePEc, through a summarising fetcher].
- Manski 2006: not opened. Its bound is checked through Wolfers & Zitzewitz w12200 Appendix A [FULL].
- Wolfers & Zitzewitz, JEP 2004: not opened.
- Milgrom & Stokey 1982: not opened [MEMORY].

## Claim by claim

### 1. Tsang & Yang, "The Anatomy of Polymarket"

**1a. Mint/burn accounting. CONFIRMED, with one addition.** Section 2.2: a YES buyer matched with a
NO buyer whose payments sum to 1 USDC locks the collateral and mints a new YES-NO pair; two sellers
of opposite shares burn a pair and release the collateral. "A YES-NO pair is therefore a complete
set of claims backed by 1 USDC" (sec. 2.1). Arbitrage through split and merge holds
P_YES + P_NO = 1 "up to trading frictions" (sec. 2.2; App. A.3). Addition ACT-M lacks: multi-outcome
("negative-risk") events also have a *conversion* operation that turns NO shares across several
markets into YES shares on the rest plus USDC (App. A.4). The conserved quantity is therefore
collateral per complete set *across an event*, not only per binary market.

**1b. Naive volume overstates real trading by about 2.4x, and why. CONFIRMED, figure needs
context.** 2.41 is the Trump market over its own life (sec. 4.2); October 2024 alone is 2.45
($958.5M naive OrderFilled against $391.0M turnover, Tables 3 and 4). The abstract says "roughly
a factor of two and a half". Why: in the OrderFilled logs an exchanged dollar appears twice (seller's
record and buyer's record), while a minted or burned dollar appears once, because its counterparty
is the contract (sec. 3.3). Exact identity: naive = V_E + V_G, so naive/turnover = 2 + κ, κ being
issuance relative to turnover (eq. 14). Across all 249 election markets the wedge is not a constant:
median 3.57 (all), 3.08 (markets with ≥ $0.1M naive volume), range from just above 2 up to 50.2
(Table 5); it is largest in small, young markets and κ falls about 9 to 12 percent per month of
market age (Table 7). ACT-M's "391M versus 958M naive for October 2024 in one market" is correct.
A second naive aggregate (OrdersMatched) runs 7 to 39 percent above turnover from July (Table 4).
Polymarket's own displayed volume counts taker-order *shares*, not dollars (fn. 8).

**1c. Kyle's lambda and depth. CORRECTED.** ACT-M says lambda "fell by about two orders of magnitude
once daily volume passed about 1M". The paper says "more than an order of magnitude" (sec. 5.2) and
gives no daily-volume threshold. Corrected monthly lambda for Trump YES (log-odds per $1M net flow,
Table 8): Jan 0.587, Apr 0.153, Aug 0.132, Sep 0.048, Oct 0.022, so about 27-fold from January to
October. In probability terms, $1M of net buying moved the price 4 to 15 points in the first half of
2024 and about half a point in October. Moving the October price from 0.50 to 0.55 cost $9.1M
(corrected) against $15.6M (naive). Corrected lambda exceeds naive lambda in every month by 1.09 to
2.14. Across 212 markets, price impact falls with activity V_G at elasticity −0.92, R² 0.59 (Fig. 3).
Per dollar, secondary-market (exchange) flow moves price more than primary (mint/burn) flow, in every
activity quintile; significant in the three deeper quintiles (Table 9). A VAR check gives the same
order of magnitude (App. C.2).

**1d. On-chain records and their grain. CONFIRMED and specified.** Records come from the public
Polygon RPC (sec. 2.3): one `OrderFilled` log per filled order (block, transaction, log index, maker
wallet, taker field, both asset IDs, both amounts in 10⁻⁶ USDC or shares) and one `OrdersMatched`
summary per transaction; unilateral split, merge and conversion appear as `PositionSplit`,
`PositionsMerge`, `PositionsConverted` (App. A). The order book itself is off-chain and not
observed (sec. 5.1). Grain is per order fill within a block; the initiator of each trade is
identifiable for all 2,348,771 Trump-market transactions. Wallets, not persons: a companion search
found 355 addresses possibly controlled by one entity (fn. 7). Trump market alone: 5,085,439
OrderFilled logs; 249 markets: 12.9M.

**1e. Trader concentration. CONFIRMED and extended (ACT-M did not report this).** October 2024,
non-market-maker accounts (109 behavioural market makers removed): top 1 account bought 9.6 percent
of the month's Trump net inflow, top 5 31.1, top 10 40.6, top 20 50.7 (Table 11). The four reported
"whale" accounts together bought $26.6M, 15.1 percent of net inflow. Active addresses rose from 460
(Jan) to 139,064 (Oct), of which 117,234 were first-timers (Table 10). Two-sidedness: headcount
polarisation 2·min(N+,N−)/(N++N−) stayed high into October; the Democratic-side net inflow
correlated above 0.8 with Trump net inflow from 6 October to the race call (Fig. 5, sec. 6.3).

### 2. Kelly, Pástor & Veronesi (NBER w19812; J. Finance 2016)

**CONFIRMED.** Three measures, each "treatment" (options whose lives span the event) minus the mean
of neighbouring "control" options: implied-volatility difference IVD (ATM, 0.4<|Δ|<0.5), variance
risk premium difference VRPD, and implied-volatility slope difference SlopeD (eq. 1; sec. 2). 20
countries, OptionMetrics, 271 events after combining (elections and G8/G20/EU summits).

Size (sec. 3.1, Table 3): mean IVD 1.43 percent per year (t = 4.43), so ATM puts spanning an event
are "more expensive by about 5.1%"; 5 percent OTM puts 9.6 percent dearer, 10 percent OTM 16.0
percent. Mean VRPD 0.0107 per year (t = 2.61); SlopeD 0.0173 (t = 3.59). Extremes: 2008 US election
combined with the G20 summit IVD 12.2 percent; June 2012 Greek election 6.7 percent averaged over
European countries (Spain 10.3, Italy 7.7; least in Sweden and Switzerland).

Weak economy (sec. 3.2): the mark-up is about 8 percent in weak conditions and about 1 percent in
strong ones; weak-minus-strong positive in all 12 IVD specifications, significant in 11.

Outcome uncertainty (sec. 3.3, Table 7; elections only, n = 64): UNC = minus the poll spread. One SD
of UNC raises IVD by 1.87 (t = 5.39) and VRPD by 1.06 (t = 3.48); the effect on SlopeD is
insignificant. Overall, eight of nine predictions significant.

**Is the measure sign-blind by construction?** Partly. IVD and VRPD are variance quantities: they
rise whether the post-event move is up or down, so they are sign-blind. SlopeD is not: it is the
relative price of out-of-the-money *puts*, i.e. downside tail protection, and the paper frames all
three as protection against "an unfavorable policy decision or an undesirable election outcome"
(p. 2). So ATM implied volatility is the sign-blind reading; the skew piece is directional. Two
further points: all three are risk-neutral (priced) quantities that include a premium, and IVD rises
with *uncertainty about who wins* (UNC), so it is a product of uncertainty and stakes, as ACT-M says.

### 3. Dubinsky, Johannes, Kaeck & Seeger (RFS 2019)

**PARTLY CONFIRMED (from the authors' slides; paper not opened).** Estimator (slides 9, 11): with a
predictable announcement inside the option's life, annualised implied variance for maturity T is
σ²_{T} = σ² + σ_Q²/T, where σ_Q is the announcement-jump volatility under the pricing measure. Two
maturities T1 < T2 that both span the date give σ_Q² by differencing (term-structure estimator); a
pre/post comparison gives a time-series estimator. The authors call the term-structure version "more
robust and less noisy"; cross-firm correlation of the two is 93 percent. Data: OptionMetrics after
2000, the 50 firms with most option dollar volume each year.

Forecasting realised moves (slide 17): "Cross-sectional correlation at firm level: 85%. Highly
informative." The slides state significance in pooled regressions and that analyst dispersion adds
nothing; the slides do not give the regression coefficients, so "forecasts the realised absolute
move" is confirmed only at the level of the slides, with the target being realised announcement-day
volatility. Important for ACT-M: implied announcement volatility *exceeds* subsequent realised
volatility uniformly (Q-vol > P-vol), and announcement straddles lose about 8 percent per
announcement (slides 19 to 21). The option-implied event variance is an overstatement of the real
expected squared move.

The slides also apply the estimator to the 2016 UK referendum: GBP/USD one-month and two-month
implied vols of 28.21 and 21.51 percent the day before give σ_Q ≈ 7.5 percent; spot fell about 10
percent next day (slide 13).

### 4. The formula |D| = sqrt(V / (p(1−p)))

**Algebra CONFIRMED.** If an asset's (log) price after the event equals its pre-event value plus
(1−p)D if A occurs and −pD if not (so the pre-event price is the probability-weighted mean), the
event-day variance is p(1−p)²D² + (1−p)p²D² = p(1−p)D². Hence |D| = sqrt(V/(p(1−p))).
Wolfers & Zitzewitz (2016, p. 29) do the same computation in reverse: with p = 0.3 and D ≈ 11
percent, sqrt(0.7·3.3² + 0.3·7.7²) ≈ 5 percent.

**Assumptions it needs (stated by me, not from a source):**
1. One binary outcome and one jump size per outcome. If the asset's value given A or given not-A is
   itself uncertain, V = p(1−p)D² + E[within-outcome variance], so the formula *overstates* |D|.
   The 2016 paper shows exactly such second-moment effects: VIX futures implied about 22 under one
   outcome and 15.6 under the other (p. 29).
2. V must be the event's own variance, net of ordinary volatility over the same span (the
   term-structure or treatment-minus-neighbour differencing does this).
3. p and V must be under the same measure. Option-implied V is risk-neutral and carries a premium
   (Dubinsky: Q > P; Kelly et al.: VRPD > 0), so |D| is biased upward unless p is also risk-neutral
   and the premium is the same. Hanke et al. treat betting quotes as state prices, i.e.
   risk-neutral probabilities.
4. No other scheduled news in the window. The 2016 paper names this as one reason its two routes
   disagree.
5. Near p = 0 or 1, 1/(p(1−p)) amplifies small errors in p; political prices are compressed toward
   50 percent (claim 6), which biases p(1−p) up and |D| down.

**Has anyone combined them? CORRECTED: yes, two published instances.** ACT-M says "I found no paper
that runs this exact cross-check".
- Wolfers & Zitzewitz (Brookings, Oct 2016), section VII, run the cross-check informally on the
  first 2016 debate: the slope route gives a discount of about 11 to 12 percent; with p ≈ 0.3 that
  alone implies about 5 percent SD over six weeks, while S&P option volatility for the whole period
  implied about 5 percent total. They call it a puzzle and list four resolutions (options too calm,
  slope estimate too high, probability overstated, little other news). So T1 has been run once, by
  hand, and the two routes did not agree comfortably.
- Hanke, Poulsen & Weissensteiner (JFQA 2018) combine risk-neutral event probabilities from betting
  quotes with exchange-rate densities from currency options for the 2016 referendum and the 2016 US
  election, and report that the outcome-conditional forecasts were accurate [ABSTRACT only]. This is
  a full-distribution version of the same decomposition (a mixture of two conditional densities
  weighted by p), not the one-number |D|.
- The Dubinsky et al. slides apply the event-variance estimator to the same referendum (above) but
  do not use a betting probability.

### 5. Snowberg, Wolfers & Zitzewitz (2007); Wolfers & Zitzewitz (2004, 2006); Manski (2006)

**SWZ: CONFIRMED.** Method (sec. II): regress Δlog(asset) on Δ(re-election probability) in 10- and
30-minute differences on election night 2004 (Tradesports, 10-minute sampling), using the faulty
afternoon exit polls (Bush probability 55 → 30 percent) and the evening count (→ 95 percent) as two
natural experiments. Estimates (Table 1): S&P 500 +1.5 to +2.1 percent under Bush; 10-year yield
+11 to +12 bp, 2-year +10 to +11 bp; Dec-2004 oil +$1.1 to $1.7; dollar +0.4 to +0.5 percent.
2000 gives similar Wald estimates (Table IV). 1880 to 2004 with Curb Market and later betting
odds: a Republican president raises equities by about 2 to 3 percent (Table V). Key caution for any
slope route: the same regression on daily data through the campaign gives an equity "effect"
"roughly a factor of ten larger" (Table III, p. 6), because the economy also moves the election.
The 2016 paper (p. 22 to 26) adds that sharp, isolated probability moves are rare: only two
debates since 2000 moved odds by more than 5 points.

**W&Z 2006: CONFIRMED.** Under log utility, price equals mean belief exactly; under other utilities
it is "usually close", with divergence growing with belief dispersion and near 0 or 1 (secs 2 and 3).

**Manski point: CONFIRMED in substance, through W&Z.** In Manski's fixed-bet (risk-neutral) model
the price is the (1−π) quantile of beliefs, and mean belief is bounded only in (π², 2π−π²)
(W&Z Appendix A). W&Z add that a price can reveal dispersion only under specific assumptions, and
that such inferences "are quite sensitive" to them (fn. 9). So "price does not identify the mean or
the dispersion without assumptions" is right; "says nothing about dispersion" is slightly too strong.

**W&Z JEP 2004:** NOT OPENED.

### 6. arXiv 2602.19520 (Le, "Decomposing Crowd Wisdom")

**CONFIRMED on politics; CORRECTED on expiry.** Data: 353 million trades on 429,000 binary
contracts; Kalshi 64.7M trades on 210,608 contracts (July 2021 to Dec 2025); Polymarket 288.7M
trades on 218,000 resolved contracts (from March 2023), with Polymarket timestamps carrying about
3 hours of noise (sec. 3.1). Calibration measured as the slope b of logit(outcome) on logit(price),
prices 5 to 95 cents; b > 1 means compressed toward 50 percent.

Politics: slopes 0.93 to 1.83 across horizons on Kalshi; Polymarket mean 1.45 over reliable bins;
"persistent underconfidence in political markets, where prices compress toward 50%" (abstract).
Politics also has by far the worst nonparametric calibration error (ECE 0.117, Table 6). At a raw
price of 0.75 the isotonic estimate is 0.886 in politics. Large Kalshi political trades compress
more (slope 1.74 vs 1.19, Δ = 0.53, robust to clustering), not robust on Polymarket.

Near expiry: ACT-M's statement that calibration "breaks down in the last minutes before expiry" was
sourced to a different paper (2607.14430), not checked here. In *this* paper the opposite holds on
average: the shared horizon component rises from 0.99 at 0 to 1 hour to 1.32 beyond a month, i.e.
markets are close to calibrated in the final hour and most compressed far from resolution (sec. 5.1).
Exceptions: politics is 1.34 in the last hour; weather is over-extreme at short horizons (0.69 to
0.97 within 48 hours). Categories: sports near-calibrated to 48 hours then 1.74 beyond a month;
crypto mild; finance mixed. About half the raw slope variation is estimation noise under
event-clustered errors (sec. 8).

### 7. Rasooly & Rozzi (arXiv 2503.03312)

**CONFIRMED, with figures.** Platform: Manifold, play money ("Mana", convertible to charity
donations at the time), automated market maker (Maniswap). Design (sec. 4): 817 binary markets
randomised to a YES bet (+5 points), a NO bet (−5 points) or control; ≥ 10 traders; hourly prices
for 30 days plus one snapshot at 60 days; pre-registered. Effects: the YES-minus-NO gap starts near
10 points, is about 7.3 to 7.5 points after 7 days (25 percent reversion), 6.9 after 30 days (31
percent), and the coefficient is 0.056 at 60 days (44 percent reversion), 0.059 among markets not
yet resolved (41 percent); all p < 0.01 (Table 2). "the effects of our trades are visible even 60
days after" (abstract). Moderators (Table 4): duplicated on Metaculus 47 vs 23 percent reversion
(p = 0.096); above-median traders 33 vs 17 percent. A follow-up on real-money-redeemable
"Sweepcash" markets with 4-point shocks gave broadly similar results (sec. 6, design read only).
"Fading" in ACT-M should read: less than half of a small shock reverts within two months.

### 8. Kandel & Pearson (JPE 1995) and the no-trade point

**Kandel & Pearson: NOT OPENED (paywall).** The abstract (via RePEc) says volume and returns around
public announcements are inconsistent with identical interpretation, and that analysts' forecast
revisions reject it. That volume occurs around earnings announcements *with no price change* is my
memory of the paper [MEMORY]; not checked here.

**No-trade theorem (Milgrom & Stokey 1982): NOT OPENED [MEMORY].** Caveat on ACT-M's use: the
theorem rules out *speculative* trade on new private information under common priors and a
Pareto-efficient starting allocation. It does not say that agreement on A's importance produces zero
volume: news that changes everyone's risk exposure can still cause risk-sharing and rebalancing
trades with unanimous beliefs. So "unanimous recognition produces no trade" holds only for the
speculative component. The Tsang & Yang reading of their two-sided inflows as "heterogeneous
beliefs" (citing Harris & Raviv; Hong & Stein, sec. 6.3) fits ACT-M's point that volume tracks
disagreement.

### 9. Access and terms (all fetched 2026-11-11)

- **Polymarket** [PAGE https://docs.polymarket.com/api-reference/rate-limits]: IP-based Cloudflare
  throttling. General 15,000 req/10s; Gamma API (gamma-api.polymarket.com) 4,000 req/10s overall
  (/markets 300, /events 500); Data API v1 1,000 req/10s (/trades 200), v2 800 req/10s; CLOB market
  data e.g. /book 1,500, /prices-history 1,000 req/10s. A banner says RTDS price feeds shut down on
  30 November 2026. [PAGE https://docs.polymarket.com/api-reference/introduction] does not state
  which APIs need no authentication, and no data-use terms or research terms were found: the
  "Gamma API public with no credentials" claim in ACT-M is UNCONFIRMED from today's pages.
  On-chain: the full settlement log is readable from a public Polygon RPC (Tsang & Yang sec. 2.3);
  no licence terms for that were checked.
- **Kalshi** [PAGE https://docs.kalshi.com/getting_started/quick_start_market_data]: "No
  authentication headers are required" for series, events, markets and order-book reads at
  external-api.kalshi.com/trade-api/v2; WebSocket needs authentication. [PAGE
  https://docs.kalshi.com/welcome]: continued use of the API binds the user to the Developer
  Agreement. [PAGE https://docs.kalshi.com/getting_started/rate_limits]: token budgets per tier
  (Basic 200 read/100 write tokens per second up to Prestige 12,000/9,600), stated for authenticated
  requests; limits for unauthenticated reads not stated. The Developer Agreement itself
  (kalshi.com/developer-agreement) returned HTTP 429: its terms on research use are UNCONFIRMED.
- **Metaculus** [https://www.metaculus.com/api/]: page returned empty again. UNCONFIRMED. Third-party
  mirrors (not the provider) say a token is required; not relied on.
- **Manifold** [PAGE https://docs.manifold.markets/api]: most read endpoints "Requires no auth";
  500 requests per minute per IP; use governed by its Terms of Service; no AI/ML training for
  commercial purposes without a data licence, while "Academic research, personal projects, and
  non-commercial use are permitted"; bulk downloads described on a separate data page (not read).
- **CFTC Commitments of Traders** [PAGE
  https://www.cftc.gov/MarketReports/CommitmentsofTraders/index.htm]: weekly, generally Friday
  3:30 pm ET for Tuesday data; Legacy from 15 Jan 1986, Supplemental (CIT) from 3 Jan 2006,
  Disaggregated and TFF from 13 Jun 2006; Public Reporting Environment with an API; no tokens issued,
  usable without one for moderate use; no fee mentioned.
- **FRED** [PAGE https://fred.stlouisfed.org/docs/api/terms_of_use.html]: API key required;
  bandwidth and transaction limits may be imposed (no number given); third-party copyrighted series
  need the owner's permission beyond personal use; applications must carry a non-endorsement notice
  and link the terms.

## What the full texts add that ACT-M missed (bearing on a sign-blind reading of "this outcome is recognised as consequential")

1. **Spillover maps who treats A as consequential, without sign.** Kelly et al. find that options in
   countries *not* holding the vote also get dearer: the 2012 Greek election raised IVD most in
   Spain and Italy and least in Sweden and Switzerland (sec. 3.1), and US elections and European
   summits spill across the Atlantic about as strongly as own events (Table 10). Cross-sectional IVD
   on one event is a graded, sign-blind map of which parts of a system price A as consequential.
2. **Two-sidedness has a ready-made index.** Tsang & Yang's headcount polarisation
   2·min(N+,N−)/(N++N−) and its dollar-weighted twin are sign-blind by construction and separate a
   contested market from a one-sided one even when dollars are concentrated (sec. 6.3). It also shows
   breadth growing about 300-fold toward resolution, mostly from first-time addresses.
3. **Consequence has more than one moment.** In 2016 the outcome changed *expected future
   volatility* (VIX futures about 22 vs 15.6), not only the level. A sign-blind reading should allow
   A to matter through the spread of what follows, not just through a jump D.
4. **The cross-check has a precedent and a usable failure list.** Wolfers & Zitzewitz's puzzle gives
   T1 four named rivals (options too calm, slope overstated, probability overstated, quiet
   non-election news). Hanke et al. give a distribution-level version of the same decomposition.

## What undercuts it

1. **Option event variance overstates the real squared move.** Q-vol > P-vol on announcements and
   straddles lose about 8 percent per event (Dubinsky slides); VRPD > 0 for political events (Kelly
   et al.). The premium itself moves with the state of the economy (8 vs 1 percent mark-up), so an
   option-based reading rises in bad times for reasons other than recognition of A.
2. **The option premium tracks the economy and outcome uncertainty, not only stakes.** IVD rises
   with poll closeness by more than its own mean per SD (Table 7). Without the factoring in claim 4,
   an option reading falls as the outcome becomes clear even when recognition has not changed.
3. **Slope estimates need rare, sharp, exogenous windows.** Daily campaign data give equity effects
   ten times too large (SWZ Table III); in 2016 only one debate qualified, and the one weekend
   window (the tape) was not distinguishable from noise (pp. 22 to 24).
4. **Political prices are compressed toward 50 percent** (Le), and large trades compress them further
   on Kalshi. Raw p(1−p) is biased up for political A; recalibration by domain and horizon is needed
   before any division by p(1−p).
5. **Breadth is not cleanly recognition.** October's 117,234 first-time addresses came with a
   platform-wide surge; 30.7 percent of addresses only ever held Trump YES, so much breadth is
   one-sided directional entry, and 109 market makers appear on both sides without any view.
6. **Small manipulations persist.** A 5-point push was still about 59 percent intact after 60 days on
   a play-money platform (Rasooly & Rozzi); thin markets without an outside reference are most
   exposed. Any probability used as p must clear a liquidity and reference floor.
