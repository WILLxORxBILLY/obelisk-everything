"""Fixed offline computations in the pinned Obelisk v6 snapshot.

Only keys are selected by the caller. Paths, argument tuples, working directories
and literal edits to the temporary copy are all package-owned. See docs/presets.md.
"""

PRESETS = {
    'arena_align_arena': ('engine/arena/align_arena.py', ()),
    'arena_align_arena2': ('engine/arena/align_arena2.py', ()),
    'arena_align_cut': ('engine/arena/align_cut.py', ()),
    'arena_asymmetry': ('engine/arena/asymmetry.py', ()),
    'arena_certs_allg_allg2': ('engine/arena/certs/allg/allg2.py', ('--n', '4', '--cap', '25')),
    'arena_certs_allg_allg_main': ('engine/arena/certs/allg/allg_main.py', ('--n', '4', '--cap', '25')),
    'arena_certs_allg_factor_n4': ('engine/arena/certs/allg/factor_n4.py', ()),
    'arena_certs_allg_rank_qg_n4': ('engine/arena/certs/allg/rank_Qg_n4.py', ()),
    'arena_certs_allg_sanity': ('engine/arena/certs/allg/sanity.py', ()),
    'arena_certs_allg_step1': ('engine/arena/certs/allg/step1.py', ()),
    'arena_certs_allg_step2': ('engine/arena/certs/allg/step2.py', ()),
    'arena_certs_allg_sympy_small': ('engine/arena/certs/allg/sympy_small.py', ()),
    'arena_certs_allg_verify_witness': ('engine/arena/certs/allg/verify_witness.py', ()),
    'arena_certs_conespectral_verify': ('engine/arena/certs/conespectral/verify.py', ('--max-n', '5')),
    'arena_certs_evenclosure_symbolic': ('engine/arena/certs/evenclosure/symbolic.py', ()),
    'arena_certs_evenclosure_verify': ('engine/arena/certs/evenclosure/verify.py', ()),
    'arena_certs_exactc_exactc': ('engine/arena/certs/exactC/exactC.py', ('--cap', '15', '--modcheck', 'cone:4:0', 'area:4:0')),
    'arena_certs_pbh_verify_schur': ('engine/arena/certs/pbh/verify_schur.py', ('--max-n', '7')),
    'arena_certs_s2_elim3_sheets': ('engine/arena/certs/s2/elim3_sheets.py', ()),
    'arena_certs_s2_gen_lean': ('engine/arena/certs/s2/gen_lean.py', ()),
    'arena_certs_s2_gen_small': ('engine/arena/certs/s2/gen_small.py', ()),
    'arena_certs_s2_joint_weights': ('engine/arena/certs/s2/joint_weights.py', ()),
    'arena_certs_s2_newton_probe': ('engine/arena/certs/s2/newton_probe.py', ('--max-n', '7')),
    'arena_certs_s2_taper_joint4': ('engine/arena/certs/s2/taper_joint4.py', ()),
    'arena_certs_s2_taper_probe': ('engine/arena/certs/s2/taper_probe.py', ('--max-n', '3')),
    'arena_certs_s2_taper_root4': ('engine/arena/certs/s2/taper_root4.py', ()),
    'arena_checks2': ('engine/arena/checks2.py', ()),
    'arena_contact_balance_refine': ('engine/arena/contact_balance/refine.py', ('4', '8')),
    'arena_contact_balance_replay': ('engine/arena/contact_balance/replay.py', ()),
    'arena_controls': ('engine/arena/controls.py', ()),
    'arena_evaluate': ('engine/arena/evaluate.py', ()),
    'arena_fold_memory_aperture_replay': ('engine/arena/fold_memory/aperture/replay.py', ()),
    'arena_fold_memory_face_check': ('engine/arena/fold_memory/face_check.py', ()),
    'arena_fold_memory_ranks': ('engine/arena/fold_memory/ranks.py', ()),
    'arena_fold_memory_residues': ('engine/arena/fold_memory/residues.py', ('--convex',)),
    'arena_fold_memory_setpoint_order_all_time': ('engine/arena/fold_memory/setpoint_order/all_time.py', ()),
    'arena_fold_memory_setpoint_order_capacity_budget': ('engine/arena/fold_memory/setpoint_order/capacity_budget.py', ()),
    'arena_fold_memory_setpoint_order_clock': ('engine/arena/fold_memory/setpoint_order/clock.py', ()),
    'arena_fold_memory_setpoint_order_fitted': ('engine/arena/fold_memory/setpoint_order/fitted.py', ()),
    'arena_fold_memory_setpoint_order_order': ('engine/arena/fold_memory/setpoint_order/order.py', ()),
    'arena_fold_memory_setpoint_order_switched': ('engine/arena/fold_memory/setpoint_order/switched.py', ()),
    'arena_fold_memory_setpoint_order_uniform_fit': ('engine/arena/fold_memory/setpoint_order/uniform_fit.py', ()),
    'arena_fold_memory_smooth': ('engine/arena/fold_memory/smooth.py', ()),
    'arena_generated_setpoint_backing': ('engine/arena/generated_setpoint/backing.py', ('--deep',)),
    'arena_generated_setpoint_check': ('engine/arena/generated_setpoint/check.py', ()),
    'arena_generated_setpoint_replay': ('engine/arena/generated_setpoint/replay.py', ()),
    'arena_interval_read': ('engine/arena/interval_read.py', ()),
    'arena_mirror_controls_replay': ('engine/arena/mirror_controls/replay.py', ('--deep',)),
    'arena_modes': ('engine/arena/modes.py', ()),
    'arena_observe': ('engine/arena/observe.py', ('4', '8')),
    'arena_profile_energy_replay': ('engine/arena/profile_energy/replay.py', ()),
    'arena_refine_hosts': ('engine/arena/refine_hosts.py', ('4', '8')),
    'arena_sealed_fields': ('engine/arena/sealed_fields.py', ()),
    'arena_shared_setpoint_absolute_pads': ('engine/arena/shared_setpoint/absolute_pads.py', ('--deep',)),
    'arena_shared_setpoint_check': ('engine/arena/shared_setpoint/check.py', ()),
    'arena_shared_setpoint_dynamics': ('engine/arena/shared_setpoint/dynamics.py', ()),
    'arena_shared_setpoint_profiles': ('engine/arena/shared_setpoint/profiles.py', ()),
    'arena_shared_setpoint_replay': ('engine/arena/shared_setpoint/replay.py', ()),
    'arena_shared_setpoint_terminal_ports': ('engine/arena/shared_setpoint/terminal_ports.py', ()),
    'arena_shared_setpoint_terminal_pulses': ('engine/arena/shared_setpoint/terminal_pulses.py', ()),
    'arena_shared_setpoint_terminal_rival': ('engine/arena/shared_setpoint/terminal_rival.py', ()),
    'arena_single_sheet': ('engine/arena/single_sheet.py', ()),
    'arena_write_reset_band': ('engine/arena/write_reset/band.py', ()),
    'arena_write_reset_baseline': ('engine/arena/write_reset/baseline.py', ()),
    'arena_write_reset_blind': ('engine/arena/write_reset/blind.py', ()),
    'arena_write_reset_pad_intervention': ('engine/arena/write_reset/pad_intervention.py', ()),
    'arena_write_reset_propagation': ('engine/arena/write_reset/propagation.py', ()),
    'arena_write_reset_refinement': ('engine/arena/write_reset/refinement.py', ('--size', '4')),
    'arena_write_reset_refinement_tables': ('engine/arena/write_reset/refinement_tables.py', ()),
    'arena_write_reset_review_claims': ('engine/arena/write_reset/review_claims.py', ()),
    'arena_write_reset_review_cross': ('engine/arena/write_reset/review_cross.py', ('4',)),
    'dynamics_cell_holonomy': ('engine/dynamics/cell_holonomy.py', ()),
    'dynamics_consolidation': ('engine/dynamics/consolidation.py', ()),
    'dynamics_divider': ('engine/dynamics/divider.py', ()),
    'dynamics_flow_shadow': ('engine/dynamics/flow_shadow.py', ()),
    'dynamics_fusion_shadow': ('engine/dynamics/fusion_shadow.py', ()),
    'dynamics_memory': ('engine/dynamics/memory.py', ()),
    'dynamics_parity': ('engine/dynamics/parity.py', ()),
    'dynamics_port_loops': ('engine/dynamics/port_loops.py', ()),
    'dynamics_reading_shadow': ('engine/dynamics/reading_shadow.py', ()),
    'dynamics_shared_port_shadow': ('engine/dynamics/shared_port_shadow.py', ()),
    'dynamics_unitary_shadow': ('engine/dynamics/unitary_shadow.py', ()),
    'emergence_tomography': ('engine/emergence/tomography.py', ()),
    'games_chsh': ('engine/games/chsh.py', ()),
    'games_commutator': ('engine/games/commutator.py', ()),
    'games_complex_ports': ('engine/games/complex_ports.py', ()),
    'games_cubic': ('engine/games/cubic.py', ()),
    'games_ghz': ('engine/games/ghz.py', ()),
    'games_hypergraph': ('engine/games/hypergraph.py', ()),
    'games_magic_square': ('engine/games/magic_square.py', ()),
    'games_parity_wyner': ('engine/games/parity_wyner.py', ()),
    'games_port_graph': ('engine/games/port_graph.py', ()),
    'games_response_game': ('engine/games/response_game.py', ()),
    'games_shared_parity': ('engine/games/shared_parity.py', ()),
    'games_three_strategy': ('engine/games/three_strategy.py', ()),
    'games_triangle_graph': ('engine/games/triangle_graph.py', ()),
    'games_two_cells': ('engine/games/two_cells.py', ()),
    'games_two_port_ess': ('engine/games/two_port_ess.py', ()),
    'games_two_port_gluing': ('engine/games/two_port_gluing.py', ()),
    'information_clifford_retention': ('engine/information/clifford_retention.py', ()),
    'information_memory_vs_action': ('engine/information/memory_vs_action.py', ()),
    'memory_bm009_core_algebra': ('engine/memory/bm009/checks/core_algebra.py', ('--output', 'report.json')),
    'memory_bm009_core_capacity': ('engine/memory/bm009/checks/core_capacity.py', ('--output', 'report.json')),
    'memory_bm009_gate_confinement': ('engine/memory/bm009/checks/gate_confinement.py', ('--output', 'report.json')),
    'memory_bm009_image_confinement': ('engine/memory/bm009/checks/image_confinement.py', ('--output', 'report.json')),
    'memory_bm009_quadratic_cover': ('engine/memory/bm009/checks/quadratic_cover.py', ('--output', 'report.json', '--seconds', '10', '--max-nodes', '2')),
    'bm009': ('engine/memory/bm009/checks/replay_all.py', ()),
    'memory_bm009_replay_localization': ('engine/memory/bm009/checks/replay_localization.py', ('--output', 'report.json')),
    'memory_bm010_branch_cover': ('engine/memory/bm010/checks/branch_cover.py', ('--output', 'report.json')),
    'memory_bm010_branch_pilot': ('engine/memory/bm010/checks/branch_pilot.py', ('--output', 'report.json')),
    'memory_bm010_certify_dual_image_box': ('engine/memory/bm010/checks/certify_dual_image_box.py', ('--output', 'report.json')),
    'memory_bm010_certify_dual_image_peak': ('engine/memory/bm010/checks/certify_dual_image_peak.py', ('--output', 'report.json')),
    'memory_bm010_certify_image_box': ('engine/memory/bm010/checks/certify_image_box.py', ('--output', 'report.json')),
    'memory_bm010_certify_image_peak': ('engine/memory/bm010/checks/certify_image_peak.py', ('--output', 'report.json')),
    'memory_bm010_image_confinement': ('engine/memory/bm010/checks/image_confinement.py', ('--output', 'report.json')),
    'memory_bm010_propose_dual_image': ('engine/memory/bm010/checks/propose_dual_image.py', ('--output', 'report.json')),
    'memory_bm010_propose_image': ('engine/memory/bm010/checks/propose_image.py', ('--output', 'report.json')),
    'memory_bm010_quadratic_cover': ('engine/memory/bm010/checks/quadratic_cover.py', ('--output', 'report.json', '--seconds', '10', '--max-nodes', '2')),
    'memory_bm010_record_local_replay_data': ('engine/memory/bm010/checks/record_local_replay_data.py', ('--output', 'report.json')),
    'bm010': ('engine/memory/bm010/checks/replay_all.py', ()),
    'bm010_anchors': ('engine/memory/bm010/checks/replay_all_v2.py', ()),
    'memory_bm010_verify_local_all': ('engine/memory/bm010/checks/verify_local_all.py', ('--output', 'report.json')),
    'memory_check': ('engine/memory/check.py', ()),
    'memory_four_state_hadamard': ('engine/memory/four_state_hadamard.py', ()),
    'memory_four_state_sixty': ('engine/memory/four_state_sixty.py', ()),
    'sandwich_code_boundaries': ('engine/sandwich/code_boundaries.py', ()),
    'sandwich_four_block': ('engine/sandwich/four_block.py', ()),
    'sandwich_four_block_orbits': ('engine/sandwich/four_block_orbits.py', ()),
    'sandwich_gapped_boundaries': ('engine/sandwich/gapped_boundaries.py', ()),
    'sandwich_ising_pairing_gram': ('engine/sandwich/ising_pairing_gram.py', ()),
    'seam_firstlaw2': ('engine/seam/firstlaw2.py', ()),
    'seam_modcomm2': ('engine/seam/modcomm2.py', ()),
    'seam_seam_fermion': ('engine/seam/seam_fermion.py', ()),
    'unitary_example_apex_resolved': ('engine/unitary/example_apex_resolved.py', ()),
    'unitary_wilczek_zee_holonomy': ('engine/unitary/wilczek_zee_holonomy.py', ()),
    'abelian_blind_twist_boundaries': ('research/abelian-blind-twist/boundaries.py', ()),
    'abelian_blind_twist_comparison_certificate': ('research/abelian-blind-twist/comparison/certificate.py', ()),
    'abelian_blind_twist_comparison_sha_exact': ('research/abelian-blind-twist/comparison/sha_exact.py', ()),
    'abelian_blind_twist_partition': ('research/abelian-blind-twist/partition.py', ()),
    'abelian_blind_twist_q8xz2': ('research/abelian-blind-twist/q8xz2.py', ()),
    'abelian_blind_twist_resolution_q8res': ('research/abelian-blind-twist/resolution/q8res.py', ()),
    'abelian_blind_twist_resolution_res': ('research/abelian-blind-twist/resolution/res.py', ('3',)),
    'abelian_blind_twist_set_boundaries': ('research/abelian-blind-twist/set_boundaries.py', ()),
    'abelian_blind_twist_state_space': ('research/abelian-blind-twist/state_space.py', ()),
    'abelian_blind_twist_swap_coset': ('research/abelian-blind-twist/swap_coset.py', ()),
    'abelian_blind_twist_swap_partition': ('research/abelian-blind-twist/swap_partition.py', ()),
    'causal_boundary_rigidity_check': ('research/causal-boundary-rigidity/check.py', ()),
    'causal_boundary_rigidity_petersen': ('research/causal-boundary-rigidity/petersen.py', ()),
    'code_boundaries_n4_closure': ('research/code-boundaries/n4_closure.py', ()),
    'code_boundaries_n4_test': ('research/code-boundaries/n4_test.py', ()),
    'code_boundaries_replay': ('research/code-boundaries/replay.py', ()),
    'code_boundaries_witten_index': ('research/code-boundaries/witten_index.py', ()),
    'code_boundaries_witten_index_exact': ('research/code-boundaries/witten_index_exact.py', ()),
    'cone_lattice_sieve': ('research/cone-lattice-deficit/original-cells/cell01.py', ()),
    'cone_lattice_square': ('research/cone-lattice-deficit/original-cells/cell10.py', ()),
    'cone_lattice_hex': ('research/cone-lattice-deficit/original-cells/cell15.py', ()),
    'cone_lattice_deficit_recheck': ('research/cone-lattice-deficit/recheck.py', ()),
    'essential_classes_essential': ('research/essential-classes/essential.py', ()),
    'essential_classes_klein': ('research/essential-classes/klein.py', ()),
    'l_gct_086_level_spaces_086_check': ('research/l-gct-086/checks/level_spaces_086_check.py', ()),
    'l_gct_086_sqrt2_45_bethe_check': ('research/l-gct-086/checks/sqrt2_45_bethe_check.py', ()),
    'l_gct_086_search_blocks_diag': ('research/l-gct-086/search/blocks_diag.py', ('2', '6', '1', '129')),
    'l_gct_086_search_blocks_r': ('research/l-gct-086/search/blocks_r.py', ('2', '6', '1', '129')),
    'l_gct_086_search_diag_ratio': ('research/l-gct-086/search/diag_ratio.py', ('r1', '6', '1', '129')),
    'l_gct_086_search_diag_track': ('research/l-gct-086/search/diag_track.py', ('r1', '6', '1', '129')),
    'l_gct_086_search_ls5_analyse': ('research/l-gct-086/search/ls5_analyse.py', ('1', '129', 'sample.json')),
    'l_gct_086_search_ls6_campaign': ('research/l-gct-086/search/ls6_campaign.py', ('free', '6', '1', '129', 'probe.npz')),
    'l_gct_086_search_lsfind': ('research/l-gct-086/search/lsfind.py', ('3', '4', '4', '1', '129', 'hits.npy')),
    'l_gct_086_search_rerun_rot': ('research/l-gct-086/search/rerun_rot.py', ('[[1,0]]',)),
    'record_cutoffs_six_local': ('research/record-cutoffs/six_local.py', ()),
    'record_cutoffs_six_sharp': ('research/record-cutoffs/six_sharp.py', ()),
    'record_cutoffs_six_signs': ('research/record-cutoffs/six_signs.py', ()),
    'record_cutoffs_six_simplex': ('research/record-cutoffs/six_simplex.py', ()),
}

MODULES = {
    'engine/unitary/example_apex_resolved.py': 'engine.unitary.example_apex_resolved',
    'engine/unitary/test_topological_polarity.py': 'engine.unitary.test_topological_polarity',
    'engine/unitary/wilczek_zee_holonomy.py': 'engine.unitary.wilczek_zee_holonomy',
}

CWD = {
    'memory_bm009_replay_localization': 'engine/memory/bm009',
    'abelian_blind_twist_resolution_q8res': 'research/abelian-blind-twist/resolution',
    'abelian_blind_twist_resolution_res': 'research/abelian-blind-twist/resolution',
}


# These are text fragments for the temporary copy. The original calculations
# shared a notebook namespace. Run only the specified numerical cells.
_CELL_SETUP = """
from pathlib import Path
import runpy

print("Bounded lattice replay. Heights through 6,000 and fit from 2,000.")
_state = dict()
for _cell in {cells}:
    _state = runpy.run_path(str(Path(__file__).with_name(_cell)), init_globals=_state)
globals().update((k, v) for k, v in _state.items() if not k.startswith("__"))
"""

_SQUARE = ("cell02.py", "cell03.py", "cell04.py", "cell07.py", "cell08.py", "cell09.py")
_HEX = ("cell02.py", "cell03.py", "cell07.py", "cell08.py", "cell09.py", "cell13.py", "cell14.py")


# Exact Burnside optimization for the temporary copy. Cache by residue space,
# keep the fixed-code test, and validate the final result against the catalog.
_ORBIT_SPAN = """    span = {0: ()}
    for k, u in enumerate(B):
        span.update({s ^ u: c + (k,) for s, c in list(span.items())})
"""
_ORBIT_HELPERS = """from functools import lru_cache


@lru_cache(maxsize=4096)
def _span(B):
    span = {0: ()}
    for k, u in enumerate(B):
        span.update({s ^ u: c + (k,) for s, c in list(span.items())})
    return span


@lru_cache(maxsize=4096)
def _odd_lifts(U):
    B = tuple(basis(U))
    Uperp = frozenset(w for w in range(1 << N) if all(bb(w, u) == 0 for u in U))
    reps, covered = [], set()
    for v in range(1 << N):
        if v not in covered:
            reps.append(v)
            covered |= {v ^ w for w in Uperp}

    # A bad prefix cannot become orthogonal when later words are appended.
    prefixes = [()]
    for u in B:
        words = [to_word(u, v) for v in reps]
        words = [x for x in words if beta4(x, x) == 0]
        earlier = {y for prefix in prefixes for y in prefix}
        allowed = {y: {x for x in words if beta4(y, x) == 0} for y in earlier}
        prefixes = [prefix + (x,) for prefix in prefixes for x in words
                    if all(x in allowed[y] for y in prefix)]
    odd = [xs for xs in prefixes if any(q4(x) for x in xs)]
    return B, Uperp, odd


@lru_cache(maxsize=32768)
def act_word(g, w):"""
_ORBIT_SCAN = """            B = basis(U)
            Uperp = frozenset(w for w in range(1 << N) if all(bb(w, u) == 0 for u in U))
            reps, covered = [], set()
            for v in range(1 << N):
                if v in covered:
                    continue
                reps.append(v)
                covered |= {v ^ w for w in Uperp}
            for vs in product(reps, repeat=len(B)):
                xs = [to_word(u, v) for u, v in zip(B, vs)]
                if any(beta4(xs[i], xs[j]) for i in range(len(xs)) for j in range(i, len(xs))):
                    continue
                if all(q4(x) == 0 for x in xs):
                    continue                            # even code
"""
_ORBIT_LOOP = """            B, Uperp, odd = _odd_lifts(U)
            for xs in odd:
"""
_ORBIT_CHECK = """result = run()
    assert result["orbits"] == 935
    assert result["orbits_by_rank"] == {"1": 8, "2": 91, "3": 378, "4": 458}
    print(json.dumps(result, sort_keys=True, indent=1))"""

# Extend the original script after its existing R1 factor loop.
_ELIM3_END = 'g if P.total_degree() <= 2 else "...")'
_ELIM3_WITNESS = """
# Exact counterpart of the remaining elim3.wl calculations.

def lam_part(expr):
    return sp.prod(g for g, _ in sp.factor_list(expr)[1] if g.has(lam))


gE = lam_part(out['E'][0])
gI = lam_part(out['I'][0])
sE, sI = out['E'][1][0], out['I'][1][0]
J = sp.expand(sE[0] * sI[1] - sE[1] * sI[0])
Jr = lam_part(J)
assert sp.degree(gE, lam) == 5 and sp.degree(Jr, lam) == 9
print('elim3.wl: deg_lam(gE)=5, deg_lam(Jr)=9', flush=True)
assert sp.cancel(gE / fE.as_expr()).is_Rational
assert sp.cancel(gI / fI.as_expr()).is_Rational
assert (32, 19, 1) in [(g.degree(a), g.degree(b), e) for g, e in R1.factor_list()[1]]

# Check candidate factors by polynomial identity, using the Sylvester
# determinant bound on deg_b R2 to avoid a large bivariate factorization.
known = [(a, 10), (b, 11), (a + 1, 6), (a + b, 4),
         (a**2 + 6*a*b + b**2, 1),
         (a**4 + 3*a**3*b - 13*a**2*b**2 - 15*a*b**3 + 4*b**4, 1)]
H = sp.prod(g**e for g, e in known)
for g, _ in known:
    assert sp.Poly(g, a, b, domain=sp.QQ).is_irreducible
bound = int(9*sp.degree(gE, b) + 5*sp.degree(Jr, b))
assert bound >= sp.degree(H, b) + 37

def quotient(x, y, t):
    F = gE.subs(y, t)
    G = Jr.subs(y, t)
    assert sp.degree(F, lam) == 5 and sp.degree(G, lam) == 9
    R = sp.Poly(sp.resultant(F, G, lam), x, domain=sp.QQ)
    return R.exquo(sp.Poly(H.subs(y, t), x, domain=sp.QQ))


rows = [quotient(a, b, t) for t in range(17, 18 + bound)]
assert max(row.degree() for row in rows) == 48
# The order-37 forward differences are constant and nonzero. Therefore
# these bound+1 rows interpolate a unique T in Q[a,b] of b-degree 37.
# R2 and H*T coincide on every row and both have b-degree at most bound.
diff = rows
# In the Newton basis, the order-k coefficient contributes a leading
# b-power k. At maximal total degree these leading monomials are distinct.
total = 0
for k in range(38):
    total = max(total, k + diff[0].degree())
    if k == 37:
        break
    diff = [v - u for u, v in zip(diff, diff[1:])]
assert not diff[0].is_zero and all(x == diff[0] for x in diff)

# Degree-preserving irreducible slices in both directions leave only the
# possible split T=U(a)*V(b). A nonzero minor excludes that case.
col = quotient(b, a, 17)
assert col.degree() == 37 and col.is_irreducible
assert rows[0].degree() == 48 and rows[0].is_irreducible
assert rows[0].eval(17)*rows[1].eval(18) != rows[0].eval(18)*rows[1].eval(17)
r2_total = total + sp.Poly(H, a, b).total_degree()
assert r2_total == 93
print('Res_lam(gE, Jr) total degree', r2_total)
degrees = [(int(sp.degree(g, a)), int(sp.degree(g, b)), e) for g, e in known]
print('R2 factors (degree a, degree b, multiplicity):', sorted(degrees + [(48, 37, 1)]))
print('Verified R2 = H*T up to a scalar using', len(rows), 'exact rows. T is irreducible over Q.')
print('No real-root classification is claimed.')
"""

PATCHES = {
    'engine/arena/certs/s2/elim3_sheets.py': [
        (_ELIM3_END, _ELIM3_END + _ELIM3_WITNESS),
    ],
    'engine/arena/certs/s2/taper_probe.py': [
        ("for l in (10007, 10009, 10037):", "for l in (10009,):"),
    ],
    'engine/sandwich/four_block_orbits.py': [
        (_ORBIT_SPAN, '    span = _span(B)\n'),
        ('def act_word(g, w):', _ORBIT_HELPERS),
        (_ORBIT_SCAN, _ORBIT_LOOP),
        ('print(json.dumps(run(), sort_keys=True, indent=1))', _ORBIT_CHECK),
    ],
    # step2 interpolates from the pinned model in ascending powers. SymPy's list
    # constructor takes descending powers. Keep d["coeffs"][0] equal to det(0).
    'engine/arena/certs/allg/factor_n4.py': [
        ("d = json.loads", 'import runpy\nrunpy.run_path(str(HERE / "step2.py"))\nd = json.loads'),
        ("for c in d['coeffs']", "for c in reversed(d['coeffs'])"),
    ],
    'engine/seam/seam_fermion.py': [('Nk=40000', 'Nk=4096')],
    'research/abelian-blind-twist/swap_partition.py': [
        ("src=open(", "src=open('core/ObeliskV6/Bridges/OmegaExtension.lean').read()  # archived path "),
    ],
    'research/l-gct-086/search/ls5_analyse.py': [('while len(res) < n:', 'while len(res) < n and tries < 4:')],
    'research/l-gct-086/search/rerun_rot.py': [('pool = []\nfor r in (1,2,3):\n    z = np.load(os.path.join(here, f"track_r{r}_6.npz")); rows = json.loads(str(z["rows"]))\n    for i,row in enumerate(rows): pool.append((row["rho"], r, i, row, z["B0"][i], z["B"][i]))\n', 'track_rng = np.random.default_rng(129)\nrow, B0, B = dt.run(dt.chart("r1", 6, track_rng), track_rng, kind="r1")\npool = [(row["rho"], 1, 0, row, B0, B)]\n'), ('R = 5;', 'R = 1;')],
    'research/cone-lattice-deficit/original-cells/cell01.py': [('K = 2_000_000', 'K = 20_000'), ('direct sum to 2e6', 'direct sum to 2e4')],
    'research/cone-lattice-deficit/original-cells/cell03.py': [('T = 20000', 'T = 6000'), ('5000, 10000, 15000, 20000', '5000, 6000')],
    'research/cone-lattice-deficit/original-cells/cell08.py': [('T=20000', 'T=6000'), ('kappa_fitted_T20000', 'kappa_fitted_T6000')],
    'research/cone-lattice-deficit/original-cells/cell09.py': [('kappa_fitted_T2000_to_20000', 'kappa_fitted_T2000_to_6000')],
    'research/cone-lattice-deficit/original-cells/cell13.py': [('T=20000', 'T=6000')],
    'research/cone-lattice-deficit/original-cells/cell14.py': [('T=20000', 'T=6000'), ('NMAX = 2_000_000', 'NMAX = 200_000'), ('N<=2e6', 'N<=2e5')],
    'research/cone-lattice-deficit/original-cells/cell10.py': [('def g_norm(M):', _CELL_SETUP.format(cells=_SQUARE) + "def g_norm(M):"), ('apply_figure_style()', 'raise SystemExit(0)')],
    'research/cone-lattice-deficit/original-cells/cell15.py': [('def kappa_hex_pred(alpha):', _CELL_SETUP.format(cells=_HEX) + "def kappa_hex_pred(alpha):"), ('kappa_fitted_T2000_to_20000', 'kappa_fitted_T2000_to_6000'), ('apply_figure_style()', 'raise SystemExit(0)')],
}

COVERED = {
    'engine/__init__.py': ['polarity'],
    'engine/arena/__init__.py': ['arena'],
    'engine/arena/check_certs.py': ['arena'],
    'engine/arena/fold_memory/cut.py': ['arena_fold_memory_aperture_replay'],
    'engine/arena/generated_setpoint/bounds.py': ['arena_generated_setpoint_check'],
    'engine/arena/hosts.py': ['arena'],
    'engine/arena/mirror_controls/numerical.py': ['arena_mirror_controls_replay'],
    'engine/arena/shared_setpoint/cone.py': ['arena_shared_setpoint_check'],
    'engine/arena/shared_setpoint/terminal_timing.py': ['arena_shared_setpoint_terminal_ports'],
    'engine/dynamics/check.py': ['dynamics'],
    'engine/emergence/check.py': ['emergence'],
    'engine/games/check.py': ['games'],
    'engine/information/check.py': ['information'],
    'engine/memory/bm009/checks/cover_model_exact.py': ['bm009', 'dynamics'],
    'engine/memory/bm009/checks/exact_intervals.py': ['bm009', 'dynamics'],
    'engine/memory/bm009/checks/replay_gate_confinement.py': ['bm009', 'dynamics'],
    'engine/memory/bm009/checks/replay_image_confinement.py': ['bm009', 'dynamics'],
    'engine/memory/bm009/checks/verify_cover.py': ['bm009', 'dynamics'],
    'engine/memory/bm009/inputs/bm7_interval.py': ['memory_bm009_gate_confinement', 'memory_bm009_image_confinement'],
    'engine/memory/bm010/checks/asymmetric_contact.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/branch_interval.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/branch_proposal.py': ['memory_bm010_branch_pilot'],
    'engine/memory/bm010/checks/cover_model_exact.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/design_comparisons.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/gate_confinement.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/replay_image_confinement.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/replay_local_dual.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/replay_local_original.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/verify_branch.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/checks/verify_cover.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/memory/bm010/inputs/bm7_interval.py': ['memory_bm010_certify_dual_image_box', 'memory_bm010_certify_dual_image_peak', 'memory_bm010_certify_image_box', 'memory_bm010_certify_image_peak', 'memory_bm010_image_confinement', 'memory_bm010_propose_dual_image', 'memory_bm010_propose_image'],
    'engine/memory/bm010/inputs/exact_intervals.py': ['bm010', 'bm010_anchors', 'dynamics'],
    'engine/sandwich/check.py': ['sandwich'],
    'engine/seam/tunnelling_controls.py': ['tunnelling'],
    'engine/unitary/__init__.py': ['polarity'],
    'engine/unitary/apex_engine.py': ['unitary_wilczek_zee_holonomy'],
    'engine/unitary/apex_reference.py': ['unitary_wilczek_zee_holonomy'],
    'engine/unitary/apex_resolved.py': ['unitary_wilczek_zee_holonomy'],
    'engine/unitary/lightcone_phi4.py': ['lightcone'],
    'engine/unitary/obelisk_system.py': ['unitary_wilczek_zee_holonomy'],
    'engine/unitary/roughness.py': ['unitary_wilczek_zee_holonomy'],
    'engine/unitary/smooth_profiles.py': ['unitary_wilczek_zee_holonomy'],
    'engine/unitary/stochastic_kw.py': ['stochastic'],
    'engine/unitary/test_lightcone_phi4.py': ['lightcone'],
    'engine/unitary/test_stochastic_kw.py': ['stochastic'],
    'engine/unitary/test_topological_polarity.py': ['polarity'],
    'engine/unitary/topological_polarity.py': ['polarity'],
    'research/cone-lattice-deficit/original-cells/cell02.py': ['cone_lattice_square', 'cone_lattice_hex'],
    'research/cone-lattice-deficit/original-cells/cell03.py': ['cone_lattice_square', 'cone_lattice_hex'],
    'research/cone-lattice-deficit/original-cells/cell04.py': ['cone_lattice_square'],
    'research/cone-lattice-deficit/original-cells/cell07.py': ['cone_lattice_square', 'cone_lattice_hex'],
    'research/cone-lattice-deficit/original-cells/cell08.py': ['cone_lattice_square', 'cone_lattice_hex'],
    'research/cone-lattice-deficit/original-cells/cell09.py': ['cone_lattice_square', 'cone_lattice_hex'],
    'research/cone-lattice-deficit/original-cells/cell13.py': ['cone_lattice_hex'],
    'research/cone-lattice-deficit/original-cells/cell14.py': ['cone_lattice_hex'],
}

EXCLUDED = {
    'engine/seam/find.py': 'Fetches live arXiv metadata. No offline computation.',
    'research/cone-lattice-deficit/original-cells/cell05.py': 'Notebook plot layout and rendering using an external graphics stack.',
    'research/cone-lattice-deficit/original-cells/cell06.py': 'Notebook plot layout and rendering using an external graphics stack.',
    'research/cone-lattice-deficit/original-cells/cell11.py': 'Notebook plot layout and rendering using an external graphics stack.',
    'research/cone-lattice-deficit/original-cells/cell12.py': 'Notebook figure rendering and publication of a Markdown report.',
    'research/cone-lattice-deficit/original-cells/cell16.py': 'Edits the notebook publication in place.',
}

# State the scientific scope beside the run. A related script can use a patched
# dependency even when its own entrypoint bytes are identical to the snapshot.
NOTES = {
    "arena_certs_s2_elim3_sheets": (
        "Extends the original Python computation with the n=3 elim3.wl determinant and R2 factor "
        "degrees. Exact interpolation and irreducibility checks over Q. No real-root classification."
    ),
    "arena_single_sheet": (
        "The printed expected n(n-1)/2 is a comparison. The computed blind dimension was zero "
        "for every tested size from 2 through 10."
    ),
    "arena_fold_memory_setpoint_order_all_time": (
        "Replays a negative and a positive comparison. The fitted graph fails the all-time tolerance, "
        "while the uniform fit meets it."
    ),
    "arena_certs_s2_newton_probe": "Rules N and R have counterexamples even though the exact gcd checks pass.",
    "arena_certs_s2_taper_root4": "This witness refutes Rule B2 at n=4.",
    "seam_modcomm2": "Inspect the sign convention. The computed commutator and comparison have opposite signs in the unequal-temperature runs.",
    "code_boundaries_replay": "Dimension 2 only. Use sandwich_four_block_orbits for the four-block Burnside computation.",
    "sandwich_four_block_orbits": (
        "All ranks and conjugacy classes. Cache odd lifts and reject nonorthogonal prefixes early. "
        "Checks the 935 catalogued orbits by rank."
    ),
    "arena_certs_s2_taper_probe": (
        "Resultant sweep capped at n=3, modular examples only over F_10009. "
        "For n=4 use arena_certs_s2_taper_root4 and arena_certs_s2_taper_joint4."
    ),
    "memory_bm010_certify_image_box": (
        "Historical unsuccessful proposal. The multiplier bound fails in the archived run too. "
        "See memory_bm010_certify_image_peak for the later proposal."
    ),
    "memory_bm010_certify_dual_image_box": (
        "Historical unsuccessful dual proposal. The multiplier bound fails in the archived run too. "
        "See memory_bm010_certify_dual_image_peak for the later proposal."
    ),
    "memory_bm010_record_local_replay_data": (
        "Compares freshly regenerated proof data with the exact historical JSON. A mismatch was observed "
        "on macOS. Use bm010_anchors to verify the stored rational proof data."
    ),
    "arena_certs_allg_factor_n4": (
        "Recomputes det_n4.json with the original step2.py. Reverses the ascending coefficient "
        "list for SymPy's descending convention so the constant term is det(0)."
    ),
    "memory_bm009_quadratic_cover": "Two-node, ten-second search budget. Use bm009 for certificate replay.",
    "memory_bm010_quadratic_cover": "Two-node, ten-second search budget. Use bm010_anchors for certificate replay.",
    "seam_seam_fermion": "Reduced momentum grid with 4,096 points in place of 40,000.",
    "abelian_blind_twist_swap_partition": "Reads the pinned OmegaExtension.lean from the temporary source tree.",
    "abelian_blind_twist_swap_coset": "Dependency swap_partition reads the pinned OmegaExtension.lean.",
    "cone_lattice_sieve": "Cell 01 with the direct sum through 20,000 in place of 2,000,000.",
    "cone_lattice_square": "Numerical cells 02–04 and 07–10. Heights through 6,000, fitted from 2,000. No plots.",
    "cone_lattice_hex": (
        "Numerical cells 02, 03, 07–09 and 13–15. Heights through 6,000, fitted from 2,000. "
        "Brute sum through 200,000. No plots."
    ),
    "l_gct_086_search_blocks_diag": "One trial with seed 129. A missed candidate does not exclude existence.",
    "l_gct_086_search_blocks_r": "One trial with seed 129. A missed candidate does not exclude existence.",
    "l_gct_086_search_diag_ratio": "One trial with seed 129. A missed candidate does not exclude existence.",
    "l_gct_086_search_diag_track": "One trial with seed 129. A missed candidate does not exclude existence.",
    "l_gct_086_search_ls6_campaign": "One trial with seed 129. A missed candidate does not exclude existence.",
    "l_gct_086_search_lsfind": "One trial with seed 129. A missed candidate does not exclude existence.",
    "l_gct_086_search_ls5_analyse": "At most four attempts to find one sample. Zero hits is a valid outcome.",
    "l_gct_086_search_rerun_rot": (
        "Fresh diag_track instance with chart r1, d=6, seed 129. One rotation, seed 777. "
        "The historical track files are absent from the snapshot."
    ),
}
