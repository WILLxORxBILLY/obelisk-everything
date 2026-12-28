"""Two-stage held-out return experiment. Run forecast, record its hash, then score."""
import argparse
import hashlib
import json
import math
from pathlib import Path
import platform

import numpy as np
import scipy
from scipy import sparse, special
from scipy.linalg import eigh, eigh_tridiagonal

REVISION = "48e62f5b20c4cd48e28fc3539557b8083be3fe37"
DEFAULT_REPO = Path(__file__).resolve().parents[3]
HOST_SHA256 = "f43a9cef0e74055520070a4007307e157011ed852d68b331f6023551f2460665"
HISTORICAL_CODE_SHA256 = "ee986cbe8e510ef4d7a689112161194259d777ffcbaf4ad5f5014745f06bf86c"
MESHES = (16, 32, 64, 128, 256)
TIMES = (1 / 32, 2)
APERTURES = {"A": ((9, 13), (3, 7)), "B": ((12, 16), (0, 4))}
RATES = np.arange(100, 1601, dtype=float) / 400
NOISE = 0.001
NUMERICAL = 1e-8
TRUNCATION = 2e-13


def digest(data):
    return hashlib.sha256(data).hexdigest()


def load_host_source(repo):
    source = (Path(repo) / "arena" / "hosts.py").read_bytes()
    assert digest(source) == HOST_SHA256, "Host stencil differs from the historical input"
    namespace = {"__name__": "pinned_folding_hosts"}
    exec(compile(source, f"{REVISION}:arena/hosts.py", "exec"), namespace)
    return namespace, digest(source)


def interval_masks(n, aperture):
    return [
        ((np.arange(n) >= lo * n // 16) & (np.arange(n) < hi * n // 16))
        for lo, hi in APERTURES[aperture]
    ]


def aperture_vector(host, aperture):
    high, low = interval_masks(host.n, aperture)
    return np.array([
        (high[host.y[s]] and low[host.x[s]]) or (low[host.y[s]] and high[host.x[s]])
        for s in host.sites
    ], dtype=float)


def symmetric_heat(host):
    """The symmetric conjugate of n^2 times the pinned observable generator."""
    mass = np.array([float(host.vol[s]) for s in host.sites])
    order = {s: k for k, s in enumerate(host.sites)}
    u, v, c = zip(*((order[u], order[v], float(c)) for (u, v), c in host.links.items()))
    u, v, c = np.asarray(u), np.asarray(v), np.asarray(c) * host.n**2
    exits = (np.bincount(u, weights=c, minlength=len(mass))
             + np.bincount(v, weights=c, minlength=len(mass))) / mass
    off = c / np.sqrt(mass[u] * mass[v])
    conductance = sparse.coo_matrix(
        (np.r_[off, off], (np.r_[u, v], np.r_[v, u])),
        shape=(len(mass), len(mass)),
    ).tocsr()
    generator = conductance - sparse.diags(exits)
    assert np.max(np.abs(generator @ np.sqrt(mass))) < 1e-8
    return generator, np.sqrt(mass) / host.n, max(exits)


def chebyshev_returns(generator, unit_drive, max_exit):
    """Apply Chebyshev to S=I+G/max_exit. Its spectrum is in [-1,1]."""
    z = np.asarray(TIMES) * max_exit
    orders = []
    for value in z:
        # The sum of omitted scaled Bessel coefficients is bounded by the
        # two-sided Chernoff bound for a difference of Poisson(value/2) draws.
        order = 1
        while (math.log(2) + math.hypot(value, order) - value
               - order * math.asinh(order / value)) > math.log(TRUNCATION):
            order += 1
        orders.append(order)
    k = np.arange(max(orders) + 1)
    coefficients = 2 * special.ive(k[:, None], z[None, :])
    coefficients[0, :] /= 2
    coefficients[k[:, None] > np.asarray(orders)[None, :]] = 0
    scaled = sparse.eye(len(unit_drive), format="csr") + generator / max_exit
    prev, current = unit_drive, scaled @ unit_drive
    moments = np.empty(len(k))
    moments[:2] = (prev @ prev, prev @ current)
    for j in range(2, len(k)):
        prev, current = current, 2 * (scaled @ current) - prev
        moments[j] = unit_drive @ current
    return moments @ coefficients, orders


def cone_returns(hosts, aperture, meshes):
    returns, validation = {}, {}
    for n in meshes:
        host = hosts["Cone3D"](n)
        generator, root_mass, max_exit = symmetric_heat(host)
        drive = root_mass * aperture_vector(host, aperture)
        assert np.count_nonzero(drive) == n * n // 8
        energy = drive @ drive
        drive /= np.sqrt(energy)
        values, orders = chebyshev_returns(generator, drive, max_exit)
        check_error = None
        if n == 16:
            vals, vecs = eigh(generator.toarray())
            direct = np.exp(np.outer(TIMES, vals)) @ (vecs.T @ drive)**2
            check_error = np.max(np.abs(direct - values))
        if n == meshes[-1]:
            repeat, _ = chebyshev_returns(generator, drive, max_exit * 1.0625)
            check_error = np.max(np.abs(repeat - values))
        if check_error is not None:
            assert check_error < NUMERICAL / 10
        # Both sealed components have separate volume-weighted equilibria.
        equilibrium = sum(
            (drive[mask] @ root_mass[mask])**2 / (root_mass[mask] @ root_mass[mask])
            for side in ("E", "I")
            for mask in [np.array([s[0] == side for s in host.sites])]
        )
        assert 1 >= values[0] >= values[1] >= equilibrium - NUMERICAL
        returns[str(n)] = values.tolist()
        validation[str(n)] = dict(orders=orders, cross_check_error=check_error,
                                  unscaled_drive_energy=energy, equilibrium=equilibrium)
    return returns, validation


class Axis:
    """Symmetric 1D observable heat kernel in the coordinates of sqrt(volume)*f."""
    def __init__(self, n, cylindrical):
        volumes = (np.arange(n) + 0.5) / n if cylindrical else np.ones(n)
        faces = np.arange(1, n) / n if cylindrical else np.ones(n - 1)
        diag = -(np.r_[faces, 0] + np.r_[0, faces]) / volumes * n**2
        off = faces / np.sqrt(volumes[:-1] * volumes[1:]) * n**2
        vals, self.vecs = eigh_tridiagonal(diag, off)
        assert abs(vals[-1]) < NUMERICAL
        vals[-1] = 0
        self.vals = vals
        self.root_mass = np.sqrt(volumes) / np.sqrt(n)

    def correlations(self, masks, time_rates):
        a, b = (self.vecs.T @ (self.root_mass * mask) for mask in masks)
        products = np.array([a*a, b*b, a*b])
        return np.exp(np.outer(time_rates, self.vals)) @ products.T

    def masses(self, masks):
        return [(self.root_mass * mask) @ (self.root_mass * mask) for mask in masks]


def rival_curves(n, aperture, rival):
    masks = interval_masks(n, aperture)
    depth = Axis(n, False)
    radius = Axis(n, True) if rival == "cylinder" else depth
    rm, zm = radius.masses(masks), depth.masses(masks)
    energy = rm[0] * zm[1] + rm[1] * zm[0]
    curves = []
    for time in TIMES:
        x = radius.correlations(masks, time * RATES)
        y = depth.correlations(masks, time * RATES)
        values = (x[:, 0]*y[:, 1] + x[:, 1]*y[:, 0] + 2*x[:, 2]*y[:, 2]) / energy
        assert np.all(np.diff(values) <= NUMERICAL / 20)
        curves.append(values)
    return np.asarray(curves)


def audit_rival_basis(hosts):
    # Recover each rival's direct finite-graph heat at n=16 and compare the
    # separable calculation, including an unequal-rate flat case.
    for rival, ctor, rates in [
        ("flat", "FlatMeridian", (0.5, 1.5)),
        ("cylinder", "MatchedCylinder", (1.25,)),
    ]:
        host = hosts[ctor](16)
        if rival == "flat":
            for edge in host.links:
                host.links[edge] *= rates[edge[0][0] == "I"]
        generator, root_mass, _ = symmetric_heat(host)
        if rival == "cylinder":
            generator *= rates[0]
        vals, vecs = eigh(generator.toarray())
        for aperture in APERTURES:
            drive = root_mass * aperture_vector(host, aperture)
            drive /= np.linalg.norm(drive)
            direct = np.exp(np.outer(TIMES, vals)) @ (vecs.T @ drive)**2
            grid = rival_curves(16, aperture, rival)
            predicted = np.mean([grid[:, round(r*400)-100] for r in rates], axis=0)
            assert np.max(np.abs(direct - predicted)) < NUMERICAL / 10


def box_edges(curve, rival, time_index):
    series = curve[time_index]
    if rival == "flat":
        lo, hi = series[1:], series[:-1]
        return (lo[:, None]+lo[None, :])/2, (hi[:, None]+hi[None, :])/2
    return series[1:], series[:-1]


def fit_boxes(curve, rival, target, allowance):
    shape = (len(RATES)-1,) * (2 if rival == "flat" else 1)
    outer, inner = np.ones(shape, dtype=bool), np.ones(shape, dtype=bool)
    for k in range(len(TIMES)):
        lo, hi = box_edges(curve, rival, k)
        lower, upper = target[k]-allowance[k], target[k]+allowance[k]
        outer &= (lo-NUMERICAL <= upper) & (hi+NUMERICAL >= lower)
        inner &= (lo-NUMERICAL >= lower) & (hi+NUMERICAL <= upper)
    return np.argwhere(outer), np.argwhere(inner)


def corner_bounds(curve, indices, rival):
    if rival == "flat":
        return ((curve[:, indices[:, 0]+1] + curve[:, indices[:, 1]+1])/2,
                (curve[:, indices[:, 0]] + curve[:, indices[:, 1]])/2)
    return curve[:, indices[:, 0]+1], curve[:, indices[:, 0]]


def envelope(curve, indices, rival):
    lo, hi = corner_bounds(curve, indices, rival)
    return np.stack([lo.min(axis=1)-NUMERICAL, hi.max(axis=1)+NUMERICAL], axis=1).tolist()


def param_envelope(indices):
    return np.stack([RATES[indices.min(axis=0)], RATES[indices.max(axis=0)+1]], axis=1).tolist()


def forecast(repo, hosts, source_hash):
    audit_rival_basis(hosts)
    cal, validation = cone_returns(hosts, "A", (128, 256))
    target = np.array(cal["256"])
    shift = np.abs(np.array(cal["128"]) - target)
    allowance = NOISE + shift + NUMERICAL
    result = dict(revision=REVISION, source_sha256=source_hash,
                  code_sha256=digest(Path(__file__).read_bytes()),
                  runtime=dict(python=platform.python_version(), numpy=np.__version__,
                               scipy=scipy.__version__, platform=platform.platform()),
                  meshes=MESHES, times=TIMES, apertures_in_sixteenths=APERTURES,
                  calibration=dict(cone=cal, validation=validation,
                                   shift=shift.tolist(), allowance=allowance.tolist()),
                  rivals={})
    for rival in ("flat", "cylinder"):
        cal_model = rival_curves(256, "A", rival)
        outer, inner = fit_boxes(cal_model, rival, target, allowance)
        assert len(outer), f"{rival} calibration is infeasible"
        curves = {str(n): rival_curves(n, "B", rival) for n in MESHES}
        fine_lo, fine_hi = corner_bounds(curves["256"], outer, rival)
        prev_lo, prev_hi = corner_bounds(curves["128"], outer, rival)
        shift_bound = np.max(np.maximum(abs(fine_hi-prev_lo), abs(fine_lo-prev_hi)), axis=1)
        witness = inner[len(inner)//2] if len(inner) else None
        witness_a = (corner_bounds(cal_model, witness[None, :], rival)[1][:, 0].tolist()
                     if witness is not None else None)
        result["rivals"][rival] = dict(
            calibration_boxes_outer=len(outer), calibration_boxes_inner=len(inner),
            rate_ranges=param_envelope(outer), witness_rates=RATES[witness].tolist()
            if witness is not None else None, witness_aperture_A=witness_a,
            aperture_A_ranges=envelope(cal_model, outer, rival),
            aperture_B_ranges={n: envelope(curve, outer, rival) for n, curve in curves.items()},
            last_mesh_shift_bound=shift_bound.tolist(),
        )
    return result


def score(hosts, source_hash, frozen):
    assert frozen["source_sha256"] == source_hash
    # Porting the host loader changed this file's hash. The historical score
    # still verifies the complete forecast file hash and the exact host bytes.
    assert frozen["code_sha256"] in {
        HISTORICAL_CODE_SHA256, digest(Path(__file__).read_bytes())
    }
    cal = frozen["calibration"]
    fits = {}
    for rival, info in frozen["rivals"].items():
        outer, inner = fit_boxes(rival_curves(256, "A", rival), rival,
                                 np.asarray(cal["cone"]["256"]), np.asarray(cal["allowance"]))
        assert [len(outer), len(inner)] == [
            info["calibration_boxes_outer"], info["calibration_boxes_inner"]]
        fits[rival] = outer, inner
    actual, validation = cone_returns(hosts, "B", MESHES)
    shift = np.abs(np.asarray(actual["256"]) - actual["128"])
    result = dict(cone=actual, validation=validation,
                  cone_last_mesh_shift=shift.tolist(), rivals={})
    for rival, (outer, inner) in fits.items():
        info = frozen["rivals"][rival]
        result["rivals"][rival] = {}
        for n, values in actual.items():
            curve = rival_curves(int(n), "B", rival)
            interval = envelope(curve, outer, rival)
            assert interval == info["aperture_B_ranges"][n]
            y = np.asarray(values)
            budget = np.full(len(TIMES), NOISE+NUMERICAL)
            if n == "256":
                budget += shift + np.asarray(info["last_mesh_shift_bound"])
            lo, hi = corner_bounds(curve, outer, rival)
            possible = np.all((lo-NUMERICAL <= (y+budget)[:, None])
                              & (hi+NUMERICAL >= (y-budget)[:, None]), axis=0)
            _, witness_predictions = corner_bounds(curve, inner, rival)
            verified = np.all(abs(witness_predictions-y[:, None])
                              <= (budget-NUMERICAL)[:, None], axis=0)
            residuals = np.asarray(interval)-y[:, None]
            status = "success" if np.any(verified) else "inconclusive" if np.any(possible) else "excluded"
            result["rivals"][rival][n] = dict(
                signed_residual_ranges=residuals.tolist(), score_budget=budget.tolist(),
                possible_outer_boxes=int(possible.sum()), verified_grid_points=int(verified.sum()),
                status=status,
            )
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("forecast", "score"))
    parser.add_argument("--repo", default=DEFAULT_REPO)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--frozen", type=Path)
    parser.add_argument("--expected-sha256")
    args = parser.parse_args()
    hosts, source_hash = load_host_source(args.repo)
    if args.stage == "forecast":
        result = forecast(args.repo, hosts, source_hash)
    else:
        data = args.frozen.read_bytes()
        assert digest(data) == args.expected_sha256, "Frozen forecast digest mismatch"
        result = score(hosts, source_hash, json.loads(data))
        result["frozen_sha256"] = digest(data)
    encoded = (json.dumps(result, indent=2, sort_keys=True) + "\n").encode()
    with args.output.open("xb") as out:
        out.write(encoded)
    print(args.stage, args.output, digest(encoded))


if __name__ == "__main__":
    main()
