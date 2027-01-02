#!/usr/bin/env python3
"""Native nappe turn flips the C76 nappe character and leaves the quaternionic characters fixed."""
from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"
NAPPE = HERE / "native-source-nappe.obl"
J8 = (22, 41, 73, 134, 97, 146, 148, 104)
ORBIT = [4, 7, 5, 58, 16, 19, 17, 46, 68, 71, 69, 122, 80, 83, 81, 110]


def B(x, y):
    return sum((J8[i] & y).bit_count() for i in range(8) if (x >> i) & 1) & 1


def turn(actor, grade):
    return grade ^ actor if B(actor, grade) else grade


def chars(grade):
    delta = grade ^ 4
    return (B(1, delta), B(3, delta), B(143, delta), B(128, delta))


def prefix() -> list[str]:
    if NAPPE.exists():
        lines = NAPPE.read_text().splitlines()
    else:
        raw = subprocess.check_output(
            ["git", "show", "origin/main:canonical/fixture/nappe.obl"], cwd=ROOT, text=True
        )
        lines = raw.splitlines()
    cut = next(i for i, line in enumerate(lines) if line.startswith("case before"))
    return lines[: cut + 1]


def readers() -> list[str]:
    return [
        "low=other(p0, other(p1, other(p2, p3)))",
        "reader_s=other(p7, low)",
    ]


def char_reads(case_name: str, suffix: str) -> list[str]:
    # Raw port comparisons. Readers 1 and 3 have baseline 1 against probe 4,
    # so these columns are the complements of the CXII characters x and y.
    # A constant baseline does not change which characters a turn preserves.
    return [
        "read x_%s = compare(p0, %s)" % (suffix, case_name),
        "read y_%s = compare(a3, %s)" % (suffix, case_name),
        "read s_%s = compare(reader_s, %s)" % (suffix, case_name),
        "read a_%s = compare(p7, %s)" % (suffix, case_name),
    ]


def program_clean() -> str:
    lines = prefix() + readers()
    for i in range(16):
        lines.append("c64_%d=turn(p6, g%d)" % (i, i))
    lines.append("case after64 = [%s]" % ",".join("c64_%d" % i for i in range(16)))
    lines += char_reads("before", "before")
    lines += char_reads("after64", "after")
    lines += [
        "prove force(a_before, 0, a_after, 1)",
        "prove force(a_before, 1, a_after, 0)",
        "prove covers(x_before, x_after)",
        "prove force(x_before, 0, x_after, 0)",
        "prove covers(y_before, y_after)",
        "prove force(y_before, 0, y_after, 0)",
        "prove covers(s_before, s_after)",
        "prove force(s_before, 0, s_after, 0)",
    ]
    return "\n".join(lines) + "\n"


def program_center() -> str:
    lines = prefix() + readers()
    for i in range(16):
        lines.append("c84_%d=turn(a84, g%d)" % (i, i))
    lines.append("case after84 = [%s]" % ",".join("c84_%d" % i for i in range(16)))
    lines += char_reads("before", "before")
    lines += char_reads("after84", "after")
    lines += [
        "prove force(a_before, 0, a_after, 1)",
        "prove force(s_before, 0, s_after, 1)",
        "prove covers(x_before, x_after)",
        "prove covers(y_before, y_after)",
    ]
    return "\n".join(lines) + "\n"


def program_collision() -> str:
    # Constant nappe flip on both halves. Center changes only on the actor-84 half.
    nappe = [1] * 32
    center = [0] * 16 + [1] * 16
    return "\n".join(
        [
            "model NappeCollision { port [a,b] compare = [[0, 1],[1, 0]] }",
            "read nappe_flipped = [%s]" % ",".join(str(v) for v in nappe),
            "read center_changed = [%s]" % ",".join(str(v) for v in center),
            "refute covers(nappe_flipped, center_changed)",
            'prove force(nappe_flipped, 1, center_changed, "free")',
        ]
    ) + "\n"


def program_annulus() -> str:
    return "\n".join(
        [
            "model AnnulusSector { port [a,b] compare = [[0, 1],[1, 0]] }",
            "read sector = [0,0,1,1,0,0,1,1]",
            "read sector_C = [0,0,1,1,0,0,1,1]",
            "read sector_W = [1,1,0,0,1,1,0,0]",
            "prove covers(sector, sector_C)",
            "prove force(sector, 0, sector_C, 0)",
            "prove covers(sector, sector_W)",
            "prove force(sector, 0, sector_W, 1)",
        ]
    ) + "\n"


def algebra():
    clean = []
    for actor in range(1, 256):
        if all(chars(grade)[3] != chars(turn(actor, grade))[3] for grade in ORBIT):
            keeps = all(chars(grade)[:3] == chars(turn(actor, grade))[:3] for grade in ORBIT)
            clean.append((actor, keeps))
    if clean != [(64, True), (84, False)]:
        raise SystemExit("unexpected nappe-flip actors %r" % (clean,))
    if [turn(64, grade) for grade in ORBIT] != [grade ^ 64 for grade in ORBIT]:
        raise SystemExit("actor 64 does not translate the orbit by 64")
    if any(chars(turn(64, grade))[:3] != chars(grade)[:3] for grade in ORBIT):
        raise SystemExit("actor 64 changed a quaternionic character")
    if any(chars(turn(84, grade))[2] == chars(grade)[2] for grade in ORBIT):
        raise SystemExit("actor 84 failed to flip the center")

    i2 = np.eye(2, dtype=int)
    j2 = np.array([[0, -1], [1, 0]])
    zero = np.zeros((2, 2), dtype=int)
    block = lambda a, b: np.block([[a, zero], [zero, b]])
    c = np.kron(i2, block(i2, -i2))
    w = np.kron(i2, np.block([[zero, i2], [i2, zero]]))
    sector = [0 if c[i, i] > 0 else 1 for i in range(8)]
    sector_c = []
    sector_w = []
    for i in range(8):
        dst_c = int(np.where(c[:, i] != 0)[0][0])
        dst_w = int(np.where(w[:, i] != 0)[0][0])
        sector_c.append(0 if c[dst_c, dst_c] > 0 else 1)
        sector_w.append(0 if c[dst_w, dst_w] > 0 else 1)
    if sector_c != sector or sector_w != [1 - bit for bit in sector]:
        raise SystemExit("annulus C and W do not split the sector")
    return {"nappe_flip_actors": [64, 84], "clean_actor": 64}


def run(path: Path):
    proc = subprocess.run([str(BIN), "run", str(path)], capture_output=True, text=True, timeout=90)
    if proc.returncode != 0:
        raise SystemExit(proc.stderr or proc.stdout)
    data = json.loads(proc.stdout)["payload"]["result"]
    if not data["all_satisfied"] or not all(item["satisfied"] for item in data["judgments"]):
        raise SystemExit("native judgment failed in %s" % path.name)
    return data


def invert(path: Path, data) -> int:
    lines = path.read_text().splitlines(keepends=True)
    count = 0
    with tempfile.TemporaryDirectory() as tmp:
        test = Path(tmp) / "negative.obl"
        for i, line in enumerate(lines):
            stripped = line.lstrip()
            if not (stripped.startswith("prove ") or stripped.startswith("refute ")):
                continue
            flipped = ("refute" if stripped.startswith("prove") else "prove") + stripped[stripped.index(" ") :]
            test.write_text("".join(lines[:i] + [flipped] + lines[i + 1 :]))
            proc = subprocess.run([str(BIN), "run", str(test)], capture_output=True, text=True, timeout=90)
            if proc.returncode != 2 or "did not match computed verdict" not in proc.stderr:
                raise SystemExit((path.name, i, proc.stderr))
            count += 1
    if count != len(data["judgments"]):
        raise SystemExit("inversion count for %s" % path.name)
    return count


def check_images(data, actor_key_prefix: str, actor: int):
    values = data["values"]
    for i, grade in enumerate(ORBIT):
        got = values["%s_%d" % (actor_key_prefix, i)]["coord"]
        if got != turn(actor, grade):
            raise SystemExit("native turn image mismatch")


def main():
    if not BIN.exists():
        raise SystemExit("missing interpreter %s" % BIN)
    counts = algebra()
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    programs = {
        "clean-nappe.obl": program_clean(),
        "center-nappe.obl": program_center(),
        "nappe-collision.obl": program_collision(),
        "annulus-sector.obl": program_annulus(),
    }
    judgments = 0
    inversions = 0
    for name, text in programs.items():
        path = native / name
        path.write_text(text)
        data = run(path)
        if name == "clean-nappe.obl":
            check_images(data, "c64", 64)
            if data["values"]["a_after"] != [1 - bit for bit in data["values"]["a_before"]]:
                raise SystemExit("native nappe bit did not flip")
            if data["values"]["s_after"] != data["values"]["s_before"]:
                raise SystemExit("native center changed under actor 64")
        if name == "center-nappe.obl":
            check_images(data, "c84", 84)
            if data["values"]["s_after"] != [1 - bit for bit in data["values"]["s_before"]]:
                raise SystemExit("native center did not flip under actor 84")
        if name == "nappe-collision.obl":
            if data["judgments"][0]["evidence"].get("collision") != [0, 16]:
                raise SystemExit("unexpected collision")
        judgments += len(data["judgments"])
        inversions += invert(path, data)
    result = {
        "orbit": ORBIT,
        "counts": counts,
        "judgments": judgments,
        "inversions": inversions,
        "scope": "Actor 64 is the unique native turn that flips the C76 nappe character and preserves x, y and s. Annulus C preserves the geometric sector. The Boolean nappe flip is not the annulus operator W.",
    }
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
