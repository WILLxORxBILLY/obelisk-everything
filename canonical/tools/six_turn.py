"""Check six-turn discovery gains against their pinned rational witness rows."""

from collections import Counter
from fractions import Fraction
import json
import subprocess

PIN = "f73afd08c68dc799c9b65cd78fc2fbc365b74a4e"
UNRESTRICTED = "34c4b22f39851d90f833329f8aa11e6fd9f82df7"


def read(path, pin=PIN):
    return subprocess.check_output(["git", "show", f"{pin}:new/{path}"], text=True)


def load(path, pin=PIN):
    return json.loads(read(path, pin))


def policy(path, cap, pin=PIN):
    record, study = (load(f"{path}/{file}.json", pin) for file in ("verified", "study"))
    gain = Fraction(record["gain"])
    mass = {i: Fraction(p) for i, p in study["pi"].items()}
    bias = {i: Fraction(record["bias"][i]) for i in mass}
    order = [i for i in record["counts"] if i != "0"]
    assert order == list(mass) and sum(mass.values()) == 1 and min(mass.values()) >= 0
    assert max(bias.values()) - min(bias.values()) < 1
    transition = {}
    turns, reads, seventh = {}, {}, {}
    for i, cells in record["joint"].items():
        assert sum(n for _, _, n in cells) == 270
        assert all(n > 0 and t <= cap and r + t <= 24 + (i == "0") for r, t, n in cells)
        transition[i] = dict(zip(order, record["counts"][i], strict=True))
        assert sum(transition[i].values()) == 270
        turns[i] = Fraction(sum(t*n for r, t, n in cells), 270)
        reads[i] = Fraction(sum(r*n for r, t, n in cells), 270)
        seventh[i] = Fraction(sum(n for r, t, n in cells if t >= 7), 270)
        expected_exit = sum(transition[i][j]*bias[j] for j in mass) / 270
        assert turns[i] + expected_exit == gain + Fraction(record["bias"][i])
    for j in mass:
        assert sum(mass[i]*transition[i][j] for i in mass) == 270*mass[j]
    assert sum(mass[i]*turns[i] for i in mass) == gain
    return gain, mass, bias, transition, turns, reads, seventh


def bridge_gap(old, new):
    _, old_mass, bias, old_matrix, old_turns, _, _ = old
    _, mass, _, matrix, turns, _, _ = new
    assert mass.keys() <= old_mass.keys()
    immediate = future = Fraction()
    for i, weight in mass.items():
        spent = turns[i] - old_turns[i]
        exit_change = sum((matrix[i].get(j, 0)-old_matrix[i][j])*bias[j] for j in bias) / 270
        assert spent + exit_change >= 0
        immediate += weight * spent
        future += weight * exit_change
    return immediate, future


def check_trace():
    leaves = []
    for line in read("discovery-seven/evidence/plan.txt").splitlines():
        columns = line.split()
        if columns[0] != columns[1]:
            continue
        index = int(columns[0])
        total = 0

        def walk(tree, turns, first_hit):
            nonlocal total
            if tree is None:
                if turns >= 7:
                    assert turns == 7 and first_hit == 3 and index > 0
                    total += 1
            elif tree[0] < 0:
                walk(tree[1], turns + 1, first_hit)
            else:
                if tree[1] is not None:
                    walk(tree[1], turns, first_hit)
                walk(tree[2], turns, turns if first_hit is None else first_hit)

        walk(json.loads(columns[-1]), 0, None)
        if total:
            leaves.append((index,total))
    assert len(leaves) == 18 and sum(count for _, count in leaves) == 59
    return leaves


def check_obstructions():
    audit = load("discovery-six/conflicts/audit.json")
    checked = {}
    tally = Counter()
    for table in audit["tables"]:
        feasible = set(table["feasible"])
        assert len(table["inputs"]) == 6 and len(set(table["inputs"])) == 6
        assert 0 in feasible and all(
            (part ^ (1 << bit)) in feasible
            for part in feasible for bit in range(6) if part >> bit & 1
        )
        losing = set(range(64)) - feasible
        if losing:
            size = min(mask.bit_count() for mask in losing)
            best = {mask for mask in losing if mask.bit_count() == size}
            chosen = sum(1 << table["inputs"].index(i) for i in table["selected"])
            assert chosen in best and len(best) == table["ties"]
            checked[table["name"]] = (size, table["selected"])
            tally[size] += 1
    assert len(audit["tables"]) == 32 and tally == {1: 1, 2: 9, 3: 1}
    for word in audit["words"]:
        candidates = [checked[name] for name in word["tables"] if name in checked]
        assert candidates and (len(word["chosen"]),word["chosen"]) in candidates
        assert len(word["chosen"]) == min(size for size, _ in candidates)
    assert len(audit["words"]) == 12
    print("32 obstruction tables and every listed minimum conflict checked")


def main():
    old = policy("discovery-seven/evidence", 7)
    free = policy("discovery-exact/evidence", 8, UNRESTRICTED)
    bridge = policy("discovery-six/bridge", 7)
    six = policy("discovery-six/evidence", 6)
    first = policy("discovery-six/first", 6)
    assert len(old[1]) == 89 and len(six[1]) == 84
    assert six[1].keys() == first[1].keys() == bridge[1].keys()
    assert old[1].keys()-six[1].keys() == {"387","759","1212","2062","2936"}
    assert all(six[5][i] == bridge[5][i] == Fraction(23,2) for i in six[1])
    assert len(set(read("discovery-six/evidence/six.ids").split())) == 3888
    penalty = load("discovery-six/evidence/penalty.json")
    decomposition = load("discovery-six/evidence/decomposition.json")
    for label, earlier, later, receipt in (
        ("incremental", old, six, penalty["incremental"]),
        ("cumulative", free, six, penalty["cumulative"]),
        ("boundary", old, bridge, decomposition["boundary"]),
        ("deadline", bridge, six, decomposition["deadline"]),
    ):
        spent, future = bridge_gap(earlier, later)
        assert (spent, future, spent+future) == tuple(map(Fraction, map(receipt.get, ("direct","future","gap"))))
        assert spent + future == later[0] - earlier[0]
        print(label, float((spent+future)*10**6), "turns per million")
    share = (bridge[0]-old[0])/(six[0]-old[0])
    assert share == Fraction(decomposition["share"])
    for record, key in ((old,"oldRate"),(bridge,"tail")):
        rate = sum(record[1][i]*record[6][i] for i in record[1])
        provenance = penalty if key == "oldRate" else decomposition
        assert rate == Fraction(provenance[key])
    assert six[0]+Fraction(23,2) == Fraction(penalty["operations"])
    check_obstructions()
    print("Deferral trace verified on",len(check_trace()),"warm templates")
    print("Exact stationary checks passed for all five controllers. Boundary share",float(share))


if __name__ == "__main__":
    main()
