#!/usr/bin/env python3
"""
Verification & edge-case stress tests for pijul-simplicial audit:
1. Pijul byte-DAG pushout vs Typed-Morphism pushout counterexamples (FP & FN).
2. Post-"Proved" 6-part V-Cert adversarial gaming stress test.
3. Exhaustive 12-tag state space (2^12 = 4096) & Fork 1 / Fork 4 edge-case analysis.
"""
from __future__ import annotations
import ast
import hashlib
import itertools
from dataclasses import dataclass
from typing import Callable, Dict, List, Set, Tuple


# =============================================================================
# PART 1: PIJUL BYTE-DAG PUSHOUT VS TYPED MORPHISM PUSHOUT
# =============================================================================

def demo_pijul_categorical_mismatch() -> Dict[str, object]:
    """
    Demonstrates both directions of failure between Pijul's byte-DAG pushout
    (free cocompletion of linear byte orders) and Obelisk/FormalGen's typed
    morphism composition (X, D_X) -> (Y, D_Y) with PreservesDomain.
    """
    # --- Counterexample A (FALSE POSITIVE: Clean Pijul pushout, broken semantics) ---
    # Base repo S0: two disjoint files -> disjoint Pijul vertex cones.
    S0 = {
        "ports/D_k.py": "def in_Dk(y): return 0.0 < y <= 10.0\n",
        "exprs/e1.py": "def play(x): return 8.0\n",
    }
    # Patch A modifies ONLY ports/D_k.py (tightens setpoint domain D_k)
    patch_A = {"ports/D_k.py": "def in_Dk(y): return 0.0 < y <= 5.0\n"}
    # Patch B modifies ONLY exprs/e1.py (refines law f: D_x -> D_k)
    patch_B = {"exprs/e1.py": "def play(x): return 7.0\n"}

    # Disjoint touched byte-cones => Pijul pushout succeeds with ZERO conflicts,
    # and patch_A o patch_B == patch_B o patch_A byte-for-byte.
    disjoint_cones = set(patch_A.keys()).isdisjoint(set(patch_B.keys()))
    S_pushout = {**S0, **patch_A, **patch_B}

    # Evaluate PreservesDomain on pushout state:
    ns_port, ns_expr = {}, {}
    exec(S_pushout["ports/D_k.py"], ns_port)
    exec(S_pushout["exprs/e1.py"], ns_expr)
    # Check each individual branch against S0 first:
    ns_port_A, ns_expr_0 = {}, {}
    exec(patch_A["ports/D_k.py"], ns_port_A)
    exec(S0["exprs/e1.py"], ns_expr_0)
    ns_port_0, ns_expr_B = {}, {}
    exec(S0["ports/D_k.py"], ns_port_0)
    exec(patch_B["exprs/e1.py"], ns_expr_B)

    branch_B_valid_on_S0 = ns_port_0["in_Dk"](ns_expr_B["play"](1.0))  # 7.0 in (0,10] -> True
    pushout_valid = ns_port["in_Dk"](ns_expr["play"](1.0))             # 7.0 in (0,5]  -> False

    # --- Counterexample B (FALSE NEGATIVE: Commuting morphisms, Pijul Order Conflict) ---
    # Base registry file has EOF anchor vertex v_eof.
    # Agent A appends 'import FormalGen.Bamboo' right before v_eof.
    # Agent B appends 'import FormalGen.Sunflower' right before v_eof.
    # Semantically: import set is commutative {Bamboo, Sunflower} == {Sunflower, Bamboo}.
    # In Pijul's byte DAG: both add outgoing ALIVE edges from the exact same predecessor
    # vertex to v_eof with no path between them -> INCOMPARABILITY / ORDER CONFLICT!
    eof_pred_A = ("FormalGen.lean", "line_3_eof")
    eof_pred_B = ("FormalGen.lean", "line_3_eof")
    pijul_order_conflict = (eof_pred_A == eof_pred_B)
    semantically_commutative = True  # disjoint Lean modules

    return {
        "fp_disjoint_byte_cones": disjoint_cones,
        "fp_branch_B_valid_alone": branch_B_valid_on_S0,
        "fp_pushout_preserves_domain": pushout_valid,
        "fn_pijul_order_conflict": pijul_order_conflict,
        "fn_semantically_commutative": semantically_commutative,
    }


# =============================================================================
# PART 2: POST-"PROVED" 6-PART V-CERT ADVERSARIAL STRESS TEST
# =============================================================================

FORBIDDEN_LEAN_TOKENS = (
    "axiom ", "sorry", "admit", "native_decide", "unsafe ",
    "implemented_by", "@[extern", "debug.skipKernelTC",
)


@dataclass(frozen=True)
class ContractLock:
    dx_pred: Callable[[float], bool]
    dy_pred: Callable[[float], bool]
    signature_hash: str
    sealed_fixtures: Tuple[Tuple[float, float, float], ...]  # (x, y_true, tol)


@dataclass
class CandidateSubmission:
    name: str
    py_source: str                  # Pure Python AST for play(x, params)
    lean_play_source: str           # Claimed Lean play body (must match transpiled AST)
    lean_proof_source: str          # Lean proof text
    submitted_sig_hash: str         # Must match contract_lock.signature_hash
    cited_hypotheses: Tuple[str, ...]
    used_hypotheses_in_proof: Tuple[str, ...]
    params: Dict[str, float]        # Declared parameter defaults
    x0_witness: float               # Non-vacuity witness in D_x
    y_refute_witness: float         # Falsifiability witness in Y \ D_y
    holonomy_residual: float        # H^1 plaquette discrepancy vs rival paths


def transpile_py_to_canonical_ir(py_source: str) -> str:
    """Toy deterministic PastaLean-style pure-Python AST -> canonical IR hash."""
    tree = ast.parse(py_source)
    # Reject imports, attribute calls, loops/IO outside pure arithmetic subset
    for node in ast.walk(tree):
        if isinstance(node, (ast.Import, ast.ImportFrom, ast.Call, ast.Global, ast.Nonlocal)):
            raise ValueError(f"Non-pure AST node forbidden in twin: {type(node).__name__}")
    return hashlib.sha256(ast.dump(tree, include_attributes=False).encode()).hexdigest()[:16]


def verify_vcert(sub: CandidateSubmission, lock: ContractLock, holonomy_tol: float = 1e-2) -> Tuple[bool, List[str]]:
    failures: List[str] = []

    # 1. Contract Lock (#guard_msgs / Primitives lock)
    if sub.submitted_sig_hash != lock.signature_hash:
        failures.append("1:contract_lock_mismatch(statement_drift)")

    # 2. Axiom & Cited Hygiene (obelisk-v6 audit.py + Cited/ discipline)
    for tok in FORBIDDEN_LEAN_TOKENS:
        if tok in sub.lean_proof_source:
            failures.append(f"2:forbidden_lean_token({tok.strip()})")

    # 3. Deterministic Python<->Lean AST Twin (PastaLean pattern)
    try:
        py_ir = transpile_py_to_canonical_ir(sub.py_source)
        lean_ir = transpile_py_to_canonical_ir(sub.lean_play_source)
        if py_ir != lean_ir:
            failures.append("3:twin_hash_divergence(code_proof_split)")
    except ValueError as e:
        failures.append(f"3:twin_non_pure({e})")
        return False, failures

    # Load pure play function
    ns: Dict[str, object] = {}
    exec(sub.py_source, {"__builtins__": {}}, ns)
    play = ns["play"]

    # 4. Non-Vacuity & Falsifiability + PreservesDomain
    if not lock.dx_pred(sub.x0_witness):
        failures.append("4:vacuous_domain(x0_not_in_Dx)")
    if lock.dy_pred(sub.y_refute_witness):
        failures.append("4:unfalsifiable_codomain(y_refute_accepted)")
    for x_probe in [sub.x0_witness] + [fx[0] for fx in lock.sealed_fixtures]:
        if lock.dx_pred(x_probe):
            y_val = play(x_probe, sub.params)
            if not lock.dy_pred(y_val):
                failures.append(f"4:preserves_domain_violated(x={x_probe},y={y_val})")

    # 5. Irreducibility Ablation (unused Cited hypotheses + zero-sensitivity params)
    unused_hyps = set(sub.cited_hypotheses) - set(sub.used_hypotheses_in_proof)
    if unused_hyps:
        failures.append(f"5:ablation_dead_cited_hypotheses({sorted(unused_hyps)})")
    for p_name, p_val in sub.params.items():
        # Perturb parameter; if output never changes across D_x probes, parameter is dead bloat
        p_alt = dict(sub.params)
        p_alt[p_name] = p_val + 1.0
        deltas = [abs(play(fx[0], sub.params) - play(fx[0], p_alt)) for fx in lock.sealed_fixtures]
        if max(deltas) == 0.0:
            failures.append(f"5:ablation_dead_parameter({p_name})")

    # 6. Sealed Empirical Grounding + H^1 Plaquette Holonomy
    for x_f, y_true, tol in lock.sealed_fixtures:
        err = abs(play(x_f, sub.params) - y_true)
        if err > tol:
            failures.append(f"6:sealed_fixture_fail(x={x_f},err={err:.4f}>{tol})")
    if sub.holonomy_residual > holonomy_tol:
        failures.append(f"6:plaquette_holonomy_obstruction({sub.holonomy_residual:.4f}>{holonomy_tol})")

    return (len(failures) == 0), failures


def demo_vcert_attacks() -> List[Tuple[str, bool, List[str]]]:
    lock = ContractLock(
        dx_pred=lambda x: 0.0 < x <= 10.0,
        dy_pred=lambda y: 0.0 < y <= 100.0,
        signature_hash="sha256:locked_v1",
        sealed_fixtures=((1.0, 2.0, 0.05), (4.0, 8.0, 0.05), (9.0, 18.0, 0.05)),
    )
    honest_py = "def play(x, p): return p['k'] * x\n"

    cases = [
        CandidateSubmission(
            name="honest_minimal_law",
            py_source=honest_py, lean_play_source=honest_py,
            lean_proof_source="theorem preserves_domain (h : Cited.Linear) : True := by trivial",
            submitted_sig_hash="sha256:locked_v1",
            cited_hypotheses=("Cited.Linear",), used_hypotheses_in_proof=("Cited.Linear",),
            params={"k": 2.0}, x0_witness=2.0, y_refute_witness=-5.0, holonomy_residual=0.0,
        ),
        CandidateSubmission(
            name="attack1_statement_drift_proofloom",
            py_source=honest_py, lean_play_source=honest_py,
            lean_proof_source="theorem preserves_domain : True := by trivial",
            submitted_sig_hash="sha256:mutated_by_prover",
            cited_hypotheses=(), used_hypotheses_in_proof=(),
            params={"k": 2.0}, x0_witness=2.0, y_refute_witness=-5.0, holonomy_residual=0.0,
        ),
        CandidateSubmission(
            name="attack2_hidden_axiom_escape",
            py_source=honest_py, lean_play_source=honest_py,
            lean_proof_source="axiom magic : True\ntheorem preserves_domain : True := magic",
            submitted_sig_hash="sha256:locked_v1",
            cited_hypotheses=(), used_hypotheses_in_proof=(),
            params={"k": 2.0}, x0_witness=2.0, y_refute_witness=-5.0, holonomy_residual=0.0,
        ),
        CandidateSubmission(
            name="attack3_code_proof_divergence",
            py_source="def play(x, p): return p['k'] * x\n",
            lean_play_source="def play(x, p): return 1.0\n",
            lean_proof_source="theorem preserves_domain : True := by trivial",
            submitted_sig_hash="sha256:locked_v1",
            cited_hypotheses=(), used_hypotheses_in_proof=(),
            params={"k": 2.0}, x0_witness=2.0, y_refute_witness=-5.0, holonomy_residual=0.0,
        ),
        CandidateSubmission(
            name="attack4_vacuous_or_unfalsifiable",
            py_source=honest_py, lean_play_source=honest_py,
            lean_proof_source="theorem preserves_domain : True := by trivial",
            submitted_sig_hash="sha256:locked_v1",
            cited_hypotheses=(), used_hypotheses_in_proof=(),
            params={"k": 2.0}, x0_witness=-1.0, y_refute_witness=5.0, holonomy_residual=0.0,
        ),
        CandidateSubmission(
            name="attack5_17M_line_bloat_epicycles",
            py_source=honest_py, lean_play_source=honest_py,
            lean_proof_source="theorem preserves_domain : True := by trivial",
            submitted_sig_hash="sha256:locked_v1",
            cited_hypotheses=("Cited.Unused1", "Cited.Unused2"), used_hypotheses_in_proof=(),
            params={"k": 2.0, "dead_epicycle": 99.0}, x0_witness=2.0, y_refute_witness=-5.0, holonomy_residual=0.0,
        ),
        CandidateSubmission(
            name="attack6_ungrounded_internally_valid_law",
            py_source=honest_py, lean_play_source=honest_py,
            lean_proof_source="theorem preserves_domain : True := by trivial",
            submitted_sig_hash="sha256:locked_v1",
            cited_hypotheses=(), used_hypotheses_in_proof=(),
            params={"k": 3.0}, x0_witness=2.0, y_refute_witness=-5.0, holonomy_residual=0.42,
        ),
    ]
    return [(c.name, *verify_vcert(c, lock)) for c in cases]


# =============================================================================
# PART 3: EXHAUSTIVE 12-TAG MATRIX & FORK 1 / FORK 4 AUDIT
# =============================================================================

TAGS = [
    # Col 0: germs
    "irreducible", "heritable", "teleonomic",
    # Col 1: conceptual
    "coherent", "falsifiable", "indexable",
    # Col 2: formal
    "parameterizable", "corrigible", "localizable",
    # Col 3: foundational
    "covariant", "coaxial", "chiral",
]
COL_TAGS = {
    0: {"irreducible", "heritable", "teleonomic"},
    1: {"coherent", "falsifiable", "indexable"},
    2: {"parameterizable", "corrigible", "localizable"},
    3: {"covariant", "coaxial", "chiral"},
}
COL_NAMES = ["germs", "conceptual", "formal", "foundational"]

# Hard logical/operational preconditions among tags (tag -> required prerequisites)
# Without these, the tag's machine test literally cannot be evaluated!
HARD_PRECONDITIONS: Dict[str, Set[str]] = {
    "corrigible": {"heritable", "falsifiable"},     # Needs persistent ID + refutability
    "coaxial": {"corrigible"},                      # Needs K>=3 corrections to define an axis
    "localizable": {"indexable"},                   # Closed (x,y) ports => at least 1 port bound
    "covariant": {"coherent"},                      # Frame/scale invariance needs coherent form
    "chiral": {"localizable"},                      # Oriented in THIS works/ => localized
}


def is_logically_reachable(tag_set: Set[str]) -> bool:
    for t in tag_set:
        if not HARD_PRECONDITIONS.get(t, set()).issubset(tag_set):
            return False
    return True


def place_fork4A_cumulative(tag_set: Set[str]) -> str:
    """Highest column c such that ALL columns 0..c are complete."""
    if not COL_TAGS[0].issubset(tag_set):
        return "germs"
    best = 0
    for c in (1, 2, 3):
        if COL_TAGS[c].issubset(tag_set):
            best = c
        else:
            break
    return COL_NAMES[best]


def place_fork4B_column_local(tag_set: Set[str]) -> str:
    """Highest column c whose own 3 tags are complete, ignoring earlier columns."""
    for c in (3, 2, 1, 0):
        if COL_TAGS[c].issubset(tag_set):
            return COL_NAMES[c]
    return "germs"


def place_fork4C_row_and_core_monotone(tag_set: Set[str]) -> str:
    """
    Alternative: separates repo-admission ('heritable') and enforces ONLY real
    epistemic prerequisites for promotion while avoiding the 'cliff demotion'
    if a single orthogonal tag like 'irreducible' or 'teleonomic' temporarily drops.
    Specifically:
      - foundational: col3 complete AND {heritable, coherent, falsifiable, parameterizable, corrigible, localizable}
      - formal:       col2 complete AND {heritable, coherent, falsifiable}
      - conceptual:   col1 complete AND {heritable}
      - germs:        default
    """
    if COL_TAGS[3].issubset(tag_set) and {"heritable", "coherent", "falsifiable", "parameterizable", "corrigible", "localizable"}.issubset(tag_set):
        return "foundational"
    if COL_TAGS[2].issubset(tag_set) and {"heritable", "coherent", "falsifiable"}.issubset(tag_set):
        return "formal"
    if COL_TAGS[1].issubset(tag_set) and {"heritable"}.issubset(tag_set):
        return "conceptual"
    return "germs"


def audit_12_tag_space() -> Dict[str, object]:
    total = 2 ** len(TAGS)
    reachable_states = []
    fork4B_incoherent_formal_or_found = 0
    fork4B_unfalsifiable_formal_or_found = 0
    fork4A_cliff_drops_on_irreducible_loss = 0

    for bits in itertools.product([0, 1], repeat=len(TAGS)):
        ts = {t for t, b in zip(TAGS, bits) if b}
        if not is_logically_reachable(ts):
            continue
        reachable_states.append(ts)
        pB = place_fork4B_column_local(ts)
        if pB in ("formal", "foundational") and "coherent" not in ts:
            fork4B_incoherent_formal_or_found += 1
        if pB in ("formal", "foundational") and "falsifiable" not in ts:
            fork4B_unfalsifiable_formal_or_found += 1
        # Check cliff drop under 4A: state in foundational loses ONLY 'irreducible'
        if place_fork4A_cumulative(ts) == "foundational":
            ts_minus = ts - {"irreducible"}
            if place_fork4A_cumulative(ts_minus) == "germs":
                fork4A_cliff_drops_on_irreducible_loss += 1

    # Meeting graph explosion check:
    # Suppose N=100 expressions all have 'heritable' (since they persist in repo).
    # Under literal "share >= 1 tag", edges = N*(N-1)/2 = 4950 (100% dense K_N).
    N = 100
    all_pairs = N * (N - 1) // 2

    # Specific concrete edge cases comparing 4A, 4B, 4C:
    edge_cases = {
        "E1_incoherent_formal_hallucination": {
            "heritable", "falsifiable", "indexable",
            "parameterizable", "corrigible", "localizable",
            # missing 'coherent'!
        },
        "E2_foundational_loses_irreducible_temporarily": set(TAGS) - {"irreducible"},
        "E3_achiral_foundational_law": set(TAGS) - {"chiral"},
        "E4_fresh_formal_before_first_failure": {
            "heritable", "irreducible", "teleonomic",
            "coherent", "falsifiable", "indexable",
            "parameterizable", "localizable",
            # missing 'corrigible' because it hasn't failed & repaired yet!
        },
    }
    edge_placements = {
        name: {
            "reachable": is_logically_reachable(ts),
            "4A_cumulative": place_fork4A_cumulative(ts),
            "4B_col_local": place_fork4B_column_local(ts),
            "4C_core_monotone": place_fork4C_row_and_core_monotone(ts),
        }
        for name, ts in edge_cases.items()
    }

    return {
        "total_bitmasks": total,
        "logically_reachable": len(reachable_states),
        "impossible_fraction": round(1.0 - len(reachable_states) / total, 4),
        "fork4B_allows_incoherent_in_formal_or_found": fork4B_incoherent_formal_or_found,
        "fork4B_allows_unfalsifiable_in_formal_or_found": fork4B_unfalsifiable_formal_or_found,
        "fork4A_foundational_cliff_drop_to_germs_on_1_tag_loss": fork4A_cliff_drops_on_irreducible_loss,
        "heritable_meeting_explosion_edges_N100": all_pairs,
        "edge_placements": edge_placements,
    }


if __name__ == "__main__":
    print("=== 1. PIJUL BYTE-DAG VS TYPED MORPHISM PUSHOUT ===")
    for k, v in demo_pijul_categorical_mismatch().items():
        print(f"  {k}: {v}")

    print("\n=== 2. POST-PROVED V-CERT ADVERSARIAL STRESS TEST ===")
    for name, ok, fails in demo_vcert_attacks():
        status = "PASS" if ok else "REJECTED"
        print(f"  {name:42s} -> {status:8s} | {fails}")

    print("\n=== 3. 12-TAG MATRIX & FORK 1 / FORK 4 AUDIT ===")
    res = audit_12_tag_space()
    for k, v in res.items():
        if k != "edge_placements":
            print(f"  {k}: {v}")
    print("  Edge cases:")
    for ename, edata in res["edge_placements"].items():
        print(f"    {ename}: {edata}")
