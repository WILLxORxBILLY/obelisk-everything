# Research pass 7 brief: reorientation, the dynamics of social physics (agent-written, 2026-11-09)

Billy's order, verbatim (2026-11-09): "open your mind. you're clearly operating with really important blind spots here. this calls for a genuine reorientation and research pass. deep. use emergent mind api. you're trying to model the dynamics of social physics."

Earlier orders that still stand: "figure out what the rules of motion are and what the dynamics are. we are talking about a collective consciousness of sorts, yes? there's a fuck ton of work on gradients and eigenvectors and the like and neural networks. figure it out." And: "persistence could be tracked by google trends and NGO activity i think."

## What has been tried, and what happened (facts; read the files if you need detail)

1. **The law so far** (`/Users/wrm/Developer/billy/notes/cone-model/PROOF-DYNAMICS.md`): a five-cell excitable Wilson-Cowan network (outside E, input S, inside I, output O, countermovement C) with a directed loop E→S→I→O→E, fatigue, threshold, all parameters declared by hand. Dated trigger events push cell E for one week. Protest is read out as observed week 0 + G·(change in output activation).
2. **BLM event study** (31 episodes, 2012-2025): the law did not beat "stays put" on holdout; the countermovement lag held (5 of 5 holdout episodes).
3. **Tension** (slow priming plus economic load): correlated with BLM protest persistence (Spearman +0.56, n 15, exploratory).
4. **Pre-registered test on four unseen movements** (gun, abortion, immigration, Israel-Palestine; 142 episodes): every BLM finding failed. (Note added later the same day: Billy ruled 2026-11-09 00:35 CST, OPEN-ITEMS D-3, that this result "Does not stand"; it is not part of the record.)
5. **Persistence test** (`/Users/wrm/Developer/billy/notes/social-physics-20261109/persistence/`, pre-registered, Gates A and B approved): added organisational capacity K (driven by lagged NGO activity: distinct named organisations at the movement's protests) and resources M. Fitted on BLM only (377 weekly origins): the law's error 0.880 vs stays-put 0.900 vs a plain per-lag linear regression on (week-0 level, lagged NGO activity, lagged search attention) 0.738. The fitted readout gain is negative (a rise in the law's activation predicts a fall in protest). The network's activation barely moves in most weeks. The test on five unseen movements (climate, labour, LGBTQ, anti-Asian hate, women's rights; 97 episodes) has NOT been run.

## The coordinator's diagnosis of its own blind spots (a starting point; challenge it, do not adopt it)

- The law was invented top-down (a hand-built five-cell network) rather than derived from the established mathematics of collective action or learned from data.
- The state variable may be wrong: national weekly counts throw away space (which cities), size (how many people), the organisations, and the event-by-event timing in which self-excitation shows.
- Persistence after a trigger may be the signature of near-critical self-excitation (branching ratio near 1, power-law relaxation; Sornette's endogenous vs exogenous shocks), not of a separate slow reservoir.
- Attention, organisations, protest and countermovement are coupled populations competing for finite attention across many issues (the 2025 "omnibus" protests bundling many causes show issues are not independent).
- The observation process (news-based event coding, coding changes in 2021 and 2025, Trends normalisation) was treated as the state itself; no latent-state model, no count likelihood, no proper scoring rule.
- Generalization was tested by transplanting BLM-tuned constants, instead of a hierarchical model with movement-level parameters drawn from shared laws.

## Data on hand (no new downloads without Billy's yes)

Crowd Counting Consortium event records 2017-2026 (date, locality, state, lat/lon, claims, valence, organizations/actors, size estimates, arrests, injuries; about 150,000+ events, all movements); BLM-era Williamson-Trump-Einstein events 2014-2015; Mapping Police Violence killings; Google Trends weekly via Supermetrics; FRED (jobless claims, EPU, VIX); blind dated trigger chronologies for BLM and nine other movements; weekly NGO-activity series.

## Your strand

Each strand is below. Answer your strand's question deeply, from the literature, and say concretely what it implies for this project. Think from first principles as well as from the literature: what is the right state, the right law, the right observable, the right test.

## Rules

- Search widely and deeply. **Use the Emergent Mind API** for literature search: `curl -s -X POST https://api.emergentmind.com/v1/papers/search -H "x-api-key: $(cat ~/.keys/emergentmind)" -H "content-type: application/json" -d '{"query":"...","num_results":10}'`. Never print the key; use it only inside curl; at most 40 calls. Also use Lune, alphaXiv, OpenAlex, Consensus, SciSpace, WebSearch/WebFetch as available. Open and read the key papers (alphaXiv full text, arXiv), not only abstracts.
- Mark each source full / section / abstract / memory. Never invent citations, numbers, or quotes.
- Do NOT write or run any fitting or training code (a guard blocks it; fitting needs Billy's gate approvals). Small simulations of a stated law with stated parameters, closed forms, and read-only looks at the shape of the data on hand (counts, distributions, inter-event times, spatial spread) are fine: `python3 -I` or `/Users/wrm/Developer/boyd-jeff/.venv/bin/python -I` (numpy, pandas, matplotlib). Do not open the five test movements' series in `/Users/wrm/Developer/billy/notes/social-physics-20261109/persistence/ml_pipeline/series/` (climate, labour, lgbtq, anti_asian, womens_rights) or their CCC rows: they are a held-out test. BLM and the four earlier movements are fair game.
- Write only your own report in this folder (`P<n>-<short-name>.md`), labelled agent-written 2026-11-09. Edit nothing else, install nothing, commit nothing.

## Report shape

1. **The answer** in 6-10 plain sentences.
2. **What our approach missed**, specifically.
3. **Established results**, with sources and the numbers that matter.
4. **The law(s) proposed**: equations, what each term means, what they predict (decay shapes, thresholds, cycles, spread), and how they would sit in the cone model's terms (cells, loop, A, standing) if they do; say plainly if they do not.
5. **How to test it on the data on hand**: the observable, the likelihood or scoring rule, the baselines, the unit of generalization, sample sizes, and what a pre-registration would fix in advance.
6. **What would make it wrong.**
7. **Sources table.**
