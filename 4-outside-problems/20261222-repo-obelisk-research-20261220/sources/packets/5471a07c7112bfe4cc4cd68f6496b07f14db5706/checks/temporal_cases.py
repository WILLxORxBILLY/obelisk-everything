"""Exact diagnostics for declared affine temporal candidates, not sampled real analysis."""

import json
from fractions import Fraction as Q
from itertools import product


def no_zero_interval(times: tuple[Q, ...], values: tuple[Q, ...]) -> bool:
    """Decide NZ exactly for the function affine on every supplied time segment."""
    assert len(times) == len(values) and len(times) >= 2
    assert all(left < right for left, right in zip(times, times[1:], strict=False))
    assert all(-1 <= value <= 1 for value in values)
    return all(left != 0 or right != 0 for left, right in zip(values, values[1:], strict=False))


def integral(times: tuple[Q, ...], values: tuple[Q, ...]) -> Q:
    """Exact trapezoid integral: exact because these declared functions are affine."""
    return sum(
        (
            (right - left) * (before + after) / 2
            for left, right, before, after in zip(
                times, times[1:], values, values[1:], strict=False
            )
        ),
        Q(0),
    )


def main() -> None:
    times = (Q(-1), Q(0), Q(1))
    profiles = {
        "isolated_zero": (Q(-1), Q(0), Q(1)),
        "positive_nonzero": (Q(1, 2), Q(1, 2), Q(1, 2)),
        "negative_nonzero": (Q(-1, 2), Q(-1, 2), Q(-1, 2)),
        "persistent_zero": (Q(0), Q(0), Q(0)),
        "initial_zero_plateau": (Q(0), Q(0), Q(1)),
        "zero_endpoints_only": (Q(0), Q(1, 2), Q(0)),
    }
    expected = {
        "isolated_zero": True,
        "positive_nonzero": True,
        "negative_nonzero": True,
        "persistent_zero": False,
        "initial_zero_plateau": False,
        "zero_endpoints_only": True,
    }
    results = {name: no_zero_interval(times, values) for name, values in profiles.items()}
    assert results == expected
    # Nonzero component channels are insufficient: their actual total can have a plateau.
    total = tuple(
        x + y
        for x, y in zip(profiles["positive_nonzero"], profiles["negative_nonzero"], strict=True)
    )
    assert not no_zero_interval(times, total)
    # With constant positive a and the exponential bridge, this exact integral0 gives
    # equal positive gap endpoints and zero averaged V, despite admissible instantaneous L3.
    assert no_zero_interval(times, profiles["isolated_zero"])
    assert integral(times, profiles["isolated_zero"]) == 0
    # Retained median-zero algebra is not a current operative system readout.
    # The direct-controller observation cannot repair this compatibility failure.
    scores = (Q(1), Q(0), Q(0))
    assert any(score > 0 for score in scores)
    adoption_median = sorted(scores)[1]
    directly_observed_l3 = Q(1)
    assert adoption_median == 0 and adoption_median * directly_observed_l3 == 0
    assert no_zero_interval(times, (directly_observed_l3,) * 3)
    from model import Invocation, normalized_growth, report

    active = Invocation("A", frozenset({"r"}))
    try:
        report(active, adoption_median, directly_observed_l3)
    except ValueError:
        pass
    else:
        raise AssertionError("operative median-zero escaped")
    # Zero net rate is defined, including positive gross maintenance.
    for repair, reopening in ((Q(0), Q(0)), (Q(1, 5), Q(1, 5))):
        observed = normalized_growth(reopening - repair, Q(1))
        assert observed == 0 and report(active, Q(1, 3), observed).value == 0
    assert report(active, Q(1, 3), None).value is None
    # A10 spatial and small-positive limitations of declared auxiliary laws.
    local_rates = (Q(-1), Q(1))
    assert sum(local_rates) == 0 and local_rates != (Q(0), Q(0))
    assert Q(1, 5) > Q(1, 100)  # fixed tau=gap=1 rate cap
    # All these bounded affine profiles are now allowed; NZ remains a diagnostic.
    current_profiles = {
        name: all(report(active, Q(1, 3), value).state == "measured" for value in values)
        for name, values in profiles.items()
    }
    assert all(current_profiles.values())

    # Exact polynomial antiderivative for varying adoption a(t)=1/2+t/4 and u(t)=t.
    # q=exp(-tau*F); F'=a*u establishes the symbolic observation identity in T3.
    product_coefficients = (Q(0), Q(1, 2), Q(1, 4))
    primitive = (Q(0), Q(0), Q(1, 4), Q(1, 12))
    assert tuple((i + 1) * primitive[i + 1] for i in range(3)) == product_coefficients
    for t in (Q(-1), Q(-1, 2), Q(0), Q(1, 2), Q(1)):
        adoption = Q(1, 2) + t / 4
        assert Q(1, 4) <= adoption <= Q(3, 4)
        assert sum(coef * t**i for i, coef in enumerate(product_coefficients)) == adoption * t
    # Discrete diagnostics need an explicit sample-hold bridge; zeros are now allowed.
    # These counts are explicitly conditional on holding the advertised numeric reading
    # throughout a positive-duration interval; snapshots alone do not warrant that claim.
    sample_held = {
        "numeric_admitted": 0,
        "numeric_zero_admitted": 0,
        "inoperative_inverse_undefined": 0,
    }
    for q, tau, adoption, contact, control in product(
        (Q(1, 7), Q(1), Q(7)),
        (Q(1, 4), Q(1, 2), Q(3, 4)),
        (Q(0), Q(1, 3), Q(1)),
        (0, 1),
        (Q(-1), Q(-1, 2), Q(0), Q(1, 2), Q(1)),
    ):
        after = q * (1 - tau * adoption * contact * control)
        assert after > 0
        if adoption == 0:
            sample_held["inoperative_inverse_undefined"] += 1
            assert after == q
            continue
        observed = (q - after) / (tau * adoption * q)
        assert observed == contact * control
        key = "numeric_admitted" if observed else "numeric_zero_admitted"
        sample_held[key] += 1
        assert no_zero_interval((Q(0), Q(1)), (observed, observed)) == (observed != 0)
    assert sample_held == {
        "numeric_admitted": 72,
        "numeric_zero_admitted": 108,
        "inoperative_inverse_undefined": 90,
    }
    print(
        json.dumps(
            {
                "status": "PASS_EXACT_TEMPORAL_DIAGNOSTICS",
                "scope": "Exact declared piecewise-affine functions and rational algebra; universal proofs are written T1-T6.",
                "optional_NZ_profiles": results,
                "current_bounded_profiles_admitted": current_profiles,
                "cancelling_total_fails_optional_NZ_but_is_currently_allowed": True,
                "maintenance_and_inactivity_share_zero_net_observation": True,
                "missing_observation_is_unsigned": True,
                "zero_window_integral_without_zero_interval": True,
                "operative_median_zero_rejected_even_with_direct_observation": True,
                "varying_adoption_primitive": [str(coef) for coef in primitive],
                "old_general_steps_under_explicit_sample_hold_assumption": sample_held,
                "arbitrary_function_sampling_claim": False,
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
