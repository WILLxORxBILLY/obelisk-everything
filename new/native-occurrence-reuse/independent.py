"""Independent F18 model of the occurrence banks. Does not call the native interpreter."""
import json


def rank2_pair(x, y):
    return ((x & 1) & ((y >> 1) & 1)) ^ (((x >> 1) & 1) & (y & 1))


def rank2_turn(actor, x):
    return x ^ (actor if rank2_pair(actor, x) else 0)


def rank4_pair(x, y):
    bits_x = [(x >> i) & 1 for i in range(4)]
    bits_y = [(y >> i) & 1 for i in range(4)]
    return (bits_x[0] & bits_y[1]) ^ (bits_x[1] & bits_y[0]) ^ (bits_x[2] & bits_y[3]) ^ (
        bits_x[3] & bits_y[2]
    )


def rank4_turn(actor, x):
    return x ^ (actor if rank4_pair(actor, x) else 0)


def collision(record, target):
    seen = {}
    for i, (r, t) in enumerate(zip(record, target)):
        key = tuple(r) if isinstance(r, list) else r
        if key in seen and target[seen[key]] != t:
            return [seen[key], i]
        seen.setdefault(key, i)
    return None


def fibre_status(record, fibre, target):
    values = [t for r, t in zip(record, target) if (tuple(r) if isinstance(r, list) else r) == fibre]
    if not values:
        return "infeasible"
    if all(v == values[0] for v in values):
        return values[0]
    return "free"


def rank2_worlds():
    originals = []
    currents = []
    issued = []
    for x in range(4):
        originals.extend([x, x])
        currents.extend([x, rank2_turn(1, x)])
        issued.extend([0, 1])
    return originals, currents, issued


def rank4_worlds():
    originals = []
    currents = []
    issued = []
    for x in range(16):
        originals.extend([x, x])
        currents.extend([x, rank4_turn(1, x)])
        issued.extend([0, 1])
    return originals, currents, issued


def comparisons_rank2(states):
    return [[rank2_pair(1, x), rank2_pair(2, x)] for x in states]


def comparisons_rank4(states):
    return [[rank4_pair(1 << i, x) for i in range(4)] for x in states]


def check():
    originals, currents, issued = rank2_worlds()
    orig = comparisons_rank2(originals)
    now = comparisons_rank2(currents)
    joint = [o + n for o, n in zip(orig, now)]
    moved = [0 if o == n else 1 for o, n in zip(orig, now)]
    v_orig = [a & b for a, b in orig]
    v_now = [a & b for a, b in now]
    fixed = [x for x in range(4) if rank2_turn(1, x) == x]
    moved_profiles = [x for x in range(4) if rank2_turn(1, x) != x]

    assert rank2_turn(1, 0) == 0 and rank2_turn(1, 1) == 1
    assert rank2_turn(1, 2) == 3 and rank2_turn(1, 3) == 2
    assert fixed == [0, 1] and moved_profiles == [2, 3]
    assert collision(orig, issued) == [0, 1]
    assert collision(joint, issued) == [0, 1]
    assert fibre_status(joint, tuple(joint[0]), issued) == "free"
    assert fibre_status(joint, tuple(joint[4]), issued) == 0
    assert fibre_status(joint, tuple(joint[5]), issued) == 1
    assert fibre_status(joint, tuple(joint[6]), issued) == 0
    assert fibre_status(joint, tuple(joint[7]), issued) == 1
    assert fibre_status(moved, 1, issued) == 1
    assert fibre_status(moved, 0, issued) == "free"
    assert collision(orig, v_now) == [4, 5]
    assert fibre_status(orig, tuple(orig[4]), v_now) == "free"
    assert collision(v_orig, v_now) is not None
    assert collision(now, v_now) is None

    # Actor recovery from original B: idle, turn(A), turn(A+B).
    images = [2, rank2_turn(1, 2), rank2_turn(3, 2)]
    assert images == [2, 3, 1]
    actor_now = comparisons_rank2(images)
    assert collision(actor_now, [0, 1, 0]) is None
    assert collision(actor_now, [0, 0, 1]) is None

    # N04: r_a collides on v_both; complete comparisons repair the answer, not occurrence.
    profiles = [0, 1, 2, 3]
    r_a = [rank2_pair(1, x) for x in profiles]
    r_b = [rank2_pair(2, x) for x in profiles]
    v_both = [a & b for a, b in zip(r_a, r_b)]
    assert collision(r_a, v_both) == [2, 3]
    assert collision(list(zip(r_a, r_b)), v_both) is None
    future = [(v_both[i], v_both[rank2_turn(1, i)]) for i in profiles]
    assert len(set(future)) == 3

    o4, c4, i4 = rank4_worlds()
    orig4 = comparisons_rank4(o4)
    now4 = comparisons_rank4(c4)
    full4 = [o + n for o, n in zip(orig4, now4)]
    moved4 = [o[1] ^ n[1] for o, n in zip(orig4, now4)]
    fixed4 = [x for x in range(16) if rank4_turn(1, x) == x]
    assert len(fixed4) == 8
    assert collision(orig4, i4) == [0, 1]
    assert collision(full4, i4) == [0, 1]
    assert fibre_status(moved4, 1, i4) == 1
    assert fibre_status(moved4, 0, i4) == "free"
    assert sum(moved4) == 8

    # Silent second plane: current comparisons of the first four profiles, idle/enacted.
    silent_currents = []
    silent_issued = []
    for x in range(4):
        silent_currents.extend([x, rank4_turn(1, x)])
        silent_issued.extend([0, 1])
    silent_now = comparisons_rank4(silent_currents)
    assert collision(silent_now, silent_issued) == [0, 1]

    report = {
        "rank2_fixed_profiles": fixed,
        "rank2_moved_profiles": moved_profiles,
        "rank2_issued_collision_original": collision(orig, issued),
        "rank2_issued_collision_joint": collision(joint, issued),
        "rank2_later_answer_collision_original": collision(orig, v_now),
        "rank2_moved_forces_issued": True,
        "rank4_fixed_profiles": len(fixed4),
        "rank4_worlds": 32,
        "rank4_issued_collision_joint": collision(full4, i4),
        "rank4_displacement_ones": sum(moved4),
        "n04_answer_collision": collision(r_a, v_both),
        "n04_future_classes": 3,
        "actor_images_from_B": images,
        "silent_plane_collision": collision(silent_now, silent_issued),
    }
    return report


if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
