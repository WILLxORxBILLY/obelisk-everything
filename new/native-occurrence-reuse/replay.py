"""Replay native occurrence banks, inverse controls, and the independent F18 check."""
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
RECEIPTS = ROOT / "receipts"
FIGURES = ROOT / "figures"
WORK = Path(sp.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=REPO, text=True).strip())
BIN = WORK / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"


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
    require(result.returncode == 0, f"{path.name}: {result.stderr}")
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


def svg_plane(path):
    # Rank-2 profiles as a square. Horizontal arrows are turn(A): 0 and A fixed, B and A+B swapped.
    labels = [("0", 80, 80), ("A", 240, 80), ("B", 80, 240), ("A+B", 240, 240)]
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 360" role="img" aria-label="Turn A on the four-profile plane">',
        '<rect width="420" height="360" fill="#f7f4ee"/>',
        '<text x="24" y="32" font-family="Georgia, serif" font-size="18">turn(A) on the four profiles</text>',
        '<text x="24" y="52" font-family="Georgia, serif" font-size="12">Fixed: 0 and A. Moved: B and A+B.</text>',
        '<line x1="80" y1="240" x2="240" y2="240" stroke="#1f4e79" stroke-width="2"/>',
        '<polygon points="232,234 248,240 232,246" fill="#1f4e79"/>',
        '<line x1="240" y1="256" x2="80" y2="256" stroke="#1f4e79" stroke-width="2"/>',
        '<polygon points="88,250 72,256 88,262" fill="#1f4e79"/>',
        '<circle cx="80" cy="80" r="22" fill="#d9e6d3" stroke="#2f4f2f"/>',
        '<circle cx="240" cy="80" r="22" fill="#d9e6d3" stroke="#2f4f2f"/>',
        '<circle cx="80" cy="240" r="22" fill="#f3d6c6" stroke="#7a3b1e"/>',
        '<circle cx="240" cy="240" r="22" fill="#f3d6c6" stroke="#7a3b1e"/>',
    ]
    for name, x, y in labels:
        parts.append(
            f'<text x="{x}" y="{y + 5}" text-anchor="middle" font-family="Georgia, serif" font-size="14">{name}</text>'
        )
    parts.append(
        '<text x="24" y="320" font-family="Georgia, serif" font-size="12">Green: idle and enacted agree after the turn. Clay: the turn moves the profile.</text>'
    )
    parts.append(
        '<text x="24" y="340" font-family="Georgia, serif" font-size="12">Native collision for issuance remains on the green locus even after a complete re-read.</text>'
    )
    parts.append("</svg>")
    path.write_text("\n".join(parts) + "\n")


def svg_records(path, independent):
    rows = [
        ("Original complete comparisons cover issuance", "no", "collision [0,1]"),
        ("Original + current comparisons cover issuance", "no", "fixed locus remains free"),
        ("Joint record on moved original B or A+B", "yes", "native force 0 or 1"),
        ("Detected displacement forces issuance", "yes", "moved=1"),
        ("Silent displacement forces idle", "no", "fixed enacted worlds remain"),
        ("Original record covers later answer v_now", "no", "collision [4,5]"),
        ("Compiled future memory answers occurrence", "no", "different target"),
        ("Rank-4 complete re-read covers issuance", "no", "collision [0,1], 8 fixed profiles"),
    ]
    y = 70
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" role="img" aria-label="Native occurrence and reuse judgments">',
        '<rect width="760" height="420" fill="#f7f4ee"/>',
        '<text x="24" y="32" font-family="Georgia, serif" font-size="18">What each native record can answer</text>',
        '<text x="24" y="52" font-family="Georgia, serif" font-size="12">Source: Fundamental replay of new/native-occurrence-reuse/native</text>',
        '<text x="24" y="68" font-family="Georgia, serif" font-size="12">Question</text>',
        '<text x="470" y="68" font-family="Georgia, serif" font-size="12">Answer</text>',
        '<text x="540" y="68" font-family="Georgia, serif" font-size="12">Witness</text>',
    ]
    for question, answer, witness in rows:
        y += 36
        parts.append(f'<text x="24" y="{y}" font-family="Georgia, serif" font-size="13">{question}</text>')
        parts.append(f'<text x="470" y="{y}" font-family="Georgia, serif" font-size="13">{answer}</text>')
        parts.append(f'<text x="540" y="{y}" font-family="Georgia, serif" font-size="13">{witness}</text>')
    parts.append(
        f'<text x="24" y="400" font-family="Georgia, serif" font-size="12">Independent check: rank-4 fixed profiles = {independent["rank4_fixed_profiles"]}, displacement ones = {independent["rank4_displacement_ones"]}.</text>'
    )
    parts.append("</svg>")
    path.write_text("\n".join(parts) + "\n")


def main():
    build()
    RECEIPTS.mkdir(exist_ok=True)
    FIGURES.mkdir(exist_ok=True)
    native = {}
    inversions = 0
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
            ],
            "values": {
                key: data["values"][key]
                for key in data["values"]
                if key in {"issued", "joint", "moved", "v_now", "v_orig", "q_turn_a", "full"}
            },
        }
        inversions += invert(path, data)
        print(path.name, len(data["judgments"]), "accepted")

    independent = check()
    rank2 = native["occurrence-rank2.obl"]["judgments"]
    collisions = [j["evidence"]["collision"] for j in rank2 if "collision" in j["evidence"]]
    require(collisions[0] == [0, 1] and [0, 1] in collisions, collisions)
    require([4, 5] in collisions, collisions)
    require(independent["rank2_issued_collision_joint"] == [0, 1], independent)
    require(independent["rank4_issued_collision_joint"] == [0, 1], independent)
    require(
        native["four-cases.obl"]["judgments"][0]["evidence"]["collision"] == [2, 3],
        native["four-cases.obl"],
    )
    require(
        native["future-memory.obl"]["values"]["q_turn_a"]["num_classes"] == 3,
        native["future-memory.obl"],
    )

    svg_plane(FIGURES / "turn-a-plane.svg")
    svg_records(FIGURES / "record-answers.svg", independent)
    receipt = {
        "toolchain": {
            "python": sys.version.split()[0],
            "rust": sp.check_output(["rustc", "--version"], text=True).strip(),
            "interpreter": "obelisk-lang",
        },
        "native": native,
        "inversions": inversions,
        "independent": independent,
        "scope": "Finite native collisions and repairs on the stated banks. A07, U04 and U22 remain open.",
    }
    (RECEIPTS / "replay.json").write_text(json.dumps(receipt, indent=2, sort_keys=True) + "\n")
    print("Refused individual reversals:", inversions)
    print("PASS native occurrence replay")


if __name__ == "__main__":
    main()
