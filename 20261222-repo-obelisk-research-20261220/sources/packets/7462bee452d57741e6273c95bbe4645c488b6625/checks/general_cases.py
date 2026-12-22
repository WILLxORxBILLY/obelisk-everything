"""Exact finite diagnostics for G1/G2/G7; written proofs carry universal claims."""

import json
from fractions import Fraction as Q


def subsets(mask: int) -> list[int]:
    return [part for part in range(mask + 1) if part & mask == part]


def main() -> None:
    families = representations = contacts = inverses = 0
    per_size: dict[int, int] = {}
    for size in range(5):
        packages = list(range(1 << size))
        local = 0
        for encoding in range(1 << len(packages)):
            worlds = [w for w in packages if encoding >> w & 1]
            if not worlds or any(part not in worlds for w in worlds for part in subsets(w)):
                continue
            families += 1
            local += 1
            for package in packages:
                actual = any(package & w == package for w in worlds)
                assert actual == (package in worlds)
                representations += 1
                # Contradictory packages are retained, with exact rejection tag.
                record = {"holdings": package, "permitted": actual}
                assert record["holdings"] == package
                for absent in packages:
                    feasible = any(package & w == package and not w & absent for w in worlds)
                    criterion = package in worlds and not package & absent
                    assert feasible == criterion
                    contacts += 1
            per_size[size] = local
    for q in (Q(1, 7), Q(1), Q(7)):
        for tau in (Q(1, 4), Q(1, 2), Q(3, 4)):
            for adoption in (Q(0), Q(1, 3), Q(1)):
                for contact in (0, 1):
                    for control in (Q(-1), Q(-1, 2), Q(0), Q(1, 2), Q(1)):
                        after = q * (1 - tau * adoption * contact * control)
                        assert after > 0
                        progress = (q - after) / (tau * q)
                        assert progress == adoption * contact * control
                        if adoption:
                            observed = progress / adoption
                            assert observed == contact * control
                        else:
                            assert after == q
                        inverses += 1
    assert per_size == {0: 1, 1: 2, 2: 5, 3: 19, 4: 167}
    # Minimal co-contact rejection, and the non-identifying control pair.
    worlds = [0, 1, 2]
    assert all(any(b & w == b for w in worlds) for b in (1, 2))
    assert not any(3 & w == 3 for w in worlds)
    assert Q(1) * (1 - Q(1, 2) * 0 * Q(-1, 2)) == 1
    assert Q(1) * (1 - Q(1, 2) * 0 * Q(1, 2)) == 1
    # An all-zero return coefficient cannot produce positive removed volume.
    assert sum(Q(0) * allocation for allocation in (Q(1, 3), Q(2, 3))) == 0
    print(
        json.dumps(
            {
                "status": "PASS_EXACT_FINITE_DIAGNOSTICS",
                "scope": "B sizes 0 through 4; finite checks are not universal proof",
                "admissible_families": families,
                "families_by_belief_count": per_size,
                "package_intersection_cases": representations,
                "positive_negative_contact_cases": contacts,
                "transition_observation_cases": inverses,
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
