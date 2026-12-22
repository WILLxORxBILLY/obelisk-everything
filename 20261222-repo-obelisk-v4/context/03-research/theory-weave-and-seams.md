# Theory Weave & Structural Seams: Obelisk, `FormalGen`, Pijul & HoTT Patch Theory

**Status:** Verified Structural Analysis (Mapping Exact Compositional Fits vs. Architectural Seams; Research Synthesis — Not Locked Floor)

---

## 1. The Four Source Lineages

1. **Obelisk Upstream Primitives (`obelisk-v6@e788845`, Separate Lane Cited for Reference):**
   Plus, minus, times, and order only (no imposed metric, angle, or chronological clock): external reference $A$ at $(r=0, h=1)$ in neither field (`Obelisk/Apex.lean`), exterior cells $0 < x \le y \le 1$, lateral interface $\Gamma_0$ ($x = y$), interior $0 \le y < x \le 1$ (`Obelisk/ThreeOrders.lean`, with off-axis strict interior `InStrictInterior` $0 < y < x \le 1$ in `Obelisk/Primitives.lean`), mirror swap $\Phi$ (`Obelisk/SwapFields.lean`), scale self-similarity (`ScaleGauge.lean`, `ScaleCone.lean`), and the result that what 1D endpoint marginals miss is spanned by $2 \times 2$ unit squares (`Obelisk/EndpointKernel.lean`, `Obelisk/Plaquette.lean`). Note: `CoreInvariants.lean` imports zero files from `obelisk-v6`; `v4` re-derives its own self-contained integer-grid floor (`[0, L]`, `IsStrictInterior` matching `v6` `InStrictInterior`).
2. **`FormalGen` (Marom & Buehler 2026, [`arXiv:2611.41809`](https://arxiv.org/abs/2611.41809); local test project `github.com/WILLxORxBILLY/formalgen`):**
   Models physical mechanisms as category-theoretic string diagrams: objects are typed interfaces $(X, D_X)$ with 7-tuple SI dimensions and domain predicates; morphisms are laws $f : (X, D_X) \to (Y, D_Y)$ satisfying `PreservesDomain` ($f(D_X) \subseteq D_Y$); serial composition transports domain preservation (`preserves_comp`) across chains (certifying 59,653 multi-step chains in the paper; reconstructing sunflower phototropism + bamboo graded-wall coupling $\to 2.46\times$ flexural rigidity increase vs. $2.45\times$ CalculiX FEM). In `obelisk-v4`, `FormalGen` is **only a test project / Fork 4 seed candidate**, never a domain or product lock.
3. **Pijul & Categorical Patch Theory (Mimram & Di Giusto 2013, [`arXiv:1311.3903`](https://arxiv.org/abs/1311.3903)):**
   Replaces snapshot chains with patches as primary morphisms; embeds linear byte orders $\mathcal{L}$ into their free finite cocompletion $\hat{\mathcal{L}}$ (directed graphs) so categorical pushouts **always exist**, making conflicts (order incomparability, cycles, zombie vertices) valid first-class graph states whose resolutions commute and never resurrect. *(Note: Pijul's categorical pushout lineage is Mimram & Di Giusto 2013; algorithmic tile self-assembly (`aTAM`) is Pierre-Étienne Meunier's separate research area, with no source linking aTAM to Pijul's design.)*
4. **Homotopical Patch Theory (Angiuli, Morehouse, Licata & Harper, ICFP 2014 / JFP 2016):**
   Models repositories as Higher Inductive Types (HITs) where states are 0-cells, patches are 1-paths $p : x =_R y$, and patch commutations are 2-paths $\alpha : p \cdot q = r \cdot s$, providing dependent semantic invariant transport (`transport P p : P(x) -> P(y)`) across edits.

---

## 2. Five Theoretical Joins

1. **Expression = Two-Setpoint Exterior Cell:**
   An exterior cell's two boundary setpoints satisfy $0 < x \le y \le L$ (`IsExteriorCell` in `CoreInvariants.lean`, with $\Gamma_0$ at $0 < x = y \le L$ and off-axis strict interior `IsStrictInterior` at $0 < y < x \le L$). Under our structural join, `(x, y)` corresponds to an expression's `(ingress, egress)` screens and `FormalGen`'s `(source, target)` interfaces. External reference $A$ sits outside both fields: `(r=0, h=1)` in `obelisk-v6@e788845:Obelisk/Primitives.lean` corresponds to `(0, 0)` (`apexPair`) in `CoreInvariants.lean` (`x = 1 - h`, `y = r`). Reading `Apex.lean` (`A` in neither field) as `"zero central canon owner"` is **our own architectural analogy (`ANA`)**, not a theorem of `Apex.lean`.
2. **Unified Rivalry and Composition on 2-Cell Plaquettes:**
   Parallel arrows sharing $(x, y)$ compete; serial arrows $(x, k) + (k, y)$ compose (`exterior_serial_pasting` in `CoreInvariants.lean`, a `v4` addition atop `ThreeOrders.lean`'s order); closed squares $(P_1 \Rightarrow P_2)$ across $(x, y)$ form 2-cell plaquettes. By `EndpointKernel.lean` / `Plaquette.lean` and `CoreInvariants.lean`'s `plaquette2x2_zero_marginals_nonzero_charge`, marginal endpoint checks cannot validate cross-couplings — only 2-cell plaquette checks detect alternating $2 \times 2$ pairing defects.
3. **Timeless Asynchronous Tiling:**
   Obelisk's clock-free partial order, `v4`'s non-timely fundamental attributes, Pijul's arrival-order-invariant channel state hashes, and symmetric monoidal 2D interchange (`interchange_law`) all organize state by structural boundary gluing rather than chronological arrival history.
4. **First-Class Obstructions Replace Eliminative `"Rulings"`:**
   Pijul's cocompleted conflict states and signed 2-cell plaquette obstructions materialize contradictions as persistent, counterfactual objects inviting internal plastic repair or a new bridging expression, never erasing either participating unit.
5. **Exterior Expressions vs. Sealed Interior Across $\Gamma_0$:**
   Singular expressions and nested compositions sit on the exterior side of $\Gamma_0$ ($0 < x \le y \le L$), while exogenous grounding probes sit across $\Gamma_0$ in the strict interior ($0 < y < x \le L$, joined at $\Gamma_0$ by `lens_comp_eq_setpointCoupledTick`), preventing pure syntactic consistency from drifting into unanchored fiction.

---

## 3. Four Genuine Structural Seams (Where Naive Assumptions Must Bend)

### Seam 1 — Causal Provenance vs. Origin-Free Crossing
- **The tension:** Pijul computes pushouts *because* every graph vertex permanently retains its causal origin `(change_hash, byte_interval)`, and `libpijul::change::ChangeHeader` records authors and timestamps. Conversely, Levin's gap-junction framing and `v4`'s Principle 1 require that two meeting expressions stay two and that crossing signals carry zero origin metadata.
- **Implication:** Applying Pijul patches directly *between* two distinct expressions shares vertex provenance and merges them into one reticulate lineage. Preserving sovereign origin-free blankets restricts any causal/patch algebra to **within** an expression's plastic history, while between-expression interaction crosses strictly as origin-free screen frames. (Both `Pijul CLI` per-cell channels and a bespoke typed causal-slot store remain open candidates for Fork 1; see [`non-git-architecture-hypothesis.md`](non-git-architecture-hypothesis.md) for the post-cutoff two-scope hypothesis.)

### Seam 2 — Byte-Graph Pushouts vs. Typed Semantic Interfaces
- **The tension:** Pijul (like Git and `jj`) operates on byte/line intervals (`myers`/`patience`/`histogram` line diffing; `tree-sitter` in `palimpsest` is used only for display folding, not AST patch semantics), whereas HoTT patch theory operates on dependent types with an undecidable general word problem. Two expressions in disjoint files commute cleanly in byte-level VCS even when their domain contracts contradict ($f(D_X) \not\subseteq D_Y$), while two commuting module additions at the bottom of a shared manifest file collide on EOF line context.
- **Implication:** Semantic domain closure (`PreservesScreen`) and 2-cell plaquette evaluation must live in an explicit typed compiler layer above any byte-level VCS, using auto-discovered/content-addressed manifests rather than hand-appended central registry files.

### Seam 3 — `CellTouching.lean` & Random-Gate Arithmetic Argue Against Literal `"Share ≥ 1 Tag"` Meetings
- **The analogy & theorem:** `obelisk-v6@e788845:Obelisk/Readings/CellTouching.lean` establishes that if conical cells "touch" whenever their intervals meet or share any single coordinate depth, **every two cells lie at most two steps apart and conical locality collapses completely**.
- **The `v4` parallel (Analogy `ANA`, plus `v4` arithmetic):** If every persisted expression holds a near-universal persistence attribute (`heritable`), literal `"meet when sharing at least one tag"` (`README.md`, `TAGS.md`, recorded as an un-specced historical idea) induces the complete graph $K_N$ ($\binom{100}{2} = 4{,}950$ pairs at $N=100$; $\binom{500}{2} = 124{,}750$ pairs at $N=500$, $>80\%$ untyped germ noise). Even gating on a single boolean `indexable` bit still forms a cross-domain clique $K_{N_{\mathrm{idx}}}$ (`22,791` edges at $N=500$, only `8.1%` same-port), and random 12-tag sets share $\ge 1$ tag with probability `0.86` at $k=4$ and `0.97` at $k=5$ ([`audit-substrate-and-tags.md`](audit-substrate-and-tags.md), [`selection-dynamics.md`](selection-dynamics.md)). Thus `CellTouching.lean` **argues against** (by analogy, assuming near-universal `heritable`) literal share-a-tag routing without relying on `v6` as a floor dependency.
- **Implication:** Just as `ScaleCone.lean` restores conical locality by restricting touching to scale-compatible neighbors, cross-expression meetings in the locked kernel floor operate through **shared 0-cell boundary screen / port compatibility** (`1,848` edges, `100%` same-port at $N=500$).

### Seam 4 — The Uncalibrated Entry Ramp (`germs/` $\to$ Typed Lenses)
- `FormalGen` starts only once mechanisms are already expressed as typed symbolic equations. Supporting messy human-LLM ideation requires a pre-compiled phase where raw units persist and evolve *within* their own blanket and calibrate candidate ports before locking into typed 1-cell lens contracts.
