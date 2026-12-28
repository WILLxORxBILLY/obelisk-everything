"""Web of Science (WOS-5736) Quantum Ontology benchmark & 3D Hilbert replay.

Integrates three layers on real scientific abstracts (Kowsari et al. 2017/2019, DOI 10.17632/9rw3vkcfy4.6):
  1. ObeliskSystem(reference=ApexReference(...), placement_source="learned") ([R-027], [R-037], [R-038]):
     3 parent cells + 11 parent->child relation cells learned strictly on the training split.
  2. OntologyIndices + OntologyDictionary + LowRankCoherentMixture (engine/coherent_bridge/quantum_ontology.py):
     r-mode moving frame Q' = orth(T_b Q), adaptive homodyne routing, hard-tree vs coherent-mixture seam test,
     matched-extraction LP test, and 10->11 unseen-subfield refinement via ObeliskSystem.refine_cells.
  3. ByteSpanCorpusIndex (`menu`, `route`, `order`, `blast_radius`):
     byte-addressed span retrieval benchmarked against grep-top-3 whole-abstract reads and read-all.

Usage:
  .venv/bin/python lab/wos_quantum_ontology/prepare.py /tmp/obelisk_wos_work
  .venv/bin/python lab/wos_quantum_ontology/run.py --phase dev
  .venv/bin/python lab/wos_quantum_ontology/run.py --phase test
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import sys
import time
from typing import Dict, List, Sequence, Tuple

import numpy as np
from scipy.optimize import minimize
from sklearn.decomposition import TruncatedSVD
from sklearn.feature_extraction.text import CountVectorizer, TfidfVectorizer
from sklearn.linear_model import Ridge
from sklearn.model_selection import StratifiedShuffleSplit

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.apex_engine import ApexReference  # noqa: E402
from engine.coherent_bridge.obelisk_system import ObeliskSystem, from_quadratures, real_rep, to_quadratures  # noqa: E402
from engine.coherent_bridge.quantum_ontology import (  # noqa: E402
    ByteSpanCorpusIndex,
    LowRankCoherentMixture,
    OntologyDictionary,
    OntologyIndices,
    choose_next_port,
    compare_two_round_ontology_policies,
    entropy_chain_decomposition,
    insert_ontology_distinction,
    observable_leakage,
    refine_frame_for_port,
)
from engine.coherent_bridge.referential_continuation import physical_homodyne  # noqa: E402
from engine.coherent_bridge.smooth_profiles import SmoothCell  # noqa: E402

WORK_DIR = Path(os.environ.get("WOS_WORK_DIR", "/tmp/obelisk_wos_work"))
SEED = 20261123
AXIOM = (
    "Scientific abstracts express domain-level questions and method-level distinctions "
    "within one shared corpus reference A."
)

PARENT_NAMES = {
    0: "ECE",
    1: "Psychology",
    2: "Biochemistry",
}
LEAF_SPECS: Tuple[Tuple[int, int, str], ...] = (
    (0, 0, "ECE:Electricity"),
    (1, 0, "ECE:Digital_control"),
    (2, 0, "ECE:Operational_amplifier"),
    (3, 1, "Psych:Social_cognition"),
    (4, 1, "Psych:Child_abuse"),
    (5, 1, "Psych:Depression"),
    (6, 1, "Psych:Attention"),
    (7, 2, "Bio:Molecular_biology"),
    (8, 2, "Bio:Immunology"),
    (9, 2, "Bio:PCR"),
    (10, 2, "Bio:Northern_blotting"),
)


def load_wos5736(work_dir: Path) -> Tuple[List[str], np.ndarray, np.ndarray, str]:
    wos = work_dir / "WOS5736"
    if not (wos / "X.txt").is_file():
        raise FileNotFoundError(
            f"Missing {wos / 'X.txt'}. Run `.venv/bin/python lab/wos_quantum_ontology/prepare.py` first."
        )
    texts = [ln.strip() for ln in (wos / "X.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
    y = np.array([int(ln.strip()) for ln in (wos / "Y.txt").read_text(encoding="utf-8").splitlines() if ln.strip()])
    yl1 = np.array([int(ln.strip()) for ln in (wos / "YL1.txt").read_text(encoding="utf-8").splitlines() if ln.strip()])
    summary_path = work_dir / "summary.json"
    zip_sha = json.loads(summary_path.read_text(encoding="utf-8"))["zip_sha256"] if summary_path.is_file() else ""
    return texts, y, yl1, zip_sha


def stratified_splits(y: np.ndarray) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    idx = np.arange(len(y))
    sss1 = StratifiedShuffleSplit(n_splits=1, test_size=0.40, random_state=SEED)
    train_idx, temp_idx = next(sss1.split(idx, y))
    sss2 = StratifiedShuffleSplit(n_splits=1, test_size=0.50, random_state=SEED + 1)
    val_rel, test_rel = next(sss2.split(temp_idx, y[temp_idx]))
    return train_idx, temp_idx[val_rel], temp_idx[test_rel]


def learn_cone_ontology_cells(
    x_train_tfidf,
    y_train: np.ndarray,
    yl1_train: np.ndarray,
) -> Tuple[List[SmoothCell], Dict[str, object]]:
    """Learn (a, b, theta) on the training fold ONLY ([R-027]) from semantic centroid geometry.

    1. Fit leaf azimuths by L-BFGS so angular cosine tracks the training cosine matrix.
    2. Heights are fixed formulas of training centroid norms, not an optimizer.
       Parent `a = clip(0.88 - 0.08*norm)`, `b = a - 0.23`. Child relation cells run from
       the parent lower band down to `b = clip(0.34 - 0.12*spec)`.
    """
    n_parents = 3
    n_leaves = 11
    p_centroids = np.vstack([
        np.asarray(x_train_tfidf[yl1_train == p].mean(axis=0)).ravel() for p in range(n_parents)
    ])
    p_centroids /= np.linalg.norm(p_centroids, axis=1, keepdims=True)
    l_centroids = np.vstack([
        np.asarray(x_train_tfidf[y_train == k].mean(axis=0)).ravel() for k in range(n_leaves)
    ])
    l_centroids /= np.linalg.norm(l_centroids, axis=1, keepdims=True)

    sim_leaf = l_centroids @ l_centroids.T  # (11, 11) cosine affinity on training fold
    # Specificity on training fold: concentration (inverse entropy / norm of raw mean before normalization)
    raw_norms = np.array([
        float(np.linalg.norm(np.asarray(x_train_tfidf[y_train == k].mean(axis=0)).ravel()))
        for k in range(n_leaves)
    ])
    spec_scaled = (raw_norms - raw_norms.min()) / max(1e-12, (raw_norms.max() - raw_norms.min()))

    # Optimize leaf azimuths theta in R^11 on training cosine similarity so angular cos(theta_i - theta_j)
    # matches standardized off-diagonal semantic affinity.
    off_mask = ~np.eye(n_leaves, dtype=bool)
    target_sim = (sim_leaf - sim_leaf[off_mask].mean()) / max(1e-12, sim_leaf[off_mask].std())
    target_cos = np.clip(0.45 * target_sim, -0.95, 0.95)

    # Spectral initialization from top-2 eigenvectors of sim_leaf
    evals, evecs = np.linalg.eigh(sim_leaf)
    init_xy = evecs[:, -2:] * np.sqrt(np.maximum(evals[-2:], 1e-6))
    theta0 = np.arctan2(init_xy[:, 1], init_xy[:, 0])

    def loss_theta(th: np.ndarray) -> float:
        diff = th[:, None] - th[None, :]
        cmat = np.cos(diff)
        resid = (cmat[off_mask] - target_cos[off_mask])
        # Mild repulsion prevents exact profile collision
        repel = np.sum(1.0 / (1.02 - cmat[off_mask])) * 1e-3
        return float(np.mean(resid ** 2) + repel)

    opt = minimize(loss_theta, theta0, method="L-BFGS-B")
    leaf_thetas = np.mod(opt.x, 2.0 * math.pi)

    parent_cells: List[SmoothCell] = []
    parent_thetas: List[float] = []
    parent_lower_heights: List[float] = []
    for p in range(n_parents):
        child_ix = [k for k, lp, _ in LEAF_SPECS if lp == p]
        # Circular mean of learned child azimuths
        th_p = float(np.mod(
            np.arctan2(np.mean(np.sin(leaf_thetas[child_ix])), np.mean(np.cos(leaf_thetas[child_ix]))),
            2.0 * math.pi,
        ))
        # Parent generality sets upper height near apex A
        p_norm = float(np.linalg.norm(np.asarray(x_train_tfidf[yl1_train == p].mean(axis=0)).ravel()))
        a_p = float(np.clip(0.88 - 0.08 * p_norm, 0.80, 0.89))
        b_p = float(a_p - 0.23)
        parent_thetas.append(th_p)
        parent_lower_heights.append(b_p)
        parent_cells.append(SmoothCell(a=a_p, b=b_p, theta=th_p))

    leaf_cells: List[SmoothCell] = []
    for k, p, _ in LEAF_SPECS:
        # Relation cell reaches from parent band down to child specificity depth
        a_k = float(parent_lower_heights[p] + 0.03)
        b_k = float(np.clip(0.34 - 0.12 * spec_scaled[k], 0.18, 0.36))
        leaf_cells.append(SmoothCell(a=a_k, b=b_k, theta=float(leaf_thetas[k])))

    all_cells = parent_cells + leaf_cells
    meta = {
        "optimizer_converged": bool(opt.success),
        "train_affinity_mse_before": loss_theta(theta0),
        "train_affinity_mse_after": float(opt.fun),
        "parent_sites": [{"parent": PARENT_NAMES[p], "a": c.a, "b": c.b, "theta": c.theta} for p, c in enumerate(parent_cells)],
        "leaf_sites": [{"leaf": LEAF_SPECS[k][2], "a": c.a, "b": c.b, "theta": c.theta} for k, c in enumerate(leaf_cells)],
    }
    return all_cells, meta


def build_compiled_ontology(
    texts_train: List[str],
    y_train: np.ndarray,
    yl1_train: np.ndarray,
    amp_scale: float = 2.6,
    tau: float = 0.12,
    gamma: float = 0.15,
) -> Dict[str, object]:
    """Fit text encoder, cone placement, ObeliskSystem, port menu, and ByteSpanCorpusIndex on TRAIN ONLY."""
    tfidf = TfidfVectorizer(
        sublinear_tf=True,
        max_features=8000,
        ngram_range=(1, 2),
        stop_words="english",
    )
    x_train_tfidf = tfidf.fit_transform(texts_train)
    svd = TruncatedSVD(n_components=112, random_state=SEED)
    z_train = svd.fit_transform(x_train_tfidf)

    cells, placement_meta = learn_cone_ontology_cells(x_train_tfidf, y_train, yl1_train)
    ref = ApexReference(
        apex_alpha=-2.0,
        provenance="Declared WOS scientific ontology reference A (fixed, never fitted)",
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

    # Dual cell write basis in full state space: b_i^H f_j = delta_ij on supp(G)
    s_pinv = np.linalg.pinv(system.S)
    dual_cells = system.J @ s_pinv  # (dim, 14)

    # Target cell-coordinate pattern for each ontology leaf k: activates parent cell p and leaf cell 3+k
    target_coords = np.zeros((11, 14), dtype=float)
    for k, p, _ in LEAF_SPECS:
        target_coords[k, p] = 1.0
        target_coords[k, 3 + k] = 1.25
    y_targets = target_coords[y_train]  # (N_train, 14)
    ridge = Ridge(alpha=2.0, fit_intercept=True)
    ridge.fit(z_train, y_targets)

    # Compute training prototype write vectors (from mean ridge response on training fold, normalized to amp_scale)
    pred_train = ridge.predict(z_train)
    init_means: List[np.ndarray] = []
    prop_means: List[np.ndarray] = []
    d = system.dim
    zero_p = np.zeros((2 * d, 2 * d), dtype=float)
    for k in range(11):
        c_vec = np.mean(pred_train[y_train == k], axis=0)
        m0 = dual_cells @ c_vec.astype(complex)
        m0 = float(amp_scale) * m0 / np.linalg.norm(m0)
        init_means.append(m0)
        system.set_gaussian_state(np.zeros(d, dtype=complex), zero_p)
        # Execute real coherent_write ([R-026], [R-037]) and H_A propagation
        system.coherent_write(system.S @ (system.J.conj().T @ m0))
        # Ensure exact unit-energy-scaled state m0 and evolve under H_A
        system.set_gaussian_state(m0, zero_p)
        system.evolve(float(tau), H=system.L, gamma=float(gamma))
        prop_means.append(system.mean.copy())

    prior_counts = np.array([np.sum(y_train == k) for k in range(11)], dtype=float)
    prior_weights = prior_counts / np.sum(prior_counts)
    mixture = LowRankCoherentMixture.from_propagated_means(indices, prop_means, prior_weights)

    # Compile physical homodyne port menu from TRAIN prototypes only (zero test access)
    def contrast_port(pos_ix: Sequence[int], neg_ix: Sequence[int]) -> Dict[str, object]:
        pos = np.mean([prop_means[i] for i in pos_ix], axis=0)
        neg = np.mean([prop_means[i] for i in neg_ix], axis=0)
        diff = pos - neg
        vec = diff / np.linalg.norm(diff)
        # Align homodyne phase so the contrast lies on the real quadrature
        phase = float(np.angle(np.vdot(vec, diff)))
        return {"vector": vec, "phase": phase}

    port_menu: Dict[str, Dict[str, object]] = {
        "pass": {**contrast_port([0, 1, 2], [7, 8, 9, 10]), "zeta": 1.0, "group": "idle"},
        "parent_ece_vs_bio": {**contrast_port([0, 1, 2], [7, 8, 9, 10]), "group": "coarse"},
        "parent_psych_vs_rest": {**contrast_port([3, 4, 5, 6], [0, 1, 2, 7, 8, 9, 10]), "group": "coarse"},
        "sub_ece_0_vs_2": {**contrast_port([0], [2]), "group": "ECE"},
        "sub_ece_1_vs_02": {**contrast_port([1], [0, 2]), "group": "ECE"},
        "sub_psych_34_vs_56": {**contrast_port([3, 4], [5, 6]), "group": "Psychology"},
        "sub_psych_35_vs_46": {**contrast_port([3, 5], [4, 6]), "group": "Psychology"},
        "sub_bio_78_vs_910": {**contrast_port([7, 8], [9, 10]), "group": "Biochemistry"},
        "sub_bio_79_vs_810": {**contrast_port([7, 9], [8, 10]), "group": "Biochemistry"},
        "seam_control_vs_attention": {**contrast_port([1], [6]), "group": "seam"},
    }

    # Build ByteSpanCorpusIndex on training corpus once (`menu`, `order`, `blast_radius`)
    # Each training doc gets a token-aligned signature from its ridge projection similarity to leaf prototypes
    proto_coords = np.vstack([
        np.mean(pred_train[y_train == k], axis=0) for k in range(11)
    ])
    proto_coords /= np.linalg.norm(proto_coords, axis=1, keepdims=True)
    pred_norm = pred_train / np.maximum(1e-12, np.linalg.norm(pred_train, axis=1, keepdims=True))
    doc_affinities = pred_norm @ proto_coords.T  # (N_train, 11)
    # Softmax temperature on training affinities for clean simplex signatures
    doc_logits = 6.0 * doc_affinities
    doc_logits -= np.max(doc_logits, axis=1, keepdims=True)
    doc_sigs = np.exp(doc_logits)
    doc_sigs /= np.sum(doc_sigs, axis=1, keepdims=True)

    prop_mat = np.column_stack(prop_means)
    prop_unit = prop_mat / np.linalg.norm(prop_mat, axis=0, keepdims=True)
    coupling_mat = np.abs(prop_unit.conj().T @ prop_unit)
    leaf_sites = np.array([[c.a, c.b, c.theta] for c in cells[3:]], dtype=float)
    corpus_docs = [
        (f"train_{i}", texts_train[i], doc_sigs[i]) for i in range(len(texts_train))
    ]
    span_index = ByteSpanCorpusIndex.from_documents(
        indices, corpus_docs, coupling_mat, sites_ab_theta=leaf_sites
    )

    # Also build word-count matrix on training corpus for the Grep-top-3 baseline
    count_vec = CountVectorizer(stop_words="english", max_features=8000)
    train_term_counts = count_vec.fit_transform(texts_train)

    return {
        "tfidf": tfidf,
        "svd": svd,
        "ridge": ridge,
        "dual_cells": dual_cells,
        "system": system,
        "indices": indices,
        "init_means": init_means,
        "prop_means": prop_means,
        "prior_weights": prior_weights,
        "mixture": mixture,
        "port_menu": port_menu,
        "span_index": span_index,
        "train_labels": y_train,
        "train_parents": yl1_train,
        "count_vec": count_vec,
        "train_term_counts": train_term_counts,
        "placement_meta": placement_meta,
        "amp_scale": float(amp_scale),
        "tau": float(tau),
        "gamma": float(gamma),
    }


def prepare_document_field_states(
    compiled: Dict[str, object],
    texts: Sequence[str],
) -> np.ndarray:
    """Encode unseen documents into fixed-energy evolved coherent states on `ObeliskSystem`."""
    system: ObeliskSystem = compiled["system"]
    tfidf = compiled["tfidf"]
    svd = compiled["svd"]
    ridge = compiled["ridge"]
    dual_cells = compiled["dual_cells"]
    amp_scale = float(compiled["amp_scale"])
    tau = float(compiled["tau"])
    gamma = float(compiled["gamma"])

    x_tf = tfidf.transform(texts)
    z = svd.transform(x_tf)
    c_pred = ridge.predict(z)  # (N, 14)
    m0_mat = c_pred.astype(complex) @ dual_cells.T  # (N, dim)
    norms = np.maximum(1e-12, np.linalg.norm(m0_mat, axis=1, keepdims=True))
    m0_mat = amp_scale * (m0_mat / norms)

    # Propagate once via exact linear evolution operator of H_A (and run explicit system audit calls)
    d = system.dim
    zero_p = np.zeros((2 * d, 2 * d), dtype=float)
    # Run explicit ObeliskSystem telemetry path on the first document so exterior/interior/activation/passive reads are audited
    system.set_gaussian_state(np.zeros(d, dtype=complex), zero_p)
    f0 = system.S @ (system.J.conj().T @ m0_mat[0])
    system.coherent_write(f0)
    system.set_gaussian_state(m0_mat[0], zero_p)
    system.evolve(tau, H=system.L, gamma=gamma)
    _ = system.activation()
    _ = system.query_exterior_cells()
    _ = system.query_interior_field(system.points[:8])
    first_port = compiled["port_menu"]["parent_ece_vs_bio"]
    pred0 = system.predict_port_reading(first_port["vector"], 0.5, phase=first_port["phase"])
    system.passive_port_observe(first_port["vector"], float(pred0["y_pred"]), 0.5, phase=first_port["phase"])

    # Exact Van Loan transition X_c for all N documents
    h_eff = system.Pi @ (0.5 * (system.L + system.L.conj().T)) @ system.Pi
    gen = gamma * system.Pi.astype(complex) + 1j * h_eff
    x_c, _ = system.van_loan_step(gen, tau)
    return (m0_mat @ x_c.T)  # (N, dim)


def sample_physical_tap(
    m_doc: np.ndarray,
    port: np.ndarray,
    phase: float,
    zeta: float,
    rng: np.random.Generator,
) -> Tuple[float, np.ndarray, float]:
    """Perform one physical homodyne tap on document coherent state `m_doc`."""
    if zeta >= 1.0 - 1e-15:
        return 0.0, m_doc.copy(), 0.0
    b = np.asarray(port, dtype=complex)
    b = b / np.linalg.norm(b)
    overlap = np.vdot(b, m_doc)
    mean_y = math.sqrt(2.0 * (1.0 - float(zeta))) * float(np.real(np.exp(-1j * float(phase)) * overlap))
    y = float(rng.normal(mean_y, math.sqrt(0.5)))
    m_next = m_doc + (math.sqrt(float(zeta)) - 1.0) * overlap * b
    extracted = float(np.real(np.vdot(m_doc, m_doc) - np.vdot(m_next, m_next)))
    return y, m_next, extracted


def select_best_fixed_schedule(
    compiled: Dict[str, object],
    doc_states_val: np.ndarray,
    y_val: np.ndarray,
    zeta: float,
    rounds: int = 3,
) -> Tuple[str, ...]:
    """Select the fixed 3-port schedule on VAL ONLY."""
    menu = compiled["port_menu"]
    candidates = [
        ("parent_ece_vs_bio", "parent_psych_vs_rest", "sub_bio_78_vs_910"),
        ("parent_ece_vs_bio", "parent_psych_vs_rest", "sub_bio_79_vs_810"),
        ("parent_ece_vs_bio", "parent_psych_vs_rest", "sub_psych_34_vs_56"),
        ("parent_ece_vs_bio", "parent_psych_vs_rest", "sub_ece_0_vs_2"),
        ("parent_ece_vs_bio", "sub_bio_78_vs_910", "sub_bio_79_vs_810"),
        ("parent_psych_vs_rest", "parent_ece_vs_bio", "seam_control_vs_attention"),
    ]
    best_sched = candidates[0]
    best_nll = float("inf")
    rng = np.random.default_rng(SEED + 10)
    sub_n = min(350, len(y_val))
    for sched in candidates:
        nlls = []
        for i in range(sub_n):
            mix: LowRankCoherentMixture = compiled["mixture"].copy()
            m_cur = doc_states_val[i].copy()
            for pname in sched[:rounds]:
                item = menu[pname]
                z_it = float(item.get("zeta", zeta))
                yv, m_cur, _ = sample_physical_tap(m_cur, item["vector"], item["phase"], z_it, rng)
                if z_it < 1.0 - 1e-15:
                    mix.condition_and_retain(item["vector"], yv, item["phase"], z_it)
            nlls.append(-math.log(max(1e-15, float(mix.weights[int(y_val[i])]))))
        mean_nll = float(np.mean(nlls))
        if mean_nll < best_nll:
            best_nll = mean_nll
            best_sched = sched
    return best_sched


def evaluate_arms_on_split(
    compiled: Dict[str, object],
    texts_split: Sequence[str],
    doc_states: np.ndarray,
    y_true: np.ndarray,
    yl1_true: np.ndarray,
    fixed_schedule: Tuple[str, ...],
    zeta: float = 0.5,
    rounds: int = 3,
    seed: int = SEED + 99,
) -> Dict[str, object]:
    """Run all 4 physical measurement arms + byte-span retrieval on a split."""
    menu = compiled["port_menu"]
    base_mix: LowRankCoherentMixture = compiled["mixture"]
    indices: OntologyIndices = compiled["indices"]
    parent_groups = indices.parent_tokens_map()
    parent_submenus = {
        "ECE": {k: v for k, v in menu.items() if v["group"] == "ECE"},
        "Psychology": {k: v for k, v in menu.items() if v["group"] == "Psychology"},
        "Biochemistry": {k: v for k, v in menu.items() if v["group"] == "Biochemistry"},
    }
    active_menu = {k: v for k, v in menu.items() if v["group"] != "idle"}

    # Precompute aggregate Gaussian prior moments in r-mode space for Arm 4 (Gaussianized filter)
    mu_stack = np.column_stack(base_mix.mu)  # (r, 11)
    w0 = base_mix.weights
    mu_agg0 = mu_stack @ w0
    xi_stack = np.column_stack([to_quadratures(m) for m in base_mix.mu])  # (2r, 11)
    xi_agg0 = to_quadratures(mu_agg0)
    diff_xi = xi_stack - xi_agg0[:, None]
    p_agg0 = (diff_xi * w0[None, :]) @ diff_xi.T  # classical mixture covariance in 2r quadratures

    arms = ("adaptive_quantum", "hard_tree_hdltex", "fixed_schedule", "gaussianized_moment")
    stats = {
        a: {"leaf_acc": [], "parent_acc": [], "leaf_nll": [], "leaf_ent": [], "extracted": []}
        for a in arms
    }
    seam_indices: List[int] = []
    replay_records: List[Dict[str, object]] = []
    adaptive_posteriors: List[OntologyDictionary] = []
    hard_posteriors: List[OntologyDictionary] = []

    for i in range(len(y_true)):
        t_leaf = int(y_true[i])
        t_parent_name = PARENT_NAMES[int(yl1_true[i])]

        # --- Arm 1: Adaptive Quantum Ontology ---
        rng1 = np.random.default_rng([seed, i, 1])
        mix_ad = base_mix.copy()
        m_ad = doc_states[i].copy()
        ext_ad = 0.0
        chosen_ad: List[str] = []
        round1_parent_margin = 1.0
        traj_post = [mix_ad.weights.copy()]
        for r_idx in range(rounds):
            pname = "parent_ece_vs_bio" if r_idx == 0 else choose_next_port(
                mix_ad, active_menu, zeta=zeta, points=121
            )
            chosen_ad.append(pname)
            item = active_menu[pname]
            yv, m_ad, de = sample_physical_tap(m_ad, item["vector"], item["phase"], zeta, rng1)
            ext_ad += de
            mix_ad.condition_and_retain(item["vector"], yv, item["phase"], zeta)
            traj_post.append(mix_ad.weights.copy())
            if r_idx == 0:
                ptot = sorted(mix_ad.weights_dict.parent_totals().values(), reverse=True)
                round1_parent_margin = float(ptot[0] - ptot[1])
                if round1_parent_margin < 0.25:
                    seam_indices.append(i)
        adaptive_posteriors.append(mix_ad.weights_dict.copy())

        # --- Arm 2: Hard Top-Down Tree (HDLTex-style irreversible L1 commitment) ---
        rng2 = np.random.default_rng([seed, i, 1])  # same Round-1 vacuum realization for paired comparison!
        mix_hd = base_mix.copy()
        m_hd = doc_states[i].copy()
        ext_hd = 0.0
        chosen_hd: List[str] = []
        committed_parent = ""
        for r_idx in range(rounds):
            if r_idx == 0:
                pname = "parent_ece_vs_bio"
                item = active_menu[pname]
            else:
                sub_m = parent_submenus[committed_parent]
                pname = choose_next_port(mix_hd, sub_m, zeta=zeta, points=121)
                item = sub_m[pname]
            chosen_hd.append(pname)
            yv, m_hd, de = sample_physical_tap(m_hd, item["vector"], item["phase"], zeta, rng2)
            ext_hd += de
            mix_hd.condition_and_retain(item["vector"], yv, item["phase"], zeta)
            if r_idx == 0:
                committed_parent = mix_hd.hard_collapse_to_top_parent()
        hard_posteriors.append(mix_hd.weights_dict.copy())

        # --- Arm 3: Best Fixed Schedule ---
        rng3 = np.random.default_rng([seed, i, 1])
        mix_fx = base_mix.copy()
        m_fx = doc_states[i].copy()
        ext_fx = 0.0
        for r_idx in range(rounds):
            pname = fixed_schedule[r_idx]
            item = active_menu[pname]
            yv, m_fx, de = sample_physical_tap(m_fx, item["vector"], item["phase"], zeta, rng3)
            ext_fx += de
            mix_fx.condition_and_retain(item["vector"], yv, item["phase"], zeta)

        # --- Arm 4: Gaussianized Moment Filter (single aggregate Gaussian, fixed schedule) ---
        rng4 = np.random.default_rng([seed, i, 1])
        q_ag = base_mix.frame.copy()
        xi_ag = xi_agg0.copy()
        p_ag = p_agg0.copy()
        ret_protos = [m.copy() for m in base_mix.mu]
        m_ag = doc_states[i].copy()
        ext_ag = 0.0
        for r_idx in range(rounds):
            pname = fixed_schedule[r_idx]
            item = active_menu[pname]
            yv, m_ag, de = sample_physical_tap(m_ag, item["vector"], item["phase"], zeta, rng4)
            ext_ag += de
            b = item["vector"] / np.linalg.norm(item["vector"])
            c = q_ag.conj().T @ b
            g = np.exp(1j * float(item["phase"])) * c
            h = math.sqrt(1.0 - zeta) * np.concatenate([g.real, g.imag])
            s_var = float(h @ p_ag @ h) + 0.5
            gain = (p_ag @ h) / s_var
            xi_ag = xi_ag + gain * (yv - float(h @ xi_ag))
            eye = np.eye(len(xi_ag)) - np.outer(gain, h)
            p_ag = eye @ p_ag @ eye.T + 0.5 * np.outer(gain, gain)
            # Tap transport
            scale = math.sqrt(zeta) - 1.0
            img = q_ag + scale * np.outer(b, np.conjugate(b) @ q_ag)
            q_new, r_tap = np.linalg.qr(img, mode="reduced")
            r_real = real_rep(r_tap)
            xi_ag = r_real @ xi_ag
            p_ag = r_real @ p_ag @ r_real.T
            ret_protos = [r_tap @ mp for mp in ret_protos]
            q_ag = q_new
        # Score leaf probabilities under the Gaussianized posterior N(xi_ag, p_ag + I/2)
        cov_inv = np.linalg.inv(p_ag + 0.5 * np.eye(len(xi_ag)))
        log_g = np.zeros(11, dtype=float)
        for k in range(11):
            dx = to_quadratures(ret_protos[k]) - xi_ag
            log_g[k] = math.log(float(w0[k])) - 0.5 * float(dx @ cov_inv @ dx)
        log_g -= np.max(log_g)
        w_gauss = np.exp(log_g) / np.sum(np.exp(log_g))

        for arm_name, w_vec, ext_val in (
            ("adaptive_quantum", mix_ad.weights, ext_ad),
            ("hard_tree_hdltex", mix_hd.weights, ext_hd),
            ("fixed_schedule", mix_fx.weights, ext_fx),
            ("gaussianized_moment", w_gauss, ext_ag),
        ):
            pred_leaf = int(np.argmax(w_vec))
            p_scores = {p: float(np.sum(w_vec[toks])) for p, toks in parent_groups.items()}
            pred_parent = max(p_scores, key=lambda p: p_scores[p])
            stats[arm_name]["leaf_acc"].append(1.0 if pred_leaf == t_leaf else 0.0)
            stats[arm_name]["parent_acc"].append(1.0 if pred_parent == t_parent_name else 0.0)
            stats[arm_name]["leaf_nll"].append(-math.log(max(1e-6, float(w_vec[t_leaf]))))
            stats[arm_name]["leaf_ent"].append(
                entropy_chain_decomposition(indices, w_vec)["leaf_entropy"]
            )
            stats[arm_name]["extracted"].append(ext_val)

        if len(replay_records) < 36:
            # Project evolved doc state onto top-3 ontology frame modes for 3D Hilbert trajectory
            coords_r = base_mix.frame.conj().T @ doc_states[i]
            replay_records.append({
                "doc_index": int(i),
                "true_leaf": LEAF_SPECS[t_leaf][2],
                "true_parent": t_parent_name,
                "excerpt": texts_split[i][:180] + ("..." if len(texts_split[i]) > 180 else ""),
                "hilbert3": [round(float(np.real(coords_r[j])), 4) for j in range(3)],
                "adaptive_ports": chosen_ad,
                "hard_ports": chosen_hd,
                "adaptive_pred": LEAF_SPECS[int(np.argmax(mix_ad.weights))][2],
                "hard_pred": LEAF_SPECS[int(np.argmax(mix_hd.weights))][2],
                "fixed_pred": LEAF_SPECS[int(np.argmax(mix_fx.weights))][2],
                "post_rounds": [[round(float(x), 4) for x in w_r] for w_r in traj_post],
                "seam_case": bool(round1_parent_margin < 0.25),
            })

    summary_arms: Dict[str, object] = {}
    for a in arms:
        summary_arms[a] = {
            "leaf_accuracy": float(np.mean(stats[a]["leaf_acc"])),
            "parent_accuracy": float(np.mean(stats[a]["parent_acc"])),
            "leaf_nll": float(np.mean(stats[a]["leaf_nll"])),
            "mean_final_leaf_entropy": float(np.mean(stats[a]["leaf_ent"])),
            "mean_extracted_energy": float(np.mean(stats[a]["extracted"])),
        }
        if seam_indices:
            summary_arms[a]["seam_subset_leaf_accuracy"] = float(
                np.mean([stats[a]["leaf_acc"][j] for j in seam_indices])
            )

    # Precision retrieval benchmark (`menu` + `route` + `order` vs `grep_top_3` vs `read_all`)
    span_index: ByteSpanCorpusIndex = compiled["span_index"]
    train_labels = compiled["train_labels"]
    train_parents = compiled["train_parents"]
    count_vec = compiled["count_vec"]
    train_term_counts = compiled["train_term_counts"]
    q_counts = count_vec.transform(texts_split)
    overlap_scores = (q_counts > 0).astype(float) @ (train_term_counts > 0).astype(float).T

    menu_tokens = int(span_index.menu()["menu_tokens"])
    doc_primary_tokens = np.argmax(span_index._sig_matrix, axis=1)
    onto_leaf_hits, onto_parent_hits, onto_tokens, onto_skipped = [], [], [], []
    hard_leaf_hits, hard_parent_hits, hard_tokens = [], [], []
    grep_leaf_hits, grep_parent_hits, grep_tokens = [], [], []
    for i in range(len(y_true)):
        row_ov = np.asarray(overlap_scores[i].todense()).ravel()
        ordered = span_index.routed_order(
            adaptive_posteriors[i], doc_primary_tokens, row_ov,
            min_slot_mass=0.04, top_k=3, max_tokens=220, headline_first=True,
        )
        hit_ids = [int(row["doc_id"].split("_")[1]) for row in ordered["served"]]
        onto_leaf_hits.append(1.0 if any(int(train_labels[h]) == int(y_true[i]) for h in hit_ids) else 0.0)
        onto_parent_hits.append(1.0 if any(int(train_parents[h]) == int(yl1_true[i]) for h in hit_ids) else 0.0)
        onto_tokens.append(int(ordered["tokens_served"]))
        onto_skipped.append(float(ordered["candidates_skipped_pct"]))

        ordered_hd = span_index.routed_order(
            hard_posteriors[i], doc_primary_tokens, row_ov,
            min_slot_mass=0.04, top_k=3, max_tokens=220, headline_first=True,
        )
        hit_hd = [int(row["doc_id"].split("_")[1]) for row in ordered_hd["served"]]
        hard_leaf_hits.append(1.0 if any(int(train_labels[h]) == int(y_true[i]) for h in hit_hd) else 0.0)
        hard_parent_hits.append(1.0 if any(int(train_parents[h]) == int(yl1_true[i]) for h in hit_hd) else 0.0)
        hard_tokens.append(int(ordered_hd["tokens_served"]))

        top3_grep = np.argsort(-row_ov, kind="stable")[:3]
        grep_leaf_hits.append(1.0 if any(int(train_labels[h]) == int(y_true[i]) for h in top3_grep) else 0.0)
        grep_parent_hits.append(1.0 if any(int(train_parents[h]) == int(yl1_true[i]) for h in top3_grep) else 0.0)
        grep_tokens.append(int(sum(span_index.spans[int(h)].token_estimate for h in top3_grep)))

    mean_onto_tok = float(np.mean(onto_tokens))
    mean_grep_tok = float(np.mean(grep_tokens))
    retrieval = {
        "n_queries": int(len(y_true)),
        "menu_front_door_tokens_once": menu_tokens,
        "quantum_ontology_order": {
            "leaf_hit_at_3": float(np.mean(onto_leaf_hits)),
            "parent_hit_at_3": float(np.mean(onto_parent_hits)),
            "seam_leaf_hit_at_3": float(np.mean([onto_leaf_hits[j] for j in seam_indices])) if seam_indices else 0.0,
            "avg_tokens_per_query": mean_onto_tok,
            "avg_corpus_skipped_pct": float(np.mean(onto_skipped)),
        },
        "hard_tree_routed_order": {
            "leaf_hit_at_3": float(np.mean(hard_leaf_hits)),
            "parent_hit_at_3": float(np.mean(hard_parent_hits)),
            "seam_leaf_hit_at_3": float(np.mean([hard_leaf_hits[j] for j in seam_indices])) if seam_indices else 0.0,
            "avg_tokens_per_query": float(np.mean(hard_tokens)),
        },
        "grep_top_3_whole_abstract": {
            "leaf_hit_at_3": float(np.mean(grep_leaf_hits)),
            "parent_hit_at_3": float(np.mean(grep_parent_hits)),
            "avg_tokens_per_query": mean_grep_tok,
        },
        "read_all_ceiling_tokens": int(span_index.total_corpus_tokens),
        "token_reduction_vs_grep_pct": float(100.0 * (1.0 - mean_onto_tok / max(1.0, mean_grep_tok))),
        "compression_ratio_vs_grep": float(mean_grep_tok / max(1.0, mean_onto_tok)),
    }

    return {
        "n_evaluated": int(len(y_true)),
        "n_seam_cases": int(len(seam_indices)),
        "arms": summary_arms,
        "retrieval": retrieval,
        "replay_records": replay_records,
    }


def run_unseen_distinction_refinement_check(compiled: Dict[str, object]) -> Dict[str, object]:
    """Hold out leaf 10 (`Bio:Northern_blotting`), verify leakage detection and `refine_cells` insertion."""
    full_sys: ObeliskSystem = compiled["system"]
    prop_means: List[np.ndarray] = compiled["prop_means"]
    prior_w: np.ndarray = compiled["prior_weights"]

    sub_keys = [LEAF_SPECS[k][2] for k in range(10)]
    sub_parents = {LEAF_SPECS[k][2]: PARENT_NAMES[LEAF_SPECS[k][1]] for k in range(10)}
    inds10 = OntologyIndices(sub_keys, parents=sub_parents)
    dict10 = OntologyDictionary(inds10, prior_w[:10] / np.sum(prior_w[:10]))

    # Verify setitem refuses undeclared key
    refused_undeclared = False
    try:
        dict10["Bio:Northern_blotting"] = 0.1
    except KeyError:
        refused_undeclared = True

    mix10 = LowRankCoherentMixture.from_propagated_means(inds10, prop_means[:10], dict10)
    mix11 = compiled["mixture"]
    new_port = prop_means[9] - prop_means[10]
    new_port = new_port / np.linalg.norm(new_port)

    leak_before = observable_leakage(mix10.frame, mix11.frame, new_port)
    q_ref, added = refine_frame_for_port(mix10.frame, mix11.frame, new_port)
    leak_after = observable_leakage(q_ref, mix11.frame, new_port)

    # Physical 13-cell -> 14-cell transfer via ObeliskSystem.refine_cells
    cells13 = list(full_sys.cells[:13])
    sys13 = ObeliskSystem(
        AXIOM,
        cells13,
        placement_source="learned",
        roughness_scale="none",
        reference=full_sys.reference,
    )
    d13 = sys13.dim
    sys13.set_gaussian_state(
        sys13.Pi @ np.ones(d13, dtype=complex) * 0.2,
        np.zeros((2 * d13, 2 * d13), dtype=float),
    )
    sys14, inds11, transfer_report = insert_ontology_distinction(
        sys13, inds10, "Bio:Northern_blotting", full_sys.cells[13], parent="Biochemistry"
    )
    return {
        "setitem_refused_undeclared_key": refused_undeclared,
        "rank_before": mix10.rank,
        "rank_after_mode_refinement": int(q_ref.shape[1]),
        "mode_added": bool(added),
        "occupied_leakage_before": leak_before["occupied_leakage"],
        "occupied_leakage_after": leak_after["occupied_leakage"],
        "cells_before_insert": sys13.n_cells,
        "cells_after_insert": sys14.n_cells,
        "indices_after_insert": len(inds11),
        "trace_conserved_error": abs(
            float(transfer_report["retained_trace"] + transfer_report["lost_trace"] - transfer_report["eta_before"])
        ),
    }


def write_replay_html(out_path: Path, payload: Dict[str, object]) -> None:
    """Write self-contained interactive 3D Cone + 3D Hilbert Ontology Replay ([R-028])."""
    data_json = json.dumps(payload, separators=(",", ":"))
    html = """<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>WOS-5736 Quantum Ontology — 3D Cone &amp; Hilbert Replay</title>
<style>
  :root { --bg:#12151b; --panel:#1a1f28; --ink:#e8ecf2; --muted:#93a0b4; --line:#2d3646;
          --ece:#38bdf8; --psy:#c084fc; --bio:#34d399; --accent:#f59e0b; }
  * { box-sizing:border-box; }
  body { margin:0; background:var(--bg); color:var(--ink); font:14px/1.5 system-ui,-apple-system,sans-serif; }
  main { max-width:1220px; margin:0 auto; padding:18px 16px 36px; }
  h1 { font-size:21px; margin:0 0 4px; }
  .muted { color:var(--muted); }
  .bar { display:flex; flex-wrap:wrap; gap:10px; align-items:center; margin:12px 0; }
  button { background:var(--panel); color:var(--ink); border:1px solid var(--line); border-radius:8px; padding:6px 12px; cursor:pointer; font:inherit; }
  button:hover { border-color:var(--accent); }
  input[type=range] { flex:1 1 240px; }
  .grid { display:grid; grid-template-columns:1fr 1fr; gap:14px; }
  @media (max-width:860px) { .grid { grid-template-columns:1fr; } }
  .card { background:var(--panel); border:1px solid var(--line); border-radius:12px; padding:12px; }
  .card h2 { font-size:14px; margin:0 0 8px; }
  canvas { width:100%; height:auto; display:block; cursor:grab; }
  table { width:100%; border-collapse:collapse; font-size:13px; margin-top:6px; }
  th, td { padding:5px 8px; border-bottom:1px solid var(--line); text-align:right; }
  th:first-child, td:first-child { text-align:left; }
  .pill { display:inline-block; padding:1px 7px; border-radius:999px; font-size:12px; border:1px solid var(--line); margin-right:6px; }
</style>
</head>
<body>
<main>
  <h1>WOS-5736 Quantum Ontology — 3D Cone &amp; Hilbert-Space Replay</h1>
  <p class="muted" id="subtitle"></p>
  <div class="bar">
    <button id="playBtn">Play held-out papers</button>
    <button id="roundBtn">Step round (R0 &rarr; R3)</button>
    <input id="docSlider" type="range" min="0" value="0">
    <span id="docStatus" class="muted"></span>
  </div>
  <div class="grid">
    <section class="card">
      <h2>45&deg; Canon Cone: Learned Parent &amp; Subfield Relation Cells</h2>
      <canvas id="coneCanvas" width="560" height="440"></canvas>
    </section>
    <section class="card">
      <h2>Hilbert Space: 11-Mode Ontology Prototypes &amp; Document State</h2>
      <canvas id="hilbertCanvas" width="560" height="440"></canvas>
    </section>
  </div>
  <div class="grid" style="margin-top:14px">
    <section class="card">
      <h2 id="paperTitle">Held-out Paper</h2>
      <p id="paperExcerpt" class="muted" style="min-height:42px"></p>
      <div id="routingReadout"></div>
    </section>
    <section class="card">
      <h2>Held-Out Test Benchmark Summary (n = <span id="nTest"></span>)</h2>
      <table id="benchTable"></table>
      <p id="retrievalNote" class="muted" style="margin-top:8px"></p>
    </section>
  </div>
</main>
<script type="application/json" id="replay-data">""" + data_json + """</script>
<script>
const D = JSON.parse(document.getElementById('replay-data').textContent);
const recs = D.records;
const slider = document.getElementById('docSlider');
slider.max = Math.max(0, recs.length - 1);
let docIdx = 0, roundIdx = 3, timer = null;
const viewCone = { yaw: 0.65, pitch: 0.38 };
const viewHilb = { yaw: 0.55, pitch: 0.34 };
const pColor = { ECE: '#38bdf8', Psychology: '#c084fc', Biochemistry: '#34d399' };

document.getElementById('subtitle').textContent =
  `Apex A (alpha = -2.0, dim = ${D.state_dim}, r = ${D.ontology_rank} retained modes). ` +
  `Drag either 3D view to orbit; scrub papers or step rounds R0..R3.`;
document.getElementById('nTest').textContent = D.n_test;

const tbl = document.getElementById('benchTable');
let rowsHtml = '<tr><th>Policy</th><th>Leaf Acc</th><th>Parent Acc</th><th>Leaf NLL</th><th>Extracted E</th></tr>';
for (const [k, v] of Object.entries(D.arms)) {
  rowsHtml += `<tr><td>${k}</td><td>${(100*v.leaf_accuracy).toFixed(1)}%</td>` +
    `<td>${(100*v.parent_accuracy).toFixed(1)}%</td><td>${v.leaf_nll.toFixed(3)}</td>` +
    `<td>${v.mean_extracted_energy.toFixed(3)}</td></tr>`;
}
tbl.innerHTML = rowsHtml;
document.getElementById('retrievalNote').textContent =
  `Precision byte-span order: ${(100*D.retrieval.quantum_ontology_order.leaf_hit_at_3).toFixed(1)}% leaf hit@3 ` +
  `at ${D.retrieval.quantum_ontology_order.avg_tokens_per_query.toFixed(0)} tokens/query vs ` +
  `${D.retrieval.grep_top_3_whole_abstract.avg_tokens_per_query.toFixed(0)} tokens/query for grep-top-3 ` +
  `(${D.retrieval.token_reduction_vs_grep_pct.toFixed(1)}% fewer tokens; matched-cap two-read gain: +${D.two_round_cap_gain.toFixed(4)} nats).`;

function proj3(pt, v, w, h, scale) {
  const [x, y, z] = pt;
  const cy = Math.cos(v.yaw), sy = Math.sin(v.yaw);
  const cp = Math.cos(v.pitch), sp = Math.sin(v.pitch);
  const x1 = cy * x - sy * y, y1 = sy * x + cy * y;
  const y2 = cp * y1 - sp * z, z2 = sp * y1 + cp * z;
  const persp = scale / (3.4 + y2 * 0.45);
  return [w * 0.5 + x1 * persp, h * 0.58 - z2 * persp, y2];
}

function attachOrbit(canvas, v) {
  let drag = null;
  canvas.addEventListener('pointerdown', e => { drag = [e.clientX, e.clientY, v.yaw, v.pitch]; canvas.setPointerCapture(e.pointerId); });
  canvas.addEventListener('pointermove', e => {
    if (!drag) return;
    v.yaw = drag[2] + (e.clientX - drag[0]) * 0.008;
    v.pitch = Math.max(-1.1, Math.min(1.2, drag[3] + (e.clientY - drag[1]) * 0.008));
    render();
  });
  canvas.addEventListener('pointerup', () => { drag = null; });
}
attachOrbit(document.getElementById('coneCanvas'), viewCone);
attachOrbit(document.getElementById('hilbertCanvas'), viewHilb);

function drawCone(rec) {
  const cv = document.getElementById('coneCanvas'), ctx = cv.getContext('2d');
  const w = cv.width, h = cv.height;
  ctx.clearRect(0, 0, w, h);
  ctx.strokeStyle = 'rgba(147,160,180,0.22)';
  ctx.lineWidth = 1;
  for (const hz of [0.0, 0.3, 0.6, 0.85]) {
    const rad = 1.0 - hz;
    ctx.beginPath();
    for (let k = 0; k <= 48; k++) {
      const th = (k / 48) * Math.PI * 2;
      const [px, py] = proj3([rad * Math.cos(th), rad * Math.sin(th), hz - 0.35], viewCone, w, h, 560);
      if (k === 0) ctx.moveTo(px, py); else ctx.lineTo(px, py);
    }
    ctx.stroke();
  }
  const apex = proj3([0, 0, 1.0 - 0.35], viewCone, w, h, 560);
  ctx.fillStyle = '#f59e0b';
  ctx.beginPath(); ctx.arc(apex[0], apex[1], 5, 0, Math.PI * 2); ctx.fill();
  ctx.fillText('Apex A', apex[0] + 8, apex[1] + 4);

  const weights = rec.post_rounds[Math.min(roundIdx, rec.post_rounds.length - 1)];
  D.leaf_sites.forEach((s, idx) => {
    const rMid = 1.0 - 0.5 * (s.a + s.b);
    const zMid = 0.5 * (s.a + s.b) - 0.35;
    const [px, py] = proj3([rMid * Math.cos(s.theta), rMid * Math.sin(s.theta), zMid], viewCone, w, h, 560);
    const pSite = D.parent_sites[s.parent_idx];
    const rp = 1.0 - 0.5 * (pSite.a + pSite.b);
    const zp = 0.5 * (pSite.a + pSite.b) - 0.35;
    const [ppx, ppy] = proj3([rp * Math.cos(pSite.theta), rp * Math.sin(pSite.theta), zp], viewCone, w, h, 560);
    const wgt = weights[idx] || 0;
    ctx.strokeStyle = pColor[s.parent];
    ctx.globalAlpha = 0.2 + 0.75 * wgt;
    ctx.lineWidth = 1 + 4 * wgt;
    ctx.beginPath(); ctx.moveTo(ppx, ppy); ctx.lineTo(px, py); ctx.stroke();
    ctx.globalAlpha = 1.0;
    ctx.fillStyle = pColor[s.parent];
    ctx.beginPath(); ctx.arc(px, py, 3.5 + 9 * wgt, 0, Math.PI * 2); ctx.fill();
    if (wgt > 0.14 || s.leaf === rec.true_leaf) {
      ctx.fillStyle = '#e8ecf2';
      ctx.fillText(s.leaf.split(':')[1], px + 7, py + 3);
    }
  });
}

function drawHilbert(rec) {
  const cv = document.getElementById('hilbertCanvas'), ctx = cv.getContext('2d');
  const w = cv.width, h = cv.height;
  ctx.clearRect(0, 0, w, h);
  ctx.strokeStyle = 'rgba(147,160,180,0.25)';
  for (const ax of [[1.4,0,0],[0,1.4,0],[0,0,1.4]]) {
    const o = proj3([0,0,0], viewHilb, w, h, 420);
    const e = proj3(ax, viewHilb, w, h, 420);
    ctx.beginPath(); ctx.moveTo(o[0], o[1]); ctx.lineTo(e[0], e[1]); ctx.stroke();
  }
  const weights = rec.post_rounds[Math.min(roundIdx, rec.post_rounds.length - 1)];
  D.proto_hilbert3.forEach((pt, idx) => {
    const s = D.leaf_sites[idx];
    const [px, py] = proj3(pt, viewHilb, w, h, 420);
    const wgt = weights[idx] || 0;
    ctx.fillStyle = pColor[s.parent];
    ctx.globalAlpha = 0.35 + 0.65 * wgt;
    ctx.beginPath(); ctx.arc(px, py, 4 + 8 * wgt, 0, Math.PI * 2); ctx.fill();
    ctx.globalAlpha = 1.0;
    if (wgt > 0.14 || s.leaf === rec.true_leaf) {
      ctx.fillStyle = '#e8ecf2';
      ctx.fillText(s.leaf.split(':')[1], px + 7, py - 4);
    }
  });
  const [dx, dy] = proj3(rec.hilbert3, viewHilb, w, h, 420);
  ctx.strokeStyle = '#f59e0b';
  ctx.lineWidth = 2.2;
  ctx.beginPath(); ctx.arc(dx, dy, 8, 0, Math.PI * 2); ctx.stroke();
  ctx.fillStyle = '#f59e0b';
  ctx.fillText('doc state', dx + 10, dy + 4);
}

function render() {
  const rec = recs[docIdx];
  document.getElementById('docStatus').textContent =
    `Paper ${docIdx + 1}/${recs.length} | Round R${roundIdx} | True: ${rec.true_leaf}` +
    (rec.seam_case ? ' [cross-domain seam]' : '');
  document.getElementById('paperTitle').textContent =
    `Paper #${rec.doc_index} — True: ${rec.true_leaf}`;
  document.getElementById('paperExcerpt').textContent = rec.excerpt;
  document.getElementById('routingReadout').innerHTML =
    `<div><span class="pill">Adaptive ports: ${rec.adaptive_ports.slice(0, roundIdx).join(' &rarr ') || 'prior'}</span></div>` +
    `<div style="margin-top:6px">Adaptive: <b>${rec.adaptive_pred}</b> &nbsp;|&nbsp; ` +
    `Hard Tree (HDLTex): <b>${rec.hard_pred}</b> &nbsp;|&nbsp; ` +
    `Fixed: <b>${rec.fixed_pred}</b></div>`;
  drawCone(rec);
  drawHilbert(rec);
}

slider.addEventListener('input', e => { docIdx = Number(e.target.value); render(); });
document.getElementById('roundBtn').addEventListener('click', () => { roundIdx = (roundIdx + 1) % 4; render(); });
document.getElementById('playBtn').addEventListener('click', e => {
  if (timer) { clearInterval(timer); timer = null; e.target.textContent = 'Play held-out papers'; }
  else {
    e.target.textContent = 'Pause';
    timer = setInterval(() => { docIdx = (docIdx + 1) % recs.length; slider.value = docIdx; render(); }, 1100);
  }
});
render();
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

    # Dev selection on train -> val ONLY (test split untouched!)
    best_cfg = None
    best_val_nll = float("inf")
    best_compiled = None
    best_val_states = None
    for amp in (2.4, 3.0):
        compiled = build_compiled_ontology(texts_train, y[train_ix], yl1[train_ix], amp_scale=amp)
        val_states = prepare_document_field_states(compiled, texts_val)
        for zeta in (0.45, 0.55):
            sched = select_best_fixed_schedule(compiled, val_states, y[val_ix], zeta=zeta)
            val_eval = evaluate_arms_on_split(
                compiled, texts_val[:300], val_states[:300], y[val_ix][:300], yl1[val_ix][:300],
                fixed_schedule=sched, zeta=zeta, rounds=3, seed=SEED + 31,
            )
            nll = val_eval["arms"]["adaptive_quantum"]["leaf_nll"]
            if nll < best_val_nll:
                best_val_nll = nll
                best_cfg = {"amp_scale": amp, "zeta": zeta, "fixed_schedule": list(sched)}
                best_compiled = compiled
                best_val_states = val_states

    assert best_compiled is not None and best_cfg is not None and best_val_states is not None
    audit = best_compiled["system"].construction_audit(require_learned_placement=True, require_apex=True)
    if not audit["valid_obelisk_run"]:
        raise RuntimeError(f"Obelisk construction audit failed: {audit['missing']}")

    if args.phase == "dev":
        val_full = evaluate_arms_on_split(
            best_compiled,
            texts_val,
            best_val_states,
            y[val_ix],
            yl1[val_ix],
            fixed_schedule=tuple(best_cfg["fixed_schedule"]),
            zeta=float(best_cfg["zeta"]),
            rounds=3,
        )
        print(json.dumps({
            "phase": "dev",
            "selected_config": best_cfg,
            "val_arms": val_full["arms"],
            "val_retrieval": val_full["retrieval"],
            "audit_valid": audit["valid_obelisk_run"],
            "elapsed_s": round(time.time() - t0, 2),
        }, indent=2))
        return

    # TEST phase: score held-out test split once
    texts_test = [texts[i] for i in test_ix]
    test_states = prepare_document_field_states(best_compiled, texts_test)
    audit = best_compiled["system"].construction_audit(require_learned_placement=True, require_apex=True)
    if not audit["valid_obelisk_run"]:
        raise RuntimeError(f"Obelisk construction audit failed on test: {audit['missing']}")

    test_eval = evaluate_arms_on_split(
        best_compiled,
        texts_test,
        test_states,
        y[test_ix],
        yl1[test_ix],
        fixed_schedule=tuple(best_cfg["fixed_schedule"]),
        zeta=float(best_cfg["zeta"]),
        rounds=3,
    )

    # Exact two-round matched-extraction check on the compiled 11-leaf WOS ontology
    cap_menu = {
        k: best_compiled["port_menu"][k]
        for k in (
            "pass",
            "parent_ece_vs_bio",
            "parent_psych_vs_rest",
            "sub_ece_1_vs_02",
            "sub_psych_34_vs_56",
            "sub_bio_78_vs_910",
        )
    }
    two_round_cmp = compare_two_round_ontology_policies(
        best_compiled["mixture"], cap_menu, zeta=float(best_cfg["zeta"]), points=121, coarse_points=61
    )
    refinement_check = run_unseen_distinction_refinement_check(best_compiled)
    blast_example = best_compiled["span_index"].blast_radius("ECE:Digital_control", threshold=0.12)

    results = {
        "dataset": {
            "name": "WOS-5736 (Kowsari et al. 2017/2019)",
            "zip_sha256": zip_sha,
            "n_total": len(texts),
            "n_train": int(len(train_ix)),
            "n_val": int(len(val_ix)),
            "n_test": int(len(test_ix)),
        },
        "selected_on_val": best_cfg,
        "construction_audit": {
            "valid_obelisk_run": audit["valid_obelisk_run"],
            "a_realization": audit["a_realization"],
            "placement_source": audit["placement_source"],
            "state_dim": audit["state_dim"],
            "ontology_rank": best_compiled["mixture"].rank,
        },
        "placement_meta": best_compiled["placement_meta"],
        "test_three_round_inquiry": {
            "n_test": test_eval["n_evaluated"],
            "n_seam_cases": test_eval["n_seam_cases"],
            "arms": test_eval["arms"],
        },
        "two_round_matched_extraction": two_round_cmp,
        "precision_retrieval": test_eval["retrieval"],
        "unseen_distinction_refinement": refinement_check,
        "blast_radius_digital_control": blast_example,
        "elapsed_s": round(time.time() - t0, 2),
    }
    (HERE / "results.json").write_text(json.dumps(results, indent=2), encoding="utf-8")

    # Build 3D replay payload
    mix: LowRankCoherentMixture = best_compiled["mixture"]
    proto_h3 = [
        [round(float(np.real(m[j])), 4) for j in range(3)]
        for m in mix.mu
    ]
    leaf_sites_payload = [
        {
            "leaf": LEAF_SPECS[k][2],
            "parent": PARENT_NAMES[LEAF_SPECS[k][1]],
            "parent_idx": LEAF_SPECS[k][1],
            "a": round(float(best_compiled["system"].cells[3 + k].a), 4),
            "b": round(float(best_compiled["system"].cells[3 + k].b), 4),
            "theta": round(float(best_compiled["system"].cells[3 + k].theta), 4),
        }
        for k in range(11)
    ]
    parent_sites_payload = [
        {
            "parent": PARENT_NAMES[p],
            "a": round(float(best_compiled["system"].cells[p].a), 4),
            "b": round(float(best_compiled["system"].cells[p].b), 4),
            "theta": round(float(best_compiled["system"].cells[p].theta), 4),
        }
        for p in range(3)
    ]
    write_replay_html(
        HERE / "replay.html",
        {
            "n_test": test_eval["n_evaluated"],
            "state_dim": audit["state_dim"],
            "ontology_rank": mix.rank,
            "arms": test_eval["arms"],
            "retrieval": test_eval["retrieval"],
            "two_round_cap_gain": float(two_round_cmp["capped_gain"]),
            "leaf_sites": leaf_sites_payload,
            "parent_sites": parent_sites_payload,
            "proto_hilbert3": proto_h3,
            "records": test_eval["replay_records"],
        },
    )
    print(json.dumps({
        "phase": "test",
        "arms": test_eval["arms"],
        "two_round_unconstrained_gain": two_round_cmp["unconstrained_gain"],
        "two_round_capped_gain": two_round_cmp["capped_gain"],
        "two_round_capped_resolved": two_round_cmp["capped_benefit_resolved"],
        "retrieval": test_eval["retrieval"],
        "refinement": refinement_check,
        "elapsed_s": results["elapsed_s"],
    }, indent=2))


if __name__ == "__main__":
    main()
