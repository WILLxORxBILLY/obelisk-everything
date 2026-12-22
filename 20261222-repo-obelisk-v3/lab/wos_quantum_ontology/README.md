# Web of Science (`WOS-5736`) Quantum Ontology

Sealed out-of-sample benchmark putting the low-rank quantum ontology dictionary (`engine/coherent_bridge/quantum_ontology.py`) to work on `5,736` published scientific paper abstracts across `3` parent domains (`ECE`, `Psychology`, `Biochemistry`) and `11` child subfields (Kowsari et al. 2017/2019, DOI `10.17632/9rw3vkcfy4.6`).

## Reproduce

```bash
.venv/bin/python lab/wos_quantum_ontology/prepare.py /tmp/obelisk_wos_work
.venv/bin/python lab/wos_quantum_ontology/run.py --phase dev
.venv/bin/python lab/wos_quantum_ontology/run.py --phase test
```

Interactive 3D cone + Hilbert-space replay (`[R-028]`): [`replay.html`](replay.html). Protocol and seal: [`protocol.md`](protocol.md), [`seal.sha256`](seal.sha256). The seal is not a pre-test record. It was rewritten after the test was scored, to cover the prose and docstring correction that `protocol.md` §2 discloses ("A prose correction after the scored run"). It therefore attests post-scoring bytes: the scored `run.py` (`3868fa5f…`, hash given in the protocol) is not preserved in the repository, and the sealed `run.py` is `63c492ec…`. The seal also does not cover the imported engine module `engine/coherent_bridge/quantum_ontology.py`, which `00b1c13` changed after this run was recorded.

## Sealed Held-Out Test Results (`n = 1,148` papers)

`ObeliskSystem` runs with `reference=ApexReference(apex_alpha=-2.0, resolution=(3, 6), cutoff=(0.45, 0.9), window=40)` (`state_dim = 54`) and `14` `SmoothCell` sites (`3` parent bands + `11` wide-span parent-to-child relation cells). Leaf azimuths are L-BFGS-fit on the training TF-IDF cosine matrix; the height edges `a` and `b` are fixed formulas of training centroid norms. The run records `placement_source = "learned"`. The `11` evolved ontology prototypes span an `r = 11` bosonic mode frame `Q`.

### 1. Three-Round Physical Homodyne Inquiry (`M = 3` reads, vacuum floor `1/2`, `ζ = 0.55`)

| Policy | Leaf Acc (11-way) | Parent Acc (3-way) | Seam Leaf Acc (`n = 323`) | Leaf NLL | Mean Extracted Energy |
|---|---:|---:|---:|---:|---:|
| `adaptive_quantum` | **51.4%** | 83.5% | **46.7%** | **1.515** | 1.598 |
| `hard_tree_hdltex` | 46.4% | 69.5% | 35.3% | 4.933 | 1.327 |
| `fixed_schedule` | 42.6% | **85.5%** | 40.2% | 1.564 | 1.536 |
| `gaussianized_moment` | 37.5% | 78.9% | 30.3% | 1.634 | 1.536 |

### 2. Two-Round Matched-Extraction Test (Breaking the 4-Record Flat-Square Tie)

Unlike the symmetric 2-mode 4-record comparator (`referential-continuation.md`), where adaptive switching vanished under a matched extraction cap, the 11-leaf branching ontology resolves a **`+0.091672`-nat** leaf-entropy improvement (`1.418298 -> 1.326626` nats, grid refinement `3.9e-4`) **while extracting `7.3%` less signal energy than the fixed winner** (`1.101975` vs `1.188624`). After `parent_ece_vs_bio`, the adaptive rule's round-2 mass is `49.7%` on `parent_psych_vs_rest`, `38.4%` on `sub_bio_78_vs_910`, and `11.9%` on `sub_ece_1_vs_02`. Expected within-parent entropy is `0.9441` nats, against `1.1119` nats for the fixed winner.

### 3. Precision Byte-Span Retrieval (`menu` / `route` / `routed_order`)

| Retrieval Method | Leaf Hit@3 | Parent Hit@3 | Seam Leaf Hit@3 | Avg Tokens / Query | Corpus Skipped |
|---|---:|---:|---:|---:|---:|
| `quantum_ontology_order` | 64.3% | 87.4% | **64.7%** | 84.3 (headline spans) | 70.7% excluded at routing, after full-corpus lexical scoring |
| `hard_tree_routed_order` | 51.3% | 69.5% | 39.3% | 84.0 (headline spans) | not recorded |
| `grep_top_3_whole_abstract` | **87.3%** | **97.0%** | — | 1,043.6 (whole abstracts) | 0.0% |
| `read_all` ceiling | 100.0% | 100.0% | 100.0% | 897,510 | 0.0% |

**The token columns compare output formatting, not routing.** *(Corrected 2026-12-05. An earlier version of this section, and of the manifest, presented the routed arm as skipping `70.7%` of the corpus and serving `91.9%` fewer tokens than grep, at `12.4x` lower cost.)* Both routed arms receive grep's own full-corpus term-overlap scores: `run.py` passes the same `row_ov` row to `routed_order` that ranks grep's top 3, and `routed_order` multiplies it into its ranking (`run.py:654–685`). So the `70.7%` exclusion happens after every training document has already been lexically scored; it does not measure lexical work avoided. grep's hit@3 depends only on which three document IDs it ranks first, while its token count charges those documents' whole abstracts. Serving the headline spans of grep's same top three would leave its `87.3%` leaf hit@3 unchanged at roughly the `~84`-token headline budget the routed arms use. That figure is an inference from the ranking code, not a separate run; no grep-headline arm was executed. At that matched budget grep's `87.3%` exceeds the routed arm's `64.3%`, so the token comparison favours grep, not the ontology route.

What stands is the matched comparison between the two routed arms. At an equal `~84`-token headline budget, with the same lexical scores, keeping the coherent mixture posterior beats hard parent-tree routing by `+13.0` percentage points overall and `+25.4` percentage points on cross-domain seam queries (`n = 323`, one subset shared by both arms).

### 4. Unseen-Subfield Ontology Refinement (`10 -> 11` Distinctions)

Holding out `Bio:Northern_blotting` (`rank = 10`): `OntologyDictionary` rejects undeclared assignment (`KeyError`), `observable_leakage` detects the `PCR vs Northern_blotting` contrast port leaking outside the 10-leaf frame (`0.5312 -> 9.3e-16` after 1-mode refinement), and `insert_ontology_distinction` (`ObeliskSystem.refine_cells`, `13 -> 14` cells) conserves total trace to `8.9e-16`.
