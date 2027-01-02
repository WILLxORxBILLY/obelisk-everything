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


def cxv_receipt():
    tip = sp.check_output(
        ["git", "rev-parse", "origin/research/joint-acquisition-frontier-20261231"],
        cwd=REPO,
        text=True,
    ).strip()
    src = "new/joint-acquisition-frontier/core-concordance-v1/core-cxv-unlabelled-annulus/replay.py"
    blob = sp.check_output(["git", "show", f"{tip}:{src}"], cwd=REPO)
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "cxv-replay.py"
        path.write_bytes(blob)
        run_cxv = sp.run([sys.executable, "-B", str(path)], capture_output=True, text=True)
    require(run_cxv.returncode == 0, run_cxv.stdout + run_cxv.stderr)
    lines = [line for line in run_cxv.stdout.splitlines() if line]
    require(lines[0] == "world 0 historical 8-arrow intertwiner rank 6", lines)
    require(lines[1] == "world 1 historical 8-arrow intertwiner rank 2", lines)
    require("exact perfect coherent witness" in lines[2], lines)
    return {"pin": tip, "source": src, "output": lines}


def cxvi_receipt():
    tip = sp.check_output(
        ["git", "rev-parse", "origin/research/joint-acquisition-frontier-20261231"],
        cwd=REPO,
        text=True,
    ).strip()
    src = "new/joint-acquisition-frontier/core-concordance-v1/core-cxvi-historical-nappe-annulus/replay.py"
    blob = sp.check_output(["git", "show", f"{tip}:{src}"], cwd=REPO)
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "cxvi-replay.py"
        path.write_bytes(blob)
        run_cxvi = sp.run([sys.executable, "-B", str(path)], capture_output=True, text=True)
    require(run_cxvi.returncode == 0, run_cxvi.stdout + run_cxvi.stderr)
    lines = [line for line in run_cxvi.stdout.splitlines() if line]
    require("16 faithful Cl(0,4) blades" in lines[0], lines)
    require(lines[1] == "twist 0 exact two-odd-quarter witness final nappe 1", lines)
    require(lines[2] == "twist 1 exact two-odd-quarter witness final nappe -1", lines)
    return {"pin": tip, "source": src, "output": lines}


def late_core_receipt(folder, script, expect):
    tip = sp.check_output(
        ["git", "rev-parse", "origin/research/joint-acquisition-frontier-20261231"],
        cwd=REPO,
        text=True,
    ).strip()
    src = f"new/joint-acquisition-frontier/core-concordance-v1/{folder}/{script}"
    blob = sp.check_output(["git", "show", f"{tip}:{src}"], cwd=REPO)
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / script
        path.write_bytes(blob)
        run_late = sp.run([sys.executable, "-B", str(path)], capture_output=True, text=True)
    require(run_late.returncode == 0, run_late.stdout + run_late.stderr)
    lines = [line for line in run_late.stdout.splitlines() if line]
    for item in expect:
        require(any(item in line for line in lines), (folder, item, lines))
    return {"pin": tip, "source": src, "output": lines}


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
            "ObeliskV6.Forms.Traceless",
            "ObeliskV6.Forms.SharedPort",
            "ObeliskV6.Forms.SignedCycle",
            "ObeliskV6.Forms.LagrangianPorts",
            "ObeliskV6.Bridges.ChartForced",
            "ObeliskV6.Bridges.FormBoundary",
            "ObeliskV6.Bridges.ConeSign",
            "ObeliskV6.Bridges.NappeSpinLift",
            "ObeliskV6.Bridges.PortTransport",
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
        ("One comparison cleaves the plane", "free", "collision [2,3]"),
        ("Both comparisons derive the expression", "yes", "one change"),
        ("Opposite turns emerge as profiles 3 and 2", "yes", "babble"),
        ("Twelve native lines have positive square", "yes", "exterior"),
        ("Shared-port stars have witness square 0", "yes", "boundary"),
        ("Disjoint pairs emit negative witness squares", "yes", "128 of 288"),
        ("turn(p6) flips the native nappe bit", "yes", "16 of 16"),
        ("Idle line(A, A) is rejected", "yes", "NoIdleState"),
        ("Traceless square is x^2 + z^2 - t^2", "yes", "cone"),
        ("CXII four native reads take 16 joints", "yes", "characters"),
        ("CXV unlabelled projector rank 6 vs 2", "yes", "twist"),
        ("CXVI Clifford nappe on the same annulus", "yes", "16 blades"),
        ("compare alone decides a supplied IsCell bit", "no", "control"),
    ]
    y = 70
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 520" role="img" aria-label="Organic emergence of cleavage, expression, ports, and the cone">',
        '<rect width="780" height="520" fill="#f7f4ee"/>',
        '<text x="24" y="32" font-family="Georgia, serif" font-size="18">What emerges from the native operators</text>',
        '<text x="24" y="52" font-family="Georgia, serif" font-size="12">Organic banks write no read arrays. Squares and witnesses are engine outputs.</text>',
        '<text x="24" y="68" font-family="Georgia, serif" font-size="12">Question</text>',
        '<text x="470" y="68" font-family="Georgia, serif" font-size="12">Result</text>',
        '<text x="540" y="68" font-family="Georgia, serif" font-size="12">Witness</text>',
    ]
    for question, answer, witness in rows:
        y += 36
        parts.append(f'<text x="24" y="{y}" font-family="Georgia, serif" font-size="13">{question}</text>')
        parts.append(f'<text x="470" y="{y}" font-family="Georgia, serif" font-size="13">{answer}</text>')
        parts.append(f'<text x="540" y="{y}" font-family="Georgia, serif" font-size="13">{witness}</text>')
    parts.append(
        '<text x="24" y="500" font-family="Georgia, serif" font-size="12">Source: obelisk-lang replay of new/force-geometry-claim/native/organic</text>'
    )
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
                if key in {
                    "raw_x",
                    "raw_y",
                    "raw_a",
                    "raw_z",
                    "F",
                    "ab",
                    "ba",
                    "v_now",
                    "moved",
                    "nappe_before",
                    "nappe_crossed",
                    "nappe_kept",
                    "crossed",
                    "kept",
                }
                or (
                    isinstance(data["values"].get(key), dict)
                    and data["values"][key].get("kind") in {"line", "port"}
                )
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
    cone_lines = {
        key: int(val["sq"])
        for key, val in organic["cone.obl"]["values"].items()
        if isinstance(val, dict) and val.get("kind") == "line"
    }
    require(len(cone_lines) == 12 and all(sq > 0 for sq in cone_lines.values()), cone_lines)
    cone_witness = [
        j for j in organic["cone.obl"]["judgments"] if j["head"] == "witness"
    ]
    require(len(cone_witness) == 48, len(cone_witness))
    require(
        all(int(j["evidence"]["sq"]) == 0 and j["verdict"] == "proved" for j in cone_witness if j["mode"] == "prove"),
        cone_witness,
    )
    require(
        all(int(j["evidence"]["sq"]) > 0 and j["verdict"] == "refuted" for j in cone_witness if j["mode"] == "refute"),
        cone_witness,
    )
    require(
        organic["profiles.obl"]["judgments"][1]["evidence"]["status"] == "free",
        organic["profiles.obl"]["judgments"][1],
    )
    interior_sq = [int(j["evidence"]["sq"]) for j in organic["interior.obl"]["judgments"]]
    require(len(interior_sq) == 288, len(interior_sq))
    require(sum(1 for sq in interior_sq if sq < 0) == 128, interior_sq)
    require(sum(1 for sq in interior_sq if sq > 0) == 160, interior_sq)
    require(all(sq != 0 for sq in interior_sq), interior_sq)
    require(organic["nappe.obl"]["values"]["crossed"] == [1] * 16, organic["nappe.obl"]["values"])
    require(organic["nappe.obl"]["values"]["kept"] == [0] * 16, organic["nappe.obl"]["values"])
    require(
        organic["nappe.obl"]["values"]["nappe_crossed"]
        == [1 - bit for bit in organic["nappe.obl"]["values"]["nappe_before"]],
        organic["nappe.obl"]["values"],
    )
    port_lines = {
        key: int(val["sq"])
        for key, val in organic["ports.obl"]["values"].items()
        if isinstance(val, dict) and val.get("kind") == "line"
    }
    require(len(port_lines) == 61 and all(sq > 0 for sq in port_lines.values()), port_lines)
    port_witness = [j for j in organic["ports.obl"]["judgments"] if j["head"] == "witness"]
    require(len(port_witness) == 40, len(port_witness))
    require(
        all(int(j["evidence"]["sq"]) == 0 and j["verdict"] == "proved" for j in port_witness if j["mode"] == "prove"),
        port_witness,
    )
    require(
        all(int(j["evidence"]["sq"]) > 0 and j["verdict"] == "refuted" for j in port_witness if j["mode"] == "refute"),
        port_witness,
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
    cxv = cxv_receipt()
    cxvi = cxvi_receipt()
    cxvii = late_core_receipt(
        "core-cxvii-historical-port-generation",
        "replay.py",
        ["rational port generation, boundary charts 1584", "exact geometric determinant / dyadic intersections 43512"],
    )
    cxviii = late_core_receipt(
        "core-cxviii-entropy-fusion-causal",
        "replay.py",
        ["signed-pair anticommutators and F09/causal squares 33856"],
    )
    cxix = late_core_receipt(
        "core-cxix-holonomy-temperature-fusion",
        "replay.py",
        ["rational holonomy and thermal/spectral variance checks 359"],
    )
    cxx = late_core_receipt(
        "core-cxx-l2l3-thermal-fusion",
        "replay.py",
        ["R046 restricted one-cell spectral/motion numerical checks 245"],
    )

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
        "cxv": cxv,
        "cxvi": cxvi,
        "cxvii": cxvii,
        "cxviii": cxviii,
        "cxix": cxix,
        "cxx": cxx,
        "scope": (
            "Organic native banks write no read arrays. Cleavage and expression emerge from "
            "compare and change. Shared-port witnesses have square zero. Disjoint pairs emit "
            "negative witness squares. turn(p6) flips the native nappe bit. Lean checks the "
            "traceless square, ConeSign, and NappeSpinLift. CXV and CXVI replay the unlabelled "
            "twist and the Clifford nappe. Chart bits and IsCell labels remain controls."
        ),
    }
    (RECEIPTS / "replay.json").write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n")
    print("Refused individual reversals:", inversions)
    print("PASS force-geometry-claim replay")


if __name__ == "__main__":
    main()
