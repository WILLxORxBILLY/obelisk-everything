"""Replay native geometry-claim banks, inverse controls, Lean axioms, and independent checks."""
import json
import os
import re
import subprocess as sp
import sys
import tempfile
from pathlib import Path

from independent import check

ROOT = Path(__file__).resolve().parent
REPO = ROOT.parents[1]
NATIVE = ROOT / "native"
ORGANIC = NATIVE / "organic"
RECEIPTS = ROOT / "receipts"
FIGURES = ROOT / "figures"
WORK = Path(sp.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=REPO, text=True).strip())
BIN = WORK / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"
DICT_TOKENS = [
    "model",
    "port",
    "line",
    "case",
    "word",
    "bit",
    "read",
    "compare",
    "other",
    "change",
    "branch",
    "turn",
    "braid",
    "produce",
    "witness",
    "compose",
    "compile",
    "enact",
    "covers",
    "force",
    "switch",
    "perp",
    "cancel",
    "derive",
    "reuse",
    "reversible",
    "build",
    "encode",
    "decide",
    "perp_inf",
    "prove",
    "refute",
]
ABSENT_WORDS = ["cleavage", "babble", "cone", "cylinder", "fusion", "geometry", "expression"]


def require(test, msg):
    if not test:
        raise SystemExit(msg)


def build():
    env = os.environ.copy()
    env["RUSTUP_TOOLCHAIN"] = env.get("RUSTUP_TOOLCHAIN", "1.88.0")
    if BIN.exists():
        return
    sp.run(
        [sys.executable, "-I", str(REPO / "canonical/tools/replay.py")],
        cwd=REPO,
        check=True,
        env=env,
    )
    require(BIN.exists(), "native interpreter missing after canonical replay")


def run(path):
    return sp.run([str(BIN), "run", str(path)], capture_output=True, text=True, timeout=90)


def load(path):
    result = run(path)
    require(result.returncode == 0, f"{path.name}: {result.stderr}\n{result.stdout}")
    data = json.loads(result.stdout)["payload"]["result"]
    require(data["all_satisfied"] and all(j["satisfied"] for j in data["judgments"]), path.name)
    return data


def invert(path, data):
    lines = path.read_text().splitlines(keepends=True)
    count = 0
    with tempfile.TemporaryDirectory() as tmp:
        test = Path(tmp) / "negative.obl"
        for i, line in enumerate(lines):
            if not re.match(r"^(prove|refute) ", line):
                continue
            flipped = ("refute" if line.startswith("prove") else "prove") + line[line.index(" ") :]
            test.write_text("".join(lines[:i] + [flipped] + lines[i + 1 :]))
            result = run(test)
            require(
                result.returncode == 2 and "did not match computed verdict" in result.stderr,
                (path.name, i, result.stderr),
            )
            count += 1
    require(count == len(data["judgments"]) > 0, f"{path.name}: control count mismatch")
    return count


def dict_receipt():
    raw = json.loads(sp.check_output([str(BIN), "dict"], text=True))
    payload = raw["payload"]["result"] if "payload" in raw else raw
    tokens = [e["token"] for e in payload["entries"]]
    require(payload["word_count"] == 32, payload["word_count"])
    require(tokens == DICT_TOKENS, tokens)
    for word in ABSENT_WORDS:
        require(word not in tokens, word)
    return {
        "word_count": payload["word_count"],
        "tokens": tokens,
        "absent_claim_words": ABSENT_WORDS,
        "invariants": payload["determinism_invariants"],
        "sha256": raw.get("sha256"),
    }


def reject_controls():
    rejected = {}
    with tempfile.TemporaryDirectory() as tmp:
        idle = Path(tmp) / "idle.obl"
        idle.write_text(
            "model TwoItems {\n  port [a, b]\n  compare = [[0, 1], [1, 0]]\n}\nline bad = line(a, a)\n"
        )
        idle_run = run(idle)
        require(idle_run.returncode == 2 and "NoIdleState" in idle_run.stderr, idle_run.stderr)
        rejected["idle_line"] = idle_run.stderr.strip()
        for word in ABSENT_WORDS:
            path = Path(tmp) / f"{word}.obl"
            path.write_text(
                "model TwoItems {\n  port [a, b]\n  compare = [[0, 1], [1, 0]]\n}\n"
                f"{word} x = 1\n"
            )
            result = run(path)
            require(result.returncode == 2 and "parse error" in result.stderr, (word, result.stderr))
            rejected[word] = result.stderr.strip()
    return rejected


def lean_receipt():
    env = os.environ.copy()
    env["PATH"] = str(Path.home() / ".elan/bin") + os.pathsep + env.get("PATH", "")
    env["ELAN_TOOLCHAIN"] = "leanprover/lean4:v4.36.0"
    core = REPO / "20261222-repo-obelisk-v6/core"
    build = sp.run(
        [
            "lake",
            "build",
            "Obelisk.Primitives",
            "Obelisk.Geometry",
            "Obelisk.ThreeOrders",
            "Obelisk.ScaleGauge",
            "ObeliskV6.Forms.SharedPort",
            "ObeliskV6.Bridges.ChartForced",
        ],
        cwd=core,
        env=env,
        capture_output=True,
        text=True,
    )
    require(build.returncode == 0, build.stdout + build.stderr)
    axioms = sp.run(
        ["lake", "env", "lean", str(ROOT / "lean-axioms.lean")],
        cwd=core,
        env=env,
        capture_output=True,
        text=True,
    )
    require(axioms.returncode == 0, axioms.stdout + axioms.stderr)
    require("sorryAx" not in axioms.stdout, axioms.stdout)
    dictionary = sp.run(
        [sys.executable, "-I", str(REPO / "canonical/tools/lean.py")],
        cwd=REPO,
        env=env,
        capture_output=True,
        text=True,
    )
    require(dictionary.returncode == 0 and "PASS 20 modules" in dictionary.stdout, dictionary.stdout[-2000:])
    require("dict_exact_32_unique_tokens' does not depend on any axioms" in dictionary.stdout, "dict axioms")
    return {
        "lean": sp.check_output(["lean", "--version"], env=env, text=True).strip(),
        "core_build": "PASS",
        "axioms": axioms.stdout.strip().splitlines(),
        "force_dictionary": "PASS 20 modules",
        "dict_exact_32_unique_tokens": "no axioms",
    }


def svg_twins(path):
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" role="img" aria-label="Twin worlds with the same native record and opposite geometric labels">',
        '<rect width="760" height="360" fill="#f7f4ee"/>',
        '<text x="24" y="32" font-family="Georgia, serif" font-size="18">Same native record, opposite geometric labels</text>',
        '<text x="24" y="54" font-family="Georgia, serif" font-size="12">Each pair shares compare(A) and compare(B). Force returns free. Collision [0,1].</text>',
    ]
    pairs = [("0 / q0", 70), ("A", 250), ("B", 430), ("A+B", 610)]
    for i, (name, x) in enumerate(pairs):
        parts.append(f'<rect x="{x}" y="90" width="120" height="180" fill="#efe8dc" stroke="#6b5b4b"/>')
        parts.append(
            f'<text x="{x + 60}" y="118" text-anchor="middle" font-family="Georgia, serif" font-size="14">{name}</text>'
        )
        parts.append(
            f'<text x="{x + 60}" y="150" text-anchor="middle" font-family="Georgia, serif" font-size="12">native {i}</text>'
        )
        parts.append(
            f'<circle cx="{x + 36}" cy="200" r="18" fill="#d9e6d3" stroke="#2f4f2f"/>'
        )
        parts.append(
            f'<text x="{x + 36}" y="205" text-anchor="middle" font-family="Georgia, serif" font-size="12">1</text>'
        )
        parts.append(
            f'<circle cx="{x + 84}" cy="200" r="18" fill="#f3d6c6" stroke="#7a3b1e"/>'
        )
        parts.append(
            f'<text x="{x + 84}" y="205" text-anchor="middle" font-family="Georgia, serif" font-size="12">0</text>'
        )
        parts.append(
            f'<text x="{x + 60}" y="246" text-anchor="middle" font-family="Georgia, serif" font-size="11">label free</text>'
        )
    parts.append(
        '<text x="24" y="310" font-family="Georgia, serif" font-size="12">Green 1 and clay 0 are supplied bits: cone, cleavage, babble, fusion-cone, emergence, IsCell.</text>'
    )
    parts.append(
        '<text x="24" y="332" font-family="Georgia, serif" font-size="12">The native comparison record does not decide any of those bits.</text>'
    )
    parts.append("</svg>")
    path.write_text("\n".join(parts) + "\n")


def svg_records(path):
    rows = [
        ("Four-case r_a covers v_both", "no", "collision [2,3]"),
        ("Both comparison bits cover v_both", "yes", "derived formula"),
        ("Later B-reading separates turn orders", "yes", "AB vs BA"),
        ("Original record forces a turn happened", "no", "free"),
        ("Shared-port witness on supplied lines", "yes", "omega=0, sq=0"),
        ("Native record covers supplied cone bit", "no", "collision [0,1]"),
        ("Native record covers Lean IsCell", "no", "free on every fibre"),
        ("Supplied chart bits recover IsCell", "yes", "derived from coordinates"),
        ("Complete re-read covers issuance", "no", "fixed locus free"),
        ("Dictionary contains cleavage/cone/babble", "no", "32 tokens, parse reject"),
        ("CXII four native reads recover 16 labels", "yes", "covers determined"),
        ("Four CXII bits force C76 phase", "yes", "derive cost 3"),
        ("Triple count forces C76 twist", "yes", "32 vs 0"),
        ("Fine lift forces wall deficit", "yes", "coarse equality free"),
        ("Chart bits force cleavage and cell", "yes", "derived"),
        ("Off-locus joint record forces issuance", "yes", "force 0 or 1"),
    ]
    y = 70
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 680" role="img" aria-label="Native judgments on the geometry claim">',
        '<rect width="780" height="680" fill="#f7f4ee"/>',
        '<text x="24" y="32" font-family="Georgia, serif" font-size="18">What the native engine forces</text>',
        '<text x="24" y="52" font-family="Georgia, serif" font-size="12">Source: obelisk-lang replay of new/force-geometry-claim/native</text>',
        '<text x="24" y="68" font-family="Georgia, serif" font-size="12">Question</text>',
        '<text x="470" y="68" font-family="Georgia, serif" font-size="12">Forced</text>',
        '<text x="540" y="68" font-family="Georgia, serif" font-size="12">Witness</text>',
    ]
    for question, answer, witness in rows:
        y += 36
        parts.append(f'<text x="24" y="{y}" font-family="Georgia, serif" font-size="13">{question}</text>')
        parts.append(f'<text x="470" y="{y}" font-family="Georgia, serif" font-size="13">{answer}</text>')
        parts.append(f'<text x="540" y="{y}" font-family="Georgia, serif" font-size="13">{witness}</text>')
    parts.append("</svg>")
    path.write_text("\n".join(parts) + "\n")


def main():
    build()
    RECEIPTS.mkdir(exist_ok=True)
    FIGURES.mkdir(exist_ok=True)
    native = {}
    inversions = 0
    organic = {}
    for path in sorted(ORGANIC.glob("*.obl")):
        text = path.read_text()
        require(
            not re.search(r"^read \w+ = \[", text, re.M),
            f"{path.name}: stipulated read array",
        )
        data = load(path)
        organic[path.name] = {
            "judgments": [
                {
                    "index": j["index"],
                    "mode": j["mode"],
                    "head": j["head"],
                    "verdict": j["verdict"],
                    "evidence": j["evidence"],
                }
                for j in data["judgments"]
            ],
            "values": {
                key: data["values"][key]
                for key in data["values"]
                if key in {"raw_x", "raw_y", "raw_a", "raw_z", "F", "ab", "ba", "v_now", "moved"}
            },
        }
        inversions += invert(path, data)
        print("organic/" + path.name, len(data["judgments"]), "accepted")
    joints = list(
        zip(
            organic["cxii.obl"]["values"]["raw_x"],
            organic["cxii.obl"]["values"]["raw_y"],
            organic["cxii.obl"]["values"]["raw_a"],
            organic["cxii.obl"]["values"]["raw_z"],
        )
    )
    require(len(set(joints)) == 16, joints)
    require(sum(organic["phase.obl"]["values"]["F"]) == 2, organic["phase.obl"]["values"]["F"])
    require(
        organic["profiles.obl"]["values"]["ab"]["coord"]
        != organic["profiles.obl"]["values"]["ba"]["coord"],
        organic["profiles.obl"]["values"],
    )

    for path in sorted(NATIVE.glob("*.obl")):
        data = load(path)
        native[path.name] = {
            "judgments": [
                {
                    "index": j["index"],
                    "mode": j["mode"],
                    "head": j["head"],
                    "verdict": j["verdict"],
                    "evidence": j["evidence"],
                }
                for j in data["judgments"]
            ]
        }
        inversions += invert(path, data)
        print(path.name, len(data["judgments"]), "accepted")

    independent = check()
    dictionary = dict_receipt()
    rejected = reject_controls()
    lean = lean_receipt()

    require(
        native["four-cases.obl"]["judgments"][0]["evidence"]["collision"] == [2, 3],
        native["four-cases.obl"],
    )
    require(
        native["twins-geometry.obl"]["judgments"][0]["evidence"]["collision"] == [0, 1],
        native["twins-geometry.obl"],
    )
    require(
        native["chart-not-from-native.obl"]["judgments"][0]["evidence"]["collision"] == [0, 1],
        native["chart-not-from-native.obl"],
    )
    require(
        native["chart-from-coordinates.obl"]["judgments"][0]["evidence"]["status"] == "determined",
        native["chart-from-coordinates.obl"],
    )
    require(independent["twin_collision"] == [0, 1], independent)
    require(independent["witness_star"] == [0, 0, 1], independent)
    require(
        native["c76-e-characters.obl"]["judgments"][-1]["evidence"]["status"] == "determined",
        native["c76-e-characters.obl"]["judgments"][-1],
    )
    require(
        native["c76-e-characters.obl"]["judgments"][-1]["evidence"]["attained_classes"] == 16,
        native["c76-e-characters.obl"]["judgments"][-1],
    )
    require(
        native["force-c76-phase.obl"]["judgments"][3]["evidence"]["status"] == "determined",
        native["force-c76-phase.obl"],
    )
    require(
        native["force-c76-twist.obl"]["judgments"][2]["evidence"]["status"] == "determined",
        native["force-c76-twist.obl"],
    )
    require(
        native["force-wall-lift.obl"]["judgments"][2]["evidence"]["status"] == "determined",
        native["force-wall-lift.obl"],
    )
    require(
        native["force-cleavage-expression.obl"]["judgments"][0]["evidence"]["status"] == "determined",
        native["force-cleavage-expression.obl"],
    )

    svg_twins(FIGURES / "twin-worlds.svg")
    svg_records(FIGURES / "forced-record.svg")
    receipt = {
        "toolchain": {
            "python": sys.version.split()[0],
            "rust": sp.check_output(["rustc", "--version"], text=True).strip(),
            "interpreter": "obelisk-lang",
            "lean": lean["lean"],
        },
        "dictionary": dictionary,
        "organic": organic,
        "native": native,
        "inversions": inversions,
        "rejected": rejected,
        "independent": independent,
        "lean": lean,
        "scope": (
            "Finite native collisions and repairs on the stated banks, plus Lean kernel checks "
            "of the locked primitives, the conditional ray theorem, and shared-port witnessing. "
            "Repair banks force the C76 phase from four character bits, the C76 twist from the "
            "triple count, the wall lift from the fine read, cleavage and cell from chart bits, "
            "and issuance off the fixed locus. Withholding those records leaves the same targets free."
        ),
    }
    (RECEIPTS / "replay.json").write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n")
    print("Refused individual reversals:", inversions)
    print("PASS force-geometry-claim replay")


if __name__ == "__main__":
    main()
