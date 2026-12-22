# I. How cell biology formalizes memory across moments

Agent-written, 2026-11-08.

Billy's ruling, 2026-11-08, verbatim: "it fucking obviously needs to carry memory across moments. that's how agientic cellspace works in all systems, from cellulalar biology to institutions to the ocean to atmospheric systems."

Earlier, 2026-11-01, verbatim: "there are agientic cells that have some level of activation, which says nothing of the direction of their observance of the local axiom, only that they are highly activated and energized. and the space is quasi markovian I think"

The ruling is not under review; this report is about the form. "Verified live" means I opened the record today and checked id, title and authors; where I also read content, I say which part. "From memory" means the content claim was not checked today.

## Findings first

1. **Every field below makes memory the same way: add one slow or hidden variable, and the process is Markov again on the enlarged state.** Cells do not keep a history list. They keep a trace (a voltage, a modification level, a nuclear protein, a receptor level) that changes slowly and steers the fast step. That is "quasi markovian" in a precise sense: not Markov on what is seen, Markov on what is seen plus one thing that is not.
2. **The commonest form is bistability with hysteresis**: positive feedback, two stable states, and a brief push past a threshold leaves a lasting change.
3. **The second form is a memory kernel** (generalized Langevin equation). For cell motion it maps exactly onto a Markov model with one hidden degree of freedom (Mitterwallner et al. 2020).
4. **The third form is a landscape with deep basins** (Waddington). It is still Markov; memory is long dwell in a basin. It predicts that stay-put wins on short records, which is what the BLM test found (RESULTS-20261107.md).
5. **Egress with memory is an exposure trace setting an exit hazard** (lymphocyte S1P1 and CD69; neutrophil desensitization). Three parameters.
6. **On 56 transitions only shared, low-count forms can be fitted**: one decay rate plus a few couplings. Per-cell hidden states, full second-order chains and full hidden Markov models cannot.

## 1. Bioelectric pattern memory

- Durant et al., "Long-Term, Stochastic Editing of Regenerative Anatomy via Targeting Endogenous Bioelectric Gradients", Biophys. J. 2017, DOI 10.1016/j.bpj.2017.04.011. Verified live (abstract). A brief gap-junction block makes fragments regenerate two heads in a fixed ratio; the new pattern persists through later cuts with no further treatment.
- Pezzulo, LaPalme, Durant, Levin, "Bistability of somatic pattern memories", Phil. Trans. R. Soc. B 2021, DOI 10.1098/rstb.2019.0765. Verified live (full text, first two thirds). Two attractors under positive feedback; about 30% of treated worms are "cryptic" and convert at about 30% per cutting round. **It gives no equations.**
- Cervera, Pietak, Levin, Mafe, Bioelectrochemistry 2018, DOI 10.1016/j.bioelechem.2018.04.013. Verified live (record); equation from memory.

**State variable:** membrane voltage V_i per cell, the stored setpoint. **Equation:** C dV_i/dt = Σ_k g_k(V_i)(E_k − V_i) + Σ_j G_ij(V_i, V_j)(V_j − V_i). Voltage-gated channels and gap junctions make it bistable; a pulse across the middle point stays. The cryptic-worm numbers fit a hidden binary switch per fragment flipping at a fixed rate per cut.

## 2. Epigenetic and chromatin memory

- Dodd, Micheelsen, Sneppen, Thon, "Theoretical Analysis of Epigenetic Cell Memory by Nucleosome Modification", Cell 2007, DOI 10.1016/j.cell.2007.02.053. Verified live (record; full text blocked). From memory: nucleosomes are M, U or A; modified ones recruit conversion of others against random conversion. Memory needs a feedback-to-noise ratio above a threshold (about 2) and cooperative or long-range recruitment.
- Xiong and Ferrell, Nature 2003, DOI 10.1038/nature02089, a bistable "memory module" (verified live, record; hysteresis loop from memory). Gardner, Cantor, Collins, toggle switch, Nature 2000, DOI 10.1038/35002131 (verified live, record). Ptashne, "On the use of the word 'epigenetic'", Curr. Biol. 2007, DOI 10.1016/j.cub.2007.02.030 (verified live, record; his point, from memory, is that memory is self-sustaining feedback).
- Bintu et al., Science 2016, DOI 10.1126/science.aab2956. Verified live (abstract): silencing and reactivation are all-or-none per cell.

**Form:** slow variable x, dx/dt = s + k xⁿ/(Kⁿ + xⁿ) − γx. For a band of input s there are two stable x, and the paths up and down differ (hysteresis). Bintu's data reduce it to a hidden binary state per cell with two rates.

## 3. Mechanical memory and migration with memory

- Yang, Tibbitt, Basta, Anseth, "Mechanical memory and dosing influence stem cell fate", Nat. Mater. 2014, DOI 10.1038/nmat3889. Verified live (full text). Cells on stiff gel (about 10 kPa) for 1, 7 or 10 days, then softened to about 2 kPa: after 1 day YAP and RUNX2 returned to baseline in 3 days; after 7, YAP stayed raised; after 10, activation persisted. YAP/TAZ is called a "mechanical rheostat"; no equation. The form is a leaky dose integral with lock-in past a threshold.
- Selmeczi et al., "Cell Motility as Persistent Random Motion: Theories from Experiments", Biophys. J. 2005, DOI 10.1529/biophysj.105.061150. Verified live (record; full text blocked). From memory: plain Ornstein-Uhlenbeck velocity does not fit; a memory term is needed.
- Mitterwallner et al., "Non-Markovian data-driven modeling of single-cell motility", Phys. Rev. E 2020, DOI 10.1103/PhysRevE.101.032408. Verified live (abstract). m dv/dt = −∫ Γ(t − s) v(s) ds + noise; the extracted kernel is a delayed single exponential with negative friction, and the model **maps onto a Markov model with one hidden degree of freedom**. This is the Mori-Zwanzig point stated on cells.

## 4. Differentiation and landscapes

- Waddington, "The Strategy of the Genes", 1957; reissue DOI 10.4324/9781315765471 (verified live, record).
- Huang, Eichler, Bar-Yam, Ingber, PRL 2005, DOI 10.1103/PhysRevLett.94.128701 (verified live, record; from memory: different routes converge on one attractor).
- Wang, Zhang, Xu, Wang, "Quantifying the Waddington landscape...", PNAS 2011, DOI 10.1073/pnas.1017017108. Verified live (abstract). **Correction to the brief:** authors are Jin Wang, Kun Zhang, Li Xu, Erkang Wang. Cell types are basins of U = −ln P_ss.

**Form:** dx = −∇U dt + curl flux + noise. History is which basin and how deep; leaving takes time of order exp(barrier/noise). Immune memory cells are read as a further basin in that literature (from memory).

## 5. Egress with memory

- Matloubian et al., Nature 2004, DOI 10.1038/nature02284; Shiow et al. (CD69 inhibits S1P1), Nature 2006, DOI 10.1038/nature04606; Pham et al., Immunity 2008, DOI 10.1016/j.immuni.2007.11.017; Lämmermann et al. (swarms), Nature 2013, DOI 10.1038/nature12175. All verified live (records).
- Kienle et al., Science 2021, DOI 10.1126/science.abe7729. Verified live (abstract): GPCR desensitization is negative feedback that stops neutrophils after high signal.

**Form (from memory):** exit depends on surface S1P1, which falls with recent exposure and recovers inside the node. Hazard h_t = h₀ R_t, with R_{t+1} = R_t + (1 − R_t)/τ − β e_t R_t. History enters only through R.

## 6. What 56 transitions can carry

The classical per-axis chain has 6 parameters; the pooled operator 56; on 8 validation transitions none beat stay-put. I call a form fittable when it stays near the 6-parameter chain (about 10 or fewer, shared across cells). Fittable means estimable without more free numbers than the data support, not that it will beat stay-put. The minimal state extension and count for each mechanism is the list below.

## Forms the model could adopt

1. **Exponential trace (hysteresis, shared).** Added: m_t ∈ ℝ⁸. Equation: m_{t+1} = (1 − λ)m_t + λq_t; axis-a flip probability p_a(1 + g_a(m_t − q_t)_a). Parameters: 6 + 1 + 3 = 10. Fittable: yes, marginal.
2. **Persistence kernel (one hidden degree of freedom).** Added: last step Δ_t = q_t − q_{t−1}. Equation: q_{t+1} = Pq_t + aΔ_t, renormalized; wave facet: ψ_{t+1} = Uψ_t + a(ψ_t − ψ_{t−1}), renormalized. Parameters: 7 (or 9 per axis). Fittable: yes.
3. **Shared bioelectric setpoint.** Added: setpoint s_a per axis. Equation: s_{a,t+1} = s_{a,t} + η(x_{a,t} − s_{a,t}); flip rate rises with distance from s_a. Parameters: 8. Fittable: yes, marginal.
4. **Per-cell hidden switch (chromatin, Bintu).** Added: binary h_i per cell. Equation: hidden Markov model, chain rates depend on h. Parameters: 14 or more. Fittable: no.
5. **Per-cell voltage setpoint (Levin).** Added: V_i per cell, coupled on Q₃. Equation: dV_i/dt = f(V_i) + GΣ_j(V_j − V_i). Parameters: about 13. Fittable: no.
6. **Landscape with basins (Waddington, Wang et al.).** Added: depth U_i per cell, no hidden state. Equation: p(i→j) = r·min(1, exp(−(U_j − U_i)/T)) on Q₃ neighbours. Parameters: 8. Fittable: yes, marginal. Markov; memory is metastability.
7. **Egress hazard (S1P1, desensitization).** Added: R per fact. Equation: R_{t+1} = R_t + (1 − R_t)/τ − βe_tR_t; outward crossing of the cone radius at hazard h₀R_t. Parameters: 3. Fittable: yes, if the series has enough outward crossings.
8. **Full second-order chain.** Added: previous cell. Equation: P(i_{t+1} | i_t, i_{t−1}). Parameters: 448. Fittable: no.
