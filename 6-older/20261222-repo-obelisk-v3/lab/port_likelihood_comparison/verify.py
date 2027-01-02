"""Cross-check the recovered archive, the rerun and the engine likelihoods."""
import hashlib
import importlib.util
import json
import sys
from pathlib import Path

import numpy as np
from scipy.integrate import quad
from scipy.stats import gamma

from engine.coherent_bridge.coactivity_acquisition import contrast_log_density
from lab.port_likelihood_comparison.run import HERE, Fixture, plane_control


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load_source(path):
    spec = importlib.util.spec_from_file_location("original_port_likelihood", path)
    source = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(source)
    return source


def main(directory):
    saved = json.loads((directory / "results.json").read_text())
    rerun = json.loads((directory / "rerun_results.json").read_text())
    manifest = json.loads((directory / "computation_manifest.json").read_text())
    for entry in manifest["input_artifacts"] + manifest["outputs"]:
        assert digest(directory / entry["path"]) == entry["sha256"], entry["path"]
    source_path = directory / "port_likelihood_comparison.py"
    source = load_source(source_path)
    assert source_path.is_file() and digest(source_path) == rerun["source_sha256_after"]
    for key in ("seed", "total_reads", "trials", "bootstraps", "theta_true", "domain"):
        assert saved[key] == rerun[key], key
    for key in ("U", "V"):
        np.testing.assert_allclose(rerun[key], saved[key], atol=1e-10, rtol=0)
    changes = {}
    for method in saved["estimates"]:
        diff = float(np.max(abs(np.array(rerun["estimates"][method]) - saved["estimates"][method])))
        assert diff < 2e-6
        changes[method] = diff
        np.testing.assert_array_equal(rerun["intervals"][method], saved["intervals"][method])
        assert np.all(np.array(rerun["intervals"][method]) == rerun["domain"])
        for key in saved["summary"][method]:
            np.testing.assert_allclose(rerun["summary"][method][key], saved["summary"][method][key],
                                       atol=2e-7, rtol=0)
    engine_errors = {}
    for commuting in (True, False):
        reference = source.PortModel(commuting=commuting)
        name = "commuting" if commuting else "reference_noncommuting"
        fixture = Fixture(name, reference.H.diagonal(), *plane_control())
        engine_errors[name] = max(float(np.max(abs(reference.direct_variances(g)
                                                   - fixture.engine_variances(g)[0][:2])))
                                  for g in np.linspace(-.35, .35, 41))
    assert max(engine_errors.values()) < 1e-12

    density_errors = {}
    convolution_error = 0.
    for n in (2, 8, 100, 2048):
        ref = source.ContrastDensity(2 * n)
        d = np.array([-3. * np.sqrt(n), 0., 5. * np.sqrt(n)])
        vp, vm = 1.48, 1.51
        got = contrast_log_density(d, n, vp, vm)
        expected = np.array([ref.logpdf(x, vp, vm) for x in d])
        density_errors[n] = float(np.max(abs(got - expected)))
        for x, fitted in zip(d, got):
            a, b = (vp, vm) if x >= 0 else (vm, vp)
            first, second = gamma(n / 2, scale=2*a), gamma(n / 2, scale=2*b)
            lo, hi = second.ppf([1e-13, 1 - 1e-13])
            integral = quad(lambda t: first.pdf(t + abs(x)) * second.pdf(t), lo, hi,
                            epsabs=1e-14, epsrel=1e-10)[0]
            convolution_error = max(convolution_error, abs(float(fitted) - np.log(integral)))
    assert max(density_errors.values()) < 2e-10
    assert convolution_error < 1e-9
    rerun["archive_verification"] = {
        "original_source_sha256": digest(source_path),
        "original_results_sha256": digest(directory / "results.json"),
        "rerun_results_sha256": digest(directory / "rerun_results.json"),
        "maximum_same_trial_mle_changes": changes,
        "all_original_bootstrap_intervals_reproduced_exactly": True,
        "maximum_real_engine_reference_variance_differences": engine_errors,
        "maximum_log_density_difference_vs_reference_by_port_count": density_errors,
        "maximum_log_density_difference_vs_gamma_convolution": convolution_error,
    }
    print(json.dumps(rerun["archive_verification"], indent=2))
    (HERE / "reference_rerun.json").write_text(json.dumps(rerun, indent=2, allow_nan=False) + "\n")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
