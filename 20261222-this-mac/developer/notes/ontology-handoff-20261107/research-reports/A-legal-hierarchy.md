# A. Legal and institutional hierarchies: cone or horn?

Agent-written, 2026-11-07. Read-only; no repo edited. "Verified live" = I read the page today. "From memory" = text not openable today (Kelsen is lending-only on archive.org).

## 1. The theorists

**Kelsen.** Yes, he describes the descent as progressive concretization and individualization. *Pure Theory of Law*, 2nd ed. (1960, Knight trans. 1967), Chapter V "The Dynamic Aspect of Law": §34 the basic norm; §35 "The Hierarchical Structure of the Legal Order" walks down constitution, statute and custom, ordinance, judicial decision as "individual norm", legal transaction, act of execution. The higher norm is a frame the lower act fills, so each step is both application and creation (from memory). *General Theory of Law and State* (1945), Part One, Ch. XI "The Hierarchy of the Norms", same descent; the law regulates its own creation (from memory; chapter title confirmed in a Taylor & Francis contents listing, verified live). No count of norms per level in either book.

**Merkl.** The ladder is his. Paulson, *Revus* 21 (2013), "Ce que nous apprend la Stufenbaulehre sur le concept de droit de Kelsen": first systematic statement in *Die Lehre von der Rechtskraft* (1923), fullest in "Prolegomena einer Theorie des rechtlichen Stufenbaues" (1931), adopted by Kelsen in 1924; the gradation runs "from the most general constitutional and legislative norms to the most concrete legal acts"; nothing on counts (verified live). Tusseau, *Analisi e diritto*, calls it "a genetic system of legal norms that proceed from one level of concretization to another" (search snippet only).

**Hart.** *The Concept of Law*, Ch. VI: the rule of recognition is the "ultimate rule"; its existence "is shown in the way in which particular rules are identified"; it "exists only as a complex, but normally concordant, practice of the courts" (pp. 101-110, verified live from an online mirror). One chain only (by-law, statutory order, statute, ultimate rule). No counts.

All three give the shape, none the width function.

## 2. United States, count per level

| Level | Instrument | Count | Source |
|---|---|---|---|
| 0 | Constitution | 1 | trivial |
| 1 | Federal laws 1789-2022 | 49,746 | Libgober, *Scientific Data* 11:16 (2024), abstract verified live; public and private mixed. US Code sections ~54,855 (Vaquill vendor count, verified live) |
| 2 | CFR binding restrictions, 2016 | ~1,080,000 | McLaughlin and Sherouse, Mercatus RegData, verified live. CFR pages 188,343 at end-2021 (CEI, verified live) |
| 2 flow | Final rules 2024 | 3,248 | CEI *Ten Thousand Commandments* 2025, verified live. FR pages 2024: 106,109 (CEI) vs 107,262 (GW Reg Studies), both live, they disagree |
| 2 guidance | Guidance documents 2008-2017 | >13,000 | Crews via CEI blog, verified live; advocacy count |
| 3 | Federal district filings FY2024 | 360,698 (+504,112 bankruptcy, 39,788 appeals) | AO US Courts, Judicial Business 2024, verified live |
| 3 | State court incoming cases 2024 | ~70 million | NCSC Court Statistics Project, verified live |
| 4 | Tax returns and forms FY2024 | 266.6 million | IRS Data Book FY2024, verified live. Payroll jobs Dec 2024: 158.9 million (BLS, verified live) |
| 5 | Noncash payments 2024 | 236.6 billion | Federal Reserve Payments Study top-line table, verified live |

Successive ratios, levels 0 to 5 (1; 49,746; 1.09M; 71M; 267M; 237B): about 50,000; 22; 65; 4; 900. Not constant, not declining. Log-linear fit: factor ~100 per level, R² 0.93 (my calculation). A power law in level index needs exponent ~9 (R² 0.88). A quadratic cone cannot span eleven orders of magnitude over one unit of y.

## 3. Catholic Church, briefly

| Level | Instrument | Count | Source |
|---|---|---|---|
| 0 | Petrine office | 1 | by construction |
| 1 | 1983 Code of Canon Law | 1,752 canons | vatican.va index, verified live (inferred from last canon number) |
| 2 | Ecclesiastical jurisdictions, 2023 | 3,041 | Vatican News on *Annuarium Statisticum* 2023, verified live |
| 3 | Priests, 2023 | 406,996 | same |
| 4 | Sacraments 2023 | ~31.8M (13.15M baptisms, 9.1M first communions, 7.7M confirmations, 1.85M marriages) | St. Louis Review on the 2023 Annuarium, verified live |
| 5 | Masses per year | ~10^8 | my estimate, 407k priests x ~300; no source |

Ratios: 1,752; 1.7; 134; 78; 4. Erratic again, geometric on average (factor ~40 per level, R² 0.95; power-law exponent 7.5).

## 4. Regulatory accumulation is a different question

RegData measures one level over time: CFR restrictions rose from about 400,000 (1970) to over 1,080,000 (2016) in roughly constant yearly increments (about 24,000/yr 1970-81, about 13,000/yr after 1996), so stepwise linear in time, not exponential (Mercatus, McLaughlin and Sherouse, verified live). That is dN/dt at one level; the cone question is N(y) at one moment. A level can grow linearly in time while the cross-section grows geometrically in depth.

## 5. Verdict

Horn rather than cone, weakly. Counts jump by orders of magnitude per level, far beyond any polynomial; the cone is ruled out on both hierarchies. Geometric growth fits the average, but single ratios swing from 2 to 50,000, so a constant lambda is not what we see either.

Main uncertainties:

1. Levels are discrete and their y-positions are my assignment; the fit depends on spacing I chose.
2. Top levels are stocks (one constitution, 50,000 statutes); bottom levels are yearly flows. Mixing them inflates the low counts.
3. Bottom counts scale with population (payments ~700 per person per year; sacraments ~0.02 per Catholic). That is scope, not depth. Per capita the US profile still spans nine orders of magnitude, so the horn survives normalization, but lambda changes.
4. "Represents the axiom" is loose: one tax return instantiates many statutes at once.
5. The theorists give no width function; this is empirical ground they did not enter.
