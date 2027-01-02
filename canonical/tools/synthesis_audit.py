"""Verify synthesis and continuation evidence from the checked native AST."""

import argparse
from collections import Counter
import gzip
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess as sp
import sys
import tempfile

from intake import PINS, ROOT, compressed, dump, git
from replay import RUST, SOURCE

HEADS = re.compile(rb"\b(?:derive|compile|reuse|reversible)\b(?:\s|(?:\#|//)[^\n]*|/\*(?s:.*?)\*/)*\(")
TARGETS = {"derive", "compile", "reuse", "reversible"}
OID = re.compile(r"[0-9a-f]{40}\Z")
ARCHIVES = (
    "bank-results.tsv.gz", "earlier/bank-results.tsv.gz", "advance-native.json", "current/native.json",
    "retry.tsv.gz", "earlier/retry.tsv.gz",
)
SHIM = r"""
use obelisk_fundamental::ast::{DictWord::*, JudgmentDecl, JudgmentMode, TermNode};
use obelisk_fundamental::compile_and_check;
use obelisk_fundamental::engine::{execute_program, LeanProofPayload::*, JudgmentOutcome};
use serde_json::{json, Value};
use std::io::{self, Read};

fn reuse_input(j: &JudgmentOutcome) -> Value {
    match &j.lean_payload {
        ReuseProved { transitions, enabled, r, labels, .. } |
        ReuseRefuted { transitions, enabled, r, labels, .. } =>
            json!({"steps":transitions,"enabled":enabled,"view":r,"labels":labels}),
        _ => panic!("missing reuse probe"),
    }
}

fn inspect(source: &str) -> Result<Value, String> {
    let (mut program, env) = compile_and_check(source)?;
    let original = program.judgments.len();
    let mut probes = Vec::new();
    for (i, j) in program.judgments.iter().enumerate() {
        if j.head == Compile {
            probes.push((i, None, j.span, j.args[..3].to_vec()));
        }
    }
    for (i, decl) in program.declarations.iter().enumerate() {
        if let TermNode::Call(Compile, args) = &decl.value.node {
            probes.push((i, Some(decl.name.clone()), decl.span, args[..3].to_vec()));
        }
    }
    for (_, _, span, args) in &probes {
        program.judgments.push(JudgmentDecl {
            mode: JudgmentMode::Prove, head: Reuse, args: args.clone(), span: *span,
        });
    }
    let report = execute_program(&program, &env).map_err(|e| e.to_string())?;
    let mut rows = Vec::new();
    for j in &report.judgments[..original] {
        let input = match &j.lean_payload {
            DeriveProved { reads_mat, target, k_reads, .. } |
            DeriveRefuted { reads_mat, target, k_reads, .. } =>
                json!({"reads":reads_mat,"target":target,"width":k_reads}),
            CompileChecked { view, transitions, expected_classes, .. } => {
                let p = probes.iter().position(|p| p.0 == j.index && p.1.is_none()).unwrap();
                let mut data = reuse_input(&report.judgments[original + p]);
                data["compile_view"] = json!(view);
                data["quotient_steps"] = json!(transitions);
                data["expected_classes"] = json!(expected_classes);
                data
            }
            ReuseProved { .. } | ReuseRefuted { .. } => reuse_input(j),
            ReversibleProved { w_vec, view_vec, transforms, .. } |
            ReversibleRefuted { w_vec, view_vec, transforms, .. } =>
                json!({"record":w_vec,"view":view_vec,"actions":transforms}),
            _ => continue,
        };
        rows.push(json!({"head":j.head.as_str(),"index":j.index,
            "mode":j.mode.as_str(),"verdict":j.verdict.as_str(),
            "satisfied":j.satisfied,"evidence":j.evidence,"input":input}));
    }
    for (p, (i, name, _, _)) in probes.iter().enumerate() {
        if let Some(name) = name {
            rows.push(json!({"head":"compile-binding","index":i,
                "evidence":report.values[name],"input":reuse_input(&report.judgments[original+p])}));
        }
    }
    Ok(json!(rows))
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut source = String::new();
    io::stdin().read_to_string(&mut source)?;
    match inspect(&source) {
        Ok(value) => println!("{value}"),
        Err(_) => std::process::exit(3),
    }
    Ok(())
}
"""


def demand(test, msg):
    if not test:
        raise ValueError(msg)


def first_split(records, answers):
    """Find the first conflicting pair in lexicographic order."""
    groups = {}
    best = None
    for right, (record, answer) in enumerate(zip(records, answers, strict=True)):
        seen = groups.setdefault(record, {})
        for alternative, left in seen.items():
            if alternative != answer:
                pair = (left, right)
                if best is None or pair < best:
                    best = pair
                break
        if len(seen) < 2:
            seen.setdefault(answer, right)
    return best


def formula_result(expression, reads, width):
    tokens = re.findall(r"bit|read|other|change|[0-9]+|[(),]", expression)
    demand("".join(tokens) == "".join(expression.split()), "formula token")
    stream = iter(tokens)
    ones = (1 << len(reads)) - 1

    def expect(token):
        demand(next(stream) == token, "formula punctuation")

    def parse():
        operator = next(stream)
        expect("(")
        if operator in ("bit", "read"):
            index = int(next(stream))
            if operator == "bit":
                demand(index in (0, 1), "formula literal")
                value = ones if index else 0
            else:
                demand(0 <= index < width, "formula read index")
                value = sum(int(row[index]) << i for i, row in enumerate(reads))
            expect(")")
            return value, 0
        demand(operator in ("other", "change"), "formula operator")
        left, left_cost = parse()
        expect(",")
        right, right_cost = parse()
        expect(")")
        if operator == "change":
            return left & right, left_cost + right_cost + 1
        return left ^ right, left_cost + right_cost

    result = parse()
    demand(next(stream, None) is None, "trailing formula tokens")
    return result


def canonical_ids(keys):
    labels = {}
    return [labels.setdefault(key, len(labels)) for key in keys]


def transition_input(data):
    view, steps, enabled, labels = (data[x] for x in ("view", "steps", "enabled", "labels"))
    n, m = len(view), len(labels)
    demand(n > 0 and m > 0 and len(steps) == len(enabled) == n, "transition shape")
    demand(all(len(row) == m and all(0 <= t < n for t in row) for row in steps), "bad successor")
    demand(all(len(row) == m for row in enabled), "permission shape")
    return view, steps, enabled, labels


def quotient(data):
    view, steps, enabled, _ = transition_input(data)
    demand(all(map(all, enabled)), "partial compile operands")
    classes = canonical_ids(view)
    while True:
        refined = canonical_ids(
            (initial, *(classes[i] for i in row)) for initial, row in zip(classes, steps, strict=True)
        )
        if refined == classes:
            break
        classes = refined
    count = max(classes) + 1
    maps = []
    backward = None
    for action, successors in enumerate(zip(*steps, strict=True)):
        image = [classes[s] for s in successors]
        action_map = dict(zip(classes, image, strict=True))
        demand(len(set(zip(classes, image, strict=True))) == count, "nonfunctional quotient")
        maps.append([action_map[c] for c in range(count)])
        collision = first_split(image, classes)
        if backward is None and collision is not None:
            backward = [action, *collision]
    return dict(num_classes=count, class_of=classes, transitions=maps,
                is_reversible=backward is None, backward_collision=backward)


def reuse_result(data):
    view, steps, enabled, labels = transition_input(data)
    groups = {}
    for state, record in enumerate(view):
        for action, label in enumerate(labels):
            active = enabled[state][action]
            signature = (active, view[steps[state][action]] if active else None)
            group = groups.setdefault((record, label), {})
            if len(group) < 2:
                group.setdefault(signature, (state, action))

    best = None
    for state, record in enumerate(view):
        for action, label in enumerate(labels):
            active = enabled[state][action]
            signature = (active, view[steps[state][action]] if active else None)
            for alternative, (other, other_action) in groups[record, label].items():
                if alternative != signature:
                    reason = "permission_mismatch" if active != alternative[0] else "successor_divergence"
                    candidate = (state, other, action, other_action, reason)
                    if best is None or candidate < best:
                        best = candidate
                    break
    if best is None:
        return True, {"status": "reusable"}
    s, t, a, b, reason = best
    return False, {"reason": reason, "colliding_states": [s, t], "actions": [a, b]}


def reversible_result(data):
    record, view, actions = (data[x] for x in ("record", "view", "actions"))
    pair = first_split(record, view)
    if pair is not None:
        return False, dict(reason="view_collision", action_index=None, colliding_cases=list(pair))
    for label, reverse in (("forward_divergence", False), ("backward_collision", True)):
        for index, action in enumerate(actions):
            image = [record[s] for s in action]
            pair = first_split(image, record) if reverse else first_split(record, image)
            if pair is not None:
                return False, dict(reason=label, action_index=index, colliding_cases=list(pair))
    return True, {"status": "bijective_two_sided_congruence"}


def check(row):
    head, data, evidence = (row[x] for x in ("head", "input", "evidence"))
    if head == "derive":
        reads, target, width = (data[x] for x in ("reads", "target", "width"))
        demand(all(len(r) == width for r in reads), "derive row width")
        pair = first_split(list(map(tuple, reads)), target)
        proved = pair is None
        if proved:
            value, cost = formula_result(evidence["formula"], reads, width)
            demand(value == sum(bit << i for i, bit in enumerate(target)), "formula truth table")
            expected = dict(status="derived", formula=evidence["formula"], tree_change_cost=cost)
        else:
            expected = dict(status="collision", least_twin=list(pair))
    elif head in ("compile", "compile-binding"):
        result = quotient(data)
        if head == "compile-binding":
            demand(evidence == dict(kind="quotient", **result), "compiled value")
            return "reversible" if result["is_reversible"] else "nonreversible"
        demand(data["compile_view"] == data["view"], "compile input")
        demand(result.pop("transitions") == data["quotient_steps"], "quotient transitions")
        del result["backward_collision"]
        result["expected_classes"] = data["expected_classes"]
        proved = result["num_classes"] == result["expected_classes"]
        expected = result
    elif head == "reuse":
        proved, expected = reuse_result(data)
    elif head == "reversible":
        proved, expected = reversible_result(data)
    else:
        raise ValueError("unknown judgment")
    demand(evidence == expected, f"{head} evidence")
    demand(row["verdict"] == ("proved" if proved else "refuted"), f"{head} verdict")
    demand(row["satisfied"] == ((row["mode"] == "prove") == proved), f"{head} polarity")
    return row["verdict"]


def build_shim(directory):
    """Link the engine from the documented locked release build."""
    release = RUST / "target/release"
    runtime = release / "libobelisk_fundamental.rlib"
    if not runtime.is_file():
        raise SystemExit("Run the locked release build in canonical/SYNTHESIS.md, then retry.")
    for original in sorted((SOURCE / "rust/src").glob("*.rs")):
        demand(original.read_bytes() == (RUST / "src" / original.name).read_bytes(), "release source drift")
    demand((SOURCE / "rust/Cargo.lock").read_bytes() == (RUST / "Cargo.lock").read_bytes(), "release lock drift")
    replacement = ROOT / "canonical/obelisk-core-stand-in"
    compiled_replacement = RUST.parents[2] / "obelisk-v8/rust/crates/obelisk-core"
    for original in sorted(p for p in replacement.rglob("*") if p.is_file()):
        built = compiled_replacement / original.relative_to(replacement)
        demand(original.read_bytes() == built.read_bytes(), "release stand-in drift")
    deps = release / "deps"
    libraries = list(deps.glob("libserde_json-*.rlib"))
    demand(len(libraries) == 1, "need one locked release build of serde_json")
    source = directory / "trace.rs"
    source.write_text(SHIM)
    binary = directory / "trace"
    sp.run([
        "rustc", "--edition=2021", "-C", "codegen-units=1", "-L", f"dependency={deps}",
        "--extern", f"obelisk_fundamental={runtime}",
        "--extern", f"serde_json={libraries[0]}", str(source), "-o", str(binary),
    ], check=True)
    return binary


def replay(binary, directory, source, retry=False):
    memory, cpu, wall = (3221225472, 90, 180) if retry else (805306368, 30, 45)
    with tempfile.TemporaryFile(dir=directory) as trace:
        try:
            result = sp.run(
                ["prlimit", f"--as={memory}", f"--cpu={cpu}", "--fsize=134217728",
                 "--core=0", "--", str(binary)],
                input=source, stdout=trace, stderr=sp.DEVNULL, cwd=directory,
                env={"PATH": os.defpath}, timeout=wall,
            )
        except sp.TimeoutExpired:
            return "limited", {}
        if result.returncode == 3:
            return "native_rejected", {}
        if result.returncode:
            return ("limited" if result.returncode < 0 else "native_failure"), {}
        trace.seek(0)
        rows = json.load(trace)
    verdicts = Counter()
    for row in rows:
        try:
            outcome = check(row)
        except (KeyError, ValueError, IndexError, StopIteration, RecursionError, TypeError) as exc:
            verdicts[f"{row['head']}:failed"] += 1
            print(f"Independent check failed at {row['head']} {row['index']} ({type(exc).__name__})",
                  file=sys.stderr)
        else:
            verdicts[f"{row['head']}:{outcome}"] += 1
    state = "independent_mismatch" if any(x.endswith(":failed") for x in verdicts) else "checked"
    return state if rows else "no_target_ast", verdicts


def pins():
    names = {}
    for label, path in (("census", PINS / "anchors.tsv.gz"),
                        ("earlier", PINS / "earlier/anchors.tsv.gz")):
        with gzip.open(path, "rt") as source:
            for line in source:
                oid, fmt, kind, _ = line.split("\t")
                if fmt == "obl" and kind == "source":
                    names.setdefault(oid, []).append(label)
    for oid in (json.loads((PINS / "advance-native.json").read_text()) | json.loads((PINS / "current/native.json").read_text())):
        names.setdefault(oid, []).append("supplement")
    return names


def source_rows(names):
    """Use one local-only Git process and retain one bank in memory."""
    with sp.Popen(["git", "--no-lazy-fetch", "cat-file", "--batch"],
                  stdin=sp.PIPE, stdout=sp.PIPE, cwd=ROOT) as process:
        for oid in sorted(names):
            demand(OID.fullmatch(oid), "invalid Git blob id")
            process.stdin.write(f"{oid}\n".encode())
            process.stdin.flush()
            header = process.stdout.readline().split()
            if header == [oid.encode(), b"missing"]:
                yield oid, None
                continue
            demand(header[:2] == [oid.encode(), b"blob"], "bad cat-file header")
            data = process.stdout.read(int(header[2]))
            demand(process.stdout.read(1) == b"\n", "bad cat-file payload")
            yield oid, data
        process.stdin.close()
        demand(process.wait() == 0, "cat-file failed")


def retry_rows(binary, directory, cached=None):
    """Replay the published retries whose receipts include targeted judgments."""
    for prefix, filename in (("census", "retry.tsv.gz"), ("earlier", "earlier/retry.tsv.gz")):
        with gzip.open(PINS / filename, "rt") as receipts:
            for line in receipts:
                oid, number, _, labels = line.split("\t")
                if not any(row[0] in TARGETS for row in json.loads(labels)):
                    continue
                scope = f"{prefix}_retry:{number}"
                if cached and (oid, scope) in cached:
                    yield oid, scope, *cached[oid, scope]
                    continue
                try:
                    data = git("--no-lazy-fetch", "cat-file", "blob", oid)
                except sp.CalledProcessError:
                    yield oid, scope, "missing", {}
                    continue
                if number != "0":
                    blocks = re.split(rb"(?m)(?=^model )", data)[1:]
                    data = blocks[int(number) - 1]
                status, counts = replay(binary, directory, data, retry=True)
                yield oid, scope, status, counts


def supplement_rows(binary, directory, cached=None):
    """Retry scoped supplement banks with a published extended resource budget."""
    advances = (json.loads((PINS / "advance-native.json").read_text()) | json.loads((PINS / "current/native.json").read_text()))
    for oid, receipt in sorted(advances.items()):
        if not receipt.get("resource_class") or not any(row[0] in TARGETS for row in receipt["judgments"]):
            continue
        scope = "supplement_retry:0"
        if cached and (oid, scope) in cached:
            yield oid, scope, *cached[oid, scope]
            continue
        try:
            data = git("--no-lazy-fetch", "cat-file", "blob", oid)
        except sp.CalledProcessError:
            yield oid, scope, "missing", {}
            continue
        status, counts = replay(binary, directory, data, retry=True)
        yield oid, scope, status, counts


def row_fields(oid, scope, status, counts):
    return [oid, scope, status, json.dumps(counts, sort_keys=True, separators=(",", ":"))]


def archived_counts():
    expected = {}

    def record(unit, labels):
        counts = Counter(f"{head}:{verdict}" for head, _, verdict, _ in labels if head in TARGETS)
        if counts:
            demand(expected.setdefault(unit, counts) == counts, "archived receipt aggregate drift")

    for name in ARCHIVES:
        if name.endswith(".json"):
            for oid, row in json.loads((PINS / name).read_text()).items():
                record((oid, "whole"), row["judgments"])
            continue
        with gzip.open(PINS / name, "rt") as receipts:
            for line in receipts:
                oid, number, _, labels = line.split("\t", 3)
                if name.endswith("retry.tsv.gz"):
                    prefix = "earlier" if name.startswith("earlier/") else "census"
                    scope = f"{prefix}_retry:{number}"
                else:
                    scope = "whole"
                record((oid, scope), json.loads(labels))
    return expected


def compare_archives(dispositions):
    summary = Counter()
    expected = archived_counts()
    for unit, counts in expected.items():
        observed = dispositions.get(unit, {})
        if not observed and unit[1] == "whole":
            observed = dispositions.get((unit[0], "supplement_retry:0"), {})
        comparable = {key: count for key, count in observed.items() if key.split(":")[0] in TARGETS}
        summary["units"] += 1
        summary["judgments"] += sum(counts.values())
        if comparable == counts:
            summary["matching_units"] += 1
            summary["matching_judgments"] += sum(counts.values())
        elif comparable:
            summary["disagreeing_units"] += 1
        else:
            summary["without_verified_evidence"] += 1
    return summary


def read_baseline(folder, inputs):
    summary = json.loads((folder / "synthesis.json").read_text())
    table = folder / "synthesis.tsv.gz"
    demand(summary["sha256"] == hashlib.sha256(table.read_bytes()).hexdigest(), "baseline digest")
    demand(all(value == summary["input_sha256"].get(name)
               for name, value in inputs.items() if name not in {"advance-native.json", "current/native.json"}),
           "baseline requires unchanged census and retry inputs")
    cached = {}
    with gzip.open(table, "rt") as rows:
        demand(next(rows).rstrip("\n") == "blob\tscope\tstatus\tjudgments", "baseline header")
        for line in rows:
            oid, scope, status, counts = line.rstrip("\n").split("\t")
            key = oid, scope if "_retry:" in scope else "whole"
            demand(key not in cached, "duplicate baseline unit")
            if status in {"checked", "no_candidate_token", "no_target_ast", "native_rejected", "limited"}:
                cached[key] = status, json.loads(counts)
    return cached


def audit(binary, directory, output, baseline=None):
    def digest_input(name):
        return hashlib.sha256((PINS / name).read_bytes()).hexdigest()

    inputs = ("anchors.tsv.gz", "earlier/anchors.tsv.gz", *ARCHIVES)
    digests = {name: digest_input(name) for name in inputs}
    names = pins()
    cached = read_baseline(baseline, digests) if baseline else {}
    remaining = [oid for oid in names if (oid, "whole") not in cached]
    statuses, semantics, retry_statuses, retry_semantics = (Counter() for _ in range(4))
    dispositions = {}

    def rows():
        yield ["blob", "scope", "status", "judgments"]
        fresh = iter(source_rows(remaining))
        for n, oid in enumerate(sorted(names), 1):
            cached_row = cached.get((oid, "whole"))
            if cached_row is not None:
                status, verdicts = cached_row
            else:
                read_oid, data = next(fresh)
                demand(read_oid == oid, "inventory order")
                status, verdicts = candidate(oid, data)
            statuses[status] += 1
            semantics.update(verdicts)
            if verdicts:
                dispositions[oid, "whole"] = verdicts
            if n % 1000 == 0:
                print(f"{n}/{len(names)} {dict(statuses)}", flush=True)
            yield row_fields(oid, ",".join(names[oid]), status, verdicts)
        demand(next(fresh, None) is None, "inventory tail")
        for batch in (retry_rows, supplement_rows):
            for oid, scope, status, verdicts in batch(binary, directory, cached):
                retry_statuses[status] += 1
                retry_semantics.update(verdicts)
                dispositions[oid, scope] = verdicts
                yield row_fields(oid, scope, status, verdicts)

    def candidate(oid, data):
        if data is None:
            return "missing", {}
        if not HEADS.search(data):
            return "no_candidate_token", {}
        status, verdicts = replay(binary, directory, data)
        if status == "independent_mismatch":
            print(oid, flush=True)
        return status, verdicts

    output.mkdir(parents=True, exist_ok=True)
    digest = compressed(output / "synthesis.tsv.gz", rows())
    demand(digests == {name: digest_input(name) for name in inputs}, "inventory changed during audit")
    comparison = compare_archives(dispositions)
    summary = dict(
        banks=len(names), statuses=statuses, judgments=semantics, sha256=digest,
        input_sha256=digests, retry_statuses=retry_statuses, retry_judgments=retry_semantics,
        comparison_with_archived_verdict_counts=comparison,
        scope="Independent finite checks from native evaluated operands. Compile bindings are direct declarations.",
    )
    dump(output / "synthesis.json", summary)
    print(json.dumps(summary, sort_keys=True))
    return int(bool(statuses["independent_mismatch"] or retry_statuses["independent_mismatch"]
                    or comparison["disagreeing_units"]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    selection = parser.add_mutually_exclusive_group(required=True)
    selection.add_argument("--fixture", action="store_true", help="replay canonical/fixture/closure.obl")
    selection.add_argument("--blob", help="replay one local Git blob by full hash")
    selection.add_argument("--output", type=Path, help="write two disposition files to a separate directory")
    parser.add_argument("--base", type=Path, help="reuse a prior disposition directory with --output")
    args = parser.parse_args()
    if args.base and not args.output:
        parser.error("--base requires --output")
    with tempfile.TemporaryDirectory(prefix="obelisk-synthesis-") as path:
        directory = Path(path)
        binary = build_shim(directory)
        if args.output:
            return audit(binary, directory, args.output, args.base)
        if args.blob:
            demand(OID.fullmatch(args.blob), "provide a full blob hash")
            data = git("--no-lazy-fetch", "cat-file", "blob", args.blob)
        else:
            data = (ROOT / "canonical/fixture/closure.obl").read_bytes()
        status, verdicts = replay(binary, directory, data)
        report = dict(status=status, judgments=verdicts)
        if args.fixture:
            expected = {
                "compile-binding:reversible": 1,
                "derive:proved": 1,
                "derive:refuted": 1,
                "reuse:proved": 1,
                "reuse:refuted": 1,
                "reversible:proved": 1,
            }
            demand(verdicts == expected, "fixture judgments")
            inverted = re.sub(rb"(?m)^(\s*)(prove|refute)\b",
                              lambda m: m[1] + (b"refute" if m[2] == b"prove" else b"prove"), data)
            other_status, control = replay(binary, directory, inverted)
            demand(other_status == status == "checked" and control == verdicts, "inverted fixture")
            report["checked_inversions"] = sum(n for k, n in verdicts.items() if not k.startswith("compile-binding"))
        print(json.dumps(report, sort_keys=True))
        return int(status != "checked")


if __name__ == "__main__":
    raise SystemExit(main())
