"""Search for a four-level symbol with contrast overhead above 1+eta^2.

G is diagonal in the sampled basis. Every Hermitian G is unitarily equivalent to one
of these, with the ports carried along, so the sample is the whole four-dimensional
problem. Levels are eigenvalues of H; eta is half their diameter.

The endpoint pair on the outer levels attains 1+eta^2. A hit is an admissible
(H, e, f) whose contrast ratio is strictly larger. The three-mode lean above 2*sqrt(2)
is the positive control: the same objective must see that excess.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np
from scipy.optimize import differential_evolution, minimize

from engine.coherent_bridge import coactivity_overhead as co


def spectrum(levels: np.ndarray, e: np.ndarray, f: np.ndarray) -> dict:
    spec = co.zero_coupling_spectrum(levels, e, f)
    spec["excess"] = float(spec["L"] - spec["s"])
    spec["full_excess"] = float(
        4.0 * spec["lambda"] ** 2 / (spec["y"] ** 2 + spec["c_P"] ** 2) - spec["s"]
    )
    spec["floor_gap"] = float(spec["mu_min"] + 1.0 / math.sqrt(spec["s"]))
    return spec


def haar_pair(n: int, rng: np.random.Generator):
    raw = rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2))
    q, r = np.linalg.qr(raw)
    if abs(r[0, 0]) < 1e-10 or abs(r[1, 1]) < 1e-10:
        return None
    return q[:, 0], q[:, 1]


def unpack(x: np.ndarray, eta: float):
    # Keep both endpoints occupied, so the diameter stays exactly 2 eta.
    interior = np.clip(np.asarray(x[:2], dtype=float), -1.0, 1.0)
    levels = np.array([-eta, eta * interior[0], eta * interior[1], eta], dtype=float)
    raw = (x[2:10] + 1j * x[10:18]).reshape(4, 2)
    q, r = np.linalg.qr(raw)
    if abs(r[0, 0]) < 1e-8 or abs(r[1, 1]) < 1e-8:
        return None
    return levels, q[:, 0], q[:, 1]


def interior_mass(e: np.ndarray, f: np.ndarray) -> float:
    return float(np.abs(e[1]) ** 2 + np.abs(e[2]) ** 2 + np.abs(f[1]) ** 2 + np.abs(f[2]) ** 2)


def _store(best: dict, spec: dict, levels, e, f, tag: str) -> None:
    best.update(
        excess=spec["excess"],
        full_excess=spec["full_excess"],
        floor_gap=spec["floor_gap"],
        L=spec["L"],
        s=spec["s"],
        eta=spec["eta"],
        forced=spec["forced"],
        mass=interior_mass(e, f),
        tag=tag,
        levels=np.asarray(levels, dtype=float).copy(),
        e=np.asarray(e, dtype=complex).copy(),
        f=np.asarray(f, dtype=complex).copy(),
    )


def consider(best: dict, levels, e, f, tag: str, min_mass: float = 0.0) -> None:
    mass = interior_mass(e, f)
    if mass < min_mass:
        return
    spec = spectrum(levels, e, f)
    if spec["eta"] > best.get("eta_cap", spec["eta"]) + 1e-9:
        return
    if spec["excess"] > best["excess"]:
        _store(best, spec, levels, e, f, tag)
    off = best.get("_off")
    if off is not None and mass >= 0.05 and spec["excess"] > off["excess"]:
        _store(off, spec, levels, e, f, tag)


def random_search(eta: float, n: int, rng: np.random.Generator, best: dict) -> None:
    for _ in range(n):
        pair = haar_pair(4, rng)
        if pair is None:
            continue
        interior = rng.uniform(-eta, eta, size=2)
        # Mix in clustered spectra. Uniform alone undersamples a split level.
        mode = int(rng.integers(0, 4))
        if mode == 1:
            interior[:] = rng.normal(scale=0.15 * eta, size=2)
        elif mode == 2:
            interior[:] = eta * np.array([rng.choice([-1.0, 1.0]), rng.uniform(-1, 1)])
            interior += rng.normal(scale=0.05 * eta, size=2)
        elif mode == 3:
            interior[:] = 0.0
        interior = np.clip(interior, -eta, eta)
        levels = np.array([-eta, interior[0], interior[1], eta])
        consider(best, levels, pair[0], pair[1], "random")


def seeded_family(eta: float, best: dict) -> None:
    """Embed the three-mode lean, and split its middle level."""
    for eps in (0.0, 0.02, 0.05, 0.1, 0.2, 0.4, 0.7):
        for level in (0.0, 0.3 * eta, -0.3 * eta, 0.7 * eta):
            levels3, e3, f3 = co.three_mode_family(eta, eps, level)
            for fourth in np.linspace(-eta, eta, 9):
                for slot in (0.0, 0.05, 0.15, 0.3):
                    for phase in (1.0, 1j, -1.0, np.exp(0.7j)):
                        raw = np.zeros((4, 2), dtype=complex)
                        raw[0, 0], raw[1, 0], raw[3, 0] = e3
                        raw[0, 1], raw[1, 1], raw[3, 1] = f3
                        raw[2, 0] = slot * phase
                        raw[2, 1] = slot * phase * np.exp(1.3j)
                        q, r = np.linalg.qr(raw)
                        if abs(r[0, 0]) < 1e-8 or abs(r[1, 1]) < 1e-8:
                            continue
                        order = np.argsort([levels3[0], levels3[1], fourth, levels3[2]])
                        levels = np.array([levels3[0], levels3[1], fourth, levels3[2]])[order]
                        consider(best, levels, q[order, 0], q[order, 1], "embed")


def optimize(eta: float, best: dict, rng: np.random.Generator) -> None:
    bounds = [(-1.0, 1.0)] * 18

    def objective(x: np.ndarray) -> float:
        unpacked = unpack(np.asarray(x, dtype=float), eta)
        if unpacked is None:
            return 0.0
        levels, e, f = unpacked
        consider(best, levels, e, f, "de")
        spec = spectrum(levels, e, f)
        # The endpoint is already known to meet the bound. Ask for a symbol that uses a middle level.
        mass = interior_mass(e, f)
        penalty = 0.0 if mass >= 0.05 else 2.0 * (0.05 - mass)
        return -(spec["excess"] - penalty)

    seeds = rng.uniform(-1.0, 1.0, size=(24, 18))
    # One seed is the endpoint pair, one is a split middle with real ports.
    seeds[0] = 0.0
    seeds[0, 2] = 1.0
    seeds[0, 15] = 1.0
    result = differential_evolution(
        objective,
        bounds,
        init=seeds,
        mutation=0.6,
        recombination=0.7,
        popsize=12,
        maxiter=18,
        atol=0.0,
        tol=1e-10,
        polish=True,
        workers=1,
        seed=int(rng.integers(0, 2**31 - 1)),
        updating="immediate",
    )
    unpacked = unpack(np.asarray(result.x, dtype=float), eta)
    if unpacked is not None:
        consider(best, *unpacked, "de")

    # Local climbs from the random cloud, without the interior-mass penalty.
    def raw_excess(x: np.ndarray) -> float:
        unpacked = unpack(np.asarray(x, dtype=float), eta)
        if unpacked is None:
            return 0.0
        return -spectrum(*unpacked)["excess"]

    for _ in range(12):
        x0 = rng.uniform(-1.0, 1.0, size=18)
        climbed = minimize(raw_excess, x0, method="Powell", options={"maxiter": 40, "xtol": 1e-6})
        unpacked = unpack(np.asarray(climbed.x, dtype=float), eta)
        if unpacked is not None:
            consider(best, *unpacked, "powell")


def positive_control() -> dict:
    levels, e, f = co.three_mode_family(3.2, 0.07, 0.0)
    spec = spectrum(levels, e, f)
    spec["tag"] = "three-mode lean above the threshold"
    return spec


def walk_down(rng: np.random.Generator) -> list:
    """Follow the violating three-mode branch down through 2√2, keeping middle-level mass."""
    bounds = [(-1.0, 1.0)] * 18
    rows = []
    starts = [rng.uniform(-1.0, 1.0, size=18) for _ in range(4)]
    levels, e3, f3 = co.three_mode_family(3.2, 0.07, 0.0)
    seed = np.zeros(18)
    seed[0] = levels[1] / 3.2
    seed[2:6] = np.array([e3[0].real, e3[1].real, 0.0, e3[2].real])
    seed[10:14] = np.array([e3[0].imag, e3[1].imag, 0.0, e3[2].imag])
    seed[6:10] = np.array([f3[0].real, f3[1].real, 0.0, f3[2].real])
    seed[14:18] = np.array([f3[0].imag, f3[1].imag, 0.0, f3[2].imag])
    starts.append(seed)

    def objective(x: np.ndarray, eta: float) -> float:
        unpacked = unpack(np.asarray(x, dtype=float), eta)
        if unpacked is None:
            return 0.0
        levels_x, e, f = unpacked
        mass = interior_mass(e, f)
        penalty = 0.0 if mass >= 0.05 else 2.0 * (0.05 - mass)
        return -(spectrum(levels_x, e, f)["excess"] - penalty)

    for x0 in starts:
        x = np.asarray(x0, dtype=float)
        for eta in np.linspace(3.2, 1.7, 16):
            climbed = minimize(
                lambda z, eta=eta: objective(z, float(eta)),
                x,
                method="L-BFGS-B",
                bounds=bounds,
                options={"maxiter": 25},
            )
            x = np.clip(climbed.x, -1.0, 1.0)
            unpacked = unpack(x, float(eta))
            if unpacked is None:
                continue
            spec = spectrum(*unpacked)
            rows.append({
                "eta": float(eta),
                "excess": spec["excess"],
                "full_excess": spec["full_excess"],
                "floor_gap": spec["floor_gap"],
                "mass": interior_mass(unpacked[1], unpacked[2]),
            })
        last = rows[-1]
        print(
            f"walk end eta={last['eta']:.3f} excess={last['excess']:.3e} mass={last['mass']:.3f}",
            flush=True,
        )
    return rows


def run() -> dict:
    rng = np.random.default_rng(7)
    control = positive_control()
    rows = []
    etas = (1.70, 2.00, 2.40, 2.0 * math.sqrt(2.0), 3.20)
    for eta in etas:
        off = {"excess": -1e9, "tag": "none", "eta_cap": eta}
        best = {"excess": -1e9, "tag": "none", "eta_cap": eta, "_off": off}
        seeded_family(eta, best)
        random_search(eta, 40000, rng, best)
        optimize(eta, best, rng)
        endpoint = spectrum(
            np.array([-eta, -eta / 3, eta / 3, eta]),
            np.array([1, 0, 0, 0], dtype=complex),
            np.array([0, 0, 0, 1], dtype=complex),
        )
        row = {
            "eta": eta,
            "s": 1.0 + eta * eta,
            "best_excess": best["excess"],
            "best_full_excess": best["full_excess"],
            "best_floor_gap": best["floor_gap"],
            "best_mass": best.get("mass", 0.0),
            "best_L": best["L"],
            "best_tag": best["tag"],
            "best_forced": best["forced"],
            "interior_excess": off.get("excess", None),
            "interior_mass": off.get("mass"),
            "interior_tag": off.get("tag"),
            "interior_floor_gap": off.get("floor_gap"),
            "endpoint_excess": endpoint["excess"],
            "levels": [float(v) for v in best["levels"]],
        }
        rows.append(row)
        print(
            f"eta={eta:.6f}  excess={best['excess']:.3e}  interior={off.get('excess', float('nan')):.3e}  "
            f"mass={off.get('mass', float('nan')):.3f}  tag={best['tag']}",
            flush=True,
        )
    walked = walk_down(rng)
    return {
        "control_excess": control["excess"],
        "control_L": control["L"],
        "control_s": control["s"],
        "rows": rows,
        "walk": walked,
    }


if __name__ == "__main__":
    out = run()
    path = Path(__file__).resolve().parent / "results.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    print("control excess", out["control_excess"])
