"""Tests for the L^2(Omega) density-gradient modes and the equal-area pyramid (density_pyramid.py)."""
from __future__ import annotations

import math
import unittest

from engine.canon_geom.obelisk_canon import canon_model as canon
from engine.coherent_bridge.density_pyramid import (
    CONE,
    FLAT_AREA_CELLS,
    PARTNER_GRADIENT_CELLS,
    SQRT2,
    Geometry,
    ModeSpec,
    Ring,
    angular_overlap,
    apex_mass_bound,
    constant_layout,
    density_gram,
    equal_area_family,
    exact_pyramid,
    gl_on,
    max_abs_diff,
    meridional_derivative,
    meridional_value,
    partner_triangle,
    power_law_cylinder_match,
    pyramid_harmonic_blocks,
    ring_fourier_analysis,
    surface_gradient_energy,
    theorem5_pyramid,
    volume_gradient_density,
)

try:
    import numpy as _np  # noqa: F401
    import scipy  # noqa: F401

    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

PYRAMID = exact_pyramid(base=3, n_rings=4)
CONSTANT = constant_layout(m=9, n_rings=4, d_min=PYRAMID[0].d_a)


class DensityPyramidStdlibTests(unittest.TestCase):
    def test_gauss_legendre_is_exact_on_polynomials(self) -> None:
        xs, ws = gl_on(0.2, 0.9, 6)
        for k in range(12):
            exact = (0.9 ** (k + 1) - 0.2 ** (k + 1)) / (k + 1)
            self.assertAlmostEqual(sum(w * x ** k for x, w in zip(xs, ws)), exact, places=14)

    def test_exact_pyramid_equal_areas_and_canon_partner_geometry(self) -> None:
        areas = [ring.footprint_area() for ring in PYRAMID]
        self.assertEqual([ring.m for ring in PYRAMID], [1, 3, 9, 27])
        for area in areas:
            self.assertAlmostEqual(area, areas[0], places=14)
        for ring in PYRAMID:
            # rho of Phi(P) is D_a / D_b = exp(-Delta s) = J_3D = (1 - h) / r
            self.assertAlmostEqual(ring.partner_relative_radius, math.exp(-ring.log_span), places=14)
            r, theta, h = ring.cell(1 % ring.m)
            p = canon.Point(r, theta, h)
            self.assertTrue(canon.is_cell(p))
            self.assertAlmostEqual(float(canon.departure(p)), ring.departure, places=14)
            phi = canon.swap(p)
            pr, pth, ph = ring.partner(1 % ring.m)
            self.assertAlmostEqual(float(phi.r), pr, places=14)
            self.assertAlmostEqual(float(phi.h), ph, places=14)
            # the partner triangle's corners are the two setpoints (on Gamma_0) and Phi(P)
            tri = partner_triangle(ring)
            p_r, p_v = canon.radial_setpoint(p), canon.vertical_setpoint(p)
            self.assertAlmostEqual(1.0 - float(p_r.h), tri["radial_setpoint"][0], places=14)
            self.assertAlmostEqual(float(p_r.r), tri["radial_setpoint"][1], places=14)
            self.assertAlmostEqual(1.0 - float(p_v.h), tri["vertical_setpoint"][0], places=14)
            self.assertAlmostEqual(float(p_v.r), tri["vertical_setpoint"][1], places=14)
            self.assertAlmostEqual(1.0 - float(phi.h), tri["partner"][0], places=14)
            self.assertAlmostEqual(float(phi.r), tri["partner"][1], places=14)

    def test_theorem5_counts_collapse_to_one_cell_near_apex(self) -> None:
        rings = theorem5_pyramid(log_span=0.25, cell_area=0.10, d_top=0.20)
        counts = [r.m for r in rings]
        self.assertEqual(counts[0], 1)
        self.assertEqual(counts, sorted(counts))
        self.assertGreater(counts[-1], 10)

    def test_arm3_ties_arm2_exactly_theorem6(self) -> None:
        # flat angular-width cells, m = const, equal-area bands: cone vs cylinder at u = D^2 / 2
        cone = density_gram(CONSTANT, FLAT_AREA_CELLS, CONE)
        cyl = density_gram(CONSTANT, FLAT_AREA_CELLS, Geometry("cylinder", "area"))
        self.assertLess(max_abs_diff(cone.G, cyl.G), 1e-14)
        # the cylinder cells are equal-area too: equal z-spans at one width
        spans = [0.5 * (r.d_b ** 2 - r.d_a ** 2) for r in CONSTANT]
        for s in spans:
            self.assertAlmostEqual(s, spans[0], places=14)

    def test_generalized_theorem6_covers_pyramid_bumps_and_meridional_gradients(self) -> None:
        # Route A alone: the equal-area pyramid with flat cells ties its own cylinder transplant
        cone = density_gram(PYRAMID, FLAT_AREA_CELLS, CONE)
        cyl = density_gram(PYRAMID, FLAT_AREA_CELLS, Geometry("cylinder", "area"))
        self.assertLess(max_abs_diff(cone.G, cyl.G), 1e-14)
        # smooth band-limited bumps + any meridional gradient + any relative-radius profile tie too
        for meridional in ("flat", "ramp_up", "ramp_down", "twin"):
            for convention, height_map in (("volume", "volume"), ("area", "area")):
                spec = ModeSpec(angular="fejer", meridional=meridional, radial="shell", convention=convention)
                cone = density_gram(PYRAMID, spec, CONE)
                cyl = density_gram(PYRAMID, spec, Geometry("cylinder", height_map))
                self.assertLess(max_abs_diff(cone.G, cyl.G), 1e-14, (meridional, convention))

    def test_partner_profiles_feel_the_wall_but_only_through_ring_coherences(self) -> None:
        cone = density_gram(PYRAMID, PARTNER_GRADIENT_CELLS, CONE)
        for height_map in ("identity", "area", "volume"):
            cyl = density_gram(PYRAMID, PARTNER_GRADIENT_CELLS, Geometry("cylinder", height_map))
            self.assertGreater(max_abs_diff(cone.G, cyl.G), 5e-3)
            # ring reduction: blocks inside a ring are identical on cone and cylinder
            for n, ring in enumerate(PYRAMID):
                s = cone.starts[n]
                for j in range(ring.m):
                    for j2 in range(ring.m):
                        self.assertAlmostEqual(cone.G[s + j][s + j2], cyl.G[s + j][s + j2], places=14)
        # and every cross-ring entry is C_nn' times the normalized angular overlap
        for (n, j) in [(1, 2), (3, 5)]:
            for (n2, j2) in [(2, 7), (3, 11)]:
                if n2 < n:
                    continue
                r1, r2 = PYRAMID[n], PYRAMID[n2]
                ang = angular_overlap(r1, r2, (r2.theta(j2) - r1.theta(j)) % (2 * math.pi), PARTNER_GRADIENT_CELLS)
                norm = math.sqrt(angular_overlap(r1, r1, 0.0, PARTNER_GRADIENT_CELLS) * angular_overlap(r2, r2, 0.0, PARTNER_GRADIENT_CELLS))
                expected = cone.coherence[n][n2] * ang / norm
                self.assertAlmostEqual(cone.G[cone.starts[n] + j][cone.starts[n2] + j2], expected, places=14)

    def test_one_power_law_height_map_absorbs_route_b_on_the_exact_pyramid(self) -> None:
        # T_c self-similarity makes every adjacent ring coherence equal, so one exponent matches G
        cone = density_gram(PYRAMID, PARTNER_GRADIENT_CELLS, CONE)
        adjacent = [cone.coherence[n][n + 1] for n in range(len(PYRAMID) - 1)]
        for c in adjacent:
            self.assertAlmostEqual(c, adjacent[0], places=12)
        res = power_law_cylinder_match(PYRAMID, PARTNER_GRADIENT_CELLS)
        self.assertLess(res["max_entry_gap"], 1e-13)
        self.assertAlmostEqual(res["power"], 0.2711, places=3)

    def test_per_ring_qft_and_exact_harmonic_pyramid(self) -> None:
        fejer = ring_fourier_analysis(density_gram(PYRAMID, PARTNER_GRADIENT_CELLS, CONE))
        self.assertLess(fejer["within_ring_offdiag_max"], 1e-12)
        self.assertTrue(fejer["crt_rule_holds"])
        self.assertTrue(fejer["couplings_preserve_harmonic"])
        predicted = sorted((len(v) for v in pyramid_harmonic_blocks(PYRAMID).values()), reverse=True)
        self.assertEqual(fejer["component_sizes"], predicted)
        apex_blocks = [c for c in fejer["components"] if (0, 0) in c]
        self.assertEqual(len(apex_blocks), 1)
        self.assertEqual(len(apex_blocks[0]), len(PYRAMID))  # the apex ring lives only in k = 0
        # hard indicator edges alias: blocks are residue classes, not harmonics
        flat = ring_fourier_analysis(density_gram(PYRAMID, FLAT_AREA_CELLS, CONE))
        self.assertLess(flat["within_ring_offdiag_max"], 1e-12)
        self.assertTrue(flat["crt_rule_holds"])
        self.assertFalse(flat["couplings_preserve_harmonic"])
        # constant count: every harmonic lives on every ring, no pyramid
        const = ring_fourier_analysis(density_gram(CONSTANT, PARTNER_GRADIENT_CELLS, CONE))
        self.assertEqual(const["component_sizes"], [len(CONSTANT)] * CONSTANT[0].m)

    def test_physical_gradient_budget_selects_m_proportional_to_d_on_the_cone(self) -> None:
        # Same Gram matrix, different physical energy: the metric is where the taper can act.
        cone_cells = ModeSpec(meridional="hat", radial="shell", convention="area", meridional_coordinate="depth")
        cyl_cells = ModeSpec(meridional="hat", radial="shell", convention="area", meridional_coordinate="area_u")
        spread_cone, spread_cyl = {}, {}
        d_min = exact_pyramid(3, 5)[0].d_a  # the probe's innermost depth
        for alpha in (0.0, 0.5, 1.0, 1.5, 2.0):
            rings = equal_area_family(alpha, 7, 121, d_min)
            for spec in (cone_cells, cyl_cells):
                cone = density_gram(rings, spec, CONE)
                cyl = density_gram(rings, spec, Geometry("cylinder", "area"))
                self.assertLess(max_abs_diff(cone.G, cyl.G), 1e-14)  # Theorem 8: G cannot tell them apart
            ec = [e["total"] for e in surface_gradient_energy(rings, cone_cells, "cone")]
            ey = [e["total"] for e in surface_gradient_energy(rings, cyl_cells, "cylinder")]
            spread_cone[alpha] = max(ec) / min(ec)
            spread_cyl[alpha] = max(ey) / min(ey)
        self.assertEqual(min(spread_cone, key=spread_cone.get), 1.0)  # cone budget: m ~ D
        self.assertLess(spread_cone[1.0], 1.2)
        self.assertGreater(spread_cone[2.0], 8.0)  # Theorem 5's pyramid strains a fixed budget
        self.assertEqual(min(spread_cyl, key=spread_cyl.get), 0.0)  # cylinder budget: m = const
        self.assertLess(spread_cyl[0.0], 1.001)
        with self.assertRaises(ValueError):
            surface_gradient_energy(PYRAMID, ModeSpec(meridional="ramp_up"), "cone")  # jumps: infinite energy

    def test_apex_mass_bound_for_angular_modes(self) -> None:
        ring = Ring(0.05, 0.6, 1)
        for k in (1, 3, 7):
            energy = mass_total = 0.0
            xs, ws = gl_on(ring.d_a, ring.d_b, 64)
            for d, w in zip(xs, ws):
                g = meridional_value(ring, d, "hat")
                dg = meridional_derivative(ring, d, "hat")
                energy += w * math.pi * SQRT2 * (0.5 * dg * dg * d + k * k * g * g / d)  # phi = g(D) cos(k theta)
            for delta in (0.1, 0.2, 0.4):
                xs2, ws2 = gl_on(ring.d_a, delta, 64)
                mass = sum(w * math.pi * SQRT2 * meridional_value(ring, d, "hat") ** 2 * d for d, w in zip(xs2, ws2))
                self.assertLessEqual(mass, apex_mass_bound(delta, k, energy))
                mass_total = max(mass_total, mass)
            self.assertGreater(mass_total, 0.0)

    def test_volume_gradient_has_the_depth_radius_cross_term(self) -> None:
        # phi = r^2 cos(theta) exp(-h) in physical cylindrical coordinates; D = 1 - h, rho = r / D
        for depth, rho, theta in [(0.3, 0.5, 0.7), (0.8, 0.9, 2.0), (0.55, 0.2, 4.1)]:
            r, h = rho * depth, 1.0 - depth
            phys = (2 * r * math.cos(theta) * math.exp(-h)) ** 2 + (r * math.sin(theta) * math.exp(-h)) ** 2 \
                + (r * r * math.cos(theta) * math.exp(-h)) ** 2
            e = math.exp(depth - 1.0)
            d_d = rho ** 2 * math.cos(theta) * e * (2 * depth + depth ** 2)
            d_rho = 2 * rho * depth ** 2 * math.cos(theta) * e
            d_th = -(rho ** 2) * depth ** 2 * math.sin(theta) * e
            self.assertAlmostEqual(volume_gradient_density(d_d, d_rho, d_th, depth, rho), phys, places=12)

    def test_ring_validation(self) -> None:
        with self.assertRaises(ValueError):
            Ring(0.5, 0.4, 3)
        with self.assertRaises(ValueError):
            ModeSpec(radial="nope")


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required for spectral, bridge and height-map fitting checks")
class DensityPyramidNumpyTests(unittest.TestCase):
    def test_flat_cells_match_constraint_field_cone_reference_layout(self) -> None:
        import numpy as np

        from engine.constraint_field import cone as cf

        cells = cf.reference_layout()
        k_ref = cf.balanced_overlaps(cells)
        step = 2 * math.pi / 8
        rows = [(0.30, 0.05, 1.5), (0.55, 0.20, 1.0), (0.85, 0.40, 1.75)]
        rings = [Ring(1 - a, 1 - b, 8, 0.0, w * step) for (a, b, w) in rows]
        g = np.array(density_gram(rings, FLAT_AREA_CELLS, CONE).G)
        # cone.py orders cells angle-major (k, row); here ring-major (row, k)
        order = [row * 8 + k for k in range(8) for row in range(3)]
        self.assertLess(float(np.max(np.abs(g[np.ix_(order, order)] - k_ref))), 1e-12)

    def test_bridge_identities_and_harmonic_block_sqrt_on_route_b_pyramid(self) -> None:
        import numpy as np

        from engine.coherent_bridge.density_pyramid import bridge_identity_errors, gram_numpy, harmonic_block_sqrt

        gram = density_gram(PYRAMID, PARTNER_GRADIENT_CELLS, CONE)
        err = bridge_identity_errors(gram_numpy(gram))
        self.assertEqual(int(err["rank"]), 40)
        for key in ("b_eq_qs", "kw_eq_ws", "r2_eq_pi", "rk_commute", "ising_n2"):
            self.assertLess(err[key], 1e-9, key)
        hb = harmonic_block_sqrt(gram)
        g = gram_numpy(gram)
        w, v = np.linalg.eigh(g)
        dense = (v * np.sqrt(np.clip(w, 0, None))) @ v.T
        self.assertLess(float(np.max(np.abs(hb["sqrt_G"] - dense))), 1e-10)
        self.assertLess(hb["cost_ratio"], 0.01)

    def test_fitted_cylinder_reproduces_route_b_and_the_old_reference_example(self) -> None:
        from engine.coherent_bridge.density_pyramid import best_cylinder_height_map

        res = best_cylinder_height_map(PYRAMID, PARTNER_GRADIENT_CELLS, n_sub=2, restarts=2)
        self.assertLess(res["best_max_entry_gap_direct"], 1e-10)
        self.assertGreater(min(v["max_entry_gap"] for v in res["natural_maps"].values()), 5e-3)
        # bridge.check_theorem6_and_gradient_separation's three bands, one cell each
        bands = [Ring(0.20, 0.60, 1), Ring(0.35, 0.80, 1), Ring(0.50, 0.95, 1)]
        old = ModeSpec(angular="fejer", meridional="ramp_up", radial="partner_gauss", sigma_abs=1 / math.sqrt(8.0))
        identity = density_gram(bands, old, Geometry("cylinder", "identity", 1.0))
        cone = density_gram(bands, old, CONE)
        self.assertAlmostEqual(max_abs_diff(cone.G, identity.G), 0.0452, places=3)
        fit = best_cylinder_height_map(bands, old, n_sub=1, restarts=4)
        self.assertLess(fit["best_max_entry_gap_direct"], 1e-10)


if __name__ == "__main__":
    unittest.main()
