# Grounding Thinkers: Primary-Source Readings & Epistemic Tiers

**Status:** Verified Primary-Source & Literature Synthesis (`obelisk-v3` `X2` / `H2` / `D5-grounding.md` + Claude 85-Claim Citation Audit)  
**Epistemic Tier Standard (Enforced Throughout):**
- **`EST` (Established Literature):** Explicitly stated in the cited primary paper or checked reference.
- **`FCB` (Formal Candidate Bridge):** A precise mathematical mapping proposed by `obelisk-v4` that the cited author does **not** state and that remains an open formal candidate.
- **`ANA` (Analogy):** A loose likeness or software metaphor. **None of the seven modern thinkers (Levin, Fields, Friston, Deacon, Hoffman, Bach, Wolfram) wrote about Git, Pijul, WebAssembly, or agent sandboxes; every software mapping below is our own analogy.**

---

## 1. The Seven-Thinker Lens (Forks 1 & 2 Context)

### 1.1 Michael Levin (Multi-Scale Competency, Bioelectricity & Masking)
- **TAME (`arXiv:2201.10346`, *Front. Syst. Neurosci.* 2022, `doi:10.3389/fnsys.2022.768201`):** `[EST]` Cells use ion channels and gap junctions to scale homeostatic feedback loops around stored physiological/bioelectric setpoints into collective tissue morphology. *(Note: `"TOTE"` — Test–Operate–Test–Exit — is Miller, Galanter & Pribram's cybernetic term, applied here as `ANA` to Levin's homeostatic loops rather than Levin's terminology.)*
- **Gap-junction signaling & distinctness:** `[EST partly]` Levin (2019, 2022) describes gap-junction sharing as lacking origin tags and warns that unrestricted sharing collapses subunits into a `"homogenous soup"`. `[ANA]` Mapping this to origin-free screen traffic (`no mark of origin`) and `"two stay two"` is our design analogy.
- **Competency masking (`Shreesha & Levin` 2023, *Entropy* 25(1):131, `doi:10.3390/e25010131`, checked `X2-25`):** `[EST]` **Models in computational embryogeny simulation** (not a mathematical proof) how local developmental competency masks genomic defects from selection on familiar environments, causing the structural genome to settle at a sub-optimal level. `[FCB / our extrapolation]` Out-of-setpoint perturbation unmasking is our extrapolation, witnessed by the 2-lens toy `shreesha_levin_masking_and_unmasking` in `CoreInvariants.lean`.
- **Stress sharing & spatial games (`Shreesha & Levin` 2024, *BBRC* 731:150396; `Shreesha, Pigozzi, Goldstein & Levin` 2025 OSF `[part-read]`):** `[EST partly]` Stress sharing widens cells' radius of influence and accelerates target attainment (`"anonymized"` not verified in primary abstract); the 2025 spatialized Prisoner's Dilemma studies Merge/Split (`"self-scaling players"`) and notes `"a dearth of results"` where agent actions change the agents themselves.
- **Economics of collective intelligence (`Lyons & Levin` 2026, *Phil. Trans. R. Soc. A* 384:20240528) & HADES (`Hartl, Zhang, Hazan & Levin` 2026, `doi:10.1002/advs.202511537`):** `[EST]` Both exist (cognitive glues as shared models of relative scarcities; diffusion-model evolutionary strategy). *(No `"Levin & Hartl MCA functional knobs"` source exists; purged.)*

### 1.2 Chris Fields (Holographic Screens, QRFs & Quantum FEP)
- **Quantum Free Energy Principle (`Fields, Friston, Glazebrook & Levin` 2021/2022, `arXiv:2112.15242`):**
  - `[EST]` **§2.3:** Distinct system identities depend on **weak coupling** ($H_{AB}$ weak relative to $H_A, H_B$ over short times); interactions can be represented as defined at the boundary screen $B$ (there is **no** condition that $H$ vanishes everywhere outside $B$). Eigenvalues of $H_{AB}$ measure energy $\beta^k k_B T^k$ exchanged per cycle ($\beta^k \ge \ln 2$); §2.1 treats $\hbar$ as the action per bit.
  - `[EST]` **§2.4 & §4.2:** The choice of Quantum Reference Frame (QRF) is not encoded on $B$, and misaligned QRFs present as classical noise (`"origin metadata"` is our `ANA` software term).
  - `[EST]` **§4.3:** If an isolated pair $AB$ interacts continuously, the FEP asymptotically drives $|AB\rangle$ toward entanglement. **§5.2 Result 3:** The FEP is asymptotically equivalent to the Principle of Unitarity (not entanglement collapse).
- **Nonfungible QRF theorem (`Fields & Marcianò` 2019, *Quantum Reports* 1(2):252–259, `arXiv:1911.09331` — NOT 2020):** `[EST]` Theorem 1 addresses re-identifying a distant system; Theorem 2 covers identification operators, showing finite observers cannot in general confirm shared reference operators across a finite boundary channel.
- **Measurement & CCCDs (`Fields & Glazebrook` 2020, *Symmetry* 12:810; `Fields, Glazebrook & Marcianò` 2022, `arXiv:2205.13184`):** `[EST]` Measurement as thermodynamic symmetry breaking; functorial mapping from Cone–Cocone Diagrams (CCCDs) to finite cobordisms of Hilbert spaces (TQFTs).

### 1.3 Karl Friston & Toby St Clere Smithe (Markov Blankets, Active Inference & Bayesian Lenses)
- **Nested Markov blankets (`Kirchhoff, Parr, Palacios, Friston & Kiverstein` 2018, *J. R. Soc. Interface* 15:20170792):** `[EST]` Multi-scale systems organize as nested Markov blankets (`ANA` for composite `works/`).
- **Bayesian Model Reduction (`Friston, Parr & Zeidman`, `arXiv:1805.07092`):** `[not re-opened in citation audit]` Analytically pruning redundant parameters against posteriors without new sensory data (`Bend 1C` offline `"sleep"` hypothesis; unnamed sleep-study citations remain unverified).
- **Compositional Active Inference (`Smithe`, `arXiv:2109.04461`, `arXiv:2208.12173`):** `[EST]` Theorem 3.14 of `2109.04461` shows Bayesian updates compose optically **up to almost-equality** (§4 approximate inversions; Remark 4.17 assumes independent fitness). It does **not** establish conditional independence `"by construction"` (`FCB` at best). In `obelisk-v4`, deterministic screen trajectory equality is kernel-checked directly by `markov_blanket_screen_factorization`.

### 1.4 Donald Hoffman & Chetan Prakash (Interface Theory, FBT & Conscious Agents)
- **Conscious agent loop (`Hoffman & Prakash` 2014, *Frontiers in Psychology* 5:577):** `[EST]` Kernels are $P : W \to X$ (perception), $D : X \to G$ (decision), $A : G \to W$ (action), forming loop **`W -> X -> G -> W`** (not `X -> W -> G -> X`). `Theorem 1 (Undirected Join Theorem)` combines agents without destroying the original subjects.
- **Fitness-Beats-Truth (`Prakash, Stephens, Hoffman, Singh & Fields` 2021, *Acta Biotheoretica* 69:319–341; checked `X2-11`):** `[EST]` Theorem 4 shows that over all fitness functions and a priori measures, the probability that Fitness-only strictly dominates Truth (is never dominated, not `"always wins"`) is at least $(|X|-3)/(|X|-1)$ — explicitly assuming **fixed and known** fitness function, prior, and perceptual map.
- **Traces of Consciousness (`Hoffman & Prakash` 2024, `preprints202410.1305` v1; later version adds Chattopadhyay):** `[EST]` Title is *"Traces of Consciousness"* (not *"Trace Chain Theorem"*, which is a theorem inside it); the trace partial order over Markov kernels is **non-Boolean with no greatest kernel**; equation `(A17)` gives the trace-chain formula $p_A = a + b(I-c)^{-1}d$.
  - **`[FCB]` (Our Formal Candidate Bridge, NOT Hoffman's claim):** Linking Hoffman & Prakash's trace-chain formula to Joyal–Street–Verity categorical traces, Bayesian lenses, and `core_invariants_verify.py`'s `classify_trace` regimes is strictly our own candidate formalization.
- **Lex Fridman `#293` correction (`H2-hoffman-fields.md`):** `[unlabelled transcript]` Will's recollection (*"hoffman: game theory is the best we've got in quantum to show predictability"*) is **not supported**; Hoffman called evolutionary game theory *"the best tool ... we have right now in this area"* for the evolution of perception, mentioning quantum game theory only once in passing.

### 1.5 Terrence Deacon (Absential Constraint & Autogenesis)
- **`Incomplete Nature` (2011) & `Deacon, Srivastava & Bacigalupi` (2014, *Frontiers in Bioscience* 19:945–957):** `[EST]` Constraint is defined as eliminated degrees of freedom (`absential`), and autogenesis couples self-organizing processes that reciprocally generate boundary constraints promoting and limiting one another (`morphodynamics → teleodynamics`). `[ANA]` Mapping absential constraint to `(M, J, C, S)` resource transduction and OS sandbox boundaries is our analogy.

### 1.6 Joscha Bach (MicroPsi & Virtualism)
- **MicroPsi / computational functionalism / virtualism:** `[EST]` Cognitive agents model their environment through systemic interfaces inside causally closed virtual machines. *(Purged: no Bach source mentions `"ASCII characters"` or version-control self-modification; every VCS/causal-slot link to Bach is `ANA`.)*

### 1.7 Stephen Wolfram (Multiway Systems, Causal Invariance & The Second Law)
- **`The Second Law` (2023, ISBN `9781579550837`; essay 2 Feb 2023 — NOT 2024):** `[EST]` Explains Second-Law irreversibility via computational irreducibility coarse-grained by computationally bounded observers.
- **Evolutionary cellular-automaton model (`3 May 2024`, checked `X2-26`):** `[EST]` Single lineage, no opponent; accepts mutations if finite lifetime is *"longer or equal"*; neutral mutations matter; fitness is supplied by the modeler.
- **Multiway systems & causal invariance (`Wolfram Physics` §6.3):** `[EST]` Causal invariance (`"perhaps 5%"` of simple rules) means diverging rewrite paths reconverge (diamond confluence). `[FCB]` Equating 2D interchange / patch commutation with causal invariance is **our formal candidate bridge**, not Wolfram's claim.

---

## 2. Analogy-Only (`ANA`) Software-Mapping Guardrail

None of the seven thinkers wrote about VCS, Wasm, process sandboxes, or Lean compilers. Keep every software/architecture bridge explicitly labeled by tier:

| Architectural Mapping in `obelisk-v4` | Tier | Actual Scope in Source vs. Our Addition |
|---|---|---|
| Fields screen `B` $\leftrightarrow$ origin-free `(A, R)` wires & OS sandbox | `ANA` | Paper studies QRFs & Hilbert-space factorization (`EST`); software provenance stripping is our design (`ANA`). |
| Levin gap-junction anonymity $\leftrightarrow$ no VCS patches crossing screens; competency masking $\leftrightarrow$ OOD probe unmasking | `ANA` / `FCB` | Biology/simulation only (`EST`); test-masking extrapolation & software rule are ours (`FCB`/`ANA`). |
| Friston / Smithe nested blankets & optical lenses $\leftrightarrow$ module boundaries & `PreservesScreen` | `ANA` / `FCB` | `2109.04461` Thm 3.14 holds up to almost-equality (`EST`); deterministic screen factorization is kernel-checked in `CoreInvariants.lean` (`markov_blanket_screen_factorization`). |
| Hoffman Trace Chain `a + b(I-c)^{-1}d` $\leftrightarrow$ JSV trace & `classify_trace` | `FCB` | Formula & non-Boolean poset in `preprints202410.1305` (`EST`); link to JSV traces/lenses/`classify_trace` is ours (`FCB`). |
| Hoffman FBT $\leftrightarrow$ `system/` interface hiding | `ANA` | FBT assumes fixed fitness/prior/perceptual map (`EST`); sandbox hiding is our analogy (`ANA`). |
| Deacon absential constraint / autogenesis $\leftrightarrow$ `(M, J, C, S)` Constraint & OS isolation | `ANA` | Philosophy/origin-of-life dynamics (`EST`); software ledger & OS wall are our analogy (`ANA`). |
| Bach virtualism $\leftrightarrow$ typed semantic slots over raw text | `ANA` | Virtualism/MicroPsi (`EST`); causal-slot storage is our analogy (`ANA`). |
| Wolfram causal invariance $\leftrightarrow$ 2D interchange / commuting patches | `FCB` | Confluence in multiway rewriting (`EST`); mapping to lens interchange or capsule events is ours (`FCB`). |

---

## 3. `C10` Classics & Mapping `D5`'s Five Forced Points to `CoreInvariants.lean`

In `obelisk-v3` (`C10` / `D5-grounding.md`), Will's broader grounding list also names **Plato** (*Theaetetus*, *Republic* 534b–c), **Aristotle** (*Physics* II.3, II.8, III.1; *Metaphysics* $\Theta$ 1, 3, 5, 8, 9; *Categories* 5; *Poetics* 8; *Topics* VIII.11), **von Neumann** (1928, 1944, *Self-Reproducing Automata* description/constructor split), and **Shannon** (1948 equivocation, 1951 prediction, Kelly/Szilard/Landauer). Across `D5`'s synthesis, five structural points are now directly anchored in `obelisk-v4`'s locked floor ([`../01-invariants/00-checkpoint-overview.md`](../01-invariants/00-checkpoint-overview.md)):

1. **Two folders / units do not automatically stay two without bounded crossing (`Levin`, `Fields`, `Hoffman`):** Locked by `Lens.two_stay_two_factorization` (`S₁ × S₂`) and `markov_blanket_screen_factorization`.
2. **Grade before repair so local plasticity cannot mask structural defects (`Shreesha & Levin` 2023):** Witnessed by `shreesha_levin_masking_and_unmasking` (`CoreInvariants.lean:699`).
3. **Population / scorer tunes to whatever is graded (`Hoffman` FBT, `Goodhart`):** Addressed by sealed exogenous $\Gamma_0$ probes (`Principle 3`) and $H^0$ common-mode blindness (`lens_plaquette_cocycle_and_H0_necessity`).
4. **Basis / constraint cannot bootstrap itself from pure internal Slack (`Deacon`, `von Neumann`):** Locked by `no_spontaneous_slack_to_constraint` and `exogenous_necessity_for_constraint_growth`.
5. **Only running the system reveals emergent trajectory behavior (`Wolfram` computational irreducibility):** Reflected in keeping Open Forks 1–4 open until the multi-generation evolutionary arc runs (`audit-substrate-and-tags.md` §1.2).
