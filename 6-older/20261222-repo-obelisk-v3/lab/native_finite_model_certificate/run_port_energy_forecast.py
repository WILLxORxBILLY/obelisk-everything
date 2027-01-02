"""Forecast the centered-omit tube and prove a lower bound on the existing mean comparator.

The lower bound concerns the positive comparison system, not a physical trajectory.
All norms and exponentials in the centered-omit forecast are floating-point diagnostics.
"""
from fractions import Fraction
import json
from pathlib import Path

import numpy as np
from scipy.linalg import expm

import run_native_verification as nv
from run_spectral_62_to_60 import build_composed_62_to_60


HERE = Path(__file__).resolve().parent


def rational(record):
    return Fraction(int(record["numerator"]), int(record["denominator"]))


def prove_mean_comparison_floor(model, witness, certificate):
    """Undercharge the retained/omitted mean pair, including at the first jump."""
    gamma = Fraction(float(model["gamma"]))
    beta = Fraction(58765, 100000)
    # ||Bc||_2 >= ||row_0(Bc)||_2; the checker takes at least ||Bc||_2.
    first_row = [Fraction(float(v)) for v in model["B_c"][0]]
    if sum(v*v for v in first_row) < beta**2:
        raise ArithmeticError("Boundary coefficient lower bound failed")
    eta = rational(certificate["events"][0]["constants"]["eta"])
    # The same inequality also holds without the stored value: I-KH fixes
    # ker(H), which is nontrivial (two observed channels in 60 dimensions).
    if eta < 1 or witness["event_H"][0].shape[0] >= model["r"]:
        raise ArithmeticError("First mean jump cannot be minorized by identity")
    # The validator takes the maximum over the four Bernstein control points.
    # Keep only the first two rows and first control point. Outward interval
    # multiplication encloses all exact binary64 matrix-vector products.
    boundary = nv.AI(model["B_c"][:2]) @ nv.AI(witness["mc"][:, 0, :].T)
    small = np.maximum(0.0, np.maximum(boundary.lo, -boundary.hi))
    retained = omitted = Fraction(0)
    grid = 10**16
    observations = []
    for j, vals in enumerate(small.T):
        force = nv.I(sum(Fraction(float(v))**2 for v in vals)).sqrt().lo
        h = Fraction(float(witness["t"][j+1])) - Fraction(float(witness["t"][j]))
        gamma_h = gamma*h
        decay = 1-gamma_h  # <= exp(-gamma*h)
        if decay < 0:
            raise ArithmeticError("Step too long for the linear decay minorant")
        # For swap matrix R, exp(beta*t*R) >= I + beta*t*R entrywise.
        # The convolution with (0,force) contributes at least
        # decay*(beta*h^2/2, h)*force. Quantization rounds DOWN.
        next_ret = decay*(retained + beta*h*omitted + beta*h*h*force/2)
        next_omit = decay*(omitted + beta*h*retained + h*force)
        retained = Fraction((next_ret*grid)//1, grid)
        omitted = Fraction((next_omit*grid)//1, grid)
        if j+1 in nv.EVENT_INDICES:
            observations.append({
                "t": float(witness["t"][j+1]),
                "retained_mean_lower": nv.record(retained),
                "omitted_mean_lower": nv.record(omitted),
            })
    # At a node, checker port budget >= nu * retained_mean. nu bounds the
    # physical port embedding and is >= 1 on this chart.
    nu_squared = rational(certificate["geometry"]["quantities"]["V_norm_squared_upper"])
    embedded_ports = np.eye(model["N"], model["d"])
    if not np.array_equal(model["V_full"], embedded_ports):
        raise ArithmeticError("Physical port chart changed")
    if nu_squared < 1 or retained <= Fraction(1, 1000):
        raise ArithmeticError("Reported public mean floor did not exceed tolerance")
    return {"beta_lower": nv.record(beta), "first_jump_eta": float(eta),
            "port_embedding_factor_at_least_one": True, "observations": observations}


def port_forcing_oracle(model, steps):
    """Forecast the required port-row charges with RK4 inputs from both models.

    Using a full trajectory for X_p and E_po makes this a diagnostic only.
    The reported charge of each source is its damped trapezoidal integral.
    """
    W, J, d = model["W_full"], model["J_r"], model["d"]
    V, Vf = model["V_r"], model["V_full"]
    U = np.linalg.svd(W.T, full_matrices=True)[2][model["r"]:].T
    Bp = (U.T @ model["J_full"] @ W)[:, :d]
    beta = np.linalg.norm(Bp, 2)
    mf, factors = model["mean0"], model["F0"]
    Pf = factors @ factors.T + np.diag(model["diag0"])
    m, retained_factors = W.T @ mf, W.T @ factors
    P = retained_factors @ retained_factors.T + nv.D0_PRIOR * np.eye(model["r"])
    z = zf = model["z0"]
    args = [model[k] for k in ("gamma", "a", "b", "S", "Q", "B", "D")]
    h = 0.5 / steps

    def charges():
        E = W.T @ Pf @ W - P
        X = U.T @ Pf @ W
        Fpo_Eop = J[:d, d:] @ E[d:, :d]
        transfer = Fpo_Eop + Fpo_Eop.T
        SP = model["S"] @ P[:d, :d]
        delta = abs(model["a"] * (np.tanh(zf) - np.tanh(z)))
        damping = 2 * (model["gamma"] - abs(model["a"] * np.tanh(zf)))
        rates = np.array([2 * beta * np.linalg.norm(X[:, :d], 2),
                          np.linalg.norm(transfer, 2), delta * np.linalg.norm(SP + SP.T, 2)])
        return damping, rates, 2 * np.sum(E[:d, :d] * transfer)

    integrals = np.zeros(3)
    rate0, src0, _ = charges()
    for j in range(steps):
        m, P, z = nv._rk4_step(m, P, z, j*h, h, J, V, *args)
        mf, Pf, zf = nv._rk4_step(mf, Pf, zf, j*h, h, model["J_full"], Vf, *args)
        rate1, src1, power = charges()
        rate = (rate0 + rate1) / 2
        integrals = np.exp(-h*rate)*integrals - np.expm1(-h*rate)/rate*(src0+src1)/2
        rate0, src0 = rate1, src1
    return {"step_size": h, "X_port_charge": float(integrals[0]),
            "off_port_transfer_charge": float(integrals[1]),
            "memory_charge": float(integrals[2]), "total": float(integrals.sum()),
            "port_transfer_in_squared_Frobenius_derivative": float(power)}


def centered_omit_forecast(model, witness, certificate):
    """Center P_oo by c(t)I, retaining full spectral E and X. Forecast only."""
    beta = float(rational(certificate["geometry"]["quantities"]["beta_spectral_upper"]))
    gamma, a = model["gamma"], model["a"]
    B, V, Q = model["B_c"], model["V_r"], model["Q"]
    S = V @ model["S"] @ V.T
    eye = np.eye(model["r"])
    x = np.zeros(6)
    observations = []
    for j in range(nv.N_STEPS):
        t0, t1 = witness["t"][j:j+2]
        h = t1-t0
        m, P = witness["mc"][j], witness["Pc"][j]
        z = witness["zc"][j].mean()
        q = (V.T @ m[0]) @ Q @ (V.T @ m[0]) + np.trace(Q @ V.T @ P[0] @ V)
        kappa = gamma - abs(a*np.tanh(z))
        gain = abs(a)/np.cosh(z)**2
        A = np.zeros((7, 7))
        A[0, :2] = [-kappa, beta]
        A[1, :2] = [beta, -gamma]
        A[2, 2:4] = [-2*kappa, 2*beta]
        A[3, 2:5] = [beta, -(kappa+gamma), beta]
        A[4, 3:5] = [2*beta, -2*gamma]
        A[0, 5] = gain*max(np.linalg.norm(S@v) for v in m)
        A[2, 5] = gain*max(np.linalg.norm(S@v + v@S) for v in P)
        A[5, 0] = gain*(2*max(np.linalg.norm(Q@V.T@v) for v in m) + x[0])
        A[5, 2] = gain
        A[5, 5] = 1-3*z*z - 2*a*(q-model["b"])*np.tanh(z)/np.cosh(z)**2
        A[1, 6] = max(np.linalg.norm(B@v) for v in m)
        # B P - (c I) B = B(P - c I); c runs between these endpoints.
        centers = nv.D0_PRIOR*np.exp(-2*gamma*np.array([t0,t1]))
        A[3, 6] = max(np.linalg.norm(B@(v-c*eye), 2) for v in P for c in centers)
        x = (expm(h*A) @ np.r_[x, 1.0])[:6]
        if j+1 in nv.EVENT_INDICES:
            constants = certificate["events"][len(observations)]["constants"]
            c = {k: float(rational(v)) for k,v in constants.items()}
            mu = 1/max(c["noise_lower"], c["s_r_lower"]-c["h_squared"]*x[2])
            scale = 1+mu*c["h_squared"]*x[2]
            rem = mu*c["h"]*c["h_squared"]*x[2]*c["innovation_norm"]/c["s_r_lower"]
            post = x.copy()
            post[0] = c["eta"]*(scale*x[0]+(c["HT_Srinv_innovation_norm"]+rem)*x[2])
            post[1] += mu*c["h"]*(c["innovation_norm"]+c["h"]*x[0])*x[3]
            post[2] *= c["eta"]**2*scale
            post[3] *= c["eta"]*scale
            # Centered omitted covariance is indefinite. Charge the PSD
            # conditioning decrement in norm, even though c(t) is continuous.
            post[4] += mu*c["h_squared"]*x[3]**2
            observations.append({"t": float(t1), "pre_retained_covariance": float(x[2]),
                                 "pre_retained_mean": float(x[0]), "post_retained_mean": float(post[0])})
            x = post
    return observations


def main():
    sha = nv.sha256_file(nv.PKG_ZIP)
    if sha != nv.EXPECTED_PKG_ZIP_SHA256:
        raise RuntimeError("Package SHA mismatch")
    model = build_composed_62_to_60()[2]
    witness, diag = nv.generate_proposal_and_diagnostic_full(model)
    stored = json.loads((HERE / "spectral_62_to_60_results.json").read_text())
    cert = stored["validated_certificate_62_to_60_spectral"]
    if stored["package_zip_sha256"] != sha:
        raise RuntimeError("Stored spectral package SHA mismatch")
    # Regression check only. The stored report gives innovation norms, not the
    # two observed vectors. Preserve our regenerated vectors for comparison.
    innovations = []
    for i, observation in enumerate(witness["event_y"]):
        H = witness["event_H"][i]
        measured = np.linalg.norm(observation - H @ witness["pre_m"][i])
        stored_norm = float(rational(cert["events"][i]["constants"]["innovation_norm"]))
        if not np.isclose(measured, stored_norm, rtol=1e-12, atol=1e-14):
            raise RuntimeError("Spectral innovation norm differs from the stored run")
        innovations.append(float(measured))
    result = {
        "status": "FAILED_SUFFICIENT_BOUND",
        "package_zip_sha256": sha,
        "scope": "Composed drop {10}, 62 to 60. The floor is on the existing positive mean comparison.",
        "event_y": witness["event_y"].tolist(),
        "replayed_innovation_norms": innovations,
        "first_port_forcing_oracle": [port_forcing_oracle(model, n) for n in (100, 200)],
        "mean_comparison_floor": prove_mean_comparison_floor(model, witness, cert),
        "centered_omit_floating_forecast": centered_omit_forecast(model, witness, cert),
        "diagnostic_trajectory_max_port_mean": diag["max_port_mean_error"],
    }
    (HERE / "port_energy_forecast_results.json").write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
