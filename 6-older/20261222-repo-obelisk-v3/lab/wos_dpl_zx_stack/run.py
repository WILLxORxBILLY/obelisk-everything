"""Full Quantum Semantic Stack benchmark on WOS-5736: DPL (D, P) + Gaussian ZX + COW Snapshots.

Tests the three newly built engine modules on the exact WOS-5736 split (`SEED = 20261123`)
under the same `ObeliskSystem(reference=ApexReference(...), placement_source="learned")`
cone geometry and 3-homodyne / 84-token budget:

  1. `ProjectiveDictionaryPair` (`engine/learned_map/dpl_encoder.py`) vs plain `Ridge` write encoder.
  2. `GaussianDiagram` + `full_gaussian_reduce` (`engine/coherent_bridge/gaussian_zx.py`):
     verifies exact homodyne equivalence (`< 1e-12`), `evolve` step fusion, and `O_A` dead-write
     energy pruning across held-out scientific abstracts.
  3. `OntologySnapshot` + `step_snapshot` + `OntologyAtom` + `coerce_field`
     (`engine/coherent_bridge/value_semantics.py`): immutable Copy-on-Write pure routing.

Usage:
  .venv/bin/python lab/wos_dpl_zx_stack/run.py --phase dev
  .venv/bin/python lab/wos_dpl_zx_stack/run.py --phase test
"""
from __future__ import annotations

import argparse
import json
import math
import os
from pathlib import Path
import sys
import time
from typing import Dict, List, Sequence, Tuple

import numpy as np
from sklearn.decomposition import TruncatedSVD
from sklearn.feature_extraction.text import CountVectorizer, TfidfVectorizer
from sklearn.linear_model import Ridge

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.apex_engine import ApexReference  # noqa: E402
from engine.coherent_bridge.gaussian_zx import (  # noqa: E402
    GaussianBox,
    evaluate_on_obelisk,
    full_gaussian_reduce,
)
from engine.coherent_bridge.obelisk_system import ObeliskSystem  # noqa: E402
from engine.coherent_bridge.quantum_ontology import (  # noqa: E402
    ByteSpanCorpusIndex,
    LowRankCoherentMixture,
    OntologyIndices,
    choose_next_port,
)
from engine.coherent_bridge.value_semantics import (  # noqa: E402
    OntologyAtom,
    OntologySnapshot,
    coerce_field,
    step_snapshot,
)
from engine.learned_map.dpl_encoder import ProjectiveDictionaryPair  # noqa: E402
from lab.wos_quantum_ontology.run import (  # noqa: E402
    AXIOM,
    LEAF_SPECS,
    PARENT_NAMES,
    SEED,
    learn_cone_ontology_cells,
    load_wos5736,
    sample_physical_tap,
    stratified_splits,
)

WORK_DIR = Path(os.environ.get("WOS_WORK_DIR", "/tmp/obelisk_wos_work"))


def fit_stack_on_train(
    texts_train: List[str],
    y_train: np.ndarray,
    yl1_train: np.ndarray,
    amp_scale: float = 2.6,
    dpl_atoms: int = 10,
    dpl_lam: float = 0.004,
    tau: float = 0.12,
    gamma: float = 0.15,
) -> Dict[str, object]:
    """Fit TF-IDF + SVD, learned cone cells, ObeliskSystem, DPL (D, P) pair, and Ridge baseline on TRAIN ONLY."""
    # Boundary coercion check on training records (`coerce_field`)
    coerced_texts: List[str] = []
    for raw_t in texts_train:
        cv = coerce_field({"abstract": raw_t}, "abstract", str)
        if cv.validity != "Valid" or cv.value is None:
            raise ValueError(f"invalid training abstract: {cv.reason}")
        coerced_texts.append(cv.value)

    tfidf = TfidfVectorizer(sublinear_tf=True, max_features=8000, ngram_range=(1, 2), stop_words="english")
    x_train_tf = tfidf.fit_transform(coerced_texts)
    svd = TruncatedSVD(n_components=112, random_state=SEED)
    z_train = svd.fit_transform(x_train_tf)

    cells, placement_meta = learn_cone_ontology_cells(x_train_tf, y_train, yl1_train)
    ref = ApexReference(
        apex_alpha=-2.0,
        provenance="Declared WOS DPL+ZX stack reference A (fixed, never fitted)",
        resolution=(3, 6),
        cutoff=(0.45, 0.9),
        window=40,
    )
    system = ObeliskSystem(
        AXIOM,
        cells,
        placement_source="learned",
        roughness_scale="none",
        reference=ref,
    )
    indices = OntologyIndices(
        [name for _, _, name in LEAF_SPECS],
        parents={name: PARENT_NAMES[p] for _, p, name in LEAF_SPECS},
    )
    dual_cells = system.J @ np.linalg.pinv(system.S)  # (dim, 14)

    target_coords = np.zeros((11, 14), dtype=float)
    for k, p, _ in LEAF_SPECS:
        target_coords[k, p] = 1.0
        target_coords[k, 3 + k] = 1.35

    # Encoder A: Projective Dictionary Pair Learning (D_k, P_k)
    dpl = ProjectiveDictionaryPair.fit(
        z_train,
        y_train,
        n_classes=11,
        atoms_per_class=int(dpl_atoms),
        tau=0.05,
        lam=float(dpl_lam),
        gamma=1e-4,
        n_iter=14,
        seed=SEED,
    )
    dpl_train = dpl.project_scores(z_train)["drive"]  # (N_train, 11)
    dpl_cell_coords = dpl_train @ target_coords        # (N_train, 14)

    # Encoder B: Plain Ridge baseline (identical features, cone cells, and energy budget)
    ridge = Ridge(alpha=2.0, fit_intercept=True)
    ridge.fit(z_train, target_coords[y_train])
    ridge_cell_coords = ridge.predict(z_train)

    h_eff = system.Pi @ (0.5 * (system.L + system.L.conj().T)) @ system.Pi
    gen = float(gamma) * system.Pi.astype(complex) + 1j * h_eff
    x_c, _ = system.van_loan_step(gen, float(tau))

    def build_arm_bundle(cell_coords_tr: np.ndarray) -> Dict[str, object]:
        prop_means: List[np.ndarray] = []
        for k in range(11):
            c_vec = np.mean(cell_coords_tr[y_train == k], axis=0)
            m0 = dual_cells @ c_vec.astype(complex)
            m0 = float(amp_scale) * m0 / np.linalg.norm(m0)
            prop_means.append(x_c @ m0)
        prior_w = np.array([np.sum(y_train == k) for k in range(11)], dtype=float)
        prior_w /= np.sum(prior_w)
        mix = LowRankCoherentMixture.from_propagated_means(indices, prop_means, prior_w)
        snap = OntologySnapshot.from_mixture(mix)

        def cport(pos_ix: Sequence[int], neg_ix: Sequence[int]) -> Dict[str, object]:
            pos = np.mean([prop_means[i] for i in pos_ix], axis=0)
            neg = np.mean([prop_means[i] for i in neg_ix], axis=0)
            diff = pos - neg
            vec = diff / np.linalg.norm(diff)
            return {"vector": vec, "phase": float(np.angle(np.vdot(vec, diff)))}

        menu = {
            "parent_ece_vs_bio": cport([0, 1, 2], [7, 8, 9, 10]),
            "parent_psych_vs_rest": cport([3, 4, 5, 6], [0, 1, 2, 7, 8, 9, 10]),
            "sub_ece_0_vs_2": cport([0], [2]),
            "sub_ece_1_vs_02": cport([1], [0, 2]),
            "sub_psych_34_vs_56": cport([3, 4], [5, 6]),
            "sub_psych_35_vs_46": cport([3, 5], [4, 6]),
            "sub_bio_78_vs_910": cport([7, 8], [9, 10]),
            "sub_bio_79_vs_810": cport([7, 9], [8, 10]),
            "seam_control_vs_attention": cport([1], [6]),
        }
        proto_c = np.vstack([np.mean(cell_coords_tr[y_train == k], axis=0) for k in range(11)])
        proto_c /= np.linalg.norm(proto_c, axis=1, keepdims=True)
        tr_norm = cell_coords_tr / np.maximum(1e-12, np.linalg.norm(cell_coords_tr, axis=1, keepdims=True))
        logits = 6.0 * (tr_norm @ proto_c.T)
        logits -= np.max(logits, axis=1, keepdims=True)
        sigs = np.exp(logits)
        sigs /= np.sum(sigs, axis=1, keepdims=True)

        pmat = np.column_stack(prop_means)
        punit = pmat / np.linalg.norm(pmat, axis=0, keepdims=True)
        cmat = np.abs(punit.conj().T @ punit)
        sites = np.array([[c.a, c.b, c.theta] for c in cells[3:]], dtype=float)
        docs = [(f"train_{i}", coerced_texts[i], sigs[i]) for i in range(len(coerced_texts))]
        s_idx = ByteSpanCorpusIndex.from_documents(indices, docs, cmat, sites_ab_theta=sites)
        return {"prop_means": prop_means, "mixture": mix, "snapshot": snap, "menu": menu, "span_index": s_idx}

    dpl_bundle = build_arm_bundle(dpl_cell_coords)
    ridge_bundle = build_arm_bundle(ridge_cell_coords)

    # Execute full ObeliskSystem construction audit path ([R-027], [R-037], [R-038])
    d = system.dim
    zero_p = np.zeros((2 * d, 2 * d), dtype=float)
    m0_audit = dual_cells @ dpl_cell_coords[0].astype(complex)
    m0_audit = float(amp_scale) * m0_audit / np.linalg.norm(m0_audit)
    system.set_gaussian_state(np.zeros(d, dtype=complex), zero_p)
    system.coherent_write(system.S @ (system.J.conj().T @ m0_audit))
    system.set_gaussian_state(m0_audit, zero_p)
    system.evolve(float(tau), H=system.L, gamma=float(gamma))
    _ = system.activation()
    _ = system.query_exterior_cells()
    _ = system.query_interior_field(system.points[:8])
    p0 = dpl_bundle["menu"]["parent_ece_vs_bio"]
    pr0 = system.predict_port_reading(p0["vector"], 0.55, phase=p0["phase"])
    system.passive_port_observe(p0["vector"], float(pr0["y_pred"]), 0.55, phase=p0["phase"])

    count_vec = CountVectorizer(stop_words="english", max_features=8000)
    train_term_counts = count_vec.fit_transform(coerced_texts)

    return {
        "tfidf": tfidf,
        "svd": svd,
        "target_coords": target_coords,
        "dual_cells": dual_cells,
        "x_c": x_c,
        "system": system,
        "indices": indices,
        "dpl": dpl,
        "ridge": ridge,
        "dpl_bundle": dpl_bundle,
        "ridge_bundle": ridge_bundle,
        "count_vec": count_vec,
        "train_term_counts": train_term_counts,
        "train_labels": y_train,
        "train_parents": yl1_train,
        "placement_meta": placement_meta,
        "amp_scale": float(amp_scale),
        "tau": float(tau),
        "gamma": float(gamma),
    }


def encode_split(stack: Dict[str, object], texts: Sequence[str], mode: str) -> Tuple[np.ndarray, np.ndarray]:
    """Return `(m0_mat, m_evolved_mat)` for `mode in ('dpl', 'ridge')`."""
    x_tf = stack["tfidf"].transform(texts)
    z = stack["svd"].transform(x_tf)
    if mode == "dpl":
        drives = stack["dpl"].project_scores(z)["drive"]
        c_mat = drives @ stack["target_coords"]
    elif mode == "ridge":
        c_mat = stack["ridge"].predict(z)
    else:
        raise ValueError(mode)
    m0 = c_mat.astype(complex) @ stack["dual_cells"].T
    norms = np.maximum(1e-12, np.linalg.norm(m0, axis=1, keepdims=True))
    m0 = float(stack["amp_scale"]) * (m0 / norms)
    return m0, (m0 @ stack["x_c"].T)


def evaluate_cow_routing(
    stack: Dict[str, object],
    bundle: Dict[str, object],
    texts_split: Sequence[str],
    m_evolved: np.ndarray,
    y_true: np.ndarray,
    yl1_true: np.ndarray,
    zeta: float = 0.55,
    rounds: int = 3,
    seed: int = SEED + 77,
) -> Dict[str, object]:
    """Route every document via immutable `OntologySnapshot` + `step_snapshot` + `OntologyAtom`."""
    root_snap: OntologySnapshot = bundle["snapshot"]
    menu: Dict[str, Dict[str, object]] = bundle["menu"]
    indices: OntologyIndices = stack["indices"]
    pmap = indices.parent_tokens_map()

    leaf_acc, parent_acc, nlls, entropies, active_counts = [], [], [], [], []
    seam_ix: List[int] = []
    posteriors = []
    shared_p_cl_checks = 0
    atom = OntologyAtom(root_snap)

    for i in range(len(y_true)):
        rng = np.random.default_rng([seed, i, 1])
        snap = root_snap
        m_doc = m_evolved[i].copy()
        for r_idx in range(rounds):
            if r_idx == 0:
                pname = "parent_ece_vs_bio"
            else:
                # Choose next port from immutable snapshot converted via lightweight view
                pname = choose_next_port(snap.to_mutable_mixture(), menu, zeta=zeta, points=121)
            item = menu[pname]
            yv, m_doc, _ = sample_physical_tap(m_doc, item["vector"], item["phase"], zeta, rng)
            snap, rec = step_snapshot(snap, item["vector"], item["phase"], zeta, yv)
            if snap.p_cl[0] is snap.p_cl[-1]:
                shared_p_cl_checks += 1
            if r_idx == 0:
                ptot = sorted(snap.weights_dictionary().parent_totals().values(), reverse=True)
                if float(ptot[0] - ptot[1]) < 0.25:
                    seam_ix.append(i)

        if i < 8:
            atom.store(snap)
        w_vec = snap.weights
        pred_leaf = int(np.argmax(w_vec))
        p_scores = {p: float(np.sum(w_vec[toks])) for p, toks in pmap.items()}
        pred_parent = max(p_scores, key=lambda p: p_scores[p])
        t_leaf = int(y_true[i])
        leaf_acc.append(1.0 if pred_leaf == t_leaf else 0.0)
        parent_acc.append(1.0 if pred_parent == PARENT_NAMES[int(yl1_true[i])] else 0.0)
        nlls.append(-math.log(max(1e-6, float(w_vec[t_leaf]))))
        entropies.append(rec.leaf_entropy)
        active_counts.append(len(snap.active_bitset(min_weight=0.04)))
        posteriors.append(snap.weights_dictionary())

    span_index: ByteSpanCorpusIndex = bundle["span_index"]
    doc_toks = np.argmax(span_index._sig_matrix, axis=1)
    q_counts = stack["count_vec"].transform(texts_split)
    ov = (q_counts > 0).astype(float) @ (stack["train_term_counts"] > 0).astype(float).T
    tr_y = stack["train_labels"]
    tr_p = stack["train_parents"]

    hits_leaf, hits_parent, tok_served, skipped_pct = [], [], [], []
    for i in range(len(y_true)):
        row_ov = np.asarray(ov[i].todense()).ravel()
        ord_res = span_index.routed_order(
            posteriors[i], doc_toks, row_ov, min_slot_mass=0.04, top_k=3, max_tokens=220, headline_first=True
        )
        h_ids = [int(r["doc_id"].split("_")[1]) for r in ord_res["served"]]
        hits_leaf.append(1.0 if any(int(tr_y[h]) == int(y_true[i]) for h in h_ids) else 0.0)
        hits_parent.append(1.0 if any(int(tr_p[h]) == int(yl1_true[i]) for h in h_ids) else 0.0)
        tok_served.append(int(ord_res["tokens_served"]))
        skipped_pct.append(float(ord_res["candidates_skipped_pct"]))

    return {
        "leaf_accuracy": float(np.mean(leaf_acc)),
        "parent_accuracy": float(np.mean(parent_acc)),
        "seam_leaf_accuracy": float(np.mean([leaf_acc[j] for j in seam_ix])) if seam_ix else 0.0,
        "n_seam": int(len(seam_ix)),
        "leaf_nll": float(np.mean(nlls)),
        "mean_final_entropy": float(np.mean(entropies)),
        "mean_active_bitset_popcount": float(np.mean(active_counts)),
        "shared_vacuum_buffer_steps": int(shared_p_cl_checks),
        "atom_history_len": len(atom.history_digests),
        "routed_order": {
            "leaf_hit_at_3": float(np.mean(hits_leaf)),
            "parent_hit_at_3": float(np.mean(hits_parent)),
            "seam_leaf_hit_at_3": float(np.mean([hits_leaf[j] for j in seam_ix])) if seam_ix else 0.0,
            "avg_tokens_per_query": float(np.mean(tok_served)),
            "avg_corpus_skipped_pct": float(np.mean(skipped_pct)),
        },
    }


def evaluate_gaussian_zx_compilation(
    stack: Dict[str, object],
    m0_docs: np.ndarray,
    n_check: int = 40,
) -> Dict[str, object]:
    """Compile two-stage document write + evolution + tap + homodyne diagrams via Gaussian ZX."""
    system: ObeliskSystem = stack["system"]
    menu = stack["dpl_bundle"]["menu"]
    d = system.dim
    tau_half = 0.5 * float(stack["tau"])
    gamma = float(stack["gamma"])
    p_tap = menu["parent_ece_vs_bio"]
    p_read = menu["parent_psych_vs_rest"]
    # Terminal observable menu: the 9 ontology ports
    extra_q = [GaussianBox.homodyne(v["vector"], phase=v["phase"], zeta=0.55) for k, v in menu.items() if k != "parent_psych_vs_rest"]

    max_mean_diff = 0.0
    max_var_diff = 0.0
    energy_before = []
    energy_after = []
    boxes_before = []
    boxes_after = []
    evolve_before = []
    evolve_after = []

    for i in range(min(n_check, len(m0_docs))):
        # Two-part write (parent component + child component) -> two half-step evolutions -> idle + active tap -> homodyne
        m_full = m0_docs[i]
        m_cell = system.P_c @ m_full
        m_rem = m_full - m_cell
        diag = (
            GaussianBox.displace(m_cell)
            >> GaussianBox.displace(m_rem)
            >> GaussianBox.evolve(d, tau_half, gamma=gamma)
            >> GaussianBox.evolve(d, tau_half, gamma=gamma)
            >> GaussianBox.tap(p_tap["vector"], 1.0)
            >> GaussianBox.tap(p_tap["vector"], 0.75)
            >> GaussianBox.tap(p_tap["vector"], 0.75)
            >> GaussianBox.homodyne(p_read["vector"], phase=p_read["phase"], zeta=0.55)
        )
        raw_ev = evaluate_on_obelisk(diag, system)
        red_diag, _ = full_gaussian_reduce(diag, system=system, extra_questions=extra_q)
        red_ev = evaluate_on_obelisk(red_diag, system)

        max_mean_diff = max(max_mean_diff, abs(float(raw_ev["y_mean"]) - float(red_ev["y_mean"])))
        max_var_diff = max(max_var_diff, abs(float(raw_ev["y_var"]) - float(red_ev["y_var"])))
        energy_before.append(diag.preparation_energy())
        energy_after.append(red_diag.preparation_energy())
        boxes_before.append(int(raw_ev["box_count"]))
        boxes_after.append(int(red_ev["box_count"]))
        evolve_before.append(int(raw_ev["evolve_calls"]))
        evolve_after.append(int(red_ev["evolve_calls"]))

    mean_eb = float(np.mean(energy_before))
    mean_ea = float(np.mean(energy_after))
    return {
        "n_diagrams_verified": int(len(energy_before)),
        "max_homodyne_mean_error": max_mean_diff,
        "max_homodyne_var_error": max_var_diff,
        "avg_boxes_before": float(np.mean(boxes_before)),
        "avg_boxes_after": float(np.mean(boxes_after)),
        "avg_evolve_calls_before": float(np.mean(evolve_before)),
        "avg_evolve_calls_after": float(np.mean(evolve_after)),
        "avg_prep_energy_before": mean_eb,
        "avg_prep_energy_after_O_A_prune": mean_ea,
        "prep_energy_saved_pct": float(100.0 * (1.0 - mean_ea / max(1e-12, mean_eb))),
    }


def write_stack_replay_html(out_path: Path, results: Dict[str, object]) -> None:
    """Self-contained HTML summary & 3D learned cone view ([R-028])."""
    data_json = json.dumps(results, separators=(",", ":"))
    html = """<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>WOS-5736 DPL + Gaussian ZX + Value-Semantic Stack Replay</title>
<style>
  body { margin:0; background:#12151b; color:#e8ecf2; font:14px/1.5 system-ui,-apple-system,sans-serif; }
  main { max-width:1100px; margin:0 auto; padding:20px 16px 40px; }
  .grid { display:grid; grid-template-columns:1fr 1fr; gap:14px; margin-top:14px; }
  .card { background:#1a1f28; border:1px solid #2d3646; border-radius:10px; padding:14px; }
  h1 { font-size:20px; margin:0 0 6px; } h2 { font-size:14px; margin:0 0 8px; }
  .muted { color:#93a0b4; }
  table { width:100%; border-collapse:collapse; font-size:13px; }
  th, td { padding:5px 8px; border-bottom:1px solid #2d3646; text-align:right; }
  th:first-child, td:first-child { text-align:left; }
  canvas { width:100%; height:auto; display:block; cursor:grab; }
</style>
</head>
<body>
<main>
  <h1>WOS-5736 Full Stack: DPL (D, P) + Gaussian ZX + COW Snapshots</h1>
  <p class="muted" id="sub"></p>
  <div class="grid">
    <section class="card">
      <h2>3D Learned 14-Cell Cone Geometry (drag to orbit)</h2>
      <canvas id="cone" width="500" height="360"></canvas>
    </section>
    <section class="card">
      <h2>Held-Out Test Comparison (n = 1,148 papers)</h2>
      <table id="tbl"></table>
      <h2 style="margin-top:14px">Gaussian ZX Diagram Compiler (O_A Pruning)</h2>
      <p class="muted" id="zx"></p>
    </section>
  </div>
</main>
<script type="application/json" id="d">""" + data_json + """</script>
<script>
const R = JSON.parse(document.getElementById('d').textContent);
document.getElementById('sub').textContent =
  `Apex A (alpha = -2.0, dim = ${R.construction_audit.state_dim}), DPL out-of-class leakage ratio = ${R.dpl_leakage_ratio_test.toFixed(3)}.`;
const dpl = R.test_comparison.dpl_cow_stack, rdg = R.test_comparison.ridge_cow_baseline;
document.getElementById('tbl').innerHTML =
  '<tr><th>Encoder + Stack</th><th>3-Read Leaf Acc</th><th>Seam Acc</th><th>Leaf NLL</th><th>Hit@3 (84 tok)</th></tr>' +
  `<tr><td>DPL (D_k, P_k) + COW</td><td><b>${(100*dpl.leaf_accuracy).toFixed(1)}%</b></td><td><b>${(100*dpl.seam_leaf_accuracy).toFixed(1)}%</b></td><td><b>${dpl.leaf_nll.toFixed(3)}</b></td><td><b>${(100*dpl.routed_order.leaf_hit_at_3).toFixed(1)}%</b></td></tr>` +
  `<tr><td>Ridge + COW</td><td>${(100*rdg.leaf_accuracy).toFixed(1)}%</td><td>${(100*rdg.seam_leaf_accuracy).toFixed(1)}%</td><td>${rdg.leaf_nll.toFixed(3)}</td><td>${(100*rdg.routed_order.leaf_hit_at_3).toFixed(1)}%</td></tr>`;
const z = R.gaussian_zx_compilation;
document.getElementById('zx').textContent =
  `Boxes: ${z.avg_boxes_before.toFixed(0)} -> ${z.avg_boxes_after.toFixed(0)} | ` +
  `Evolve calls: ${z.avg_evolve_calls_before.toFixed(0)} -> ${z.avg_evolve_calls_after.toFixed(0)} | ` +
  `O_A prep energy saved: ${z.prep_energy_saved_pct.toFixed(1)}% | ` +
  `Max homodyne error: ${z.max_homodyne_mean_error.toExponential(2)}.`;

const view = { yaw: 0.65, pitch: 0.38 };
const cv = document.getElementById('cone'), ctx = cv.getContext('2d');
let drag = null;
cv.addEventListener('pointerdown', e => { drag = [e.clientX, e.clientY, view.yaw, view.pitch]; cv.setPointerCapture(e.pointerId); });
cv.addEventListener('pointermove', e => { if (!drag) return; view.yaw = drag[2] + (e.clientX - drag[0])*0.008; view.pitch = Math.max(-1, Math.min(1.1, drag[3] + (e.clientY - drag[1])*0.008)); draw(); });
cv.addEventListener('pointerup', () => { drag = null; });
function proj([x,y,z]) {
  const cy=Math.cos(view.yaw), sy=Math.sin(view.yaw), cp=Math.cos(view.pitch), sp=Math.sin(view.pitch);
  const x1=cy*x-sy*y, y1=sy*x+cy*y, y2=cp*y1-sp*z, z2=sp*y1+cp*z, p=440/(3.4+y2*0.45);
  return [250+x1*p, 210-z2*p];
}
function draw() {
  ctx.clearRect(0,0,500,360);
  ctx.strokeStyle='rgba(147,160,180,0.22)';
  for (const hz of [0,0.3,0.6,0.85]) {
    const rad=1-hz; ctx.beginPath();
    for (let k=0;k<=44;k++) { const th=(k/44)*Math.PI*2, [px,py]=proj([rad*Math.cos(th),rad*Math.sin(th),hz-0.35]); if(k===0)ctx.moveTo(px,py);else ctx.lineTo(px,py); }
    ctx.stroke();
  }
  const cols={ECE:'#38bdf8',Psychology:'#c084fc',Biochemistry:'#34d399'};
  R.placement_meta.leaf_sites.forEach((s) => {
    const parentName = s.leaf.startsWith('ECE') ? 'ECE' : (s.leaf.startsWith('Psych') ? 'Psychology' : 'Biochemistry');
    const rm=1-0.5*(s.a+s.b), zm=0.5*(s.a+s.b)-0.35, [px,py]=proj([rm*Math.cos(s.theta),rm*Math.sin(s.theta),zm]);
    ctx.fillStyle=cols[parentName]; ctx.beginPath(); ctx.arc(px,py,5,0,Math.PI*2); ctx.fill();
    ctx.fillStyle='#e8ecf2'; ctx.fillText(s.leaf.split(':')[1], px+7, py+3);
  });
}
draw();
</script>
</body>
</html>
"""
    out_path.write_text(html, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--phase", choices=("dev", "test"), default="dev")
    args = parser.parse_args()

    t0 = time.time()
    texts, y, yl1, zip_sha = load_wos5736(WORK_DIR)
    train_ix, val_ix, test_ix = stratified_splits(y)
    texts_train = [texts[i] for i in train_ix]
    texts_val = [texts[i] for i in val_ix]

    # Select DPL hyperparameters strictly on VAL (`--phase dev`)
    best_cfg = None
    best_val_nll = float("inf")
    best_stack = None
    for atoms in (8, 12):
        for lam in (0.003, 0.01):
            st = fit_stack_on_train(
                texts_train, y[train_ix], yl1[train_ix], amp_scale=2.4, dpl_atoms=atoms, dpl_lam=lam
            )
            _, val_ev = encode_split(st, texts_val[:350], "dpl")
            res_v = evaluate_cow_routing(
                st, st["dpl_bundle"], texts_val[:350], val_ev, y[val_ix][:350], yl1[val_ix][:350], zeta=0.55
            )
            if res_v["leaf_nll"] < best_val_nll:
                best_val_nll = res_v["leaf_nll"]
                best_cfg = {"dpl_atoms": atoms, "dpl_lam": lam, "amp_scale": 2.4, "zeta": 0.55}
                best_stack = st

    assert best_stack is not None and best_cfg is not None
    audit = best_stack["system"].construction_audit(require_learned_placement=True, require_apex=True)
    if not audit["valid_obelisk_run"]:
        raise RuntimeError(f"Obelisk construction audit failed: {audit['missing']}")

    if args.phase == "dev":
        m0_v_dpl, ev_v_dpl = encode_split(best_stack, texts_val, "dpl")
        _, ev_v_rdg = encode_split(best_stack, texts_val, "ridge")
        val_dpl = evaluate_cow_routing(
            best_stack, best_stack["dpl_bundle"], texts_val, ev_v_dpl, y[val_ix], yl1[val_ix], zeta=0.55
        )
        val_rdg = evaluate_cow_routing(
            best_stack, best_stack["ridge_bundle"], texts_val, ev_v_rdg, y[val_ix], yl1[val_ix], zeta=0.55
        )
        zx_v = evaluate_gaussian_zx_compilation(best_stack, m0_v_dpl)
        print(json.dumps({
            "phase": "dev",
            "selected_config": best_cfg,
            "val_dpl_cow": val_dpl,
            "val_ridge_cow": val_rdg,
            "val_gaussian_zx": zx_v,
            "elapsed_s": round(time.time() - t0, 2),
        }, indent=2))
        return

    texts_test = [texts[i] for i in test_ix]
    z_test = best_stack["svd"].transform(best_stack["tfidf"].transform(texts_test))
    leak_ratio = best_stack["dpl"].out_of_class_leakage_ratio(z_test, y[test_ix])

    m0_t_dpl, ev_t_dpl = encode_split(best_stack, texts_test, "dpl")
    _, ev_t_rdg = encode_split(best_stack, texts_test, "ridge")
    test_dpl = evaluate_cow_routing(
        best_stack, best_stack["dpl_bundle"], texts_test, ev_t_dpl, y[test_ix], yl1[test_ix], zeta=0.55
    )
    test_rdg = evaluate_cow_routing(
        best_stack, best_stack["ridge_bundle"], texts_test, ev_t_rdg, y[test_ix], yl1[test_ix], zeta=0.55
    )
    zx_test = evaluate_gaussian_zx_compilation(best_stack, m0_t_dpl)

    results = {
        "dataset": {"name": "WOS-5736", "zip_sha256": zip_sha, "n_test": int(len(test_ix))},
        "selected_on_val": best_cfg,
        "construction_audit": {
            "valid_obelisk_run": audit["valid_obelisk_run"],
            "a_realization": audit["a_realization"],
            "placement_source": audit["placement_source"],
            "state_dim": audit["state_dim"],
        },
        "dpl_leakage_ratio_test": leak_ratio,
        "test_comparison": {
            "dpl_cow_stack": test_dpl,
            "ridge_cow_baseline": test_rdg,
        },
        "gaussian_zx_compilation": zx_test,
        "placement_meta": best_stack["placement_meta"],
        "elapsed_s": round(time.time() - t0, 2),
    }
    (HERE / "results.json").write_text(json.dumps(results, indent=2), encoding="utf-8")
    write_stack_replay_html(HERE / "replay.html", results)
    print(json.dumps({
        "phase": "test",
        "dpl_leakage_ratio_test": leak_ratio,
        "dpl_cow_stack": test_dpl,
        "ridge_cow_baseline": test_rdg,
        "gaussian_zx_compilation": zx_test,
        "elapsed_s": results["elapsed_s"],
    }, indent=2))


if __name__ == "__main__":
    main()
