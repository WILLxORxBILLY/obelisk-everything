"""Replay source-level conformance examples and finite entropy controls."""
import argparse
from fractions import Fraction
from itertools import combinations, product
import json
from math import comb, log, log1p, log2, sqrt
from pathlib import Path
import re
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[2]
FUNDAMENTAL = ROOT / "20261222-repo-obelisk-obl-foundations/fundamental-9d56c052"

PROGRAMS = {
    "coverage": """\
model Foundation { case [a,b,c,d,e,f,g,h] }
read x = [1,0,1,0,1,1,1,0]
read y = [1,1,0,0,1,1,1,1]
read q = [1,0,0,0,1,1,1,0]
prove force([x,y],0,q,1)
prove force([x,y],3,q,0)
prove force([x,y],9,q,"infeasible")
refute force([x,y],9,q)
read frozen = [1,0,1,0,0,0,1,1]
read answer = [2,3,0,3,1,2,2,1]
refute covers(frozen,answer)
read unit = [1,1,1,1,1,1,1,1]
read pooled = [0,0,0,0,1,1,1,1]
read target = [0,0,1,1,1,0,1,0]
prove force(pooled,0,target,"free")
""",
    "witness": """\
model Witness {
  port [A = [1,0], B = [0,1], C = [1,1], D = [1,2]]
  compare([[A,B]])
}
line ab = line(A,B)
line ba = line(B,A)
line bc = line(B,C)
line cd = line(C,D)
prove witness(cd,ab,ba)
refute witness(cd,ab,bc)
""",
    "parallel": """\
model Parallel {
  port [A = [1,0], B = [0,1], C = [1,1], D = [2,0]]
  compare([[A,B]])
}
line ab = line(A,B)
line bd = line(B,D)
refute compose(ab,bd)
""",
    "parallel_apply": """\
model Parallel {
  port [A = [1,0], B = [0,1], C = [1,1], D = [2,0]]
  compare([[A,B]])
}
line ab = line(A,B)
line bd = line(B,D)
case selected = [ab]
read v = [0]
prove reuse(selected,v,[compose(bd)])
""",
    "eager": """\
model Eager { case [a] }
w = branch(bit(0),read([bit(1)],1),bit(1))
""",
    "prefix": """\
model Foundation { case [a] }
rules = [[0,0,1,2],[1,1,1,2],[1,2,2,2],[2,1,2,2],[2,2,1,2]]
prove decide(3,[0,1,0],rules,[2,1],[["",1],["00",1]])
refute decide(3,[0,1,0],rules,[2,1],[["",1],["00",1],["1",1]])
prove perp_inf(3,[0,1,0],rules,[2,1],[["0","1"]],1)
refute perp_inf(3,[0,1,0],rules,[2,1],[["0","1"],["0","1"]],1)
""",
    "phase": """\
model Foundation { case [a,b,c,d] }
a0 = word("X")
a1 = word("iX")
a2 = word("-X")
a3 = word("-iX")
i0 = word("iI")
case phases = [a0,a1,a2,a3]
read s = [enact(a0,"sign"),enact(a1,"sign"),enact(a2,"sign"),enact(a3,"sign")]
read t = [enact(enact(a0,i0),"sign"),enact(enact(a1,i0),"sign"),enact(enact(a2,i0),"sign"),enact(enact(a3,i0),"sign")]
refute covers(s,t)
prove compile(phases,s,[enact(i0)],4)
refute reuse(phases,s,[enact(i0)])
prove reuse(phases,[s,t],[enact(i0)])
prove reversible(phases,[s,t],s,[enact(i0)])
""",
}


def run_native(binary):
    result = subprocess.run([binary, "dict"], capture_output=True, check=True)
    entries = json.loads(result.stdout)["payload"]["result"]["entries"]
    tokens = [entry["token"] for entry in entries]
    markdown = (FUNDAMENTAL / "DICTIONARY.md").read_text()
    lean = (FUNDAMENTAL / "lean/ForceDictionary.lean").read_text()
    table = re.findall(r"^\| \*\*\d+\*\* \| `(\w+)`", markdown, re.MULTILINE)
    definition = lean.split("def token : DictWord → String")[1].split("def intrinsicChangeCost")[0]
    formal = re.findall(r'=> "(\w+)"', definition)
    assert tokens == table == formal
    assert len(tokens) == 32 and len(set(tokens)) == 32
    assert {row["token"]: row["paid_change_cost"] for row in entries if row["paid_change_cost"]} == {
        "change": 1, "branch": 1, "compose": 1
    }
    errors = {
        "parallel_apply": "CaseDomain not closed under enabled compose",
        "eager": "read index 1 out of bounds",
    }
    judgments = {}
    with tempfile.TemporaryDirectory() as folder:
        for name, source in PROGRAMS.items():
            file = Path(folder) / f"{name}.obl"
            file.write_text(source)
            completed = subprocess.run([binary, "run", file], capture_output=True, text=True,
                                       timeout=30)
            if name in errors:
                assert not completed.stdout and errors[name] in completed.stderr, completed
                continue
            assert completed.returncode == 0 and not completed.stderr, completed
            report = json.loads(completed.stdout)["payload"]["result"]
            assert report["all_satisfied"]
            assert all(row["satisfied"] for row in report["judgments"])
            judgments[name] = [row["evidence"] for row in report["judgments"]]
    coverage = judgments["coverage"]
    assert coverage[0]["__fibre_inputs"][0] == [0,1,2,3,0,0,0,1]
    assert [row["status"] for row in coverage] == [
        "forced", "forced", "infeasible", "infeasible", "collision", "free"
    ]
    assert coverage[4]["collision"] == [0,2] and coverage[4]["supplement_labels"] == 3
    assert [coverage[5][key] for key in ("least_false", "least_true")] == [0,2]
    assert judgments["witness"] == [
        {"omega": "0", "sq": "0", "on_shared_port": True},
        {"omega": "-8", "sq": "64", "on_shared_port": False},
    ]
    assert judgments["parallel"][0]["status"] == "borel_one_end_collapse"
    assert [row["all_pass"] for row in judgments["prefix"][:2]] == [True, False]
    assert [row["eventual_blind"] for row in judgments["prefix"][2:]] == [True, False]
    phase = judgments["phase"]
    assert phase[0]["__fibre_inputs"] == [[0,0,1,1],[0,1,1,0]]
    assert phase[1]["class_of"] == [0,1,2,3] and phase[1]["is_reversible"]
    assert phase[2]["reason"] == "successor_divergence"
    assert phase[3]["status"] == "reusable"
    assert phase[4]["status"] == "bijective_two_sided_congruence"
    issued = sum(map(len, judgments.values()))
    print(f"PASS 32 tokens in three dictionary forms, {issued} native judgments, {len(errors)} errors reproduced")



def run_cylinder(binary):
    # These archived inputs contain definitions only. Verify the actual
    # returned columns instead of treating the empty judgment lists as proof.
    source = ("243185caaf5a09a96cb0eba3c5782907bdcf5c40:"
              "20261222-repo-obelisk-research-20261220/sources/worktree/entropy-29199/")

    def packed(columns, prefix, width):
        fields = [columns[f"{prefix}{i}"] for i in range(width)]
        return [sum(bit << i for i, bit in enumerate(row))
                for row in zip(*fields, strict=True)]

    with tempfile.TemporaryDirectory() as folder:
        def native_values(name):
            path = Path(folder) / (name + ".obl")
            saved = subprocess.run(["git", "-C", ROOT, "show", source + path.name],
                                   capture_output=True, check=True, timeout=60)
            path.write_bytes(saved.stdout)
            executed = subprocess.run([binary, "run", path], capture_output=True,
                                      check=True, timeout=60)
            result = json.loads(executed.stdout)["payload"]["result"]
            assert not result["judgments"]
            assert result["values"]
            return result["values"]

        encoded = packed(native_values("Renewed"), "kept", 5)
        assert len(encoded) == 32 and set(encoded) == set(range(26))
        assert [num for num in range(26)
                if encoded.count(num) != 1] == [1,2,3,5,6,8]

        pair = native_values("Pair26")
        ranks = dict(zip(zip(packed(pair, "first", 5), packed(pair, "second", 5), strict=True),
                         packed(pair, "rank", 9), strict=True))
        assert set(ranks) == set(product(range(26), repeat=2))
        assert set(ranks.values()) == set(range(351))
        assert all(rank == ranks[b,a] for (a,b), rank in ranks.items())
        assert len({ranks[a,b] for a in range(26) for b in range(a,26)}) == 351

        seen = set()
        for rank_start in range(0,351,32):
            bank = native_values(f"Admit{rank_start}")
            ranks = packed(bank, "rank", 9)
            tickets = packed(bank, "ticket", 9)
            assert len(ranks) == (min(rank_start+32,351) - rank_start)*351
            for rank,ticket,opened in zip(ranks, tickets, bank["opened"], strict=True):
                assert rank_start <= rank < min(rank_start+32,351) and ticket < 351
                assert (rank,ticket) not in seen
                seen.add((rank,ticket))
                assert opened == int(ticket <= rank)
        assert len(seen) == 351**2
    print("PASS 32 source rows, 676 ordered pairs, 123201 rank and ticket comparisons")

def entropy(bias):
    positive = (1 + float(bias)) / 2
    if positive == 0 or positive == 1:
        return 0.0
    return -positive * log2(positive) - (1 - positive) * log2(1 - positive)


def minimal_distribution(mean, second):
    """Extremal bias law for given nonnegative mean and second moment."""
    if mean <= second:
        return [(-1, (second - mean)/2), (0, 1-second), (1, (second + mean)/2)]
    low = (mean - second) / (1 - mean)
    mass = (1 - mean) / (1 - low)
    return [(low, mass), (1, 1 - mass)]


def run_entropy():
    possible = [Fraction(i, 5) for i in range(-5, 6)]
    mixture_checks = 0
    for left, right, numerator in product(possible, possible, range(11)):
        p = Fraction(numerator, 10)
        mean = abs(p*left + (1-p)*right)
        second = p*left*left + (1-p)*right*right
        extremal = minimal_distribution(mean, second)
        assert all(w >= 0 for _, w in extremal)
        assert sum(w for _, w in extremal) == 1
        assert sum(w*x for x, w in extremal) == mean
        assert sum(w*x*x for x, w in extremal) == second
        lower = sum(w*entropy(x) for x, w in extremal)
        observed = p*entropy(left) + (1-p)*entropy(right)
        upper = entropy(sqrt(second))
        assert lower - 1e-13 <= observed <= upper + 1e-13
        mixture_checks += 1

    for i in range(1, 100):
        a = i / 100
        slope = (log1p(-a) - log1p(a)) / (2 * log(2))
        quadratic = log2((1 + a)/2) / (1 - a)**2
        for j in range(-100, 101):
            x = j / 100
            minorant = entropy(a) + slope*(x-a) + quadratic*(x-a)**2
            assert minorant <= entropy(x) + 1e-12

    def packed_partitions(n, a):
        return len({
            min(mask, ((1 << n) - 1) ^ mask)
            for subset in combinations(range(n), a)
            for mask in [sum(1 << i for i in subset)]
        })

    assert packed_partitions(10, 5) == comb(10,5)//2 == 126
    assert packed_partitions(10, 4) == comb(10,4) == 210
    assert [(n-1).bit_length() for n in (126,210)] == [7,8]
    print(f"PASS {mixture_checks} exact moment controls, 19899 minorant samples, fixed-code count 126 vs 210")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--binary", type=Path, help="path to the pinned Fundamental obelisk-lang")
    parser.add_argument("--cylinder", action="store_true", help="replay the fourteen historical channel encoders")
    args = parser.parse_args()
    if args.cylinder and not args.binary:
        parser.error("--cylinder requires --binary")
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    run_entropy()
    if args.binary:
        binary = args.binary.resolve()
        run_native(binary)
        if args.cylinder:
            run_cylinder(binary)


if __name__ == "__main__":
    main()
