"""Held-out evaluation of the octant operator on a density series.
Usage: python3 -I evaluate_operator.py ../examples/blm-density.json
Time-ordered split: fit P on transitions among the first k slices, score one-step squared error on the
transitions into the remaining slices. Baselines: identity (stay put) and uniform. Also a leave-one-fact-out
score. Sample sizes are printed; with a handful of facts and slices the test is a coherence check, not a verdict."""
import json
import sys
import cone_model as cm


def main(path):
    doc = json.load(open(path))
    S = doc.get("series", doc)
    times = S["times"]
    print(f"facts {len(S['facts'])}, slices {len(times)}: {', '.join(times)}")
    print("\n== time-ordered split: fit on the first k slices, test on transitions into later slices ==")
    print("k | train pairs | test pairs | fitted | identity | uniform | fitted/identity")
    for k in range(3, len(times)):
        train = cm.series_transitions(S, times=times[:k])
        # test transitions: pairs whose target slice index >= k
        all_pairs_by_slice = []
        for F in S["facts"]:
            prev = None
            for idx, tk in enumerate(times):
                q = cm.fact_octant_masses(F, tk)
                if q is not None and prev is not None and idx >= k:
                    all_pairs_by_slice.append((prev, q))
                if q is not None:
                    prev = q
        test = all_pairs_by_slice
        if not train or not test:
            continue
        P, held = cm.estimate_P(train, iters=1500)
        ef, ei, eu = cm.sq_error(test, P), cm.sq_error(test, cm.identity_P()), cm.sq_error(test, cm.uniform_P())
        print(f"{k} | {len(train):11d} | {len(test):10d} | {ef:6.3f} | {ei:8.3f} | {eu:7.3f} | {ef/ei:5.2f}")
    print("\n== leave-one-fact-out: fit on the other facts, score the held-out fact's transitions ==")
    print("held-out fact | pairs | fitted | identity | fitted/identity")
    for i, F in enumerate(S["facts"]):
        others = {"times": times, "facts": [G for j, G in enumerate(S["facts"]) if j != i]}
        train = cm.series_transitions(others)
        test = cm.series_transitions({"times": times, "facts": [F]})
        if not train or not test:
            continue
        P, _ = cm.estimate_P(train, iters=1500)
        ef, ei = cm.sq_error(test, P), cm.sq_error(test, cm.identity_P())
        ratio = f"{ef/ei:5.2f}" if ei > 1e-9 else "  n/a"
        print(f"{F.get('label','fact '+str(i))[:40]:40s} | {len(test):5d} | {ef:6.3f} | {ei:8.3f} | {ratio}")
    print("\n== full fit ==")
    pairs = cm.series_transitions(S)
    P, held = cm.estimate_P(pairs)
    print(f"pairs {len(pairs)}, fitted {cm.sq_error(pairs,P):.4f}, identity {cm.sq_error(pairs,cm.identity_P()):.4f}, held rows {[i for i,h in enumerate(held) if h]}")
    pi = cm.stationary(P)
    print("stationary distribution over octants (bits 4=x above apex, 2=y above midpoint, 1=z above apex):")
    print("  " + "  ".join(f"{i}:{v:.3f}" for i, v in enumerate(pi)))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "../examples/blm-density.json")
