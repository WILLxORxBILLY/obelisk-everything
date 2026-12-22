# Scout 2, family B: water arriving at ground (agent-written, 12 November 2026)

Tag scout2b. Query file em/q_scout2b.txt (8 queries). The arXiv-based paper search returned
nothing usable for hydrology (as expected); all findings below come from web search, publisher
and repository landing pages, one full text from PubMed Central, and one PDF read by a local
text extractor. The firecrawl tool was out of credits; several publisher PDFs (Wiley, Nature)
were blocked. Read-depth tags: [FULL], [PART], [ABSTRACT], [MEMORY] (not checked; not fact).

## Mapping in plain words
- Place: a plot (1 to 80 m2), a hillslope, or a catchment (km2 to 10,000 km2).
- Arrival: a rain event, or a dose from a rainfall simulator. Unit of work: millimetres of water.
- Sent back: runoff (overland flow at a plot; event quickflow or streamflow at a catchment).
- Taken in: infiltration. In almost every record it is NOT measured. It is computed as
  rain minus runoff. Only weighing lysimeters and the load-cell hillslopes at Biosphere 2
  weigh the store directly.
- Store: water held in soil (probes, satellites, or a model's bucket), plus groundwater.
- Forgetting: drainage and evaporation between events.
- Window: one event (hours to days); the share is the event runoff coefficient.

## Findings first
1. The hardening sign (wetter ground sends back more) is the textbook result and is measured
   in tens of thousands of events. It is often a THRESHOLD, not a smooth rise. But most of it
   is a full bucket: once the pores or the bedrock hollows are full, rain must leave. By the
   brief's criterion 4 that half of the family is a known-answer check, not a test.
2. The softening sign exists and is measured: water-repellent soils send back more when DRY.
   At plot scale the effect is large (runoff 1.5% wettable vs 53% repellent at one point
   scale; 16 of 45 storms vs 1 of 60 at plot scale). It flips back at catchment scale.
3. Long memory and two resting states exist at catchment scale: after a 13-year drought,
   37% of 161 Australian catchments had still not returned to their old runoff share seven
   years later. One forgetting rate does not fit.
4. "Watching vs kept" has been compared, roughly: a moisture-accounting store predicts the
   runoff share better than plain antecedent rainfall (Austria, Italy). Nobody I found has
   split antecedent rain into the part that ran off and the part kept.
5. The cleanest identical-probe records are rainfall-simulator series that run the same
   intensity on dry and then on pre-wetted plots. One is public domain (272 experiments).

## 1. Share sent back vs how wet the ground already was

- Merz and Bloschl 2009 (Water Resources Research), Austria: about 64,000 events in 459
  catchments (5 to 10,000 km2). Antecedent soil moisture controls the event runoff
  coefficient more than event rainfall does; moisture from an accounting scheme predicts it
  better than antecedent rainfall. Climate (mean annual rain, aridity) sets the between-place
  level; land use, soils and geology matter little. [ABSTRACT] Median coefficients around
  0.1 to 0.3 [MEMORY].
- Zheng et al. 2023 (WRR), Great Britain: 290,743 events in 431 catchments. Rain depth and
  intensity control the event response; the catchment's initial state controls its seasonal
  variation. Chalk catchments have coefficients below 0.05. [ABSTRACT]
- Tarasova et al. 2020 (WRR), Germany: about 180,000 events in 392 catchments classified by
  rain pattern and antecedent state (snow, frozen soil, soil moisture). [ABSTRACT]
- Ivancic and Shaw 2015 (Climatic Change), 390 US MOPEX basins, over 30 years each: a
  99th-percentile rain day gives a 99th-percentile flow day 36% of the time overall, 62% in
  wet periods and 13% in dry periods (modelled soil moisture). [ABSTRACT]
- Penna et al. 2011 (HESS), Rio Vauz, Italian Alps, 1.9 km2: 40 events (19 in 2005, 21 in
  2006); coefficients 0.02 to 0.69, coefficient of variation above 1; a sharp threshold at
  about 45% volumetric soil moisture (0 to 30 cm) above which runoff coefficient, flow and
  water table jump. Hysteresis: in dry periods streamflow peaks before hillslope moisture,
  in wet periods after. [PART]
- Tromp-van Meerveld and McDonnell 2006 (WRR), Panola trench, Georgia, USA: 147 storms; little
  subsurface stormflow below about 55 mm of storm rain; flow rate rose more than fivefold once
  bedrock hollows filled and connected ("fill and spill"). [ABSTRACT]
- Detty and McGuire 2010 (WRR), till-mantled headwater, USA: quickflow minimal below a
  threshold of (rain + antecedent moisture), roughly linear above. [ABSTRACT]
- Western and Grayson 1998, Tarrawarra, Australia (0.11 km2): runoff coefficients rise
  abruptly above a soil-moisture threshold. [cited in Meissl 2023, read FULL; original not read]
- Cui and Tian 2026 (HESS) synthesis, 138 experimental catchments: of 98 with a standardised
  threshold indicator, 40.8% use rainfall only, 35.7% a wetness state, 23.5% both. No
  reversed (softening) thresholds discussed. [PART]
- Counter-case, no dependence: Zhang, Wei and Nearing 2011 (HESS), four small semi-arid
  watersheds at Walnut Gulch, Arizona, 2002 to 2010: no significant correlation between event
  runoff ratio and antecedent moisture in any watershed; soil moisture (0 to 5 cm) averaged 8%
  with s.d. 3%; storms intense and short (infiltration-excess). [ABSTRACT]
- Counter-case, Chen et al. 2020 (Water), 982 events in 4 small Austrian catchments: initial
  flow was the main control; antecedent precipitation related only weakly. [ABSTRACT]

Sign: positive almost everywhere at catchment scale. Shape: a threshold where storage must
fill or connect (Penna, Panola, Tarrawarra); smoother where infiltration-excess dominates.
Size: coefficients typically 0.02 to 0.7 across events at one place.

## 2. Forgetting

- Measured independently: yes. Surface soil-moisture dry-down after rain is fitted as an
  exponential with time scale tau. McColl et al. 2017 (GRL) mapped tau globally from SMAP; the
  map is public (github kaighin/tau, MIT licence, median tau per grid cell and count of
  dry-downs). [landing page read; tau values not read] Typical tau a few days [MEMORY].
  Shellito et al. 2018: drying is fastest when soil is wet, evaporative demand high, and
  vegetation sparse (so the rate is not constant). [ABSTRACT]
- Streamflow recession: Kirchner 2009 treats a catchment as one store with a single-valued
  storage-discharge law. Tests elsewhere found it works in wet conditions but fails in dry
  conditions and in vegetated seasons; hysteresis and seasonality break the single-store
  assumption. [ABSTRACT of follow-ups; Kirchner 2009 itself MEMORY]
- Long memory and two states: Peterson, Saft, Peel and John 2021 (Science): in 161 Victorian
  catchments, 51% shifted to a low or very low runoff state during the Millennium Drought;
  seven years after it ended 37% had not recovered and about 80% of those showed no sign of
  recovering; recovery was not explained by wetness. [news and abstract-level summaries]
  Saft et al. 2015 (WRR): the rain-to-runoff relation shifted in about 44 to 46% of
  catchment-dry periods; drier, flatter, less forested catchments shift more. [ABSTRACT]
  This is the clearest "one forgetting rate does not fit all ages" evidence in the family,
  and the mechanism is disputed (groundwater, vegetation; Fowler et al. 2022 judged 3 of 24
  hypotheses plausible). [ABSTRACT]
- Plot scale: Meissl et al. 2023 saw the store dry back slightly between repeated runs
  minutes to an hour apart. [FULL]

## 3. The other sign: softening

- Doerr et al. 2003 (Hydrological Processes), Portugal eucalypt and pine: same soils in
  repellent (dry) and wettable (moist) states. Point: repellency cut wetting by a factor of
  over 700. Microplot: runoff 1.5% wettable vs 53% repellent in the first 9 minutes of a
  simulated storm. Plot: 16 of 45 storms after dry, repellent spells gave over 3% overland
  flow, vs 1 of 60 after moist spells. Catchment: the sign reverses (storm runoff LOWER after
  dry spells, time to peak 62% shorter), because overland flow is captured downslope.
  [ABSTRACT] So softening is real at plot scale and lost at catchment scale.
- Leighton-Boyce et al. (2007): mean overland-flow coefficient 33% under repellent conditions,
  16 times the wettable case, on long-unburnt eucalypt. [ABSTRACT-level summary]
- Ferreira et al. 2000: in summer, overland flow correlated NEGATIVELY with antecedent soil
  moisture; in winter positively. Both signs at one site, by season. [secondary summary]
- Van Rees and Boston 1986 (Rangeland Journal), Bogong High Plains alpine soils, portable
  simulator, 37 to 97 mm/h: "strong inverse relationship" between total runoff and antecedent
  soil moisture (R about 0.64). Repellency not confirmed as the cause. [ABSTRACT]
- Meissl et al. 2023: a matgrass heath site kept a runoff coefficient near 0.5 whether dry or
  wet, from wetting-inhibiting litter; pine litter sites hydrophobic after dry months. One clay
  site's runoff fell during a repeat run (pore sealing then flushing). [FULL]
- Two resting states / hysteresis in repellency: Dekker et al. 2001 (SSSAJ) define a
  "transition zone" of water content: repellent below an upper bound, wettable above a lower
  bound, differing by depth. Post-fire repellency fell with antecedent rain but did not return
  to its first level (Hubbert and Oriol 2005). [ABSTRACT] I found no record that measures
  runoff share across a full wet-dry cycle showing two branches.
- Other softening-like mechanisms: swelling clays close cracks as they wet, which RAISES runoff
  (hardening), so cracking soils send back less when dry. [cited in Meissl 2023, FULL]

## 4. Kept vs watching

- Merz and Bloschl 2009: a moisture-accounting store beat antecedent rainfall. [ABSTRACT]
- Brocca et al. 2008 (Hydrological Processes), central Italy: measured or modelled pre-event
  soil moisture predicted runoff well; two antecedent-precipitation indices gave large errors.
  Brocca et al. 2009: a satellite wetness index beat both indices. [ABSTRACT]
- These compare a "kept" store (rain minus runoff minus losses) with "watching" (rain fallen).
  Partly confounded: the accounting store is built from the same rain. Nobody I found split
  antecedent rain into its run-off and kept parts (e.g. an intense earlier storm that mostly
  ran off) and tested which part predicts the next share. The records allow it.
- Pure watching mechanisms exist: surface crusting and sealing. Crust strength rose after
  each of three simulated storms on exposed but not covered plots in New Mexico, and runoff
  coefficients rose each time; seals form from raindrop energy, not from what was kept.
  [ABSTRACT-level summary] Grazing raised the runoff share by 0.22 to 0.25 at equal moisture,
  more than the wet-vs-dry jump of 0.12 to 0.14 (Meissl 2023, site B4/B5). [FULL]

## 5. Identical probes (rainfall simulators)

- Meissl et al. 2023 (Heliyon), Eastern Alps: 20 plots of 40 to 80 m2, 100 mm/h for about 60
  min, first run at field moisture, then a second (and at 4 sites a third) on the same plot
  after about 100 mm of extra wetting. Runoff coefficients rose run to run except at forests
  (near zero always). Increase in total coefficient correlates with the initial saturation
  deficit (r = -0.58) and fine-pore fraction (r = 0.56); pasture increases 0.06 to 0.14; one
  pasture 0.79 on the first run. TDR moisture at 5, 15, 25 cm. Data "on request". They mention
  "several hundreds of previous experiments" of the same design in Austria. [FULL]
- Walnut Gulch Rainfall Simulator dataset (USDA-ARS; Polyakov et al., ESSD 2018): 272
  experiments, 23 rangeland sites in Arizona and Nevada, 2002 to 2013, 4 to 8 plots per site
  (6.1 x 2 m). Protocol: dry run 45 min at 65 mm/h; 45 min pause; wet run stepping 65, 100,
  125, 150, 180 mm/h, each to steady runoff for at least 5 min; about 20% have a second wet run
  after another 45 min. 30 to 50 runoff samples per simulation; flume-measured runoff; cover.
  Soil moisture is NOT listed. Public domain, CSV, DOI 10.15482/USDA.ADC/1358583 (corrected
  file R11272017). Size not stated (small: CSV tables). [landing page read]
- Williams et al. (ESSD 2020): rainfall and overland-flow experiments before and after tree
  removal and burning in sagebrush steppe, ARS; includes dry and wet runs [MEMORY for protocol];
  post-fire repellency sites, so softening could appear. [ABSTRACT-level]
- Planned ARS archive of over 2,000 rangeland plot runs in 73 plant communities; public
  status unknown. [landing page]
- Lab boxes (Kibet 2014; Pappas 2008): wetter boxes give earlier and more runoff. [ABSTRACT]

## 6. The ledger

- At catchment scale infiltration is never measured; "rain = runoff + taken in" holds by
  construction. Year-scale closure (rain - evaporation - flow - storage change) has errors up
  to about 25% of annual rain in large basins (Sahoo 2011), worse with snow, altitude,
  latitude (931-catchment study, HESS 2023). [secondary summary]
- At plot scale, rain applied and runoff are measured; infiltration is the difference. Rain
  uniformity is imperfect (Christiansen index 80% in Meissl 2023). [FULL]
- Only mass-weighing systems close the ledger independently: Biosphere 2 LEO, three nearly
  identical 330 m2 hillslopes, 10 load cells each, repeatability under 1 cm of rain
  equivalent; rain is applied, not measured; 1,200+ soil sensors. Public subset: PANGAEA
  10.1594/PANGAEA.912032, 15-min, July 2015 to June 2019, 163 MB, CC BY 4.0 (includes rain
  rate, total subsurface discharge and relative storage per the Sci Data abstract). [landing
  page + ABSTRACT] Weighing lysimeter networks (e.g. TERENO SoilCan) do the same at 1 m2 but
  with no surface runoff [MEMORY].

## 7. Open data (landing pages only; nothing downloaded)

| Record | Places | Years | Step | Variables | Licence | Size / route |
|---|---|---|---|---|---|---|
| CAMELS-US (Newman/Addor) | 671 basins | 1980-2014 | daily | rain, flow, attributes | CC BY 4.0 per GDEX record | about 13.6 GB, NCAR GDEX |
| CAMELS-US hourly (Gauch 2021) | 516 basins | 1979+ (NLDAS) | hourly | NLDAS forcing, USGS flow | open (NeuralHydrology page) | not read |
| Caravan v1.6 | 6,830 core plus extensions (9,130 added in v1.4) | forcing 1950-2023 | daily | ERA5-Land forcing incl. soil water layers [MEMORY], flow, attributes | CC BY 4.0 | netCDF 24.8 GB, Zenodo 15529786 |
| LamaH-CE | 859 basins | to 2017 [MEMORY] | daily + hourly | rain, flow, attributes | CC BY 4.0 | about 70 GB unpacked, Zenodo |
| ISMN | over 3,000 stations, 80+ networks | 1950s-now, varies | hourly mostly | in-situ soil moisture | free, registration required | ismn.earth |
| SMAP dry-down tau map | global grid | 1 yr (2015-16) | one map | median tau, count | MIT | github kaighin/tau |
| Walnut Gulch simulator | 272 runs, 23 sites | 2002-2013 | 30-50 samples/run | rain applied, runoff, sediment, cover | public domain | small CSV, NAL Ag Data Commons |
| Biosphere 2 LEO | 3 hillslopes | 2015-2019 | 15 min | rain, discharge, storage, soil | CC BY 4.0 | 163 MB, PANGAEA |
| Plot database (Maetens 2012) | 227 sites, 804 plots runoff | 5,327 plot-years | annual | runoff coefficient by land use | not open as a file [MEMORY] | paper only |

Event runoff coefficients are not shipped with CAMELS or Caravan; one would separate events
oneself (Tarasova's code exists [MEMORY]). Kirchner's ERRA (HESS 2024) gives R code that
estimates how the runoff response depends on antecedent wetness from rain and flow series
alone. [ABSTRACT]

## 8. Honest scoring against criterion 4 (is it just a full bucket?)

- Mostly a bucket: saturation-excess runoff and fill-and-spill are capacity effects. When the
  store reaches pore volume or the hollows overflow, the share must rise. Penna's 45%
  threshold sits near field saturation; Meissl measured exactly "saturation deficit". These
  are known-answer checks.
- Not a bucket:
  - Infiltration-excess on unsaturated soil: wetter soil has less suction pulling water in,
    so infiltration capacity falls smoothly (Green-Ampt physics). A law, but not a hard cap.
  - Swelling clays and closing cracks (hardening, not capacity).
  - Water repellency (softening): the share FALLS as the store rises past a critical water
    content. Not a capacity effect.
  - Crusting and grazing compaction: change the share without any change in the store
    (watching or a third factor).
  - Macropores and connectivity: Meissl found linear soil properties explain little and
    blamed macropore connectivity; thresholds without a bucket ceiling.
  - Vegetation-mediated multi-year state shifts (Millennium Drought): not a bucket.
- Where wetness does not matter at all: very intense short storms on dry semi-arid soil
  (Walnut Gulch watersheds, Zhang 2011).

## Top two candidate records

### Candidate 1: Walnut Gulch Rainfall Simulator dataset (USDA-ARS), with the Williams
### sagebrush/post-fire simulator set as its softening companion

| Criterion | Score | Why |
|---|---|---|
| 1 Identical probes | strong | same 65 mm/h dose in dry run and first wet step, same simulator, same plot |
| 2 Store set apart from next arrival | good | the protocol, not the weather, sets the store (dry run then 45 min pause); first-run moisture varies by site history |
| 3 Mid-range | likely | steady runoff shares on rangeland at 65 mm/h are commonly 20-60% [MEMORY]; not checked |
| 4 Not fixed by rule | mixed | 1 m deep soils are far from full after 49 mm, so a hard bucket is unlikely; but infiltration-excess physics predicts hardening |
| 5 Both sides | partial | rain applied and runoff measured; infiltration only by difference; no soil moisture |
| 6 Time-resolved, quiet spells | weak | 30-50 samples per run; quiet spell only 45 min; some plots revisited across years |
| 7 Many places | strong | 272 experiments, 23 sites, 4-8 plots each |
| 8 Both signs | possible | Nevada sagebrush and post-fire sites can be repellent; not yet seen in this file |

Strongest objection: the store is never measured. "Kept" can only be estimated as applied
minus runoff during the dry run, and within-storm crusting (watching) happens in the same
45 minutes, so kept and watched are confounded within one session.

### Candidate 2: CAMELS-US hourly (516 basins) or LamaH-CE hourly (859 basins), events
### separated from rain and flow, with ISMN or ERA5-Land soil water as the store

| Criterion | Score | Why |
|---|---|---|
| 1 Identical probes | weak | natural storms differ in depth and intensity; can be matched by bins |
| 2 Store unrelated to next arrival | moderate | weather sets the store; storm sequence is close to random but seasonality confounds |
| 3 Mid-range | moderate | event coefficients 0.02-0.7; mid-range in humid catchments, low in chalk and dry ones |
| 4 Not fixed by rule | weak | catchment hardening is largely saturation and fill-and-spill (bucket) |
| 5 Both sides | weak | taken in only by difference; store is modelled or sparse |
| 6 Time-resolved | strong | hourly, 30+ years, many dry spells |
| 7 Many places | strong | hundreds to thousands |
| 8 Both signs | weak at this scale | softening is a plot effect and reverses at catchment scale (Doerr 2003) |

Strongest objection: a positive result is predicted by the bucket, so it mostly checks
known physics; and the store is built from the same rain, so kept and watching are hard to
separate.

## Smallest decisive analysis (on Candidate 1)

For each of the 272 experiments, take the runoff share at the same 65 mm/h dose in two
states: the dry run (store set by field history) and the first wet-run step 45 minutes
later (store raised by what the dry run kept). Compute the change in share. Then compare
three predictors of that change across experiments: (a) depth kept in the dry run (applied
minus runoff), the "kept" model; (b) depth applied in the dry run, which is constant by
protocol, so "watching" predicts the same change everywhere; (c) nothing. Count experiments
where the share FALLS (softening) and check whether they cluster at burned or litter-rich
Nevada sites. Where a second wet run exists, the second 45-minute gap gives one more point
on forgetting. The test can come out either way; the main confounder is crust formation
during the dry run, which can be bounded with the bare vs covered ground cover fields.

## Not checked
- Exact Merz and Bloschl and Zheng 2023 numbers (full texts blocked; abstracts only).
- Whether the Walnut Gulch CSV holds the full runoff time series or only summaries; whether
  plots were revisited in later years (landing page says some sites revisited).
- Williams et al. sagebrush dataset protocol, size and licence.
- SMAP tau values; ISMN licence per network; CAMELS-GB, CAMELS-AUS, EStreams, HYSETS.
- LEO's full irrigation-experiment archive beyond the PANGAEA subset; its load-cell closure.
- Austrian BFW database of "several hundreds" large-plot simulator runs (access unknown).
- Leighton-Boyce, Ferreira, Hubbert and Oriol details (secondary summaries only).
- Any study of runoff share across a full wet-dry cycle with two branches (none found).
- Saft 2015 per-catchment sizes; Peterson 2021 read only through news and summaries.
