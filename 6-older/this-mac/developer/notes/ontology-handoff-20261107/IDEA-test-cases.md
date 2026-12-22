# Test cases beyond Black Lives Matter: pairs, transfers, polarity, and agentless systems

Agent-written 2026-11-08 on Billy's question "what are some others that might be worth testing?", after his principle "this is why we need to test other cases across different moments and contexts" and his warning that a Covid-specific background variable "would be classic overfitting". Advisory; for the session that owns the model and is running pass 6 on the background variable. Sources named from memory are marked so and should be re-read before use.

## The design

A single case can always be fitted. The test is a pair: same trigger type, same system, different background, different outcome, where the background variable has to predict which trigger stuck. Four groups, each testing a different claim of the law.

## 1. Pairs inside one system (tests: does a background variable predict which triggers stick?)

| System | Case A (did not stick) | Case B (stuck) | Measured pre-trigger background | Data |
|---|---|---|---|---|
| US gun control | Sandy Hook, 2012-12-14 | Parkland, 2018-02-14 (March for Our Lives) | post-2016 mobilisation, Women's March 2017-01 | Google Trends from 2004; CCC from 2017; news volume |
| MeToo | Cosby allegations, late 2014 | Weinstein, 2017-10-05 | Women's March 2017-01; 2016 election | Trends; GDELT from 2015 |
| Hong Kong | Umbrella Movement, 2014-09 | extradition bill, 2019-06 | 2019 pre-protest polling, economic state | Trends (HK); ACLED Asia; Mass Mobilization Project (country level, 1990 to 2020) |
| Egypt | Mahalla strikes, 2008-04 | Tahrir, 2011-01-25 | FAO food price index above threshold (Lagi, Bertrand and Bar-Yam 2011, arXiv 1108.2455, from memory) | FAO monthly index; Mass Mobilization Project |

The Egypt row carries a published precedent for a background variable gating unrest; it should be re-read first.

## 2. One trigger, many contexts (tests: does the background variable transfer?)

The week of George Floyd's death (2020-05-25) produced protests in Britain, France, Germany, Australia, Brazil and elsewhere. One trigger, one week, different backgrounds. France is the sharp case: the Adama Traoré case (2016, renewed 2020) had primed it. Google Trends is available by country; ACLED covers Europe from 2018. Test: does response size and persistence across countries track a pre-trigger measure computed the same way in each (variance and lag-1 autocorrelation of attention, or an external arousal index)?

## 3. Opposite polarity (tests: is the loop content-free?)

Run the law with the Tea Party (2009), Stop the Steal (late 2020) and Blue Lives Matter as the movement, with BLM as the countermovement. The loop compass has no content in it, so the law must run the other way round with the same shape and the same countermovement lag. If it fits one polarity only, the loop is content in geometric dress, which is the survey's "two pulls on inside" objection (S2, S6).

## 4. Agentless systems (tests: is excitable-with-background the right law at all?)

Required by Billy's 2026-11-08 ruling that the primitives apply to the cosmos and not only to society.

- **El Niño.** A westerly wind burst is the trigger; whether it grows into an event depends on the recharged equatorial warm water volume (the recharge oscillator, Jin 1997; Kessler 2002, "Is ENSO a cycle or a series of events?", from memory; report K §2). Weekly warm water volume and Niño 3.4 from 1980, dozens of triggers. The best test of the law's shape with no humans in it.
- **Cortical state.** The same stimulus produces a different response depending on the brain's arousal state (Harris and Thiele 2011 Nat Rev Neurosci; McGinley et al. 2015 Neuron, from memory). Billy's conjecture in its neuroscience form; public recordings exist (Allen Institute).
- **Immune priming.** Naive against primed exposure to the same antigen; one produces lasting memory. The ratchet and sensitization (report Q) in their original home; report I §5.
- **Epidemics.** Whether an introduction becomes an outbreak depends on the susceptible fraction, a background state with a known threshold (R₀·S > 1).

## What each group settles

Pairs: whether the background variable predicts. Transfer: whether it is the same variable everywhere. Polarity: whether the loop is content-free. Agentless: whether the law's shape is right before any social measurement. If El Niño and the immune system fit the excitable-with-background law and BLM does not, the fault is in the social measurement (the channels, the axes' placement), not in the law.

## Order

1. The Floyd week across countries (cheapest; one download per country from Trends).
2. Sandy Hook against Parkland (US data already in hand from 2017; Trends covers 2012).
3. El Niño (public weekly series; the law's shape with no social confounds).
4. Then polarity and the remaining pairs.
