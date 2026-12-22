"""Bounded numeric arena calculators. Mappings describe shared mathematical operations."""

from . import input_arena_elim as elim
from . import input_arena_exact as exact
from . import input_arena_fit as fit
from . import input_arena_heat as heat
from . import input_arena_pads as pad
from . import input_arena_spectrum as spec
from . import input_arena_walk as walk
from . import input_arena_write as write
from .input_arena_types import Q, matrix, obj

ROUTES = {}


def register(ids, family, text, schema, fn, example):
    for key in ids.split():
        if key in ROUTES:
            raise RuntimeError("Duplicate arena mapping")
        ROUTES[key] = (family, text, schema, fn, example)


register(
    """arena arena_align_arena arena_align_arena2 arena_align_cut arena_asymmetry
 arena_checks2 arena_contact_balance_refine arena_contact_balance_replay arena_controls
 arena_evaluate arena_mirror_controls_replay arena_modes arena_observe arena_refine_hosts
 arena_sealed_fields arena_single_sheet""",
    "arena_transport",
    "Give host and n or custom positive volume and symmetric conductance. Column amount generator. Optional sensor read, lift, first and second launch vectors, mirror involution and times. Exact ranks and balance, numerical modes and curves. Use integer or rational strings.",
    heat.NETWORK,
    heat.transport,
    heat.SAMPLE,
)
register(
    """arena_fold_memory_aperture_replay  arena_fold_memory_ranks
  
  arena_fold_memory_setpoint_order_clock
  arena_fold_memory_setpoint_order_order
 arena_fold_memory_setpoint_order_switched 
 arena_fold_memory_smooth""",
    "arena_heat",
    "New network via volume and conductance or host and n. Select fold label per site, collocated drive, other_drive, optional switched conductances, threshold, times, order for Lanczos. Exact defect rank and equilibrium. Fits and returns are numerical.",
    heat.NETWORK,
    heat.transport,
    heat.SAMPLE,
)
register(
    """arena_certs_allg_allg2 arena_certs_allg_allg_main arena_certs_allg_factor_n4
 arena_certs_allg_rank_qg_n4 arena_certs_allg_sanity arena_certs_allg_step1 arena_certs_allg_step2
 arena_certs_allg_sympy_small arena_certs_allg_verify_witness 
   arena_certs_exactc_exactc
 arena_certs_pbh_verify_schur  
  arena_certs_s2_joint_weights arena_certs_s2_newton_probe
   """,
    "arena_spectral",
    "Give a rational matrix and read rows. Optional second operator and second_read for sheet gcd, Bezout and joint kernel. Use perturbation for polynomial strength minors and their gcd, outer for Schur test, prime for Newton slopes. Finite operators only.",
    spec.SCHEMA,
    spec.spectrum,
    spec.EXAMPLE,
)
register(
    "arena_interval_read",
    "arena_intervals",
    "Recover all upper-triangular endpoint masses by exact differences of containment readings.",
    obj({"table": matrix(Q, 16)}, "table"),
    heat.interval,
    {"table": [[0, "1/3"], [0, "2/3"]]},
)
register(
    "arena_write_reset_baseline",
    "arena_contact",
    "Exact Cayley contact with incidence rows for internal modes, columns for external slots. Optional orthogonal routing. first and second select pairs of launch rows. quartet selects [tick,slot] reads.",
    write.SCHEMA,
    write.scattering,
    write.EXAMPLE,
)
register(
    "arena_write_reset_band",
    "arena_band",
    "Supply symmetric squared band distances with zero diagonal and optional positive strip weights. Exact incremental Gram and negative principal minor test.",
    write.BAND,
    write.bands,
    write.BAND_EXAMPLE,
)
register(
    """arena_write_reset_blind arena_write_reset_pad_intervention arena_write_reset_propagation
 arena_write_reset_refinement arena_write_reset_refinement_tables arena_write_reset_review_claims
 arena_write_reset_review_cross""",
    "arena_walk",
    "Exact scattering, reset and projective read. Give host, n, four launch pairs, four reads [tick,sector,i,j] with i<j. Optional intervened [sector,pad] slots, sector count, delays. Finite site pads only.",
    walk.SCHEMA,
    walk.walk,
    walk.EXAMPLE,
)
register(
    "arena_generated_setpoint_backing arena_generated_setpoint_check arena_generated_setpoint_replay",
    "arena_surface",
    "Private and shared pad positions, square half-side and optional backing offset and tilt. Numerical dipole, monopole and tilted wall integrals on supplied geometry.",
    pad.PAD,
    pad.pads,
    pad.PAD_EXAMPLE,
)
register(
    """arena_shared_setpoint_absolute_pads arena_shared_setpoint_check arena_shared_setpoint_dynamics
 arena_shared_setpoint_profiles arena_shared_setpoint_replay arena_shared_setpoint_terminal_ports
 arena_shared_setpoint_terminal_pulses arena_shared_setpoint_terminal_rival""",
    "arena_terminals",
    "Two private centers, shared center, two inward extents, tent width, angular width and pad half-length. Numerical cone and flat Galerkin dynamics with optional deformation, carrier, pulse and delay.",
    pad.SHARED_SCHEMA,
    pad.terminals,
    pad.SHARED_EXAMPLE,
)
register(
    "arena_profile_energy_replay",
    "arena_profiles",
    "Give four [x,y] pairs with 0 < y-x < x, 2y-x <= 1 and parameters slope_squared and eta for calibrated ring and hat energies.",
    pad.PROFILE,
    pad.energies,
    pad.PROFILE_EXAMPLE,
)

register(
    "arena_certs_s2_elim3_sheets arena_certs_s2_taper_root4 arena_certs_s2_taper_probe arena_certs_s2_taper_joint4",
    "arena_elimination",
    "Eliminate the spectral variable for custom affine ring and face pencils or rational polynomial sheets. Use interval to inspect real roots.",
    elim.SCHEMA,
    elim.run,
    elim.EXAMPLE,
)

register(
    "arena_certs_evenclosure_symbolic arena_certs_evenclosure_verify",
    "arena_even",
    "Bond images and exact rank on cone apex and even plaquette witnesses. Supply n and optional witness weights and exchange.",
    exact.EVEN,
    exact.even,
    {"n": 5, "weights": [1, 2, 3, 4]},
)

register(
    "arena_certs_conespectral_verify arena_certs_s2_gen_lean arena_certs_s2_gen_small",
    "arena_sheets",
    "Construct two cone sheets from arbitrary positive rings and optional faces. Return Schur, characteristic, joint kernel, adjugate gcd and Bezout data. No code generation.",
    exact.SHEET,
    exact.sheet,
    {"rings": [1, 3, 5]},
)

register(
    "arena_fold_memory_residues",
    "arena_residue",
    "Give radial weights and optional triangular drive. Compare reciprocal and midpoint leakage. Separately compute canonical Bessel residue at selected order mod 65537.",
    exact.RESIDUE,
    exact.residue,
    {"radial": [12, 15, 20], "drive": [0, 0, 1, "5/4", 2, 2], "order": 4},
)

register(
    "arena_fold_memory_face_check",
    "arena_faces",
    "Compute exact native signed face identities at n and apply the face matrix to supplied coefficients.",
    exact.FACE,
    exact.face,
    {"n": 4, "coefficients": [1, 0, 2]},
)

register(
    "arena_fold_memory_setpoint_order_uniform_fit",
    "arena_path",
    "Exact conservative path for supplied spectral atoms. Give distinct rates starting at zero, normalized positive weights and positive pad mass.",
    exact.PATH,
    exact.path,
    {"rates": [0, 1, 2], "weights": ["1/4", "1/4", "1/2"], "pad_mass": 1},
)

register(
    "arena_fold_memory_setpoint_order_capacity_budget",
    "arena_capacity",
    "Capacity and calibration uncertainty bounds for arbitrary two-component volumes, share, tolerance and optional reading.",
    exact.CAP,
    exact.capacity,
    {"volumes": [1, 1], "share": "1/4", "tolerance": "1/10"},
)

register(
    "arena_fold_memory_setpoint_order_all_time",
    "arena_uniform",
    "Rigorous all-time normalized heat comparison for two supplied networks. Supply left and right positive-volume networks and nonnegative drives, rational dt, steps and tolerance.",
    fit.BOUND,
    fit.compare,
    fit.EXAMPLE,
)
register(
    "arena_fold_memory_setpoint_order_fitted",
    "arena_radau",
    "Gauss-Radau path fit to 2–16 decimal-string returns at k*dt (even count). Supply equilibrium and pad_mass. Optional dt, left node and clock_multiplier.",
    fit.FIT,
    fit.fit,
    fit.FIT_EXAMPLE,
)
