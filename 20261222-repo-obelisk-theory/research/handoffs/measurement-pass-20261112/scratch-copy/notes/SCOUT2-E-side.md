# SCOUT2-E side check (agent-written, 12 Nov 2026)
Query file: em/q_scout2e.txt (14 queries, tag scout2e). Other tools: Consensus (4 searches), web search (1), arXiv abstract pages (3).
Depth tags: [ABSTRACT] abstract read; [MEMORY] recollection, not checked.

## 1. Loss systems
Findings first: the simple law is fixed by hard capacity. Standard formula: Erlang B (Erlang loss formula), blocking = (A^C/C!) / sum_{k<=C} A^k/k!, A = load, C = servers/docks/spaces. It holds for Poisson arrivals, any service-time shape (insensitivity) [MEMORY]. A refusal happens only when full, so "sent back" is a rule, not a finding. Known-answer check, not a test.
- Bike-share full docks: Fricker and Gast, "Incentives and redistribution in homogeneous bike-sharing systems with stations of finite capacity" (arXiv 1201.1178). [ABSTRACT] A station is "problematic" if no bikes or no free docks. Problematic share scales about 1/capacity; "return to the less loaded of two" cuts it sharply.
- Soft refusal before capacity: not found in the searched sources. Candidates from [MEMORY], unchecked: telephone "trunk reservation" and guard-channel policies (deliberate refusal below capacity, but set by operator rule, so criterion 4 fails again); retrial/abandonment in call centres (Erlang-A; arXiv 1712.08445 appears in search, not read).
- Open data (landing pages not opened): station-level bike-share feeds (Citi Bike, Capital Bikeshare, Divvy, Santander Cycles; GBFS feeds give free bikes/free docks every minute or so) [MEMORY]. Full-dock return failures are rarely logged; mostly inferred from occupancy = capacity.

## 2. Order books and price impact
Mapping: arrival = order; taken in = executed against resting liquidity; store = dent in the book; forgetting = refilling.
- Impact is a decaying kernel, not one rate. Bouchaud, Gefen, Potters, Wyart (2004) propagator: G(l) ~ l^(-beta), beta about 0.2 to 0.5, needed so that long-memory order signs (sign autocorrelation ~ l^(-gamma), gamma about 0.2 to 0.5) still give a diffusive price (beta = (1-gamma)/2 balance) [MEMORY, not checked]. Lillo-Farmer long memory of order flow [MEMORY].
- Toth et al., "Anomalous price impact and the critical nature of liquidity" (arXiv 1105.1694): V-shaped latent liquidity, square-root law, long memory of order signs. [ABSTRACT] Does not state kernel numbers in abstract.
- Bacry, Iuga, Lasnier, Lehalle, "Market impacts and the life cycle of investors orders" (arXiv 1412.0217): impact rises then decays after metaorder ends [MEMORY, abstract not read].
- Bucci et al., "Slow decay of impact in equity markets" (arXiv 1407.3390): single daily metaorder impact "slowly decays to zero (or to a small value), possibly as a power-law". [ABSTRACT]. Permanent versus transient not settled there.
- Maitrier, Bouchaud et al. 2026, "double square-root law" (Quantitative Finance, Tokyo exchange, trader IDs 2012-2018): impact of single child orders square-root in volume, then decays as inverse square root of time (exponent about 0.5). [ABSTRACT via Consensus]. Strongest recent number.
- Cont, Kukanov, Stoikov (arXiv 1011.6402) order-book event impact, and Obizhaeva-Wang resilience model (single exponential refill, [MEMORY]) are the exponential rival. Practitioner view [MEMORY]: exponential fits intraday book refill, power law fits multi-day metaorder decay.
- Answer for "one forgetting rate for all ages": in this heavily measured system, no; power-law-like kernels are the main finding, with exponent about 0.5 or lower. Caveat: decay of price impact is about the price path, not a clean refusal rate.
- Data: open: none good at full depth. Paid: LOBSTER (Nasdaq ITCH reconstruction), Refinitiv/TAQ, Tokyo exchange IDs (restricted). Free crypto order books (Binance/Coinbase historical dumps) and the FI-2010 benchmark (arXiv 1705.03233) exist [MEMORY on licence].

## 3. Habituation and sensitisation
Defining characteristics: Thompson and Spencer 1966 (nine), revised by Rankin et al. 2009, "Habituation revisited" (Neurobiol Learn Mem; ten, adding long-term habituation) [ABSTRACT; list below from secondary summaries and [MEMORY]]. In short: (1) response decline with repeated stimulus; (2) spontaneous recovery after rest; (3) repeated cycles make habituation faster; (4) more frequent stimulation gives faster/deeper decline AND faster recovery; (5) weaker stimulus habituates faster, strong may not; (6) decline continues below zero-response level; (7) stimulus specificity; (8) dishabituation by a new strong stimulus; (9) repeated dishabituation weakens it; (10) long-term habituation.
- A "store that fills and leaks" predicts: decline with repetition (1), recovery with rest (2), weaker stimulus slower to fill if fill rate scales with strength is opposite (5) so only fits if fill is saturating; stimulus specificity only if one store per kind. It cannot predict: faster recovery after more frequent stimulation (4), faster re-habituation on later cycles (3), dishabituation (8), long-term memory beyond one leak rate (10). Dual-process theory (Groves and Thompson 1970) needs a second process, sensitisation. Steiner and Barry (cited in a Frontiers 2015 editorial) argue dishabituation is a disruption of habituation, not sensitisation [ABSTRACT-level].
- Named experiments, identical probes:
  - Physarum: Boisseau, Vogel, Dussutour 2016, Proc R Soc B. Quinine/caffeine bridges, repeated; response declines, returns when stimulus withheld, stimulus-specific. [ABSTRACT]. Recovery times: see paper, not read.
  - Boussard et al. 2019 Phil Trans B: habituation survives one-month dormancy (sclerotia); sodium absorbed and retained, a "circulating memory". [ABSTRACT]. That is a literal store, and long-lived.
  - Stentor: Rajan et al. 2022 Curr Biol, single cells, calibrated taps: step-like switch in contraction probability, transition rates depend on force and on time between stimuli; two-state stochastic model. [ABSTRACT]. Fits "share sent back" as a probability per cell.
  - Mimosa: Gagliano et al. 2014 Oecologia, repeated drops; persists a month, stronger in costly (low-light) environment. [ABSTRACT]. Serpell et al. 2021 J Trop Ecol: field plants, faster rehabituation after 15 days; no habituation to simulated damage. [ABSTRACT]. Kellogg 2025 bioRxiv argues mechanical exhaustion rather than learning [ABSTRACT]; that is the "store" reading.
  - Classics [MEMORY]: Applewhite and Gardner Stentor/Spirostomum; Aplysia gill withdrawal; Wood on Stentor 1970s.
- Mapping judgement (flag): "response" could be read two ways. Most natural: the response is the SENT-BACK share (the unit reacts, repels, contracts), and habituation is the share sent back FALLING with experience, which is the SOFTENING sign, the opposite of Langmuir hardening. Reason: a habituated Stentor or Physarum stops reacting, i.e. accepts. Sensitisation is then hardening (more sent back). The other reading (response = taken in) reverses signs. This is my judgement; the literature does not map it.

## Scoring (1 good, 0.5 partial, 0 no)
| Criterion | Erlang/bike dock | Order book impact | Habituation (Stentor/Physarum) |
|---|---|---|---|
| 1 identical probes | 0.5 | 0 (metaorders vary) | 1 |
| 2 store independent of next arrival | 0 | 0.5 | 1 (experimenter) |
| 3 mid-range refusal | 0.5 | 0.5 | 1 |
| 4 not fixed by rule | 0 (capacity) | 1 | 1 |
| 5 both sides measured | 1 | 0.5 | 0.5 |
| 6 time-resolved, quiet spells | 1 | 1 | 1 |
| 7 many places / reruns | 1 | 1 | 1 |
| 8 both signs | 0 | 0.5 | 1 (habituation and sensitisation) |
Strongest objection: Erlang is a known-answer check; order books have no clean refusal; habituation's mapping of "response" onto "sent back" is a judgement and the cell's state is not directly measured.

## Not checked
Full texts of all papers (only abstracts); Rankin list wording; Bouchaud propagator numbers (memory); Obizhaeva-Wang details; soft-refusal literature in telephone/parking; bike-share data licences; Physarum recovery times; any dataset landing page.
