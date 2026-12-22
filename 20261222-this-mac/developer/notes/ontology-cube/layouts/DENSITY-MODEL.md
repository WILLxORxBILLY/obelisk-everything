# The density model: why clouds, and the rules behind `blm-density.json`

Agent-written 2026-11-07. Findings and stated rules, not rulings.

## Why a fact is a density, not a point

The three measures settled in `FORMAL-FOUNDATIONS-PASS-2.md` are each distributional. x is a necessity measure read off a possibility distribution over worlds. z is an information measure over the joint distribution of the bearers' states. y is a share of a fact's truth-conditions. A single point in the cube is at best the location parameter of each of those distributions, and it discards everything else: the spread of entrenchment across sub-populations, the bimodality of a divided public, the sharpness of an institutional fact against the diffuseness of a popular one. The evidence is itself distributional: in 2023 Pew had 84% of Democrats and 17% of Republicans supporting the movement. A dot at 51% is not a summary of that; it is a different and false claim, that the public holds the fact at a middling level. The faithful object is a density ρ_f over the cube, and a trajectory is the evolution of that density. The page draws each component of ρ_f by its level sets: a crosshair at the mean, the 1σ surface as three principal ellipses, the 2σ surface fainter, stroke opacity set by the component's weight, and the 1σ (x, z) marginal as a grey ellipse on the bottom face. The display steps between recorded slices and interpolates nothing. Shells are clipped to the cube and the clipping is left visible, since the cube is the whole space.

A fact that is institutionally fixed (a statute, a holiday) is a tight shell. A fact held by a divided population is two shells. That contrast is the content, and it was invisible before.

## Mixture form

Each fact at each time slice is a mixture of components, one per sub-population or stratum, with weight w (population share), mean m = (x, y, z) and spread s = (sx, sy, sz), Gaussian on each axis. Nothing is interpolated between slices: the record is discrete and the display steps from one recorded slice to the next. The rules below are written on [0, 1]; `make_density.py` converts to the page's centred frame, v′ = 2v − 1 and s′ = 2s, and declares the range.

## Rules used for the Black Lives Matter data (from `research/03-blm-evidence.md`)

- **R1, publicity.** z for a claim held by part of the public is the share holding it times a publicity factor standing in for common p-belief: 0.3 in 2013, 0.6 for 2014 to 2018, 0.95 at the June 2020 peak, 0.9 in September 2020, 0.8 in 2021, 0.7 in 2023, 0.65 in 2025. This is the head-count-with-publicity stopgap flagged in pass 2; an O-information estimate from elicited beliefs would replace it.
- **R2, partisan components.** Public claims are two components of equal weight, the Democratic-leaning and Republican-leaning halves of the adult public, with support shares from Pew by party where available (June 2020: 91 and 40; September 2020: 88 and 19; 2021: 85 and 22; 2023: 84 and 17; 2025: 84 and 22) and from the Civiqs shape before 2020. Before 2016 the two components nearly coincide, so the cloud is unimodal; after 2016 they separate, and the bimodality is the visible polarisation.
- **R3, y for the speech norm.** The norm's y is the status share: how much of "it is expected to say this" is held as a rule rather than as a report of behaviour. It rises to 0.88 for the Democratic-leaning half and 0.75 for the Republican-leaning half in June 2020, when institutions of every stripe were expected to utter it, and decays afterwards faster on the Republican side.
- **R4, spreads.** Public claims: s = (0.08, 0.05, 0.12). Speech norm: (0.08, 0.08, 0.12). State statutes: (0.10, 0.01, 0.06), spread across states in entrenchment, almost none in y. Federal statute: (0.03, 0.005, 0.03). The bearer: (0.05, 0.03, 0.10).
- **R5, the bearer.** BLM as a plural subject has two components after 2014: the founders and later the Foundation, a strict plural subject (high z as irreducibility, small weight), and the chapters and networked crowd (low z, large weight), whose weights shift toward the crowd through 2020. z here is irreducibility, never size.
- **R6, x.** Entrenchment by the severity of what would undo the fact: a federal statute passed unanimously in the Senate and observed for four years scores 0.70 rising to 0.82; state statutes in 25+ states about 0.6; a public claim's firmness peaks with the Chauvin verdict and the DOJ investigations (0.50 for the Democratic-leaning half in 2021) and falls with the federal rollback; the countermovement's firmness rises as it is written into statute and executive order (0.60 for the Republican-leaning half in 2025).

Every number is an estimate by these rules. What a measurement would require is in pass 2, §1 to §2.
