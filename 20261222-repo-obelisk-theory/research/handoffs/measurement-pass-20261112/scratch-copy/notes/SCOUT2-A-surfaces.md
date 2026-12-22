# SCOUT2-A: physical and chemical surfaces (agent-written, 12 November 2026)

Family: measured "share sent back against what has been taken in" on surfaces and a few other physical records.
Query file: `em/q_scout2a.txt` (20 queries, tag scout2a; arXiv index was thin for classic surface science).
Other tools used: web search (abstract-level), arXiv/ar5iv pages. The Firecrawl tool was out of credits; publisher
pages (RSC) refused the fetch; one Leiden-style PDF could not be text-extracted. So most read depth is
[ABSTRACT] or [PART]; [MEMORY] is marked and is not to be treated as fact.

## Findings first

1. **All three branches occur in the law's birthplace, often in the same apparatus and the same gas–surface pair.**
   The cleanest single case: xenon on Pt(111). At low beam energy (6 kJ/mol) the captured share stays almost
   constant up to near a full layer (precursor, Kisliuk-type). At 63 kJ/mol, normal incidence, the captured share
   RISES from 0.06 on the clean surface to 0.42 on the full layer, nearly linearly with coverage (adsorbate-assisted).
   [ABSTRACT: Arumainayagam, Madix, McMaster, Suzawa, Tully, Surf. Sci. 226 (1990) and the companion J. Chem. Phys.
   study at nonzero coverage.] So the sign of the dependence is set by the kind of arrival (its energy), not by the
   place alone. That is the brief's "kind of arrival" rival, shown inside one system.
2. **The method measures the sent-back share directly, but "taken in" is usually computed from it.** In the
   King and Wells method the beam enters a chamber; first it hits an inert flag (all reflected), then the flag opens
   and the beam hits the crystal. The rise in chamber pressure is the reflected flux; sticking S(t) = 1 − P(t)/P(flag).
   Coverage is then the time integral of S × flux. "Arrives = sent back + taken in" is assumed, not checked, unless
   coverage is measured separately (thermal desorption or photoemission calibration, commonly done). [MEMORY for the
   formula; method description consistent with He, Acharyya, Vidali 2016, PART.] A known bias: anything that sticks
   for less than about 1 s is counted as reflected (He et al. 2016, arXiv 1602.06341, [PART]: King–Wells
   "overestimates the reflection by counting as direct reflection molecules that stick" briefly).
3. **Forgetting and two resting states are well documented**, not in single-gas sticking but in two-gas surface
   reactions: CO oxidation on Pt(111) has two stable steady states (CO-covered, low rate; O-covered, high rate) and
   hysteresis when the CO share of the incoming gas is swept up and down (Berdau, Ehsasi et al., J. Chem. Phys. 1999;
   Becker et al. report two hysteresis loops over 364–643 K) [ABSTRACT]. Mechanism in plain words: an oxygen arrival
   is sent back almost always by a CO-covered surface and is taken in by an oxygen-covered one, so each store
   protects itself. That is bistability from store-dependent sent-back shares, of the softening/cross kind.
4. **"Kept, not bounced" is checkable and is sometimes FALSE.** Bounced arrivals usually leave the surface as it was,
   but rare-gas atoms that strike and leave a methane-covered Ni(111) surface knock methane off (collision-induced
   desorption) or break it (collision-induced dissociation), desorption being roughly ten times more likely than
   dissociation (Beckerle, Johnson, Yang, Ceyer, J. Chem. Phys. 91, 5756 (1989); Phys. Rev. Lett. 62, 685 (1989))
   [ABSTRACT]. So a record can be built where reflected arrivals do and do not change the place.
5. **Open machine-readable data: none found.** The curves live in figures in papers and theses. Details in §5.

## 1. Molecular-beam sticking against coverage

### Mapping
Place: one single-crystal face (or one spot on a curved crystal). Arrival: one molecule from a monoenergetic,
collimated beam. Taken in: it stays (adsorbed, measured as a missing pressure rise). Sent back: it leaves on a
millisecond-to-second scale and shows up in the chamber pressure. Store: coverage (fraction of a full layer).
Unit: one molecule; window: a dose of seconds to minutes; reset: heat the crystal ("flash") to clean it.

### Behaviour 1: plain hardening, share sent back rises as (1 − coverage) or faster
- Direct, activated dissociation usually falls roughly as (1 − θ) or (1 − θ)² (two empty sites needed): e.g.
  hydrogen on copper, methane on nickel. [MEMORY; standard textbook result, not checked here.]
- O2 on Pt(111): initial capture about 0.06 at 300 K, 0.025 at 600 K (a 1981 Surface Science beam study) [ABSTRACT];
  so about 94% sent back on the clean surface. A 2020s Leiden study could not extract a coverage dependence for
  Pt(111) because integrated signals were not reproducible enough [ABSTRACT]. Coverage dependence for this pair:
  not found at better than [MEMORY] (falls with oxygen coverage).
- D2 dissociation on Pt(111) falls linearly with pre-adsorbed O2, about two sites blocked per O2 [ABSTRACT, IBM
  study "the poisoning of D2 dissociative chemisorption on Pt(111) by coadsorbed O2"]. A mixed case: the store is
  one kind, the probe another, and the store is set by the experimenter before the probe — criterion 2 met cleanly.

### Behaviour 2: flat until nearly full (precursor, Kisliuk-type)
- Nitrogen on tungsten: sticking at 300 K constant until about one N atom per four W atoms (flash-filament study);
  the beam study of N2 on W(100) fits a model with trapping into a mobile physisorbed state [ABSTRACT; the King and
  Wells paper itself is Surf. Sci. 29, 454 (1972), not read].
- Xe on Pt(111) at 6 kJ/mol: almost constant to near monolayer [ABSTRACT, above].
- CO on Pt(111): initial capture about 0.8–0.9, nearly flat to about a third of saturation [MEMORY].

### Behaviour 3: share sent back FALLS as the store grows (adsorbate-assisted)
- Xe on Pt(111) at 63 kJ/mol: captured 0.06 → 0.42 from empty to full layer, near-linear; fitted by a Kisliuk model
  with enhanced trapping on the filled layer [ABSTRACT]. Sent-back share 0.94 → 0.58: mid-range.
- H2 and D2 on doped silicon and on cold amorphous water ice: sticking increases with the amount of H2 already
  adsorbed (Govers et al. 1980; Matar et al., J. Chem. Phys. 2010, King and Wells) [secondary: cited in He et al.
  2016, PART; Matar abstract-level only; no numbers obtained].
- "γ" nitrogen on W(110): sticking rises with coverage to a maximum near half saturation, then falls (1979, Faraday
  Trans.) [ABSTRACT]. A non-monotone case: softening then hardening.
- Water on water ice: S = 0.99 ± 0.03 from 85 to 150 K, independent of angle and energy (Brown, George, Kay et al.,
  J. Phys. Chem. 100, 4988 (1996)) [ABSTRACT]. Here the store never saturates (multilayer growth), so no hardening;
  the condensation coefficient falls to zero above ~130–150 K only because desorption takes over. Gibson et al. 2011
  (Sibener group) report sticking approaching but not reaching unity [ABSTRACT].
- Alkanes on alkane-covered surfaces and rare gases on their own multilayers show the same rise [MEMORY].

### What has already been found on "does the share depend on what was taken in"
Sign: all three signs, often switchable within one pair by arrival energy or surface temperature. Size: large
(Xe: sevenfold change in captured share across one layer). Forgetting: usually NOT measured in these sticking
curves; experiments are run cold enough that nothing leaves, then the crystal is flashed clean. Watching/activity:
not an issue in the usual sense, but the King–Wells bias (short stays counted as reflection) is a measurement
confound that grows with temperature. Randomisation: the store is set by the experimenter (pre-dose), which is
better than random.

### Many places
Curved single crystals (Leiden group): one crystal spans a continuous range of step densities up to about
0.8 nm⁻¹, each spot probed by King and Wells. O2 sticking at low energy rises linearly with step density over about
two orders of magnitude and does not depend on step type; for H2/D2 the influence of steps vanishes at high beam
energy [ABSTRACT/thesis snippets]. Coverage-dependent curves on Pt(553) were measured [ABSTRACT; results not seen].

## 2. Forgetting, history, two resting states

- **Desorption between doses.** At temperatures where adsorbates leave, a continuous beam reaches a steady coverage
  where capture balances desorption — the brief's equation with lam > 0 — and the decay after the beam is shut off
  gives lam directly (isothermal desorption; modulated-beam methods). Whether re-dosing after a wait returns to the
  same curve is rarely reported as such [MEMORY: for simple physisorbed layers it does; for layers that reconstruct
  the surface or form islands it does not].
- **History dependence in single-gas sticking:** islands. Where adsorbates form islands, the same coverage reached by
  different routes (dose at low T then anneal, versus dose at high T) gives different sticking, because the sent-back
  share depends on island edges, not on total store [MEMORY]. This is a known failure of "one store variable".
- **Two resting states (catalytic CO oxidation).** Pt(111): two stable steady states and hysteresis in the CO share
  of the feed; no oscillations on this face (unlike other Pt and Pd faces) [ABSTRACT, Berdau et al. 1999]. Becker et
  al.: two hysteresis loops on Pt(111), 364–643 K [ABSTRACT]. Pd(111) under UHV beams with total flux fixed and the
  CO fraction Y swept from 0 to 1 (Karpitschka, Wehner, Küppers) [ABSTRACT]. Ir(111) shows the same [MEMORY].
  Pt field-emitter tips show bistability and noise-driven switching between states on nanoscale facets [ABSTRACT].
- **Porous solids.** Adsorption and desorption branches differ (capillary condensation hysteresis, IUPAC loop types
  H1–H5), with scanning curves that depend on the path [MEMORY]. Here "sent back" is not measured per arrival; only
  the stored amount against pressure. Weak fit to the brief.

## 3. Is "kept, not bounced" checkable?

Yes, and it has been tested in both directions. Ordinarily a reflected molecule leaves no mark (that is what the
inert-flag step in King and Wells assumes). But collision-induced desorption and dissociation (Ceyer group, CH4 on
Ni(111) at 46 K struck by Ne, Ar, Kr beams) show bounced atoms changing the place: they remove or break what was
kept [ABSTRACT]. A clean test design exists: a rare-gas beam that is ~100% reflected, aimed at a pre-dosed surface,
with the store read before and after.

## 4. Other physical records (short)

- **Optical coatings, laser conditioning.** Sub-threshold pulses raise the later damage threshold of e-beam
  HfO2/SiO2 multilayers by 2–3× at 1064 nm; the effect sits in the silica layers; HfO2 single layers are unchanged
  [ABSTRACT, SPIE 1438 (1990), ASTM STP (1991)]. A patent reports 16 → >32 J/cm² at 10 ns [ABSTRACT]. Mapping is loose:
  arrivals are pulses, "sent back" is survival without damage; no per-pulse share curve against store. Mostly a
  hardening sign; data in figures.
- **Photodarkening in Yb-doped fibre.** Absorbed pump dose builds colour centres; added loss grows as a stretched
  exponential toward an equilibrium set by darkening against bleaching; rate goes as the 7th power of inversion; heat
  bleaches with a broad spread of activation energies (~1.3 eV mean, 0.5 eV width) [ABSTRACT]. The stretched exponential
  and the broad activation spread are direct evidence of "long memory": one forgetting rate does not fit. The
  absorbed share of pump rises with store (darkening = more taken in, not sent back), so the sign is opposite to
  hardening in the "absorbed" sense. Chalcogenide films show fast darkening plus slow bleaching together
  (arXiv 1403.6359) [ABSTRACT title only].
- **Saturable absorption** is the plain Langmuir case in optics (transmitted share rises with excited population)
  but its store forgets in ns–µs and is fixed by a two-level rule; a known-answer check, not a test [MEMORY].
- **Charging by arriving charges.** A dust grain collecting plasma electrons charges negative and then repels a rising
  share of later electrons (orbit-motion-limited collection falls exponentially with grain potential); ion current is
  the forgetting term; stochastic charging of small grains is studied (arXiv 1711.06340) [MEMORY for the law;
  titles only]. Single-electron boxes: Coulomb blockade is a hard rule (one charge blocks the next by energy), so a
  known-answer check. Measured curves of sent-back share against stored charge per arrival: not found.
- **Work hardening, stored fraction of plastic work.** Plastic work is split into heat ("sent back") and stored
  energy ("kept"). Hodowany, Ravichandran, Rosakis and Rosakis (Exp. Mech. 40, 113 (2000)) and Hodowany's 1997
  thesis: 2024 aluminium stores more than 50% of plastic work at low strain, titanium dissipates nearly all as heat
  above 0.3 strain; the dissipated fraction is insensitive to strain rate in aluminium [ABSTRACT/thesis page]. Later
  work finds the differential coefficient (share sent back as heat) rises with strain [ABSTRACT, APS 2022]. That is
  a hardening sign, mid-range, with a store (dislocation density) and forgetting (recovery, annealing). Arrivals are
  not discrete; "both sides measured" holds (work in, heat measured by infrared, stored by difference or calorimetry).
- **Surface plasmon resonance, 1:1 binding fits.** Departures from the one-to-one model are routinely traced to
  surface-site heterogeneity and mass-transport limits (Gorshkova, Svitel, Razjouyan, Schuck, PMC2574969) and to
  rebinding that makes dissociation non-exponential (arXiv q-bio/0406004) [ABSTRACT]. Only the bound mass is
  measured; arrivals and returns are not measured separately. Weak on criterion 5.

## 5. Open data

- No open, machine-readable dataset of sticking-versus-coverage curves was found. An AIP Figshare "Supporting
  Information" item about the King and Wells method (aip.figshare.com/articles/dataset/Supporting_Information/28462640)
  appears to be a methods document, not raw curves [ABSTRACT; not opened]. Recent open-access PCCP papers on O2/Cu(111)
  (2023, CC BY 4.0) do not, from the snippet, name a data repository [ABSTRACT].
- Leiden curved-crystal theses are open PDFs; the data are figures.
- Astrochemistry kinetic databases (KIDA, UMIST) carry binding energies and adopted sticking values, not measured
  curves [MEMORY].
- SPR: sensorgrams are figures; no open sensorgram archive checked.
- Plainly: in this family the curves live in figures. Using them means digitising figures.

## Top two candidate records, scored against the eight criteria

### Candidate A: molecular-beam sticking-versus-coverage curves where the sign switches with arrival energy (Xe/Pt(111) family; plus curved-crystal series)
1. Identical probes: YES (monoenergetic, collimated beam).
2. Store unrelated to next arrival: YES (set by pre-dose; crystal flashed clean between runs).
3. Mid-range: YES where chosen (Xe 63 kJ/mol: sent back 0.94 → 0.58); tunable by energy and temperature.
4. Not fixed by a rule: PARTLY. A full layer is a hard capacity, so hardening near saturation is forced; the shape
   before saturation and the rising branch are not forced.
5. Both sides measured: PARTLY. Sent back is measured; taken in is usually computed from it by the balance; a
   separate coverage readout (thermal desorption, photoemission) makes it checkable.
6. Time-resolved with quiet spells: YES in principle (beam flag; isothermal desorption at warmer surfaces), but most
   published curves are taken cold with lam ≈ 0.
7. Many places / resets: YES (hundreds of flash-and-redose cycles; curved crystals give a continuum of places).
8. Both signs: YES, all three behaviours, sometimes in one pair.
Strongest objection: it is the law's own home and the published curves are digitised figures taken under conditions
chosen to remove forgetting; the "kind of arrival" (energy) decides the sign, so a test here says more about
precursor physics than about places in general — and the mass balance is often circular.

### Candidate B: catalytic CO oxidation with two kinds of arrivals (Pt(111), Pd(111), Ir(111); beam or flow)
1. Identical probes: YES within each gas (CO, O2), mixed in a set ratio.
2. Store unrelated: YES (experimenter sets the feed and its history).
3. Mid-range: YES near the switching points; far from them O2 is almost all sent back (CO-covered) or taken in.
4. Not fixed by a rule: YES (site-blocking is physics, not statute), though O2 needing paired empty sites is close
   to a rule.
5. Both sides measured: PARTLY (product CO2 and reactant uptake by mass spectrometry; sent-back flux per gas
   inferred).
6. Time-resolved with quiet spells: YES (switching transients, recovery after feed changes, hysteresis loops).
7. Many places / resets: YES (repeated sweeps; nanoscale facets give many places).
8. Both signs: YES; it is the textbook case where store-dependent sent-back shares give two resting states.
Strongest objection: two kinds of arrival and a reaction that removes the store make it a coupled two-store system,
not the one-store law; any "test" becomes a fit of a known Langmuir–Hinshelwood model.

## Not checked
- The King and Wells 1972 and 1974 papers themselves (no full text).
- Actual coverage-dependent numbers for CO/Pt(111), O2/Pt(111), H2/Cu, CH4/Ni (all [MEMORY]).
- Matar et al. 2010 and Govers et al. 1980 numbers (PDF not extractable; secondary citation only).
- Re-dose-after-wait experiments testing one forgetting rate on a simple physisorbed layer.
- Island-driven history dependence: no specific paper found.
- Data availability statements of the Leiden curved-crystal papers and the 2023/2025 PCCP O2/Cu(111) papers.
- Any open SPR sensorgram archive; any dust-grain charging dataset with per-arrival collection probabilities.
- Phase-change films (accumulative crystallisation) — not searched beyond the plan.
- Firecrawl tool was out of credits; RSC pages returned 403.
