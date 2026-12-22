# EDGE-S3: boundaries outside human society (agent-written scout notes, 2026-11-11)

Tags used. [PAGE url] = page opened with the fetch tool today; the fetch tool returns an answer written by a small model about the page, not raw text, so numbers are only as good as that extraction. [SEARCH] = taken from a web-search result summary or snippet, page itself not opened. [ABSTRACT] = abstract text only. [MEMORY] = recalled, not opened. No paper below was read in full ([FULL] = none). Several PDFs (Landsberg 2009, Macholan 2007, Mallet 1986) would not convert to text in this sandbox, so their full text was not seen.

## Bottom line

1. Partly, and only for hybrid zones. Three well-studied zones have a width, an independent mark-recapture dispersal figure and a selection estimate, but in each of them the selection estimate was itself inferred from the width (or from linkage disequilibrium that depends on the same dispersal), so the test is circular except for one butterfly case where selection was measured by field transplant.
2. That one case (Heliconius erato, Peru) is the best known-answer candidate: width 8.5-10.2 km [ABSTRACT], field-transplant selection 52% against foreign morphs, about 0.17 per locus [SEARCH], but the independent mark-recapture dispersal came from Costa Rica and looks several times too small to give a 10 km width (see below). So a literature-only check may well FAIL, which is informative.
3. Tissue boundaries have an independent tension measure (laser-cut recoil, about 2.5 times higher on the wing A/P boundary) and a qualitative link to straightness (tension lowered, boundary irregular), but the sources I could open give no tabulated roughness number against tension. Learned traditions (song dialects): nothing found that relates boundary width to an independent measure of how firmly each side is held; closest is Kenyon et al., song cline narrower than genetic cline, with playback.

## Hybrid zones

### Canonical statement and assumptions
- Mallet, McMillan, Jiggins (and Barton), Genetics 1990, "Estimates of selection and gene flow from measures of cline width and linkage disequilibrium in Heliconius hybrid zones": cline width is "approximately proportional to gene flow (sigma) divided by the square root of per-locus selection (s)". Expected widths and gametic correlations came from simulations of clines held by strong selection; linkage disequilibrium rises as zones narrow and peaks near s. [PAGE https://pmc.ncbi.nlm.nih.gov/articles/PMC1203983, 2026-11-11, abstract only]
- Original derivations are Barton and Hewitt (tension-zone papers, 1985 Annual Review is the usual citation) [MEMORY; a search snippet confirmed that "Barton and Hewitt (1985)" is the tension-zone reference and that tension zones settle in density troughs, [SEARCH]]. Assumptions (from the search snippets and my memory, not opened): random dispersal with variance sigma^2 per generation, selection against hybrids not tied to place (endogenous), spatially uniform density and dispersal, equilibrium. The tension zone has width of order sigma/sqrt(s) for an underdominant single locus; multilocus: effective s* = per-locus s summed in a way that depends on the number of loci. [MEMORY]
- Kruuk, Baird, Gale, Barton 1999 (Genetics 153:1959): clines from environmental adaptation have the same shape as clines from selection against hybrids, so shape cannot tell the two apart; predicted widths for environmental adaptation were "consistently too narrow" versus simulation. [SEARCH, abstract level]

### Cases with numbers

| System | Width | Dispersal (sigma) | Selection | How obtained | Read depth |
|---|---|---|---|---|---|
| Podisma pedestris (grasshopper), E end of Alpes-Maritimes chromosomal cline | about 800 m | 207 m per generation^1/2 (support limits 186-270), from 171 marked adults, 169 recorded movements, linear variance growth 214 m^2/day over a 20-day life | about 0.5% (0.005) "would be enough to maintain" the cline; hatch and development lower in hybrid populations than in matched habitat outside (later paper) | width from karyotype frequencies; sigma by mark-recapture (independent); selection inferred from width and sigma, fitness data separate and later | width and s: [ABSTRACT via SEARCH] Barton and Hewitt 1981 Evolution 35:1008; sigma [PAGE https://research-explorer.ista.ac.at/record/3669, 2026-11-11]; hatch rates [SEARCH] |
| Heliconius erato, Peru colour-pattern zone | 8.5-10.2 km (three loci); gametic correlation peak R about 0.35 | 2.6 km, inferred from width plus linkage disequilibrium, NOT mark-recapture | s about 0.23 per locus (indirect) | Mallet et al. 1990 [PAGE PMC1203983, abstract] |
| same zone, direct selection | | | 52% selection against foreign morphs (limits 25-71%); about 0.17 per locus; over 10% of recaptures had beak marks | reciprocal transfer and mark-recapture across a 10 km zone, Mallet and Barton 1989 Evolution 43:421 | [SEARCH, abstract-level via research-explorer.ista.ac.at/record/3653] |
| Heliconius erato dispersal, direct | | sigma "at least 296 m" (+/-30 m jackknife SE); one butterfly moved 1000 m before first capture; neighbourhood size 50-150 | | mark-recapture, Mallet 1986 Oecologia 68:210; site is Costa Rica [MEMORY for site], not the Peru zone | [SEARCH, snippet] |
| H. melpomene, same Peru zone | 11.7-13.4 km (four loci) | 3.7 km (inferred) | s about 0.25 per locus | Mallet et al. 1990 | [PAGE PMC1203983, abstract] |
| H. erato/himera, S Ecuador | about 5 km, half the narrowest erato cline | | assortative mating the main barrier, hybrids with no viability loss found in one thesis; zone follows wet-to-dry forest edge | Jiggins et al. 1996 | [SEARCH, snippets] |
| Bombina bombina / variegata, Cracow | most change within 6.15 km (5.45-6.45); about 6 km at Cracow and Przemysl | 890 m per generation^1/2 (790-940) inferred from clines plus linkage disequilibrium; later papers use about 1 km/gen as the "estimated dispersal range" | s* = 0.17 per marker locus; hybrid mean fitness reduced by factor 0.65 (0.60-0.77); N = 300 loci (80-2000); barrier B = 51 km (22-81) | Szymura and Barton 1986 and 1991 (Evolution 45:237) | [SEARCH, abstract-level]; Stryi (Ukraine) width 2.3 km from Yanchukov et al. 2006 [SEARCH] |
| Mus musculus musculus / domesticus, central Europe | autosomal multilocus 9.6 km; X-chromosome 4.6 km; barrier about 20 km | about 1 km/gen^1/2 (source of figure not seen) | s* about 0.06-0.09 autosomal, about 0.25 X-linked; N = 56-99 autosomal loci, about 380 X | Macholan et al. 2007 Evolution 61:746 | [SEARCH, snippets]; Danish zone: barrier about 20 km (14-28), 43-120 underdominant loci at few per cent [SEARCH] |
| Carrion/hooded crow | stated 20-50 km (LMU press release) or 50-150 km (Meise 1928 via Randler 2007) | no dispersal estimate found | no direct estimate; assortative mating the leading hypothesis; no known intrinsic postzygotic cost [SEARCH] | | [SEARCH] |
| Gryllus firmus / pennsylvanicus (field crickets), US Northeast | mosaic, not a cline; tracks soil type (sand vs loam) | none found | none found | Rand and Harrison 1989 | [SEARCH]; included as a counter-example: width is the wrong summary for a mosaic |
| Sunflowers (Helianthus annuus x petiolaris) | not searched | | | | [MEMORY only]: Rieseberg lab work on introgression; no width, dispersal, selection triple recalled |

Reading of the table: the strong cases are Podisma (independent sigma, the selection figure of 0.5% is the smallest value that fits, i.e. a lower bound reasoning, not a measurement) and Heliconius erato (independent selection, and independent dispersal but from another site). I found no case where the width, a mark-recapture sigma and a fitness measure on the same zone are all independent and then compared.

### Rough consistency check I did by hand (agent computation, not from a paper)
With w about sigma/sqrt(s) times a constant near 1 to 2.5 (constant depends on the selection model; [MEMORY]), the Costa Rica sigma of at least 0.3 km and s 0.17-0.23 give a width of roughly 1 to 2 km, versus the observed 8.5-10.2 km in Peru. That is a factor of 4 to 10 apart. Possible reasons are site differences, the "at least" in the 1986 figure, long-distance movement (Mallet 1990 itself suggests long-distance migration for melpomene), multilocus effects, or the formula failing. This was not worked through in any source I opened; treat as a flag to verify, not a finding.

### Reviews and tabulations
- McEntee, Burleigh, Singhal, "Dispersal predicts hybrid zone widths across animal diversity", American Naturalist 2020. Meta-analysis of 131 hybridizing pairs from over 150 studies; dispersal plus genetic distance explain about 40% of width variation, dispersal far more than genetic distance; dispersal and divergence act as lower bounds on width; in birds width rose with mtDNA distance, opposite to tension-zone expectation; reptiles fit best. Selection itself is not in the data: they use mtDNA distance as a proxy "since direct selection estimates are rarely available". [PAGE https://datadryad.org/dataset/doi:10.5061/dryad.nvx0k6dnr, 2026-11-11 for the dataset description; the "rarely available" and bird result from [SEARCH]; paper itself not opened because the bioRxiv fetch was rate-limited]
- Dryad record: files hybrid_zone_taxa.xlsx (164 KB) and hz_metaanalysis_code.zip (104 KB); licence not named on the page, which says only "licensed for reuse" with a terms-of-service link. [PAGE, 2026-11-11]
- A second preprint (Wang lab, 116 hybrid zones, selection against hybrids versus divergence) was mentioned in a search summary; not opened. [SEARCH]

### Do zones move, and toward what
- Tension-zone theory: zones move toward density troughs and barriers; Barton (1979) showed movement from density gradients or asymmetry of hybridization. [SEARCH] The Podisma cline "seems to follow, for the most part, a region of low population density" (Barton and Hewitt 1981 abstract). [ABSTRACT via SEARCH]
- Buggs 2007 (Heredity 99:301), "Empirical study of hybrid zone movement": 23 examples with observational evidence of movement, 16 more read from introgression patterns; later authors note few used genetic sampling over long periods. Table 1 was not seen, so direction per case is unknown. [SEARCH]
- Crow: a model fitted to the crow zone had epistasis move the zone toward dark alleles, then reverse about 1,200 generations after contact; and says zones can be caught in density troughs (Metzler et al. preprint). That is a simulation, not an observed movement. [SEARCH]
- Not found: a table of observed movement direction against an independent measure of which side is weaker.

### Criticisms of reading selection from width
- Single-locus formula in a multilocus setting; use likelihood profiles and care with confidence limits (Macholan et al. 2007). [SEARCH]
- Sampling design changes estimated width: dropping sites near centre raises it, dropping far sites lowers it (mouse zone work). [SEARCH]
- Drift: random drift on average broadens the expected cline while narrowing any one realised cline (a 2011 Genetics paper; authors not verified). [SEARCH]
- Environmental adaptation gives the same cline shape (Kruuk et al. 1999). [SEARCH]
- Mosaic zones (Gryllus) have no single width. [SEARCH]
- Dispersal is usually inferred rather than measured, so width cannot separate selection from dispersal. [Mallet 1990 abstract says exactly this about its own method: sigma from "collections, no field experiments"; PAGE PMC1203983]

## Tissue boundaries

Independent tension measures exist; relation to roughness is qualitative in what I could read.

- Drosophila wing disc A/P boundary (Landsberg et al. 2009, Current Biology 19:1950): laser ablation of single cell bonds; vertex separation initial velocity about 2.5 times higher along the boundary than inside either compartment; Rho-kinase inhibitor Y-27632 strongly reduced vertex displacement; vertex model: raised tension at the interface is enough to restore a straight boundary after divisions. [PAGE https://pmc.ncbi.nlm.nih.gov/articles/PMC3322502 (Umetsu and Dahmann review), 2026-11-11] The paper's own text could not be read.
- zipper (myosin heavy chain) mutants have irregular A/P boundaries (Landsberg) and irregular D/V boundaries (Major and Irvine). [same review, PAGE] The review gives no numeric roughness metric.
- Embryo parasegment boundaries (Monier et al. 2010, Nat Cell Biol 12:60): local myosin II inactivation (CALI, a laser method that inactivates, it is not a recoil measurement) lets dividing cells mix across the boundary; mitotic cells deform boundaries that re-straighten at cytokinesis. [PAGE review; abstract via SEARCH] No tension number from this paper reached me.
- Wing D/V boundary: roughness is dynamic and falls over development; simulated mechanisms (raised boundary tension, reduced proliferation near boundary, oriented division) compared (Aliee et al. 2012 Current Biology 22:967). [SEARCH, abstract level] Which mechanism wins was not confirmed.
- Abdomen: tension raised at A/P junctions during boundary formation by laser ablation, myosin II accumulates and is stabilised there (Wang, Michel, Bialas, Pierini, Dahmann, J Cell Sci 2023). [SEARCH, abstract level] The older "Michel" abdomen work cited by me in the query was not found under that name.
- Zebrafish hindbrain: EphA4 signalling raises myosin II phosphorylation and tension at segment borders, tension induces boundary markers through Taz (Cayuso et al. 2019/2020 eLife 49696); increasing tension (Mypt1 knockdown) restored rfng boundary expression in epha4 and ephrinb3 mutants; Calzolari et al. 2014 EMBO J: sorting sharpens borders, actomyosin barriers keep straight borders. [SEARCH, abstract level] Whether recoil was measured and how sharpness was scored: not seen (journal pages would not load).
- Xenopus ectoderm-mesoderm: Canty et al. 2017 Nat Commun 8:157: tension at heterotypic contacts about twice that at homotypic contacts; Eph/ephrin repulsion very effective at separation, adhesion and contractility differences much less so; simulations: high heterotypic tension drives segregation. [SEARCH, abstract level]
- Theory: Sussman group, Phys Rev Lett 120:058001 (2018) and Soft Matter 2024 (arXiv 2407.02760): in vertex and Voronoi models the tension from squeezing and the tension from boundary roughness do not agree; four-fold vertices suppress interface fluctuations ("topological sharpening"); short-wavelength suppression versus long-wavelength renormalised tension separated in the 2024 paper; Brownian-bridge comparison. [SEARCH, abstract level] This is directly relevant: in tissue models, roughness does not give the mechanically measured tension.
- Gap: I found no paper that plots boundary roughness against measured recoil across several tension levels. The nearest are on/off comparisons (mutant or drug versus control).

## Learned traditions

Nothing relates boundary width to an independently measured firmness of hold. What exists:
- Kenyon, Alcaide, Toews, Irwin 2017, J Evol Biol 30:81: Townsend's x black-throated green warbler zone; song cline narrower than genotype cline, read as cultural selection on song stronger than natural selection on genotype; playback: allopatric birds responded only to their local song. Widths not stated on the pages I opened. Dryad data: main data set 34 KB, playback 5.5 KB; licence not named, "licensed for reuse". [PAGE https://datadryad.org/dataset/doi:10.5061/dryad.m27k7, 2026-11-11; Irwin lab page]
- White-crowned sparrows: Baker and Thompson 1985 (dialect-border overlap zones narrow; cline theory gives 100-200 years since contact) [SEARCH]; a Tennessee dissertation compares observed contact-zone width with a neutral-diffusion prediction using natal dispersal borrowed from other subspecies [SEARCH]; Luo et al. 2024 PLoS ONE: song boundary and genetic boundary coincide at Monterey Bay, playback shows males discriminate by degree of divergence from local dialect [SEARCH]; older Condor paper: cultural transmission showed little erosion while gene flow went well beyond song boundary [SEARCH].
- Stability: Rufous-collared and Golden-crowned sparrow and Mourning Warbler boundaries stayed in place across 15-36 years while acoustic detail drifted inside dialects [SEARCH].
- Humpback song: song types spread eastward across the South Pacific over about 11 years, a new type replacing the old within a season; no sharp-boundary or width analysis found [SEARCH].
- No source found that measures learning fidelity directly and relates it to boundary width.

## Can a literature-only check be done

(a) Yes for a small, soft version, in the hybrid-zone body of work only. Cases with a published width and a mark-recapture sigma: Podisma (800 m, 207 m), Heliconius erato (about 10 km; sigma 0.3 km from Costa Rica), Bombina and mouse (sigma about 1 km/gen, origin of figure unverified). Cases with a published direct selection measure: Heliconius erato (transplant). Only the last one has a measure of "hold" that is not derived from width, so that is roughly one clean case plus three with partial independence. The check "narrower where hold is independently stronger, once mixing is accounted for" would need hold measured on at least 5 to 10 zones with sigma; the McEntee table (131 zones) has widths and dispersal but no direct selection, so it can test only the width-versus-dispersal half. Failure would look like: (i) widths predicted from independent sigma and independent s miss by a factor above about 3 (the Heliconius pair may already do so); (ii) among zones with similar sigma, width not decreasing as measured hybrid fitness loss increases; (iii) in the 131-zone table, width explained by dispersal alone with no further role for divergence (the bird result already runs opposite to expectation). Tissue boundaries: no tabulated roughness-versus-tension series found, so a literature-only check there is not possible; it would need figures read off papers.
(b) Noise or mixing: the hybrid-zone literature builds mixing into the formula (sigma), and shows what happens if mixing is unknown: sigma is usually inferred from the same clines, so selection and dispersal cannot be separated (Mallet 1990 stated this). Sampling design, drift and a mosaic habitat all move the width estimate. In tissues, models show the roughness reading and the mechanical reading of tension disagree (Sussman 2018). Systems at rest versus driven: Kruuk 1999 shows an environmentally driven cline looks the same as a hold-by-hybrid-disadvantage cline; zones can sit in density troughs and move, so a width at one date is not a rest value; the crow model has a zone moving and reversing. I found no paper that tests a width-to-hold relation in a driven (forced, non-equilibrium) system as such. [Statements from the search-level sources named above.]
(c) See next section.

## Open datasets (not downloaded)

- McEntee et al. 2020 hybrid-zone meta-analysis: Dryad doi:10.5061/dryad.nvx0k6dnr, xlsx 164 KB and code zip 104 KB; licence not stated on the page (reuse under Dryad terms; I could not confirm CC0). Code also said to be on GitHub. [PAGE, 2026-11-11]
- Kenyon et al. warbler song and genotype: Dryad doi:10.5061/dryad.m27k7, 65 KB total, licence not stated. [PAGE]
- Luo et al. 2024 white-crowned sparrow song and genetics: a Dryad record "Song and genetic divergence within a subspecies of white-crowned sparrow (Zonotrichia leucophrys nuttalli)", doi:10.5061/dryad.83bk3j9z1 appeared in search results; size and licence not opened. [SEARCH]
- Udzungwa Mountain bird cline data (HZAR) on a Dar es Salaam repository [SEARCH, not opened].
- Birdsong recordings (Xeno-canto, Macaulay Library) would allow new dialect-boundary work but need collection; licences vary per recording [MEMORY]. Not examined.
- No open tissue-boundary tension and roughness dataset located.

## Sources with read depth

- Mallet, McMillan, Jiggins? et al. 1990 Genetics, PMC1203983: [ABSTRACT] via fetch, 2026-11-11 (author list not verified; I recall Mallet, Barton, Lamas, Santisteban, Muedas, Eeley).
- Barton and Hewitt 1981 Evolution 35:1008: [ABSTRACT via SEARCH].
- Barton and Hewitt 1982 Heredity (Podisma dispersal), ista record 3669: [PAGE abstract, 2026-11-11].
- Mallet and Barton 1989 Evolution 43:421: [ABSTRACT via SEARCH].
- Mallet 1986 Oecologia 68:210: [SEARCH snippet]; PDF fetched but not readable.
- Szymura and Barton 1986, 1991: [ABSTRACT via SEARCH].
- Macholan et al. 2007 Evolution 61:746: [SEARCH snippet]; PDF fetched but unreadable.
- Kruuk et al. 1999: [ABSTRACT via SEARCH].
- McEntee et al. 2020: Dryad [PAGE]; paper [SEARCH summary only].
- Buggs 2007; Metzler et al. crow preprint; Engler et al. 2013: [SEARCH summaries].
- Landsberg 2009 / Umetsu and Dahmann 2010 review (PMC3322502): review [PAGE, summary by fetch tool]; Landsberg [SEARCH + review].
- Monier 2010; Aliee 2012; Cayuso 2019; Calzolari 2014; Canty 2017; Sussman 2018 and Yue 2024; Wang 2023: [SEARCH, abstract level].
- Kenyon 2017: Dryad and lab blog [PAGE]; paper [SEARCH].
- Baker and Thompson 1985; Luo 2024; Mourning Warbler; whale song: [SEARCH].

## Not checked

- Full texts of every paper above; all numbers rest on abstracts, snippets or a small model's summary of a page.
- Whether Mallet 1986's sigma is per generation or per lifetime, and whether Costa Rica is the site; whether any Peru mark-recapture exists.
- Source of the mouse dispersal figure (about 1 km); whether any mouse zone has mark-recapture sigma plus a fitness measure.
- Sunflower, Chorthippus, and other classic systems (not searched; Chorthippus parallelus and Engler 2013 appeared only as a title).
- Buggs 2007 Table 1 (which zones moved, which way).
- Whether Cayuso/Calzolari used laser recoil, and any roughness number against tension in any tissue paper.
- Licences of Luo 2024 data; repository terms beyond the Dryad statement.
- Any search results contained no instructions addressed to me.
