"""Replay archived covers and force using an independent finite-fibre decision rule."""

import argparse
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
import gzip
from hashlib import sha256
from itertools import product
import json
from operator import and_, xor
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

from intake import PINS, ROOT, compressed, dump
from replay import SOURCE, WORK


HEADS = {"covers", "force"}
RULE_VERSION = 1
LITERAL_BANKS = {
    "c3de78483ae3b96a3ead435be41572fa029dcf5e",
    "e26626862dd3506abd8cfa87a3e2ada03a9ea1bb",
    "fab0e6480411bca34ec4ea690fd23c9b7e46d6c5",
}
QUERY_SLICES = {
    "9f9653b399dd6d89929995af4bfd3d1d3d946b18",
    "d4a565fe77fe0d352236396d139c604230d6f623",
}
RECEIPTS = (
    "bank-results.tsv.gz",
    "earlier/bank-results.tsv.gz",
    "retry.tsv.gz",
    "earlier/retry.tsv.gz",
    "advance-native.json", "current/native.json",
)
ROUTES = ("boundaries.json", "earlier/exceptions.json")
PATCHES = (
    (
        '"decoder": decoder,',
        '"decoder": decoder,\n                            "__fibre_inputs": [&r, &q],',
    ),
    (
        '"answers": [ans_i, ans_j],\n                            "supplement_labels": supplement_labels,',
        '"answers": [ans_i, ans_j],\n                            "supplement_labels": supplement_labels,'
        '\n                            "__fibre_inputs": [&r, &q],',
    ),
    (
        "                    fv.to_json(),\n                    LeanProofPayload::ForceChecked {",
        """                    {
                        let mut evidence = fv.to_json();
                        let assertion: Vec<Value> =
                            ev.get(3).map(|value| val_to_json(value, self.env)).into_iter().collect();
                        evidence["__fibre_inputs"] = json!([&w_vec, &q_vec, fibre, assertion]);
                        evidence
                    },
                    LeanProofPayload::ForceChecked {""",
    ),
)


def build(work):
    """Add private operand observations to an isolated copy of the evaluator."""
    rust = work / "w/fundamental/rust"
    stand_in = work / "obelisk-v8/rust/crates/obelisk-core"
    shutil.copytree(SOURCE / "rust", rust, dirs_exist_ok=True, ignore=shutil.ignore_patterns("target"))
    shutil.copytree(ROOT / "canonical/obelisk-core-stand-in", stand_in, dirs_exist_ok=True)
    engine = rust / "src/engine.rs"
    code = engine.read_text(encoding="utf-8")
    for before, after in PATCHES:
        if code.count(before) != 1:
            raise ValueError("The private instrumentation expects the pinned engine source.")
        code = code.replace(before, after)
    engine.write_text(code, encoding="utf-8")
    subprocess.run(["cargo", "build", "--locked", "--offline", "--release", "--jobs", "2"],
                   cwd=rust, check=True)
    return rust / "target/release/obelisk-lang"


def covers(records, targets):
    """Partition by record, keeping the first witness per distinct answer."""
    first = defaultdict(dict)
    for index, (record, answer) in enumerate(zip(records, targets, strict=True)):
        first[record].setdefault(answer, index)
    collisions = [(observations[0], observations[1])
                  for answers in first.values()
                  if len(observations := list(answers.values())) > 1]
    if collisions:
        left, right = min(collisions)
        return False, dict(status="collision", collision=[left, right],
                           shared_record=records[left], answers=[targets[left], targets[right]],
                           supplement_labels=max(map(len, first.values())))
    decoder = [[record, next(iter(answers))] for record, answers in first.items()]
    return True, dict(status="determined", attained_classes=len(decoder), decoder=decoder)


def force(records, targets, record, assertion):
    """Classify the set of values in the selected fibre."""
    observed = defaultdict(list)
    for index, (reading, answer) in enumerate(zip(records, targets, strict=True)):
        if reading == record:
            observed[answer].append(index)
    if len(observed) == 2:
        outcome = "free"
        evidence = dict(status=outcome, least_false=observed[False][0], least_true=observed[True][0])
    elif observed:
        outcome, indices = next(iter(observed.items()))
        evidence = dict(status="forced", value=outcome, least_witness=indices[0])
    else:
        outcome = "infeasible"
        evidence = dict(status=outcome)
    if not assertion:
        return type(outcome) is bool, evidence
    expected, = assertion
    if type(outcome) is bool:
        return type(expected) is int and expected == int(outcome), evidence
    return type(expected) is str and expected == outcome, evidence


def checked(judgment):
    evidence = judgment["evidence"].copy()
    inputs = evidence.pop("__fibre_inputs", None)
    if inputs is None:
        return None, "operand-observation-missing"
    records, targets, *rest = inputs
    if not records or len(records) != len(targets):
        return None, "domain"
    if judgment["head"] == "covers":
        proved, predicted = covers(records, targets)
    else:
        proved, predicted = force(records, targets, *rest)
    predicted_verdict = "proved" if proved else "refuted"
    predicted_satisfaction = proved == (judgment["mode"] == "prove")
    if encoded(predicted) != encoded(evidence):
        return predicted, "evidence"
    if predicted_verdict != judgment["verdict"]:
        return predicted, "verdict"
    if predicted_satisfaction != judgment["satisfied"]:
        return predicted, "polarity"
    return predicted, None


def execute(binary, path, source, large=False):
    path.write_bytes(source)
    mem, cpu, wall = (3221225472, 90, 180) if large else (805306368, 15, 30)
    try:
        with tempfile.TemporaryFile() as receipt:
            result = subprocess.run(
                ["prlimit", f"--as={mem}", f"--cpu={cpu}", "--fsize=100663296",
                 "--core=0", "--", binary, "run", path],
                cwd=path.parent, env={"PATH": os.defpath},
                stdout=receipt, stderr=subprocess.PIPE, timeout=wall,
            )
            receipt.seek(0)
            if result.returncode in (0, 2) and receipt.peek(1):
                payload = json.load(receipt)["payload"]
                if payload["input"]["source_sha256"] != sha256(source).hexdigest():
                    return "source-digest", None
                parsed = payload["result"]
                if parsed["all_satisfied"] != (result.returncode == 0):
                    return "process-polarity", None
                return "agree" if result.returncode == 0 else "disagree", parsed
    except subprocess.TimeoutExpired:
        return "timeout", None
    except (ValueError, KeyError):
        return "invalid-receipt", None
    return "resource-interruption" if result.returncode < 0 else "refused", None


REVERSAL = re.compile(rb"(?m)^(\s*)(prove|refute)\b")
FIXTURE = b"""model Fibres { case 7 }
read records = [0,1,1,0,2,0,1]
read conflict = [0,1,0,1,2,2,1]
read target = [0,1,1,0,0,1,1]
prove covers(records,records)
refute covers(records,conflict)
prove force(records,1,target,1)
prove force(records,2,target,0)
prove force(records,0,target,"free")
prove force(records,6,target,"infeasible")
refute force(records,0,target)
refute force(records,6,target)
prove force(records,1,target)
refute force(records,2,target,1)
"""


def flip(source):
    return REVERSAL.subn(lambda m: m[1] + (b"refute" if m[2] == b"prove" else b"prove"), source)


def finite_controls():
    """Test the grouping algorithm against pair enumeration on small banks."""
    checks = Counter()
    for width in range(1, 5):
        vectors = list(product(range(3), repeat=width))
        for record in vectors:
            for target in vectors:
                pairs = [(i, j) for i in range(width) for j in range(i + 1, width)
                         if record[i] == record[j] and target[i] != target[j]]
                decision, witness = covers(record, target)
                if decision != (not pairs):
                    raise ValueError("Small-bank coverage control disagreed.")
                if pairs:
                    labels = max(len({target[j] for j in range(width) if record[j] == value})
                                 for value in record)
                    if witness["collision"] != list(pairs[0]) or witness["supplement_labels"] != labels:
                        raise ValueError("Small-bank collision control disagreed.")
                elif any(dict(witness["decoder"])[value] != target[i]
                         for i, value in enumerate(record)):
                    raise ValueError("Small-bank decoder control disagreed.")
                checks["covers"] += 1
            for target in product((False, True), repeat=width):
                for reading in range(4):
                    outcomes = {target[i] for i, value in enumerate(record) if value == reading}
                    if len(outcomes) == 1:
                        status, hinge = "forced", int(next(iter(outcomes)))
                    else:
                        status = hinge = "free" if outcomes else "infeasible"
                    for assertion in ([], [0], [1], ["free"], ["infeasible"], ["bad"]):
                        decision, witness = force(record, target, reading, assertion)
                        expected = assertion[0] == hinge if assertion else status == "forced"
                        if witness["status"] != status or decision != expected:
                            raise ValueError("Small-bank force control disagreed.")
                        checks["force"] += 1
    return dict(checks)


def controls(binary, original, work):
    reversed_source, requests = flip(FIXTURE)
    with tempfile.TemporaryDirectory(dir=work) as directory:
        path = Path(directory) / "controls.obl"
        for expected, source in [("agree", FIXTURE), ("disagree", reversed_source)]:
            baseline, base = execute(original, path, source)
            disposition, data = execute(binary, path, source)
            if disposition != expected or baseline != expected:
                raise ValueError(f"Control {expected} refused by the interpreter.")
            judgments = data["judgments"]
            if len(judgments) != requests:
                raise ValueError("Fixture request count changed.")
            for row in judgments:
                predicted, error = checked(row)
                if error:
                    raise ValueError(f"Control {expected} disagreed at request {row['index']}: {error}")
                del row["evidence"]["__fibre_inputs"]
                if row["evidence"] != predicted:
                    raise ValueError("Predicted control evidence changed.")
            if data != base:
                raise ValueError("Instrumentation changed ordinary runtime results.")
        known = base["judgments"][1]["evidence"]
        if known["collision"] != [0, 3] or known["supplement_labels"] != 3:
            raise ValueError("Collision control requires the lexicographically first pair and three labels.")
    return dict(positive=requests, inverted=requests, small_banks=finite_controls())


def encoded(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"))


def fingerprint(row):
    return sha256(encoded(row).encode()).hexdigest()


def literal_bank(source):
    """Resolve the restricted syntax of two archived literal-vector banks."""
    model, body = source.decode("utf-8").split("}", 1)
    count = re.search(r"\bcase\s+(\d+)", model)
    if count:
        cases = int(count[1])
    else:
        named = re.search(r"\bcase\s+\[([\w,\s]+)\]", model)[1]
        names = [name.strip() for name in named.split(",")]
        if len(set(names)) != len(names) or not all(names):
            raise ValueError("Invalid named cases.")
        cases = len(names)
    vectors = {}
    packed = {}
    judgments = []
    for raw in body.splitlines():
        line = raw.strip()
        if not line or line.startswith(("#", "//")):
            continue
        read = re.fullmatch(r"read (\w+) = (.+)", line)
        if read:
            name, expression = read.groups()
            if expression.startswith("["):
                value = json.loads(expression)
            else:
                left, right = re.fullmatch(r"other\((\w+),(\w+)\)", expression).groups()
                value = [xor(a, b) for a, b in zip(vectors[left], vectors[right], strict=True)]
            if len(value) != cases or name in vectors or any(type(v) is not int or v < 0 for v in value):
                raise ValueError("Invalid literal Case vector.")
            vectors[name] = value
            continue
        request = re.fullmatch(r'(prove|refute) (covers|force)\((.*)\)', line)
        mode, head, arguments = request.groups()
        if head == "covers":
            record, target = re.fullmatch(r"(\[[\w, ]+\]|\w+),\s*(\w+)", arguments).groups()
            if record.startswith("["):
                if record not in packed:
                    columns = [vectors[name.strip()] for name in record[1:-1].split(",")]
                    groups = {}
                    packed[record] = [groups.setdefault(row, len(groups))
                                      for row in zip(*columns, strict=True)]
                reading = packed[record]
            else:
                reading = vectors[record]
            decision, evidence = covers(reading, vectors[target])
        else:
            key, record, target, *rest = [term.strip() for term in arguments.split(",")]
            answers = vectors[target]
            if not set(answers) <= {0, 1}:
                raise ValueError("Force target must be Boolean.")
            decision, evidence = force(vectors[key], list(map(bool, answers)), int(record),
                                       [json.loads(value) for value in rest])
        verdict = "proved" if decision else "refuted"
        judgments.append((head, mode, verdict, int(decision == (mode == "prove")), evidence))
    return judgments


def inputs(registry):
    for filename in RECEIPTS:
        path = registry / filename
        if filename.endswith(".json"):
            for oid, row in sorted(json.loads(path.read_bytes()).items()):
                yield "advances", oid, "0", row["status"], row["controls"], row["judgments"], bool(
                    row.get("resource_class"))
        else:
            population = filename.removesuffix(".tsv.gz").replace("bank-results", "bulk")
            population = population.replace("earlier/bulk", "earlier")
            retries = "retry" in population
            with gzip.open(path, "rt", encoding="utf-8") as rows:
                for line in rows:
                    oid, a, b, raw = line.rstrip("\n").split("\t", 3)
                    block, status, inversions = (a, b, 0) if retries else ("0", a, int(b))
                    yield population, oid, block, status, inversions, json.loads(raw), retries


def audit_row(item, data, binary, work):
    population, oid, block, archived, inversions, expected, large = item
    target_count = Counter(head for head, *_ in expected if head in HEADS)
    summary = dict(archived_targets=dict(target_count), expected=fingerprint(item),
                   counts={}, problems=[])
    if not target_count:
        if expected or archived == "agree":
            return summary | {"disposition": "outside-scope"}
        if population in ("bulk", "earlier") and data is not None:
            summary["candidate_markers"] = dict(Counter(TARGETS.findall(data.decode("utf-8", "replace"))))
        return summary | {"disposition": "archived-rejection"}
    if data is None:
        return summary | {"disposition": "missing-blob"}
    if block != "0":
        blocks = re.split(rb"(?m)(?=^model )", data)[1:]
        number = int(block)
        if len(blocks) < number:
            return summary | {"disposition": "missing-model-block"}
        data = blocks[number - 1]
    if oid in LITERAL_BANKS:
        try:
            decisions = literal_bank(data)
        except (ValueError, TypeError, AttributeError, KeyError):
            decisions = []
        if [list(row[:4]) for row in decisions] == expected:
            counts = Counter()
            for head, mode, _, satisfied, evidence in decisions:
                counts[f"{head}:{evidence['status']}"] += 1
                counts[f"{head}:{mode}"] += 1
                counts["satisfied" if satisfied else "unsatisfied"] += 1
            if inversions == len(expected):
                counts["archived_joint_reversals"] = len(decisions)
            return summary | {"disposition": "verified-literal", "counts": dict(counts)}
    retained = list(range(len(expected)))
    sliced = oid in QUERY_SLICES
    if sliced:
        # All definitions are evaluated before the verdict requests. The
        # omitted synthesis goals are separate from the fibre questions.
        clauses = re.compile(rb"(?m)^[ \t]*(?:prove|refute)[ \t]+(\w+)\b[^\r\n]*(?:\r?\n|$)")
        if [match[1].decode() for match in clauses.finditer(data)] != [entry[0] for entry in expected]:
            return summary | {"disposition": "slice-alignment-disagreement"}
        data = clauses.sub(lambda match: match[0] if match[1].decode() in HEADS else b"", data)
        retained = [index for index in retained if expected[index][0] in HEADS]
    with tempfile.TemporaryDirectory(dir=work) as directory:
        path = Path(directory) / "bank.obl"
        outcome, report = execute(binary, path, data, large)
        if report is None and not large and outcome in {"timeout", "resource-interruption", "refused"}:
            outcome, report = execute(binary, path, data, large=True)
    if report is None:
        return summary | {"disposition": outcome}
    judgments = report["judgments"]
    actual = [[r["head"], r["mode"], r["verdict"], int(r["satisfied"])] for r in judgments]
    kept = [expected[index] for index in retained]
    wanted = "agree" if all(row[3] for row in kept) else "disagree"
    if outcome != wanted or actual != kept or (not sliced and wanted != archived):
        return summary | {"disposition": "archive-disagreement"}
    counts, problems = check_judgments(judgments)
    if sliced:
        problems = [[retained[index], issue] for index, issue in problems]
    verified = sum(counts[key] for key in ("satisfied", "unsatisfied"))
    if inversions == len(expected):
        counts["archived_joint_reversals"] = verified
    state = "verified-query-slice" if sliced else "verified"
    return summary | {"disposition": "independent-disagreement" if problems else state,
                      "counts": dict(counts), "problems": problems}


def check_judgments(judgments):
    counts = Counter()
    problems = []
    for index, row in enumerate(judgments):
        if row["head"] not in HEADS:
            continue
        predicted, error = checked(row)
        if error or row["index"] != index:
            problems.append([index, error or "receipt-index"])
        else:
            head, mode = row["head"], row["mode"]
            counts[f"{head}:{predicted['status']}"] += 1
            counts[f"{head}:{mode}"] += 1
            counts["satisfied" if row["satisfied"] else "unsatisfied"] += 1
    return counts, problems


def fetch_blob(process, oid):
    process.stdin.write(f"{oid}\n".encode())
    process.stdin.flush()
    line = process.stdout.readline().split()
    if line == [oid.encode(), b"missing"]:
        return None
    if len(line) != 3 or line[:2] != [oid.encode(), b"blob"]:
        raise ValueError(f"Invalid Git response for {oid}")
    data = process.stdout.read(int(line[2]))
    if len(data) != int(line[2]) or process.stdout.read(1) != b"\n":
        raise ValueError(f"Incomplete Git response for {oid}")
    return data


def sweep(items, binary, work, jobs, cache):
    """Keep at most two tasks in flight so receipts and source bytes stay bounded."""
    with subprocess.Popen(
        ["git", "--no-lazy-fetch", "cat-file", "--batch"],
        cwd=ROOT, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
    ) as reader, ThreadPoolExecutor(max_workers=jobs) as workers:
        pending = []
        for item in items:
            cached = cache.get(tuple(item[:3]))
            if cached and cached["expected"] == fingerprint(item):
                pending.append((item, None, cached))
            else:
                archived_has_target = any(row[0] in HEADS for row in item[5])
                rejected = item[0] in ("bulk", "earlier") and item[3] not in ("agree", "disagree")
                data = fetch_blob(reader, item[1]) if archived_has_target or rejected else None
                pending.append((item, workers.submit(audit_row, item, data, binary, work), None))
            if len(pending) >= 4 * jobs:
                front, future, saved = pending.pop(0)
                yield front, future.result() if future else saved
        for front, future, saved in pending:
            yield front, future.result() if future else saved
        reader.stdin.close()
        if reader.wait() != 0:
            raise ValueError("Git blob reader failed.")


TARGETS = re.compile(r"(?m)^[ \t]*(?:prove|refute)[ \t]+(covers|force)\b")


def reduced_controller(source):
    """Calculate the two source columns in the pinned Boolean circuit."""
    lines = source.splitlines()
    ask = "refute covers(r0,r2542)"
    if lines[-1] != ask or not lines[-2].startswith("outcome = ["):
        raise ValueError("Controller question changed.")
    values = {}
    for index, line in enumerate(lines[4:-2]):
        match = re.fullmatch(r"read (r\d+) = (.+)", line)
        if not match or match[1] != f"r{index}":
            raise ValueError("Unsupported controller circuit.")
        name, expr = match.groups()
        if expr.startswith("["):
            vector = json.loads(expr)
            if len(vector) != 8192 or not set(vector) <= {0, 1}:
                raise ValueError("Unsupported controller inputs.")
            values[name] = int("".join(map(str, vector)), 2)
        else:
            operation = re.fullmatch(r"(other|change)\((r\d+),(r\d+)\)", expr)
            if not operation:
                raise ValueError("Unsupported controller gate.")
            gate, first, second = operation.groups()
            values[name] = (xor if gate == "other" else and_)(values[first], values[second])
    if len(values) != 2823:
        raise ValueError("Controller declaration count changed.")
    reads = [f"read {name} = {list(map(int, format(values[name], '08192b')))}"
             for name in ("r0", "r2542")]
    return "\n".join([*lines[:4], *reads, ask]) + "\n"


def adapter(route, oid, source):
    if route == "model-binding" or oid.startswith("a28984c217"):
        header, body = source.split("}", 1)
        return [header + "}" + re.sub(r"\bmodel\b", "modelFlag", body)]
    if route == "controller":
        return [reduced_controller(source)]
    if route.startswith("advance-"):
        from compat import lower

        if oid.startswith("91261f2d51"):
            # These transition tables are used only by the archived reuse and
            # compile requests. Preserve all reads and the two fibre goals.
            lines = [line for line in source.splitlines()
                     if not line.startswith(("do_p = ", "do_q = ", "prove reuse(", "prove compile("))]
            return ["\n".join(lines) + "\n"]
        sections = re.split(r"(?m)(?=^model )", source)
        multiple = len(sections) > 2
        parts = sections[1:] if multiple else [source]
        models = []
        for part in parts:
            if not TARGETS.search(part):
                continue
            lines = list(map(lower, part.splitlines()))
            text = "\n".join(lines) + "\n"
            if multiple or text != part.rstrip("\n") + "\n":
                models.append(text)
        return models
    if route == "compat":
        from compat import lower

        models = []
        for part in re.split(r"(?m)(?=^model )", source)[1:]:
            if not TARGETS.search(part):
                continue
            lines = part.splitlines()
            if part.startswith("model Weighted "):
                # This model's parity requests are covered by compat.py.
                lines = [line for line in lines if not re.fullmatch(
                    r"(?:prove|refute) cancel\(\[[\w,]+\],all_?indices\)", line)]
            models.append("\n".join(map(lower, lines)) + "\n")
        return models
    from dialects import adapt

    models = adapt(oid[:9], source)
    if route == "sparse":
        from sparse import center

        # Keep the original fibre questions. The replacement checks generated by
        # center() concern four derive requests outside that original population.
        models = [center(model) for model in models]
    return models


def adapted_request_counts(rows):
    return Counter(row["head"] for row in rows if row["head"] in HEADS)


def adaptations(registry, binary, work):
    from intake import git

    bulk = json.loads((registry / ROUTES[0]).read_bytes())["files"]
    old = json.loads((registry / ROUTES[1]).read_bytes())
    routes = {oid: kind for oid, kind in bulk.items()
              if kind in {"compat", "dialects", "sparse", "controller"}}
    routes.update({oid: "model-binding" for oid, item in old.items()
                   if "renamed_model_binding" in item})
    supplemental = json.loads((registry / "advance-native.json").read_bytes())
    supplemental.update(json.loads((registry / "current/native.json").read_bytes()))
    routes.update({oid: f"advance-{item['status']}" for oid, item in supplemental.items()
                   if item["status"] in {"multiple-models", "type"} and not item["judgments"]
                   and oid not in routes})
    with tempfile.TemporaryDirectory(dir=work) as directory:
        path = Path(directory) / "adapted.obl"
        for oid, route in sorted(routes.items()):
            try:
                raw = git("--no-lazy-fetch", "cat-file", "blob", oid).decode("utf-8")
            except subprocess.CalledProcessError:
                summary = dict(archived_targets={}, counts={}, problems=[])
                yield ["adapted", oid, "0", route, "missing-blob", encoded(summary)]
                continue
            candidate_counts = Counter(TARGETS.findall(raw))
            summary = dict(archived_targets={}, candidate_markers=dict(candidate_counts),
                           counts={}, problems=[])
            if not candidate_counts:
                yield ["adapted", oid, "0", route, "outside-scope", encoded(summary)]
                continue
            counts = Counter()
            translated_targets = Counter()
            problems = []
            try:
                programs = adapter(route, oid, raw)
            except (ValueError, KeyError, SystemExit):
                summary["problems"].append([0, "adapter-rejected-source"])
                yield ["adapted", oid, "0", route, "adaptation-disagreement", encoded(summary)]
                continue
            for number, text in enumerate(programs, 1):
                source = text.encode()
                disposition, report = execute(binary, path, source, large=True)
                inverted, _ = flip(source)
                control, reversal = execute(binary, path, inverted, large=True)
                if disposition != "agree" or control != "disagree":
                    problems.append([number, "translation-or-control-refused"])
                    continue
                rows = report["judgments"]
                other = reversal["judgments"]
                if len(rows) != len(other) or any(
                    a["head"] != b["head"] or a["mode"] == b["mode"] or
                    a["verdict"] != b["verdict"] or a["evidence"] != b["evidence"] or
                    not a["satisfied"] or b["satisfied"]
                    for a, b in zip(rows, other, strict=True)
                ):
                    problems.append([number, "translation-control-disagreement"])
                    continue
                checked_counts, errors = check_judgments(rows)
                translated_targets.update(adapted_request_counts(rows))
                counts.update(checked_counts)
                problems.extend([number, index, error] for index, error in errors)
            introduced = translated_targets - candidate_counts
            if route == "sparse":
                extra = {"force": 4}
            else:
                extra = {}
            if candidate_counts - translated_targets or dict(introduced) != extra:
                problems.append([0, "target-count-changed"])
            print(f"Adaptation {oid[:9]} {route}: {dict(translated_targets)}", flush=True)
            summary.update(counts=dict(counts), problems=problems,
                           translated_targets=dict(translated_targets), generated_checks=dict(introduced))
            state = "adaptation-disagreement" if problems else "verified-translation"
            yield ["adapted", oid, "0", route, state, encoded(summary)]


def inventory(registry):
    return {name: sha256((registry / name).read_bytes()).hexdigest() for name in (*RECEIPTS, *ROUTES)}


def verifier_pins():
    return dict(
        engine_source_sha256=sha256((SOURCE / "rust/src/engine.rs").read_bytes()).hexdigest(),
        instrumentation_sha256=fingerprint(PATCHES),
    )


def load_cache(directory):
    if directory is None:
        return {}
    meta = json.loads((directory / "fibres.json").read_bytes())
    table = directory / "fibres.tsv.gz"
    if any(meta.get(key) != value for key, value in verifier_pins().items()):
        raise ValueError("Reuse requires the same pinned instrumentation.")
    if meta.get("rule_version", 1) != RULE_VERSION:
        raise ValueError("Reuse requires the same independent decision rules.")
    if sha256(table.read_bytes()).hexdigest() != meta["sha256"]:
        raise ValueError("Reuse ledger digest did not match.")
    saved = {}
    with gzip.open(table, "rt", encoding="utf-8") as rows:
        for line in rows:
            population, oid, block, _, status, raw = line.rstrip("\n").split("\t", 5)
            if population != "adapted" and status in {"verified", "verified-literal", "verified-query-slice", "outside-scope"}:
                record = json.loads(raw)
                key = population, oid, block
                if key in saved or record["disposition"] != status:
                    raise ValueError("Reuse ledger rows must be unique and consistently labeled.")
                saved[key] = record
    return saved


def audit(registry, output, work, binary, jobs, cache=None):
    original = WORK / "w/fundamental/rust/target/release/obelisk-lang"
    fixture = controls(binary, original, work)
    inventory_before = inventory(registry)
    results = defaultdict(lambda: {"files": Counter(), "archived_targets": Counter(), "verified": Counter()})

    def records():
        for index, (item, summary) in enumerate(sweep(inputs(registry), binary, work, jobs, cache or {}), 1):
            population, oid, block, archived, *_ = item
            stats = results[population]
            stats["files"][summary["disposition"]] += 1
            stats["archived_targets"].update(summary["archived_targets"])
            stats["verified"].update(summary["counts"])
            if "candidate_markers" in summary:
                stats.setdefault("candidate_markers", Counter()).update(summary["candidate_markers"])
            if index % 500 == 0:
                print(f"{index} archived rows accounted for", flush=True)
            yield [population, oid, block, archived, summary["disposition"], encoded(summary)]
        for row in adaptations(registry, binary, work):
            stats = results["adapted"]
            summary = json.loads(row[-1])
            stats["files"][row[4]] += 1
            for key in ("candidate_markers", "translated_targets", "generated_checks"):
                stats.setdefault(key, Counter()).update(summary.get(key, {}))
            stats["verified"].update(summary["counts"])
            yield row

    with tempfile.TemporaryDirectory(dir=output) as directory:
        staging = Path(directory)
        sha = compressed(staging / "fibres.tsv.gz", records())
        report = dict(
            scope="Finite covers and force semantics on operands observed inside the pinned evaluator.",
            inputs=inventory_before,
            **verifier_pins(),
            controls=fixture,
            rule_version=RULE_VERSION,
            sha256=sha,
            populations=results,
        )
        if inventory(registry) != inventory_before:
            resume = work / "superseded"
            resume.mkdir(mode=0o700, exist_ok=True)
            dump(resume / "fibres.json", report | {"disposition": "private resume from superseded inputs"})
            shutil.copyfile(staging / "fibres.tsv.gz", resume / "fibres.tsv.gz")
            raise ValueError(f"Input ledgers changed. Resume with --reuse {resume}.")
        dump(staging / "fibres.json", report)
        (staging / "fibres.tsv.gz").replace(output / "fibres.tsv.gz")
        (staging / "fibres.json").replace(output / "fibres.json")
        print(json.dumps(report, indent=2, sort_keys=True), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--registry", type=Path, default=PINS)
    parser.add_argument("--output", type=Path, default=PINS)
    parser.add_argument("--work", type=Path, default=WORK / "fibres")
    parser.add_argument("--reuse", type=Path, help="reuse matching successful rows from an earlier fibre ledger")
    parser.add_argument("--jobs", type=int, choices=(1, 2), default=2)
    args = parser.parse_args()
    work = args.work.resolve()
    work.mkdir(mode=0o700, parents=True, exist_ok=True)
    audit(args.registry.resolve(), args.output.resolve(), work, build(work), args.jobs, load_cache(args.reuse))


if __name__ == "__main__":
    main()
