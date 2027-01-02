"""Transfer a compiled four-case write to the existing guarded receiver."""
import ast
from copy import deepcopy
from dataclasses import replace
from fractions import Fraction
from itertools import combinations, product

from guarded import Receiver
from receivers import cube_pair, cube_turn


REQUIRED = ("closure.obl", "guarded.obl")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def least_twin(columns, target):
    for left, right in combinations(range(len(target)), 2):
        if target[left] != target[right] and all(c[left] == c[right] for c in columns):
            return [left, right]
    return None


def derivation(row, columns, target):
    tree = ast.parse(row["formula"], mode="eval").body

    def evaluate(node, state):
        name = node.func.id
        if name == "bit":
            return node.args[0].value
        if name == "read":
            return columns[node.args[0].value][state]
        first, second = (evaluate(child, state) for child in node.args)
        if name == "other":
            return first ^ second
        require(name == "change", "unknown native operation in Boolean derivation")
        return first & second

    outputs = [evaluate(tree, x) for x in range(len(target))]
    changes = sum(isinstance(node, ast.Call) and isinstance(node.func, ast.Name)
                  and node.func.id == "change" for node in ast.walk(tree))
    require(outputs == target and changes == row["tree_change_cost"] == 1, "native derivation")
    return changes


def quotient(receipt, target, turn):
    classes = receipt["class_of"]
    transition, = receipt["transitions"]
    require(receipt["num_classes"] == len(set(classes)) == len(transition) == 3
            and receipt["is_reversible"] and receipt["backward_collision"] is None,
            "native quotient size and reversibility")
    require(sorted(transition) == list(range(len(transition))), "nonbijective quotient turn")
    for x, y in product(range(len(target)), repeat=2):
        same_future = (target[x], target[turn[x]]) == (target[y], target[turn[y]])
        require((classes[x] == classes[y]) == same_future, "continuation partition")
    require(all(transition[classes[x]] == classes[y] for x, y in enumerate(turn)),
            "quotient transition")
    return classes, transition


def connect(records):
    core, guard = (records[n] for n in REQUIRED)
    require(all(r["all_satisfied"] for r in (core, guard)), "native judgment failure")
    fv, gv = core["values"], guard["values"]
    fa, fb, answer = (fv[name] for name in ("r_a", "r_b", "v_both"))
    hit, paid, post, write = (gv[name] for name in ("hit", "paid", "post", "write"))
    fe, ge = ([j["evidence"] for j in r["judgments"]] for r in (core, guard))

    twin = least_twin([fa], answer)
    require(twin == fe[0]["collision"] == fe[4]["least_twin"] and twin is not None,
            "four-case target collision")
    require(sorted((fe[1]["least_false"], fe[1]["least_true"])) == twin
            and fe[2]["value"] is False and fe[3]["status"] == "infeasible",
            "free, forced and infeasible fibres")
    require(least_twin([fa, fb], answer) is None, "second read does not repair")
    guarded_twin = least_twin([hit], write)
    require(guarded_twin == ge[0]["collision"] and guarded_twin is not None
            and least_twin([paid], write) == ge[1]["collision"], "guard collision")
    tree_cost = derivation(fe[5], (fa, fb), answer)
    derivation(ge[4], (hit, paid), write)

    four_by_record = {(a, b): i for i, (a, b) in enumerate(zip(fa, fb, strict=True))}
    require(set(four_by_record) == set(product(range(2), repeat=2)), "four-case profile coordinates")
    four_turn = [four_by_record[a, a ^ b] for a, b in zip(fa, fb, strict=True)]
    eight_turn = [cube_turn(1, x) for x in range(len(hit))]
    for x, y in enumerate(eight_turn):
        require((hit[x], paid[x], post[x]) == (cube_pair(1, x), cube_pair(2, x), cube_pair(2, y)),
                "guarded input and post-turn comparison")
    four_class, four_step = quotient(fv["q_turn_a"], answer, four_turn)
    eight_class, eight_step = quotient(gv["receipt"], write, eight_turn)
    for status, target, turn in ((fe[6], answer, four_turn), (ge[5], write, eight_turn)):
        x, y = status["colliding_states"]
        require(target[x] == target[y] and target[turn[x]] != target[turn[y]],
                "reuse counterexample")

    # The first four J8 coordinates span p0 and p1. Their post comparison is
    # the B read in the four-case problem, since the guarded write is post-turn.
    face = range(4)
    from_guard = {(hit[y], post[y]): y for y in face}
    require(len(from_guard) == 4, "guarded face omits a record")
    embedding = [from_guard[a, b] for a, b in zip(fa, fb, strict=True)]
    class_map = {}
    for x, y in enumerate(embedding):
        require(answer[x] == write[y], "transported write differs")
        require(embedding[four_turn[x]] == eight_turn[y], "carrier actions do not commute")
        previous = class_map.setdefault(four_class[x], eight_class[y])
        require(previous == eight_class[y], "one compiled class maps to two receiver classes")
    require(set(class_map.values()) == set(eight_class), "continuation classes are not all realized")
    require(all(eight_step[k] == class_map[four_step[q]] for q, k in class_map.items()),
            "compiled action does not commute")

    traces = []
    minimum_periods = {}
    for x in range(4):
        r = Receiver(0, embedding[x], gv)
        current = x
        first = None
        writes = []
        for slot in range(3):
            offer = r.offer()
            before = (r.slot, r.grade, r.reads, list(r.writes), r.pending)
            if first is None:
                first = offer
            ghost = replace(offer, value=offer.value ^ 1)
            require(not r.deliver(ghost), "forged write was accepted")
            if slot == 2:
                require(replace(first, slot=slot) == offer and not r.deliver(first),
                        "stale delivery with identical payload")
            require(before == (r.slot, r.grade, r.reads, r.writes, r.pending),
                    "failed delivery changed receiver state")
            require(offer.value == answer[current] and offer.hit == fa[current],
                    "delivered value differs from the compiled original")
            current = four_turn[current]
            require(offer.after == embedding[current] and r.deliver(offer)
                    and not r.deliver(offer), "exactly one delivery is consumable")
            writes.append(offer.value if offer.hit else None)
        require(r.reads == 3 * (1 + fa[x]), "paid comparisons")
        traces.append({"four_case": x, "receiver_start": embedding[x],
                       "writes": writes, "comparisons": r.reads})
        if first.hit:
            histories = {0: first.before}
            for count in range(1, 4):
                histories[count] = cube_turn(1, histories[count - 1])
            require(histories[1] == histories[3] == first.after and histories[2] != first.after,
                    "endpoint and grant alias")
            # Advance the side register either once per grant or on every raw turn.
            for period in range(1, 4):
                def view(count, raw_meter):
                    events = count if raw_meter else 1
                    return histories[count], events % period
                require(view(1, False) == view(3, False), "substituted grant diagnostic")
                if view(1, True) != view(3, True):
                    minimum_periods[x] = period
                    break
            require(minimum_periods[x] == 3, "bounded delivery counter")

    # Distinct L2/L3 scopes on an actual returned hot trace. This interpretation
    # of gaps and the two-dimensional excitation are explicit extra data.
    hot_trace = next(t for t in traces if t["writes"] == [1, 0, 1])
    gaps = hot_trace["writes"]
    departure = [gaps[0] - gaps[1], gaps[1] - gaps[2], gaps[0] - gaps[2]]
    require(departure == [1, -1, 0], "ordered gap windows")
    # Use the last delivered bit to prepare one basis projector as extra input.
    # Pinch it in the computational basis or the X basis with exact coefficients.
    basis = gaps[-1]
    excitation = tuple(tuple(Fraction(i == j == basis) for j in range(2)) for i in range(2))
    swap = (1, 0)
    unbiased = tuple(tuple((excitation[i][j] + excitation[swap[i]][swap[j]]) / 2
                           for j in range(2)) for i in range(2))
    require(excitation[basis][basis] == 1 and
            unbiased == ((Fraction(1, 2), 0), (0, Fraction(1, 2))), "pinched excitation")
    # e^(-S) is 1 for a basis projector and 1/2 for I/2.
    v3_reading = excitation[basis][basis] - unbiased[basis][basis]
    return {
        "twin": twin,
        "guarded_twin": guarded_twin,
        "additional_bit": 1,
        "tree_changes": tree_cost,
        "embedding": embedding,
        "class_map": dict(sorted(class_map.items())),
        "traces": traces,
        "raw_turn_twin": [1, 3],
        "coupled_counter_minimum_per_hot_start": minimum_periods,
        "departure_example": {"supplied_commitment": 1, "normalization": "identity",
                              "gap_samples": gaps, "signed_changes": departure},
        "excitation_example": {"supplied_rating": 1, "supplied_connectivity": 1, "L2": 1,
                               "headline_D_by_generator": {"commuting": 0, "unbiased": str(v3_reading)}},
    }


def run(records):
    """Check the native receipts, run the software receiver, and reject bad joins."""
    result = connect(records)
    corruptions = (
        ("closure.obl", "v_both", 3, 0),
        ("guarded.obl", "post", 2, 0),
        ("guarded.obl", "hit", 2, 0),
    )
    for fixture, column, case, wrong_value in corruptions:
        altered = deepcopy(records)
        altered[fixture]["values"][column][case] = wrong_value
        try:
            connect(altered)
        except ValueError:
            continue
        raise ValueError(f"corrupt {fixture} column {column} escaped detection")
    result["rejected_column_corruptions"] = len(corruptions)
    return result
