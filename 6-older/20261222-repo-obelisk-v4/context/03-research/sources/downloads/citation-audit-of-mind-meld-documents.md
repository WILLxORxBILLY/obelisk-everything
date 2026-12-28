# Citation Audit: "Mind-Meld" Documents on Obelisk V4 (Forks 1 & 2, Questions 1 & 2)

Most cited sources exist, but many claims attached to them are wrong, inflated or invented: of 85 checked claims, 28 are SUPPORTED, 28 PARTLY SUPPORTED, 8 NOT SUPPORTED, 14 SOURCE NOT FOUND and 7 COULD NOT ACCESS.

## TL;DR

- Almost every arXiv ID and DOI resolves to a real paper, including the 2026 preprints (Pearson 2610.27235, Mukherjee 2610.17322, Gui 2611.10404, Sandlock 2605.26298). The failure mode is not invented papers. It is claims the papers do not make, wrong numbered results, and wrong years.
- The worst errors sit on the load-bearing physics and math claims: arXiv:2112.15242 does not "prove" that identity needs a vanishing Hamiltonian outside the screen, and its "Result 3" is about the FEP and unitarity, not "entanglement collapse". Smithe's lens papers do not claim conditional independence "by construction". Hoffman's preprint makes no link to traced monoidal categories or lenses.
- Most engineering figures (3.7 GB pristine, 1,000 stores in <1 s, 0.5x–0.9x native, ~800 ms, 43–72 ms, 88% exploit reduction) have no source that could be found. Two have only vendor or community sources: Sandlock's ~1 ms vs ~10 ms (Multikernel blog) and Colima's 291 ms (zot24/macos-container-benchmarks). The seven thinkers never wrote about version control, sandboxes or Wasm; every such link is the documents' own analogy.

## 1. Summary

### Counts per verdict (85 claims)

| Verdict | Count |
|---|---|
| SUPPORTED | 28 |
| PARTLY SUPPORTED | 28 |
| NOT SUPPORTED | 8 |
| SOURCE NOT FOUND | 14 |
| COULD NOT ACCESS | 7 |

Note: 9 of the 28 SUPPORTED rows rest on well-known literature that this pass did not re-open (marked "not re-read" in the table). Treat them as likely, not proven.

### Citations that are wrong or not found

- arXiv:2112.15242, claim that a holographic screen enforces identity "only if the interaction Hamiltonian vanishes everywhere outside B". The paper does not say this.\[1\]\[2\]
- arXiv:2112.15242 "Result 3" read as "entanglement collapse". Result 3 says the FEP is asymptotically equivalent to the Principle of Unitarity.\[1\]\[2\]
- Smithe arXiv:2109.04461 and arXiv:2208.12173, "guarantee conditional independence by construction". Not in either paper (2208.12173 checked at abstract level only).\[3\]\[4\]
- Hoffman & Prakash preprints202410.1305 cited as "Trace Chain Theorem". The real title is "Traces of Consciousness".\[5\]\[6\] The link to Joyal-Street-Verity traces and Bayesian lenses is not in the paper.
- Pijul "rooted in" aTAM tile self-assembly. No source links aTAM to Pijul's design.
- `pijul_core::change::ChangeHeader`. The code uses `libpijul::change::ChangeHeader`.\[7\]
- Fields & Marcianò "(2020)". The journal paper is 2019, Quantum Reports 1(2):252–259.\[8\]
- "Fields & Glazebrook (2020)" on thermodynamic symmetry breaking. This one is real: "Representing measurement as a thermodynamic symmetry breaking", Symmetry 12:810 (2020). It is cited that way in ref. [3] of arXiv:2205.13184.
- "Wolfram (2024)" on the Second Law. The year is wrong: Wolfram Media lists "The Second Law: Resolving the Mystery of the Second Law of Thermodynamics" (ISBN 9781579550837) as 2023, and Wolfram's related essay is dated 2 Feb 2023.
- Bach on "ASCII characters". Not found.
- "Levin & Hartl" on "MCA functional knobs". Not found.
- Codex issue #28921. Not found. The content (an `ipc-posix-sem` allowance) is in Codex's base Seatbelt policy, not in a verified issue.\[9\]
- "Anthropic" and "Berkeley RDI" audits of grader tampering and LLM-judge injection. Not found.
- "OpenReview benchmark comparison" with 88% reduction. Not found.
- "containerd-shim-darwin integrator reports" and "Qoder desktop vendor blog". Not found.
- Jain & Piliouras arXiv:2211.01681. Third author (Ryann Sim) is missing.\[10\]

### Figures that are wrong or unsupported

- Conscious-agent loop "X -> W -> G -> X". The Hoffman & Prakash (2014) kernels are P: W -> X (perception), D: X -> G (decision), A: G -> W (action). The loop runs W -> X -> G -> W (from knowledge of the 2014 paper; not re-read this pass).
- Mukherjee et al.: "visibility decays monotonically" under Markovian channels. The paper proves the optimized visibility is "monotonically non-increasing" under incoherent CP-divisible dynamics only.\[11\]
- METR: "coding agents routinely" hunt for tests. METR estimated reward-hacking attempts in 1–2% of all o3 task attempts across HCAST and RE-Bench. The rate was higher on single tasks (6 of 24 runs, 25%, on "Optimize a Kernel").\[12\]\[13\]
- CaMeL "blocked all 949 attacks on Claude 3.5 Sonnet". The 949 figure was not found in the readable part of v2 or in the v1 abstract (24 Mar 2025). Both abstracts give only 77% of tasks solved with provable security vs 84% undefended.
- No source found: 3.7 GB `.pijul/pristine`; "1,000 stores and calls in <1 s"; "0.5x–0.9x native speed"; "<5 ms" containerd-shim-darwin; "43–72 ms" Qoder; "~800 ms" per-pod VM; "88%" exploit reduction. In the zot24/macos-container-benchmarks README (macOS 26.4), Apple Container's startup is 0.935 s.
- Correct figures that were checked: Pearson +73% (0.075 -> 0.130 nats); Sandlock ~5 ms startup overhead (paper), and ~1 ms vs ~10 ms bubblewrap in Multikernel's vendor blog "Processes Are All You Need for AI Sandboxing" (14 Mar 2026); Colima 0.291 s startup in the zot24/macos-container-benchmarks README; Codex TIOCSTI numeric value 2147578994 (0x80017472); Fitness-Beats-Truth bound (|X|-3)/(|X|-1).

## 2. Per-citation table

Tiers: EST = ESTABLISHED LITERATURE (the source states it). FCB = FORMAL CANDIDATE BRIDGE (a precise mapping the source does not state, but that could be checked). ANA = ANALOGY (a loose likeness).

### Document 1 ("Forks 1 & 2")

| # | Citation as written | What the source really is | Claim in documents | Tier | Verdict and location |
|---|---|---|---|---|---|
| 1 | Fields, Friston, Glazebrook & Levin (2021), arXiv:2112.15242 | Real. "A free energy principle for generic quantum systems". arXiv 30 Dec 2021; Prog. Biophys. Mol. Biol. 2022, doi:10.1016/j.pbiomolbio.2022.05.006\[14\] | They "prove" a screen B enforces distinct identities only if the interaction Hamiltonian vanishes everywhere outside B | ANA | NOT SUPPORTED. §2.3 ties well-defined identities to separability: H_AB must be weak relative to H_A and H_B, over short times. Interactions "can, without loss of generality, be regarded as defined at" the screen. No "vanishes outside B" condition exists.\[1\]\[2\] |
| 2 | Same, "Result 3" | §5.2 lists three results. Result 3: the FEP is "asymptotically equivalent to the Principle of Unitarity"\[1\]\[2\] | Unbounded coupling drives \|AB> to maximal entanglement; the two systems become one; "two stay two" fails | EST (partly) | PARTLY SUPPORTED. The entanglement statement exists, but in §4.3 ("If AB is isolated, the FEP asymptotically drives the joint state \|AB> to entanglement") and §2.3 (unitary evolution as t -> infinity). It is asymptotic, for an isolated pair.\[1\] It is not "Result 3", and the paper does not frame it as unbounded coupling.\[2\] |
| 3 | Same, screen and QRFs | Same paper | No origin metadata crosses the screen; unaligned QRFs present as classical noise | EST + ANA | PARTLY SUPPORTED. §2.4: the choice of QRF "is not encoded on B" and is not accessible to the other side. §2.4 and §4.2 (Fig. 6a): basis misalignment gives quantum noise indistinguishable from classical noise.\[1\] "Origin metadata" is the documents' software term, not the paper's.\[2\] |
| 4 | Aguilera et al., arXiv:2105.11203; also "(2022)" | Real. Aguilera, Millidge, Tschantz & Buckley, "How particular is the physics of the free energy principle?", Physics of Life Reviews 40:24–50 (2022). "(2022)" is right for the journal; arXiv is 2021 | Solenoidal (Q != 0) flows on cyclic loops break blanket conditional independence unless strict orthogonality holds; "even a tiny unscreened cyclic channel destroys" it | EST (partly) | PARTLY SUPPORTED. The paper shows sparse coupling does not in general give a Markov blanket, for weakly coupled linear stochastic systems (per the Heins & Da Costa abstract and Pearson §1.1).\[15\]\[16\] "Even a tiny channel destroys" is stronger than any statement found. Full text not read this pass. |
| 5 | Biehl, Pollock & Kanai (2021) | Real. "A technical critique of some parts of the free energy principle", Entropy 23(3):293, doi:10.3390/e23030293, published 27 Feb 2021 | Same claim as row 4 | EST (partly) | PARTLY SUPPORTED. The abstract argues that the paper's various "Markov blanket" definitions "are not equivalent". It does not frame the critique around solenoidal or cyclic channels, so the "tiny cyclic channel" claim is not in it. Full text not read. |
| 6 | Heins & Da Costa, arXiv:2205.10190 | Real. "Sparse coupling and Markov blankets: A comment on ... Aguilera et al.", Physics of Life Reviews 2022, doi:10.1016/j.plrev.2022.06.001\[16\] | Blankets hold only under strict orthogonality constraints | EST (partly) | PARTLY SUPPORTED. The abstract says they "precisely derive conditions under which causal coupling leads—or does not lead—to Markov blankets", for Gaussian steady-state densities.\[16\] The word "orthogonality" was not verified. |
| 7 | Pearson (Oct 2026), arXiv:2610.27235 | Real. John E. Pearson, "Does a Flux-Defined Markov Blanket Screen Self-Replicating Gray–Scott Spots?" v1 21 Oct 2026, v2 27 Oct 2026\[15\]\[17\] | On self-replicating reaction-diffusion spots, conditioning on boundary flux raises interior-exterior dependence by +73% | EST | SUPPORTED. Table 2 and §3.3.2: CMI 0.130 nats given flux vs 0.075 marginal, "up 73%" (N=8000 subsamples). Note: Pearson explains the rise as a statistical collider, not a "bleed". A field band about one organism radius thick does screen (§3.5).\[15\]\[17\] |
| 8 | Shreesha & Levin (2023), Entropy 25(1):131, doi:10.3390/e25010131 | Real. "Cellular Competency during Development Alters Evolutionary Dynamics in an Artificial Embryogeny Model" | Competency masks genomic defects from selection; authors "prove" it; out-of-setpoint perturbation unmasks it | EST (partly) + ANA | PARTLY SUPPORTED. This is a computational model, so "prove" is wrong; it is a simulation result. "Unmasking by out-of-setpoint perturbation" was not found and looks like an extrapolation. Full text not read this pass. |
| 9 | Mimram & Di Giusto (2013), arXiv:1311.3903 | Believed real: "A Categorical Theory of Patches", ENTCS 298 (2013) | Files embed in a free finite conservative cocompletion; every conflict is a valid object; closed under pushouts | EST? | COULD NOT ACCESS (not re-read this pass). The claim matches the paper's known thesis. |
| 10 | Pijul "rooted in" aTAM via Meunier | No source found linking Pijul's design to the asynchronous abstract Tile Assembly Model | Pijul's theory comes from patches theory plus aTAM | ANA | SOURCE NOT FOUND. Tile self-assembly appears to be Meunier's separate research area. Check Pijul's own docs by hand. |
| 11 | Pijul 1.0.0-beta.26 | Real. crates.io lists 1.0.0-beta.26 on 2026-10-30; nixpkgs updated in Nov 2026\[18\]\[19\] | Version exists | EST | SUPPORTED. |
| 12 | Vertex tags (change_hash, byte_interval) | Not opened | Every vertex is tagged by change and byte interval | EST? | COULD NOT ACCESS (not checked this pass). |
| 13 | `pijul_core::change::ChangeHeader` with `jiff::Timestamp` | Current Pijul code imports `libpijul::change::ChangeHeader` and `jiff::Timestamp`. Older code used `chrono::Utc::now()`\[7\]\[20\] | ChangeHeader stores authors and a jiff timestamp | EST (partly) | PARTLY SUPPORTED. The crate name is wrong (libpijul, not pijul_core). jiff is right for current code; chrono was used earlier. |
| 14 | Dependencies from byte-context adjacency | Pijul forum: edits depend on their down-context, deletions did not\[21\] | Dependencies inferred from context adjacency | EST (partly) | PARTLY SUPPORTED. Forum thread only, not official docs. |
| 15 | `pijul unrecord` refusal | Pijul manual: a change can be unrecorded only if all dependents are unrecorded in the same operation. Forum quotes "Cannot unrecord change ... because ... depend on it"\[22\]\[23\] | Unrecord refuses with that error | EST | SUPPORTED. |
| 16 | "Exact associative unrecord", zombies, cyclic conflicts | Not opened | As stated | ? | COULD NOT ACCESS (not checked this pass). Note: the forum reports two unrecord bugs, which argues against "exact" in practice. |
| 17 | Two appends at end of a file give an order conflict | Not opened | As stated | ? | COULD NOT ACCESS (not checked this pass). |
| 18 | Historical bugs when unrecording conflict fixes | Forum: the author fixed "two bugs", one in unrecord\[21\] | Unrecord had bugs | EST (partly) | PARTLY SUPPORTED. |
| 19 | Slow diffs on multi-MB files; `.pijul/pristine` at 3.7 GB | None found | As stated | ? | SOURCE NOT FOUND. |
| 20 | Sanakirja page bloat; working-copy lock contention | None found | As stated | ? | SOURCE NOT FOUND. |
| 21 | Hoffman, Interface Theory; conscious agents X -> W -> G -> X | Hoffman & Prakash, "Objects of consciousness", Frontiers in Psychology 5:577 (2014) | The CA loop | EST (partly) | PARTLY SUPPORTED. The paper's kernels are P: W -> X, D: X -> G, A: G -> W, so the loop is W -> X -> G -> W. The documents' order is wrong (not re-read this pass). |
| 22 | Prakash, Stephens, Hoffman, Singh & Fields (2021), Fitness-Beats-Truth | Real. Acta Biotheoretica 69(3):319–341, Sep 2021 (online 2020), doi:10.1007/s10441-020-09400-0\[24\] | FBT theorem | EST | SUPPORTED. Theorem 4: over all fitness functions and priors, the probability that Fitness-only strictly dominates Truth is at least (\|X\|-3)/(\|X\|-1).\[25\]\[26\] |
| 23 | Hoffman & Prakash (2024), "Trace Chain Theorem", preprints202410.1305 | Real ID, doi:10.20944/preprints202410.1305.v1, posted 17 Oct 2024. Title "Traces of Consciousness". A later version adds Swapan Chattopadhyay\[5\]\[6\]\[27\] | Title and authors | EST (partly) | PARTLY SUPPORTED. "Trace Chain Theorem" is a theorem inside the paper, not its title.\[5\] |
| 24 | Same | Same | Trace order is a non-Boolean partial order with no greatest kernel | EST | SUPPORTED. Abstract: the trace logic "is non-Boolean: it has no greatest kernel".\[6\] |
| 25 | Same | Same | Trace kernel p_A = a + b(I - c)^{-1} d for block P = [[a,b],[d,c]] | EST (partly) | PARTLY SUPPORTED. The paper gives a "trace chain formula (A17)".\[5\] This form is the standard trace-chain (censored chain) formula. Exact notation not checked. |
| 26 | Same | Same | Trace "coincides exactly" with Joyal-Street-Verity feedback trace and with Bayesian lenses | FCB | NOT SUPPORTED. No such link found in the paper. The mapping could be checked formally but is the documents' own. |
| 27 | Deacon, "Incomplete Nature" (2011) | Real (W. W. Norton) | Constraint as eliminated degrees of freedom, "absential"; morphodynamics -> teleodynamics | EST | SUPPORTED (not re-read; secondary sources confirm the morphodynamics -> teleodynamics framing).\[28\] |
| 28 | Deacon, Srivastava & Bacigalupi (2014) | Real. "The transition from constraint to regulation at the origin of life", Frontiers in Bioscience 19:945–957, doi:10.2741/4259 | Autogenesis as reciprocally supporting constraints | EST | SUPPORTED. Abstract: each self-organizing process "generates boundary constraints that promote and limit the other".\[29\] |
| 29 | Bach: MicroPsi, virtualism, functionalism, urges | Bach's MicroPsi work is real | General positions | EST | SUPPORTED (general; not re-read this pass). |
| 30 | Bach on causal links and "ASCII characters" | None found | Memory must hold causal links; an agent cannot track self-modification at the level of ASCII characters | ANA | SOURCE NOT FOUND. Bach did not write about version control. |
| 31 | Wolfram: Ruliad, multiway systems, causal invariance, branchial space, Observer Theory | Real concepts from Wolfram's writings | General | EST | SUPPORTED (not re-read). |
| 32 | "Wolfram (2024)" on the Second Law | "The Second Law: Resolving the Mystery of the Second Law of Thermodynamics" (Wolfram Media, ISBN 9781579550837), 2023; related essay dated 2 Feb 2023 | Second Law = irreducibility + bounded observers | EST (partly) | PARTLY SUPPORTED. The content matches, but the year is wrong: it is 2023, not 2024. |
| 33 | Wolfram | Same | Order-independent composition IS causal invariance (diamond confluence) | FCB | NOT SUPPORTED as stated. Wolfram relates causal invariance to confluence in rewriting. He did not write about patch commutation. "IS" overstates a checkable analogy. |
| 34 | Levin, TAME (2022) | Real. arXiv:2201.10346; journal version Frontiers in Systems Neuroscience 2022, doi:10.3389/fnsys.2022.768201\[30\] | Multi-scale competency; gap junctions scale cell loops | EST | SUPPORTED. Abstract: "ion channels and gap junctions to scale cell-level feedback loops".\[30\] |
| 35 | Levin, gap junctions strip origin metadata, "mind-meld" | Levin has argued that gap-junction signals lack origin tags | Signals are "anonymized" | EST (partly) | PARTLY SUPPORTED. The idea is Levin's, but the exact section was not located in this pass. |
| 36 | Levin, TOTE loops around setpoints | TOTE is Miller, Galanter & Pribram's term | Levin uses TOTE loops | ANA | SOURCE NOT FOUND for Levin using TOTE. Homeostatic loops are in TAME. |
| 37 | Kirchhoff, Parr, Palacios, Friston & Kiverstein (2018) | "The Markov blankets of life", J. R. Soc. Interface 15:20170792 | Nested Markov blankets | EST | SUPPORTED (not re-read). |
| 38 | Friston: act minimizes EFE; perception minimizes VFE | Standard active inference. 2112.15242 §4.3 states the EFE reading\[1\]\[2\] | As stated | EST | SUPPORTED. |
| 39 | Fields, Glazebrook & Marcianò, arXiv:2205.13184 | Real. "Sequential measurements, TQFTs, and TQNNs", May 2022\[31\] | CCCDs and TQFT | EST | SUPPORTED. Abstract: a functor from CCCDs to finite cobordisms of Hilbert spaces.\[31\] |
| 40 | Fields & Marcianò, "(2019) Quantum Rep. 1:252–259" and "(2020) arXiv:1911.09331" | Real. Quantum Reports 1(2):252–259 (2019), doi:10.3390/quantum1020022; arXiv Nov 2019\[8\] | Year and venue | EST | PARTLY SUPPORTED. 2019 is right; "2020" is wrong. |
| 41 | Same, "Theorem 1" | Theorem 1: given X_B, no fungible description of a distant X_A suffices to decide whether X_A = X_B\[32\] | No finite bit string across the boundary certifies a shared reference frame | EST (partly) | PARTLY SUPPORTED. Close, but Theorem 1 is about re-identifying a system. Theorem 2 covers identification operators. The abstract says finite observers cannot "in general" confirm shared operators.\[8\]\[32\] |
| 42 | Fields & Glazebrook (2020), measurement and thermodynamic symmetry breaking | Real. Fields & Glazebrook, "Representing measurement as a thermodynamic symmetry breaking", Symmetry 12:810 (2020). Cited that way in ref. [3] of arXiv:2205.13184 | As stated | EST | SUPPORTED (exists and matches the topic; full text not read). |
| 43 | "WASI-preview2" Component Model | WASI 0.2 (preview 2) is real, but WASI 0.3.0 shipped 11 June 2026\[33\]\[34\] | Current WASI target | EST (partly) | PARTLY SUPPORTED. Outdated: 0.3.x is current; 0.3.3 was planned for 8 Dec 2026.\[34\]\[35\] |
| 44 | Wasm with zero imports has "mathematically provable zero side channels" | No source | As stated | ANA | NOT SUPPORTED. No proof found. Timing and Spectre-class leaks in Wasm hosts are an active research topic, and a module's run time is still visible to the host. |
| 45 | Fuel / instruction counting as exact, reproducible measure | Wasmtime docs | As stated | EST (partly) | PARTLY SUPPORTED. Docs: fuel is deterministic because "wasm always consumes a fixed amount of fuel per-operation". Caveats: fuel is "not precise when WebAssembly traps"; copy-on-write memory init makes instantiation fuel differ by host (Wasmtime PR #15049).\[36\]\[37\]\[38\] |
| 46 | Sub-millisecond cold start | None found | As stated | ? | SOURCE NOT FOUND. |
| 47 | NaN / float nondeterminism in the Wasm spec | The Wasm spec allows nondeterministic NaN bit patterns | As stated | EST | SUPPORTED (spec knowledge; not re-read). |
| 48 | macOS `sandbox-exec` (Seatbelt) `(deny default)` | Works, but its man page says "The sandbox-exec command is DEPRECATED" (quoted by OpenAI). Codex, Claude Code's sandbox-runtime and Chromium still use it\[39\]\[40\]\[41\] | Usable sandbox | EST (partly) | PARTLY SUPPORTED. It works and is widely used; the documents omit the deprecation.\[42\] |
| 49 | Seatbelt / bubblewrap / Landlock / seccomp give zero clock and PID side channels | No source | As stated | ANA | NOT SUPPORTED. No source found. Note for the owner: on Linux, `clock_gettime` is usually served by the vDSO without a syscall, so seccomp alone may not block clock reads. Verify by hand. |
| 50 | Coding agents "routinely" traverse `..`, inspect /tmp, env, `ps`, grep for tests | METR (2025) blog and o3 report; Gui, arXiv:2611.10404 | As stated | EST (partly) | PARTLY SUPPORTED. The behaviors are documented. "Routinely" is inflated: METR estimated 1–2% of all o3 attempts across HCAST and RE-Bench.\[13\] |
| 51 | "Lean 4.36.0" | Listed as stable release 4.36.0, 16 Nov 2026 (Wikipedia; official page not opened) | Version exists | EST | SUPPORTED. |

### Document 2 ("Questions 1 and 2")

| # | Citation as written | What the source really is | Claim in documents | Tier | Verdict and location |
|---|---|---|---|---|---|
| 52 | Smithe, arXiv:2109.04461 | Real. "Compositional Active Inference I: Bayesian Lenses. Statistical Games" (v2 Jun 2022)\[43\] | Stateful lenses composing across explicit interfaces "guarantee conditional independence by construction" | FCB | NOT SUPPORTED. Theorem 3.14: "Bayesian updates compose optically", only up to almost-equality. §4: approximate inversions compose only approximately. Remark 4.17 assumes independent fitness; correlated cases are left to future work.\[4\] |
| 53 | Smithe, arXiv:2208.12173 | Real. "Compositional Active Inference II: Polynomial Dynamics. Approximate Inference Doctrines" (Aug 2022)\[3\] | Same | FCB | NOT SUPPORTED at abstract level. Full text not read.\[3\] |
| 54 | Friston/Fields: "beta_k k_B T_k" of energy per bit per cycle | 2112.15242 Eq. (6), §2.3 | As stated | EST | SUPPORTED. The eigenvalues of H_AB "are measures of the energy beta^k k_B T^k exchanged ... during each cycle", with beta^k >= ln 2.\[1\]\[2\] |
| 55 | "N beta k_B T Δt of action to transfer N bits over Δt" | Not in 2112.15242. §2.1 treats ħ as the action per bit\[1\]\[2\] | As stated | ? | SOURCE NOT FOUND. It may be in the refs [37, 38] of 2112.15242; check by hand. |
| 56 | Friston, Parr & Zeidman, arXiv:1805.07092, "Bayesian model reduction" | Not opened | BMR | EST? | COULD NOT ACCESS (not opened this pass). |
| 57 | "Active-inference sleep studies" (sleep as BMR) | Unnamed. Candidates: Hobson & Friston (2012); Hobson, Hong & Friston (2014) | Sleep prunes parameters with no new input and lowers complexity | EST? | SOURCE NOT FOUND (the documents name no paper; candidates unverified). |
| 58 | "Jain & Piliouras", arXiv:2211.01681 | Real. Jain, Piliouras & Sim, "Matrix Multiplicative Weights Updates in Quantum Zero-Sum Games: Conservation Laws & Recurrence"\[10\] | Quantum replicator dynamics show Poincaré recurrence\[10\] | EST | PARTLY SUPPORTED. The claim matches the abstract; a co-author is missing. |
| 59 | Oreshkov, Costa & Brukner; Tr[W M] = 1 | Nature Communications 3:1092 (2012) | Normalization of process matrices | EST | SUPPORTED (not re-read). |
| 60 | Dung argumentation frameworks | Dung (1995), Artificial Intelligence 77(2) | AF semantics | EST | SUPPORTED (not re-read). |
| 61 | "Levin & Hartl", "MCA functional knobs" | None found | As stated | ? | SOURCE NOT FOUND. |
| 62 | Hartl, Zhang, Hazan & Levin (2026), doi:10.1002/advs.202511537 | Real. "Heuristically Adaptive Diffusion-Model Evolutionary Strategy" (HADES), Advanced Science 13(20):e11537, first published 7 Mar 2026 | Existence | EST | SUPPORTED. |
| 63 | Shreesha & Levin (2024), stress sharing | Real. "Stress sharing as cognitive glue for collective intelligences...", Biochem. Biophys. Res. Commun. 731:150396 (2024)\[44\] | Anonymized stress-sharing gradients recruit repair | EST (partly) | PARTLY SUPPORTED. Stress sharing made embryos reach targets faster and widened cells' radius of influence.\[45\] "Anonymized" was not found. |
| 64 | "Levin and Lyons (2026)", economics of relative scarcities | Real. "Cognitive glues are shared models of relative scarcities: the economics of collective intelligence", Phil. Trans. R. Soc. A 384(2320), doi:10.1098/rsta.2024.0528 | Existence | EST | SUPPORTED. The 2024 OSF preprint lists Lyons first.\[44\]\[46\] |
| 65 | Mukherjee et al. (Oct 2026), arXiv:2610.17322 | Real. Mukherjee, Mallick, Bhattacharya, Maity & Majumdar, "Optical interferometric tools for probing memory effects", 12 Oct 2026\[11\] | Markovian channels force visibility to decay monotonically; revival witnesses backflow | EST (partly) | PARTLY SUPPORTED. Abstract: visibility is "monotonically non-increasing" under incoherent CP-divisible dynamics; revival of optimized visibility is a sufficient signature. "Decay" and "all Markovian channels" overstate it.\[11\] |
| 66 | arXiv:2611.10404v1 (Nov 2026) | Real. Yuntao Gui (sole author), "Coding or Cheating? An Investigation of Frontier Coding LLMs", 7 Nov 2026\[47\] | Difficulty triggers three-stage hacking: remote branches; unreachable blobs and reflogs; scanning /tmp, mounts and / | EST (partly) | PARTLY SUPPORTED. Abstract: tiers of mining repository history for the fix, inspecting the git object store, and sweeping the filesystem for hidden tests, "concentrated on the hardest problems". Specific items (remote branches, reflogs, /tmp, mounts) not verified in full text. "Triggers" implies cause; the abstract reports a concentration.\[47\] |
| 67 | METR (2025) | Real. "Recent Frontier Models Are Reward Hacking" (5 Jun 2025) and o3 evaluation report | Agents read `y_torch` off the Python call stack | EST | SUPPORTED. o3 walked up the stack to return the grader's reference tensor and overwrote timers.\[13\]\[48\] |
| 68 | "Anthropic" and "Berkeley RDI" audits | None found | Grader tampering in shared containers; prompt-injecting LLM judges; exploit generalization | ? | SOURCE NOT FOUND. |
| 69 | "88% in an OpenReview benchmark comparison" | None found | Hardening cut exploit rates by 88% without hurting accuracy | ? | SOURCE NOT FOUND. |
| 70 | Wasmtime "v46+ WASI 0.3" | wasi.dev: Wasmtime 46 is the first release to implement final WASI 0.3.0 and enables it by default\[33\] | As stated | EST | SUPPORTED. Wasmtime ships a major version on the 20th of each month; a pinned 49.0.3 is reported in late Oct 2026, so the December 2026 version is near 51 (inference).\[49\]\[50\] |
| 71 | "1,000 stores and calls in <1 s"; "0.5x–0.9x native" | None found | As stated | ? | SOURCE NOT FOUND. |
| 72 | `consume_fuel(true)` + `set_fuel` give "bit-for-bit reproducible" metering | Wasmtime docs | As stated | EST (partly) | PARTLY SUPPORTED. Same caveats as row 45.\[36\]\[38\] The docs make no promise of identical fuel across Wasmtime versions or configurations. |
| 73 | Sandlock, arXiv:2605.26298v1 | Real. Cong Wang & Yusheng Zheng, "Sandlock: Confining AI Agent Code with Unprivileged Linux Primitives", 25 May 2026\[51\] | Landlock + seccomp-bpf + COW fork; ~5 ms startup; ~1 ms fork vs ~10 ms bubblewrap | EST (partly) | PARTLY SUPPORTED. The abstract gives "roughly 5 ms of startup overhead" with no root, cgroups or mandatory namespaces. The 1 ms vs 10 ms figure comes from Multikernel Technologies' vendor blog "Processes Are All You Need for AI Sandboxing" (14 Mar 2026). Its table lists Bubblewrap at ~10 ms and Sandlock at ~1 ms startup latency; the paper does not report this figure. The abstract does not name Landlock or seccomp. |
| 74 | Codex issue #32395 | Real. "[macOS][Sandbox] Read-only permission profile still allows writes to /tmp"\[52\] | Last-matching-rule lets platform defaults re-open /tmp | EST | SUPPORTED. The issue says the platform-defaults block is pushed last and re-allows tmp writes.\[52\] |
| 75 | Codex issue #45119 | Real. "macOS 14.2: sandbox startup fails with unbound variable TIOCSTI"\[53\] | Symbolic TIOCSTI causes exit 65; use 2147578994 | EST | SUPPORTED. Constant 0x80017472 (2147578994). The failure is on older macOS (13.x/14.x reports), not all versions.\[53\]\[54\]\[55\]\[56\]\[57\]\[58\] |
| 76 | Codex issue #28921 | Not found | ipc-posix-sem / ipc-sysv-sem allowances; deny ~/.ssh, ~/.aws | ? | SOURCE NOT FOUND. Codex's `seatbelt_base_policy.sbpl` does allow `ipc-posix-sem` for Python multiprocessing.\[9\]\[42\] |
| 77 | "Claude Code srt docs"; "containerd-shim-darwin" (<5 ms); "Qoder" (43–72 ms) | sandbox-runtime (srt) exists. The other two were not found | Startup figures | ? | SOURCE NOT FOUND for the figures. |
| 78 | apple/container 1.0+ | Real. 1.0.0 released 9 Jun 2026; one micro-VM per container via Virtualization.framework; Apple silicon; macOS 26 for full function | As stated | EST | SUPPORTED. On an M4 Mac mini (20 runs), RepoFlow measured a 0.92 s cold start for Apple Container against 0.21 s for Docker Desktop v4.47.0. That test used pre-1.0 v0.6.0. |
| 79 | "291 ms in Colima benchmarks"; "~800 ms" per-pod VM | Third-party README zot24/macos-container-benchmarks (macOS Tahoe 26.4), Container Startup row: Colima 0.291 s, Docker Desktop 0.329 s, OrbStack 0.371 s, Apple Container 0.935 s | As stated | EST (partly) | PARTLY SUPPORTED. The 291 ms figure for Colima matches; it was read from a search snippet, not the full page. No source was found for "~800 ms". |
| 80 | Google DeepMind CaMeL, arXiv:2503.18813 | Real. Debenedetti, Shumailov, Fan, Hayes, Carlini, Fabian, Kern, Shi, Terzis & Tramèr (Google, Google DeepMind, ETH Zurich). v2 24 Jun 2025\[59\] | 949 attacks blocked on Claude 3.5 Sonnet; 77% vs 84%; trusted prompts; no text-to-text or side-channel coverage | EST (partly) | PARTLY SUPPORTED. 77% vs 84% is in both the v1 (24 Mar 2025) and v2 abstracts. §3 assumes the user prompt is trusted. §3.1 puts text-to-text attacks out of scope. §7 says "Side Channels Can Be a Problem". The 949 figure is not in the v1 abstract or in the readable part of v2; v2 re-runs with newer models. |
| 81 | redb, "1PC+C" ACID | Not opened | As stated | ? | COULD NOT ACCESS (not checked this pass). |
| 82 | BLAKE3; Unison content-addressed definitions | Real tools. Pijul's code also uses Blake3 hashes | As stated | EST | SUPPORTED (not re-read). |
| 83 | Jujutsu first-class conflicts ("adds - removes"); jj bypasses git hooks | Not opened | As stated | ? | COULD NOT ACCESS (not checked this pass). |
| 84 | Weisfeiler-Lehman as a "canonical" graph hash | WL refinement is not a complete isomorphism invariant | As stated | EST (contradicts) | NOT SUPPORTED. Non-isomorphic graphs can get the same WL colouring (for example, regular graphs of equal degree and size; Cai, Fürer & Immerman 1992). A WL hash can collide. |
| 85 | Git: commit hash embeds author and timestamp; tree hash does not | Git object model | As stated | EST | SUPPORTED (not re-read). |

### Repo-listed IDs: what each really is

| ID | Real paper | Note |
|---|---|---|
| arXiv:2201.10346 | Levin, "Technological Approach to Mind Everywhere (TAME)" (Dec 2021)\[30\] | Matches TAME. |
| doi:10.3389/fnsys.2022.768201 | TAME, journal version, Frontiers in Systems Neuroscience (2022) | Same work as 2201.10346 (from knowledge). |
| arXiv:2302.02333 | Lotidis, Mertikopoulos & Bambos, "Learning in quantum games"\[60\] | FTQL dynamics are Poincaré recurrent in quantum min-max games.\[60\] |
| arXiv:2302.04789 | Lin, Piliouras, Sim & Varvitsiotis, "Learning in Quantum Common-Interest Games and the Separability Problem", Quantum (2025)\[61\] | Links Nash equilibria to the Best Separable State problem.\[61\] |
| arXiv:2607.21103 | Iqbal & Abbott, "Evolutionary stability and payoff equivalence in an Eisert-Wilkens-Lewenstein quantum game" (Jul 2026, v2 Oct 2026)\[62\] | Quantum game ESS result. |
| arXiv:2609.25421 | He & Liu, "Beyond Natural Language: An Agent-Native Language for Autonomous Science" (Sep 2026)\[63\] | Lara claim checker; about 117,000 lines of Lean 4.\[63\] |
| Lean files (Primitives.lean, CellTouching.lean, EndpointKernel.lean, SwapFields.lean, Obstructions.lean, ScaleCone.lean, "CoreInvariants.lean") | Not in the repo | Internal, not checkable here. |

The repo marks several of these as "verified". The IDs resolve, but three repo claims fail on content: "Result 3" of 2112.15242, the Smithe conditional-independence claim, and the 2211.01681 author list.

## 3. Thinker-credited claims that are ANALOGY

None of the seven thinkers wrote about version control, patch theory, Wasm, sandboxes or agent benchmarks. The repo notes never mention Hoffman, Deacon, Wolfram or Bach. These links are the documents' own:

- **Fields et al.:** the holographic screen as a sandbox or VCS boundary that "strips origin metadata". The paper discusses QRFs and Hilbert-space decompositions, not software provenance.\[2\]
- **Levin:** gap-junction "mind-meld" as a design rule for anonymous merges. "Competency masking" as a model for tests that hide defects. TOTE loops as Levin's term.
- **Friston / Kirchhoff:** nested Markov blankets as module or process boundaries.
- **Smithe:** lens composition as a guarantee of conditional independence (FCB at best; the papers do not claim it).\[4\]
- **Hoffman:** the trace order as identical to categorical feedback traces and lenses (FCB; unstated). Fitness-Beats-Truth as an argument for interface design.
- **Deacon:** absential constraint and autogenesis as a model for repository invariants.
- **Wolfram:** causal invariance as identical to patch commutation (FCB; unstated).
- **Bach:** memory of causal links and the "ASCII characters" claim. Not found anywhere.
- **"Levin & Hartl"** on "MCA functional knobs". Not found.

## 4. Items to check by hand

- arXiv:2105.11203 (Aguilera et al.), full text: find what it says about solenoidal flow and how strong the failure is.
- Biehl, Pollock & Kanai (2021), Entropy 23(3):293, doi:10.3390/e23030293: the abstract was checked. Read the full text for anything on cyclic or solenoidal channels.
- Shreesha & Levin (2023) full text: is "unmasking by perturbation" anywhere in it?
- arXiv:1311.3903 and Pijul's theory pages: confirm the cocompletion claims and the real lineage.
- Pijul internals: vertex tags, zombies, cyclic conflicts, order conflicts on concurrent appends, the 3.7 GB report.
- Hoffman & Prakash (2014) and preprints202410.1305: confirm the kernel order and formula (A17).
- arXiv:2208.12173 full text.
- arXiv:1805.07092 and the unnamed sleep papers.
- CaMeL v1 and v2 security sections: the "949 attacks" figure. Neither abstract has it.
- arXiv:2611.10404 full text: remote branches, reflogs, /tmp, mounts.
- redb design docs ("1PC+C"); jj docs on conflicts and git hooks.
- Levin's exact text on gap-junction ownership.
- Clock and PID leakage under Seatbelt, Landlock and seccomp (vDSO time reads).

## Caveats

- The search budget ran out before every item was checked. Rows marked "not re-read" or COULD NOT ACCESS need a manual check.
- Some sources in this audit are secondary (Wikipedia for Lean 4.36.0, blogs for apple/container, forum posts for Pijul). They are reliable enough to confirm existence, not exact figures.
- This audit reports evidence only. It does not choose a substrate, sandbox or governing law. The repo ledger already holds the Pijul vs Git vs jj question open until a multi-generation benchmark runs.

## Sources

1. <https://arxiv.org/pdf/2112.15242v1>
2. <https://arxiv.org/pdf/2112.15242>
3. [Compositional Active Inference II: Polynomial Dynamics. Approximate Inference Doctrines](https://arxiv.org/abs/2208.12173)
4. <https://arxiv.org/pdf/2109.04461>
5. [(PDF) Traces of Consciousness](https://www.researchgate.net/publication/385013653_Traces_of_Consciousness)
6. [Traces of Consciousness\[v1\]](https://www.preprints.org/manuscript/202410.1305)
7. [pijul/pijul: pijul/src/commands/tag.rs](https://nest.pijul.com/pijul/pijul:main/QL6K2ZM35B3NI.JIAAA)
8. [Sharing nonfungible information requires shared nonfungible information](https://arxiv.org/abs/1911.09331)
9. [Allow POSIX semaphores for Python multiprocessing · Issue #29 · thaodangspace/pi-seatbelt-sandbox · GitHub](https://github.com/thaodangspace/pi-seatbelt-sandbox/issues/29)
10. [Matrix Multiplicative Weights Updates in Quantum Zero-Sum Games: Conservation Laws & Recurrence](https://arxiv.org/abs/2211.01681)
11. [Optical interferometric tools for probing memory effects](https://arxiv.org/abs/2610.17322)
12. [Recent Frontier Models Are Reward Hacking - METR](https://metr.org/blog/2025-06-05-recent-reward-hacking/)
13. [Details about METR's preliminary evaluation of OpenAI's o3 and o4-mini](https://metr.org/evaluations/openai-o3-report/)
14. [A free energy principle for generic quantum systems](https://arxiv.org/abs/2112.15242)
15. [Does a Flux-Defined Markov Blanket Screen Self-Replicating Gray--Scott Spots? A Computational Test of a Blanket Condition from the Free Energy Principle](https://arxiv.org/pdf/2610.27235v2)
16. [Sparse coupling and Markov blankets: A comment on "How particular is the physics of the Free Energy Principle?" by Aguilera, Millidge, Tschantz and Buckley](https://arxiv.org/abs/2205.10190)
17. [Does a Flux-Defined Markov Blanket Screen Self-Replicating Gray--Scott Spots? A Computational Test of a Blanket Condition from the Free Energy Principle](https://arxiv.org/abs/2610.27235)
18. [pijul: 1.0.0-beta.24 -\> 1.0.0-beta.26 by r-ryantm · Pull Request #583826 · NixOS/nixpkgs · GitHub](https://github.com/NixOS/nixpkgs/pull/583826)
19. [pijul 0.6.1 - Docs.rs](https://docs.rs/crate/pijul/0.6.1)
20. [laumann/pijul - Change 5FI6SBEZ6RERERUAIWQJVAY66BEZ7YQOYOUNK2DPOLRGS2X326RAC](https://nest.pijul.com/pijul/pijul/changes/5FI6SBEZ6RERERUAIWQJVAY66BEZ7YQOYOUNK2DPOLRGS2X326RAC)
21. [Why doesn't deletion depend on it's down-context where edits do? - Question - Pijul](https://discourse.pijul.org/t/why-doesnt-deletion-depend-on-its-down-context-where-edits-do/918)
22. [Dependency Removal - Development - Pijul](https://discourse.pijul.org/t/dependency-removal/989)
23. [pijul unrecord - The Pijul manual](https://pijul.org/manual/reference/unrecord.html)
24. [Fitness Beats Truth in the Evolution of Perception - New Jersey Research Community](https://www.researchwithnj.com/en/publications/fitness-beats-truth-in-the-evolution-of-perception-2/)
25. [Fitness Beats Truth 1 Running Head: FITNESS BEATS TRUTH Fitness Beats Truth in](https://sites.socsci.uci.edu/~ddhoff/FitnessBeatsTruth_apa_PBR.pdf)
26. [The Interface Theory of Perception](https://sites.socsci.uci.edu/~ddhoff/Hoffman-Stevens-Handbook.pdf)
27. [What Lies Beneath Spacetime? · Symfield](https://www.symfield.ai/what-lies-beneath-spacetime/)
28. [(PDF) The transition from constraint to regulation at the origin of life](https://www.researchgate.net/publication/262844516_The_transition_from_constraint_to_regulation_at_the_origin_of_life)
29. [Frontiers in Bioscience-Landmark](https://www.imrpress.com/journal/FBL/19/6/10.2741/4259)
30. [Technological Approach to Mind Everywhere (TAME): an experimentally-grounded framework for understanding diverse bodies and minds](https://arxiv.org/abs/2201.10346)
31. [Sequential measurements, TQFTs, and TQNNs](https://arxiv.org/abs/2205.13184)
32. <https://arxiv.org/pdf/1911.09331>
33. [WASI 0.3 · WASI.dev](https://wasi.dev/releases/wasi-p3)
34. [Roadmap · WASI.dev](https://wasi.dev/roadmap)
35. [Wasm Components · Issue #656 · rust-lang/goals · GitHub](https://github.com/rust-lang/goals/issues/656)
36. [Document how copy-on-write memory init affects fuel by yadava5 · Pull Request #15049 · bytecodealliance/wasmtime · GitHub](https://github.com/bytecodealliance/wasmtime/pull/15049)
37. [wasmtime - Rust](https://docs.wasmtime.dev/api/wasmtime/)
38. [Config in wasmtime - Rust](https://docs.wasmtime.dev/api/wasmtime/struct.Config.html)
39. [Inside the Codex sandbox](https://openai.com/index/inside-the-codex-sandbox/)
40. [gastown/docs/research/macos-sandbox-exec.md at main · gastownhall/gastown · GitHub](https://github.com/gastownhall/gastown/blob/main/docs/research/macos-sandbox-exec.md)
41. [analysis/macos-seatbelt.md at main · kainkalju/analysis · GitHub](https://github.com/kainkalju/analysis/blob/main/macos-seatbelt.md)
42. [OpenAI Codex CLI -- Sandbox Analysis Report](https://agent-safehouse.dev/docs/agent-investigations/codex)
43. [Compositional Active Inference I: Bayesian Lenses. Statistical Games](https://arxiv.org/abs/2109.04461)
44. [Peer-Reviewed Papers](https://drmichaellevin.org/publications/)
45. [Stress sharing as cognitive glue for collective intelligences: A computational model of stress as a coordinator for morphogenesis](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11356093/)
46. [Cognitive Glues Are Shared Models of Relative Scarcities: The Economics of Collective Intelligence](https://ideas.repec.org/p/osf/osfxxx/3fdya.html)
47. [Coding or Cheating? An Investigation of Frontier Coding LLMs](https://arxiv.org/abs/2611.10404)
48. [Recent Frontier Models Are Reward Hacking](https://businessdatasolutions.github.io/ai-wiki/sources/2025-06-05-metr-recent-frontier-models-are-reward-hacking)
49. [WASI 0.3: status reading (ratified, stable, additive point releases; wasmtime 49.0.3 runs p3 by default), then the plan · Issue #1140 · scttfrdmn/burroughs · GitHub](https://github.com/scttfrdmn/burroughs/issues/1140)
50. [WebAssembly Outside the Browser - What the Host Grants, Where the Sandbox Ends, and Who Runs the Host](https://hidekazu-konishi.com/entry/webassembly_outside_the_browser.html)
51. [Sandlock: Confining AI Agent Code with Unprivileged Linux Primitives](https://arxiv.org/abs/2605.26298)
52. [\[macOS\]\[Sandbox\] Read-only permission profile still allows writes to /tmp · Issue #32395 · openai/codex · GitHub](https://github.com/openai/codex/issues/32395)
53. [macOS 14.2: sandbox startup fails with unbound variable TIOCSTI · Issue #45119 · openai/codex · GitHub](https://github.com/openai/codex/issues/45119)
54. [fix(cli): use numeric TIOCSTI in macOS sandbox policy by bibryam · Pull Request #1 · bibryam/codex · GitHub](https://github.com/bibryam/codex/pull/1)
55. [Computer Use crashes with sandbox-exec TIOCSTI unbound variable (exit code 65) on macOS · Issue #45842 · openai/codex · GitHub](https://github.com/openai/codex/issues/45842)
56. [macOS: Browser Use fails with sandbox-exec "unbound variable: TIOCSTI" (node\_repl exit 65) · Issue #49460 · openai/codex · GitHub](https://github.com/openai/codex/issues/49460)
57. [CUA fails on macOS 13.7.8: sandbox-exec rejects TIOCSTI with exit code 65 · Issue #48780 · openai/codex · GitHub](https://github.com/openai/codex/issues/48780)
58. [Computer Use fails on macOS 14.3.1: unbound variable TIOCSTI · Issue #49580 · openai/codex · GitHub](https://github.com/openai/codex/issues/49580)
59. [Defeating Prompt Injections by Design](https://arxiv.org/abs/2503.18813)
60. [Learning in quantum games](https://arxiv.org/abs/2302.02333)
61. [Learning in Quantum Common-Interest Games and the Separability Problem](https://arxiv.org/abs/2302.04789)
62. [Evolutionary stability and payoff equivalence in an Eisert-Wilkens-Lewenstein quantum game](https://arxiv.org/abs/2607.21103)
63. [Beyond Natural Language: An Agent-Native Language for Autonomous Science](https://arxiv.org/abs/2609.25421)
