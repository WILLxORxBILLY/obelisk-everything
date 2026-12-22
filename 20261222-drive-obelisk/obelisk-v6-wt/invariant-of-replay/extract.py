"""Extract the persistent binary distinctions of a finite deterministic machine.

Run python3 extract.py to inspect models.json, or pass a single model file.
The order of [answer, successor] entries in each row follows questions.
All vectors in the report read left to right in their stated order.
"""
import argparse
from itertools import product
import json
from pathlib import Path


def validate(model):
    if not isinstance(model, dict) or not {"questions", "start", "states"} <= model.keys():
        raise ValueError("A machine needs questions, start and states.")
    q, s, rows = model["questions"], model["start"], model["states"]
    if (not isinstance(q, list) or any(not isinstance(x, str) or not x for x in q)
            or len(set(q)) != len(q)):
        raise ValueError("Questions must be distinct nonempty strings.")
    if (not isinstance(rows, dict) or not isinstance(s, str) or s not in rows
            or any(not isinstance(x, str) or not x for x in rows)):
        raise ValueError("Name each state and include the starting state.")
    for x, edges in rows.items():
        if not isinstance(edges, list) or len(edges) != len(q):
            raise ValueError(f"State {x!r} needs exactly one entry per question.")
        for name, entry in zip(q, edges):
            if (not isinstance(entry, list) or len(entry) != 2 or
                    not isinstance(entry[0], int) or entry[0] not in (0, 1)
                    or not isinstance(entry[1], str) or entry[1] not in rows):
                raise ValueError(f"Invalid [bit, successor] at {x!r}, question {name!r}.")


def minimize(rows, start):
    """Partition reachable states by the entire future of adjacent changes."""
    order = [start]
    cls = {start: 0}
    for x in order:
        for _, y in rows[x]:
            if y not in cls:
                order.append(y)
                cls[y] = 0
    # Exactly the final changes on every two-letter continuation ij.
    pair = {x: tuple(a ^ b for a, y in rows[x] for b, _ in rows[y]) for x in order}
    while True:
        ids, next_cls = {}, {}
        for x in order:
            signature = (pair[x], tuple(cls[y] for _, y in rows[x]))
            next_cls[x] = ids.setdefault(signature, len(ids))
        if next_cls == cls:
            break
        cls = next_cls
    blocks = [[] for _ in ids]
    for x in order:
        blocks[cls[x]].append(x)
    moves = [tuple(cls[y] for _, y in rows[block[0]]) for block in blocks]
    return blocks, moves


def kernel(width, rows):
    """Reduced row basis over the two-element field and a basis of its kernel."""
    pivots = {}
    for row in rows:
        for i, p in pivots.items():
            if row >> i & 1:
                row ^= p
        if row:
            i = (row & -row).bit_length() - 1
            for j, p in pivots.items():
                if p >> i & 1:
                    pivots[j] ^= row
            pivots[i] = row
    basis = []
    for i in range(width):
        if i not in pivots:
            basis.append((1 << i) | sum(((p >> i) & 1) << j for j, p in pivots.items()))
    return [pivots[j] for j in sorted(pivots)], basis


def vector(x, n):
    return "".join(str(x >> i & 1) for i in range(n))


def extract(model):
    validate(model)
    q, rows = model["questions"], model["states"]
    blocks, moves = minimize(rows, model["start"])
    # Choose shortest access histories on the observable quotient.
    order, access, parity = [0], {0: []}, {0: 0}
    for x in order:
        for i, y in enumerate(moves[x]):
            if y not in access:
                order.append(y)
                access[y] = access[x] + [q[i]]
                parity[y] = parity[x] ^ (1 << i)
    # A mask is readable precisely when every edge agrees with the
    # two endpoint representatives. These edge equations telescope.
    relations = (parity[x] ^ (1 << i) ^ parity[y]
                 for x in order for i, y in enumerate(moves[x]))
    pivots, masks = kernel(len(q), relations)
    coords = ["".join(str(bin(p & parity[x]).count("1") % 2) for p in masks)
              for x in range(len(blocks))]
    n = len(set(coords))
    return {
        "questions": q,
        "unreachable": sorted(set(rows).difference(y for b in blocks for y in b)),
        "observable_classes": len(blocks),
        "relation_basis": [vector(p, len(q)) for p in pivots],
        "mask_basis": [vector(p, len(q)) for p in masks],
        "persistent_bits": len(masks),
        "persistent_classes": n,
        "replay_everywhere": n == len(blocks),
        "states": [{"id": x, "members": blocks[x], "history": access[x],
                    "coordinates": coords[x], "next": list(moves[x])} for x in order],
    }


def display(name, out):
    print(f"{name}   |   Questions in order   {' '.join(out['questions']) or '∅'}")
    obs, bits, classes = out["observable_classes"], out["persistent_bits"], out["persistent_classes"]
    print(f"  {obs} observable class{'es' if obs != 1 else ''}   "
          f"{bits} independent bit{'s' if bits != 1 else ''}   "
          f"{classes} persistent class{'es' if classes != 1 else ''}")
    print("  Observable replay everywhere   " + ("yes" if out["replay_everywhere"] else "no"))
    print("  Independent flip masks   " + ("  ".join(out["mask_basis"]) or "none"))
    for a in out["states"]:
        print("  %s   %s   via %s" % (a["coordinates"] or "∅",
                                        ", ".join(a["members"]), " ".join(a["history"]) or "ε"))
    if out["unreachable"]:
        print("  Ignored unreachable states   " + ", ".join(out["unreachable"]))
    print()


def independent(model, out):
    """Check by direct finite reachability, without partition refinement or elimination."""
    q, rows, start = model["questions"], model["states"], model["start"]
    n = len(q)
    # Explore every reachable pair (raw state, full question-count parity).
    seen = {(start, 0)}
    todo = list(seen)
    for x, p in todo:
        for i, (_, y) in enumerate(rows[x]):
            item = (y, p ^ (1 << i))
            if item not in seen:
                seen.add(item)
                todo.append(item)
    ids = {x: a["id"] for a in out["states"] for x in a["members"]}
    assert set(ids) == {x for x, _ in seen}

    # The first absolute answers can differ. All subsequent answers must
    # have that same difference along each common continuation.
    def same(x, y):
        pending, visited = [(x, y, None)], set()
        for state in pending:
            if state in visited:
                continue
            visited.add(state)
            x, y, sign = state
            for (a, u), (b, v) in zip(rows[x], rows[y]):
                if sign is not None and sign != a ^ b:
                    return False
                pending.append((u, v, a ^ b))
        return True

    for x, y in product(ids, repeat=2):
        assert same(x, y) == (ids[x] == ids[y])
    # Enumerate every mask and every reachable parity rather than solving equations.
    def read(mask, p):
        return sum(int(a) * (p >> i & 1) for i, a in enumerate(mask)) % 2

    def works(mask):
        values = {}
        for x, p in seen:
            val = read(mask, p)
            if values.setdefault(ids[x], val) != val:
                return False
        return True

    valid = {vector(i, n) for i in range(1 << n) if works(vector(i, n))}
    span = {0}
    for mask in out["mask_basis"]:
        val = sum(int(b) << i for i, b in enumerate(mask))
        span |= {p ^ val for p in span}
    assert {vector(p, n) for p in span} == valid
    assert len(span) == 1 << out["persistent_bits"] == out["persistent_classes"]
    for a in out["states"]:
        x, p = start, 0
        for question in a["history"]:
            i = q.index(question)
            x, p = rows[x][i][1], p ^ (1 << i)
        assert x in a["members"]
        assert a["coordinates"] == "".join(str(read(m, p)) for m in out["mask_basis"])

    # Compare replay directly on all word transformations of reachable states.
    states = tuple(ids)
    transforms, visited = [states], set()
    replay = True
    for t in transforms:
        if t in visited:
            continue
        visited.add(t)
        twice = dict(zip(states, t))
        if any(ids[x] != ids[twice[y]] for x, y in zip(states, t)):
            replay = False
            break
        for i in range(n):
            transforms.append(tuple(rows[x][i][1] for x in t))
    assert replay == out["replay_everywhere"]


def self_test(models):
    if not __debug__:
        raise ValueError("Run the self-test without Python optimization.")
    expected = {"flag": (4, 2, False), "cycle": (3, 1, False),
                "obelisk": (4, 4, True), "fork": (3, 2, False)}
    for name, signature in expected.items():
        out = extract(models[name])
        independent(models[name], out)
        assert tuple(out[k] for k in ("observable_classes", "persistent_classes",
                                     "replay_everywhere")) == signature
    print("Four named models verified by direct enumeration.")
    special = [
        {"questions": [], "start": "a", "states": {"a": [], "b": []}},
        {"questions": ["X"], "start": "a", "states": {"a": [[0, "b"]], "b": [[1, "a"]]}},
    ]
    for m in special:
        result = extract(m)
        independent(m, result)
        assert result["observable_classes"] == 1
    print("Empty menu, unreachable state and complementary answers verified.")
    total = 0
    for size in range(1, 4):
        states = [str(x) for x in range(size)]
        choices = [[a, y] for a in (0, 1) for y in states]
        for entries in product(choices, repeat=2*size):
            rows = {x: list(entries[2*i:2*i+2]) for i, x in enumerate(states)}
            m = {"questions": ["X", "Z"], "start": "0", "states": rows}
            independent(m, extract(m))
            total += 1
    assert total == 46916
    print(f"{total:,} two-question machines with one to three states passed.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", nargs="?", type=Path, help="One JSON model or a map of named models.")
    parser.add_argument("--model", help="Select one model in a named collection.")
    parser.add_argument("--json", action="store_true", help="Report edges, relation basis and coordinates.")
    parser.add_argument("--self-test", action="store_true", help="Validate bundled models and small machines.")
    args = parser.parse_args()
    try:
        bundled = Path(__file__).with_name("models.json")
        if args.self_test:
            self_test(json.loads(bundled.read_text(encoding="utf-8")))
            return
        path = args.file or bundled
        models = json.loads(path.read_text(encoding="utf-8"))
        if not isinstance(models, dict):
            raise ValueError("Expected a JSON object.")
        if "start" in models and "states" in models:
            models = {path.stem: models}
        if args.model is not None:
            if args.model not in models:
                raise ValueError(f"Unknown model {args.model!r}.")
            models = {args.model: models[args.model]}
        if not models:
            raise ValueError("The collection is empty.")
        result = {name: extract(m) for name, m in models.items()}
        if args.json:
            print(json.dumps(result, indent=2, ensure_ascii=False))
        else:
            for name, out in result.items():
                display(name, out)
    except (ValueError, OSError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
