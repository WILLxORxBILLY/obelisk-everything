"""User-supplied geometries. Quadrature kernels adapted from v6 b52ee004 engine/arena."""

import math
from dataclasses import dataclass
from fractions import Fraction as F
from math import pi, sqrt

import numpy as np
from numpy.polynomial.legendre import leggauss

from .input_arena_types import TIME, Q, array, integer, need, number, obj, out, vector

R = number(0.0001, 4)
PAD = obj(
    {
        "private": R,
        "shared": R,
        "half_side": number(0.000001, 0.25),
        "backing": R,
        "tilt": number(0, 1),
        "order": integer(2, 8),
    },
    "private",
    "shared",
    "half_side",
)
PAD_EXAMPLE = {"private": 0.375, "shared": 0.5, "half_side": 1 / 1024, "backing": 0.5, "tilt": 0.001}
SQRT2 = sqrt(2)


def pads(d):
    PRIVATE, SHARED, HALF_SIDE = d["private"], d["shared"], d["half_side"]
    distance = SQRT2 * (SHARED - PRIVATE)
    need(0 < 3 * HALF_SIDE < min(PRIVATE, distance), "Use disjoint positive pads with private < shared.")

    def patch_quadrature(order):
        """Product Gauss rules split at each tent's two center lines."""
        nodes, weights = leggauss(order)
        offsets = np.concatenate((nodes - 1, nodes + 1)) * (HALF_SIDE / 2)
        weights = np.tile(weights, 2) * (HALF_SIDE / 2)
        along, across = np.meshgrid(offsets, offsets, indexing="ij")
        area = np.outer(weights, weights).ravel()
        along, across = along.ravel(), across.ravel()
        density = (1 - abs(along) / HALF_SIDE) * (1 - abs(across) / HALF_SIDE)
        source = area * density
        np.testing.assert_allclose([area.sum(), source.sum()], [4 * HALF_SIDE**2, HALF_SIDE**2])
        return along, across, source, area

    @dataclass
    class Pad:
        xyz: np.ndarray
        normal: np.ndarray
        radius: np.ndarray
        angle: np.ndarray

    def physical_pad(host, depth, along, across):
        """Map equal physical squares to the 45-degree cone, cylinder or plane."""
        slant = SQRT2 * depth + along
        if host == "cone":
            radius = np.hypot(slant, across) / SQRT2
            angle = SQRT2 * np.arctan2(across, slant)
            height = radius
            radial_normal, axial_normal = 1 / SQRT2, -1 / SQRT2
        elif host == "cylinder":
            radius = np.full_like(along, SHARED)
            angle = across / SHARED
            height = slant
            radial_normal, axial_normal = 1.0, 0.0
        elif host == "plane":
            zero = np.zeros_like(along)
            xyz = np.column_stack((zero, across, slant))
            normal = np.column_stack((np.ones_like(along), zero, zero))
            return Pad(xyz, normal, zero, zero)
        else:
            raise ValueError(f"Unknown host {host}")
        xyz = np.column_stack((radius * np.cos(angle), radius * np.sin(angle), height))
        normal = np.column_stack(
            (radial_normal * np.cos(angle), radial_normal * np.sin(angle), np.full_like(along, axial_normal))
        )
        return Pad(xyz, normal, radius, angle)

    def layer_integrals(host, source, receiver, send_weights, read_weights):
        """Return the dipole and monopole amplitudes; cross-check Cartesian coordinates."""
        stable = np.zeros(2)
        cartesian = np.zeros(2)
        for i, weight in enumerate(read_weights):
            delta = receiver.xyz[i] - source.xyz
            distance_sq = np.sum(delta**2, axis=1)
            normal_offset = np.sum(delta * source.normal, axis=1)
            inverse = 1 / np.sqrt(distance_sq)
            cartesian += weight * np.array(
                [send_weights @ (normal_offset * inverse**3), send_weights @ inverse]
            )
            if host == "plane":
                # The two tangential offsets give the entire displacement.
                distance_sq = delta[:, 1] ** 2 + delta[:, 2] ** 2
                normal_offset = np.zeros_like(distance_sq)
            else:
                # Avoid subtracting nearly equal numbers in 1 - cos(theta).
                one_minus_cos = 2 * np.sin((receiver.angle[i] - source.angle) / 2) ** 2
                r = receiver.radius[i]
                distance_sq = (
                    (r - source.radius) ** 2 + 2 * r * source.radius * one_minus_cos + delta[:, 2] ** 2
                )
                normal_offset = -r * one_minus_cos
                if host == "cone":
                    normal_offset /= SQRT2
            inverse = 1 / np.sqrt(distance_sq)
            stable += weight * np.array([send_weights @ (normal_offset * inverse**3), send_weights @ inverse])

        return stable / (4 * pi)

    def both_directions(host, order, matched=True):
        along, across, source, area = patch_quadrature(order)
        read = source / HALF_SIDE**2 if matched else area / (4 * HALF_SIDE**2)
        p = physical_pad(host, PRIVATE, along, across)
        q = physical_pad(host, SHARED, along, across)
        return np.array(
            [layer_integrals(host, p, q, source, read), layer_integrals(host, q, p, source, read)]
        )

    order = d.get("order", 4)
    result = {}
    for host in ["cone", "cylinder", "plane"]:
        val = both_directions(host, order)
        result[host] = {
            "matched": val,
            "uniform": both_directions(host, order, False),
            "max_change": float(np.max(abs(val - both_directions(host, order + 2)))),
        }
    wall = d.get("backing", distance * 3)
    beta = d.get("tilt", 0.001)
    need(wall > HALF_SIDE, "Wall offset must exceed the pad half-side.")
    l, v, mass, _ = patch_quadrature(order)
    x = l + wall
    y = x + distance
    r2 = (y[:, None] - x) ** 2 + (v[:, None] - v) ** 2
    weights = (
        beta
        * sqrt(1 - beta**2)
        * np.outer(mass, mass)
        / (2 * pi * HALF_SIDE**2 * (r2 + 4 * beta**2 * np.outer(y, x)) ** 1.5)
    )
    result["backing"] = [float((weights * y[:, None]).sum()), float((weights * x).sum())]
    result["scope"] = (
        "Numerical rows private to shared then reverse, columns dipole and monopole. Backing gives tilted-wall image magnitudes. Order comparison is empirical."
    )
    return out(result)


def grid(knots, order):
    nodes, weights = leggauss(order)
    knots = sorted(set(knots))
    left, right = np.array(knots[:-1]), np.array(knots[1:])
    half = (right - left) / 2
    return ((right[:, None] + left[:, None]) / 2 + half[:, None] * nodes).ravel(), (
        half[:, None] * weights
    ).ravel()


def tents(points, center, width):
    z = (points - center) / width
    return np.maximum(0, 1 - abs(z)), np.where(abs(z) < 1, -np.sign(z) / width, 0)


SHARED_SCHEMA = obj(
    {
        "private": vector(R, 2, 2),
        "shared": R,
        "extent": vector(R, 2, 2),
        "width": R,
        "ratios": vector(number(0.01, 30), 2, 2),
        "angular_width": R,
        "pad_half_length": number(0.000001, 0.2),
        "deformation": number(-1, 2),
        "carrier": number(-1e6, 1e6),
        "delay": TIME,
        "pulse_width": TIME,
        "order": integer(3, 20),
    },
    "private",
    "shared",
    "extent",
    "width",
    "angular_width",
    "pad_half_length",
)
SHARED_EXAMPLE = {
    "private": [0.375, 0.6875],
    "shared": 0.5,
    "extent": [0.0625, 0.09375],
    "width": 1 / 512,
    "angular_width": 1 / 16,
    "pad_half_length": 1 / 1024,
    "delay": 0.0001,
    "pulse_width": 0.00005,
}


def terminals(d):
    PRIVATE, SHARED, EXTENT = d["private"], d["shared"], d["extent"]
    PAD_HALF_LENGTH = d["pad_half_length"]
    ratios = d.get("ratios", [1, 1])
    width = d["width"]
    angular = d["angular_width"]
    need(
        min([SHARED - width] + [p - r * width for p, r in zip(PRIVATE, ratios)]) > max(EXTENT) + 0.00001,
        "Tent support must stay off the axis.",
    )
    need(
        min(abs(SHARED - p) - (1 + r) * width for p, r in zip(PRIVATE, ratios)) > 0
        and abs(PRIVATE[0] - PRIVATE[1]) > sum(ratios) * width,
        "Use disjoint lobe supports.",
    )
    need(PAD_HALF_LENGTH < min(PRIVATE[0], SHARED) / 2, "Pad crosses axis.")

    def fixture_integrals(cone, width, ratios, angular_width, k, order):
        """Quadrature of the full 3D Gram, gradient form and both surface averages."""
        q = float(SHARED)
        private = tuple(map(float, PRIVATE))
        centers = (private[0], q)
        knots = [q - width, q, q + width]
        for p, ratio in zip(private, ratios):
            knots.extend((p - ratio * width, p, p + ratio * width))
        s, ds = grid(knots, order)
        n, dn = grid([0.0, *map(float, EXTENT)], order)
        x, dx = grid([-angular_width, 0.0, angular_width], order)
        angular_mass = dx @ tents(x, 0.0, angular_width)[0] ** 2
        meridional_dv = 2 * np.outer(ds, dn)
        warp = (s[:, None] - n[None, :]) / q if cone else 1.0
        meridional_dv = meridional_dv * warp

        # Identical Euclidean squares of area (2*PAD_HALF_LENGTH)^2 in the two
        # developed surfaces. The 45° cone develops with slant radius sqrt(2)*s
        # and planar polar angle theta/sqrt(2). No square approaches the apex.
        offsets, weights = grid([-PAD_HALF_LENGTH, 0.0, PAD_HALF_LENGTH], order)
        area = (2 * PAD_HALF_LENGTH) ** 2
        rows = np.empty((2, 2))
        fields, along_grad, normal_grad = [], [], []
        for j, (p, ratio, extent) in enumerate(zip(private, ratios, map(float, EXTENT))):

            def along(pos, p=p, ratio=ratio):
                return tents(pos, q, width)[0] + tents(pos, p, ratio * width)[0]

            base, dbase = tents(n, 0.0, extent)
            shape = k if j == 0 else 0.0
            factor = 1 + shape * n / extent
            normal = base * factor
            normal_slope = dbase * factor + base * shape / extent
            mode = np.outer(along(s), normal)
            norm = sqrt(np.sum(meridional_dv * mode**2) * angular_mass)
            fields.append(mode / norm)
            ds_lobes = tents(s, q, width)[1] + tents(s, p, ratio * width)[1]
            along_grad.append(np.outer(ds_lobes, normal) / norm)
            normal_grad.append(np.outer(along(s), normal_slope) / norm)
            for i, center in enumerate(centers):
                radial_center = sqrt(2) * center
                integral = 0.0
                for v, dv in zip(offsets, weights):
                    # Radial coordinate of the tent's peak as a function of v.
                    peak = -v * v / (sqrt(radial_center**2 - v * v) + radial_center) if cone else 0.0
                    l, dl = grid([-PAD_HALF_LENGTH, peak, PAD_HALF_LENGTH], order)
                    if cone:
                        radius = radial_center + l
                        s_pad = np.hypot(radius, v) / sqrt(2)
                        x_pad = q * sqrt(2) * np.arctan2(v, radius)
                    else:
                        s_pad, x_pad = center + l / sqrt(2), v
                    values = along(s_pad) * tents(x_pad, 0.0, angular_width)[0]
                    integral += dv * (dl @ values)
                rows[i, j] = integral / (area * norm)

        def form(values, weight):
            return np.einsum("aij,bij,ij->ab", values, values, weight)

        mass = form(fields, angular_mass * meridional_dv)
        derivative_mass = dx @ tents(x, 0.0, angular_width)[1] ** 2
        angular = form(fields, derivative_mass * meridional_dv / warp**2)
        gradient_weight = angular_mass * meridional_dv / 2
        energy = angular + form(along_grad, gradient_weight) + form(normal_grad, gradient_weight)
        return mass, energy, rows

    def calculate(cone, k):
        order = d.get("order", 10)
        mass, energy, rows = fixture_integrals(cone, width, ratios, angular, k, order)
        m2, e2, r2 = fixture_integrals(cone, width, ratios, angular, k, order + 3)
        levels, v = np.linalg.eigh(mass)
        need(levels[0] > 1e-9, "Nearly singular native mass.")
        root = (v * np.sqrt(levels)) @ v.T
        inv = np.linalg.inv(root)
        h = inv @ energy @ inv
        w, z = np.linalg.eigh(h)
        delay = d.get("delay", 0.001)
        carrier = d.get("carrier", float(w.mean()))
        delta = w - carrier
        # Closed average of the rotating-frame phase over equal rectangular windows.
        pulse = np.exp(-1j * delay * delta) * np.sinc(delta * d.get("pulse_width", 0) / (2 * pi)) ** 2
        ports = rows @ inv @ z
        response = (ports * pulse) @ ports.T
        prop = (z * np.exp(-1j * delay * w)) @ z.T

        def ratio(m):
            den = abs(m[0, 0] * m[1, 1])
            return float(abs(m[0, 1] * m[1, 0]) / den) if den > 1e-24 else None

        return {
            "mass": mass,
            "energy": energy,
            "pad_rows": rows,
            "hamiltonian": h,
            "levels": w,
            "carrier": carrier,
            "transfer_power": abs(response) ** 2,
            "ratio": ratio(response),
            "static_ratio": ratio(ports @ ports.T),
            "native_probability": abs((root @ prop @ root)[1, 0]) ** 2,
            "orthogonal_probability": abs(prop[1, 0]) ** 2,
            "max_order_change": max(
                float(np.max(abs(a - b))) for a, b in zip((mass, energy, rows), (m2, e2, r2))
            ),
        }

    return out(
        {
            "cone": calculate(True, 0),
            "flat": calculate(False, d.get("deformation", 0)),
            "scope": "Numerical Galerkin and terminal response. Identical widths, optional first-mode deformation on the flat rival. Compare mass and energy before claiming a match.",
        }
    )


def inverse_radius_integral(center, width, panels):
    """Integral of one squared lobe divided by r, on the unit-slope cone."""

    def shell(j):
        u = j / panels
        v = float(width / center) * u
        log_ratio = math.log1p(-v * v / 4) - 2 * math.log1p(-v)
        return (1 - u) ** 2 * log_ratio

    # Both ends vanish. Composite Simpson on the dimensionless lobe radius.
    return float(width) / (3 * panels) * math.fsum((4 if j % 2 else 2) * shell(j) for j in range(1, panels))


def components(left, right, panels):
    x, y = left, right
    d = y - x
    if not (0 < d < x and y + d <= 1):
        raise ValueError(
            "These half-diamond formulas require support clear of the axis and within unit height"
        )
    # The two lobes have disjoint interiors. Each constant squared meridional
    # derivative contributes the same integral before unit normalization.
    mass = sum(d**2 * (c / 6 - d / 40) for c in (x, y))
    depth = sum(c - d / 4 for c in (x, y)) / mass
    inv = sum(inverse_radius_integral(c, d, panels) for c in (x, y))
    angular_hat = (3 / (math.pi / 6) ** 2) * inv / float(mass)
    return depth, angular_hat


def readings(parts, profile, slope_squared, eta):
    q = eta / slope_squared
    cells = [depth * (1 + q) + (q * angular if profile == "hat" else 0) for depth, angular in parts]
    first, second = sum(cells[:2]) / 2, sum(cells[2:]) / 2
    return (*cells, first, second, second / first)


PROFILE = obj(
    {"pairs": vector(vector(Q, 2, 2), 4, 4), "slope_squared": Q, "eta": Q}, "pairs", "slope_squared", "eta"
)
PROFILE_EXAMPLE = {
    "pairs": [["1/3", "1/2"], ["5/12", "7/12"], ["1/3", "7/12"], ["5/12", "1/2"]],
    "slope_squared": "1/3",
    "eta": 1,
}


def energies(d):
    pairs = array(d["pairs"], 2)
    need(all(0 < y - x < x and 2 * y - x <= 1 for x, y in pairs), "Require 0 < y-x < x and 2y-x <= 1.")
    s, eta = F(d["slope_squared"]), F(d["eta"])
    need(s > 0 and eta >= 0, "Require positive squared slope and nonnegative eta.")
    parts = [components(x, y, 1024) for x, y in pairs]
    return out(
        {
            "ring": readings(parts, "ring", s, eta),
            "hat": readings(parts, "hat", s, eta),
            "scope": "Four cells, two pair means and second/first. Rational ring, numerical angular quadrature.",
        }
    )
