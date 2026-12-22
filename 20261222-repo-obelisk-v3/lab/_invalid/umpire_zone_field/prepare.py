"""Build per-season called-pitch arrays for the umpire zone field benchmark (protocol.md section 6).

Source: Baseball Savant weekly pitch CSVs + MLB Stats API officials + Retrosheet event files, as
used by obelisk-v2/lab/umpire_boundary/prepare.py (same home-plate assignment and exclusions:
resumed games, games with more than one plate umpire, and mid-game plate changes are dropped).

Kept: regular-season called balls and called strikes with finite plate_x, plate_z, sz_bot < sz_top,
inside the edge band |delta| <= EDGE_BAND (delta = signed L-infinity distance outside the rulebook
edge, in rulebook-normalized units; 0.4 is about 4 inches horizontally).

Outputs (too large for the repo, written to OUT): calls_<year>.npz with one row per pitch, sorted by
(umpire, game start, at bat, pitch). coverage.json (small, in this folder) records counts and the
SHA-256 of every input and output file.

Run: .venv/bin/python -I lab/umpire_zone_field/prepare.py /private/tmp/obelisk-umpire-full 2023 2024 2025
"""
from __future__ import annotations

import csv
import hashlib
import json
import math
import re
import sys
import zipfile
from collections import Counter, defaultdict
from datetime import datetime
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
OUT = Path("/private/tmp/obelisk-umpire-zone-field")
EDGE_BAND = 0.4
BALL_R, HALF_W = 0.121, 0.708  # feet: ball radius, half plate width (17 in / 2)
TEAM = dict(ANA="LAA", ARI="AZ", CHA="CWS", CHN="CHC", KCA="KC", LAN="LAD", NYA="NYY", NYN="NYM",
            OAK="OAK", SDN="SD", SFN="SF", SLN="STL", TBA="TB", WAS="WSH")


def assignments(source: Path, year: int):
    """Home-plate umpire per game, exclusions, and (date, team, game number) with mid-game plate changes."""
    games, exclusions, changed = {}, {}, set()
    raw = json.loads((source / f"officials_{year}.json").read_text())
    groups = defaultdict(list)
    for day in raw["dates"]:
        for game in day["games"]:
            if game["gameType"] == "R" and game["status"]["abstractGameState"] == "Final":
                groups[game["gamePk"]].append(game)
    for pk, copies in groups.items():
        officials = {o["official"]["id"] for g in copies for o in g.get("officials", [])
                     if o["officialType"] == "Home Plate"}
        if len(officials) != 1 or any(g.get("resumeDate") or g.get("resumedFromDate") for g in copies):
            exclusions[pk] = "assignment/resumption"
        game = max(copies, key=lambda g: g["gameDate"])
        games[pk] = (game["officialDate"], game["gameDate"],
                     next(iter(officials)) if len(officials) == 1 else None, game["gameNumber"])
    with zipfile.ZipFile(source / f"events_{year}.zip") as archive:
        for name in archive.namelist():
            if not name.endswith((".EVA", ".EVN")):
                continue
            for block in re.split(r"(?m)^id,", archive.read(name).decode("latin1"))[1:]:
                gid = block.splitlines()[0]
                if any("umpchange," in ln.lower() and ",umphome," in ln.lower() for ln in block.splitlines()):
                    changed.add((gid[3:11], TEAM.get(gid[:3], gid[:3]), int(gid[11])))
    return games, exclusions, changed


def normalized(x: float, z: float, lo: float, hi: float):
    """Rulebook-normalized coordinates: the edge (ball touching the zone) is the L-infinity unit square."""
    u = x / (HALF_W + BALL_R)
    v = (z - 0.5 * (lo + hi)) / (0.5 * (hi - lo) + BALL_R)
    return u, v, max(abs(u), abs(v)) - 1.0


def build(source: Path, year: int) -> dict:
    games, exclusions, changes = assignments(source, year)
    rows, seen, matched = {}, set(), set()
    counts = Counter()
    for path in sorted(source.glob(f"savant_{year}-*.csv")):
        with path.open(encoding="utf-8-sig", newline="") as stream:
            for row in csv.DictReader(stream):
                if row["game_type"] != "R":
                    continue
                pk = int(row["game_pk"])
                if pk not in games:
                    counts["unknown_game"] += 1
                    continue
                seen.add(pk)
                date, start, ump, game_number = games[pk]
                hit = {(date.replace("-", ""), row["home_team"], 0),
                       (date.replace("-", ""), row["home_team"], game_number)} & changes
                if hit:
                    matched.update(hit)
                    exclusions.setdefault(pk, "midgame plate change")
                if pk in exclusions or row["description"] not in ("ball", "called_strike"):
                    continue
                try:
                    x, z, lo, hi = (float(row[k]) for k in ("plate_x", "plate_z", "sz_bot", "sz_top"))
                except (TypeError, ValueError):
                    counts["missing_location"] += 1
                    continue
                if not (math.isfinite(x) and math.isfinite(z) and hi > lo):
                    counts["missing_location"] += 1
                    continue
                u, v, delta = normalized(x, z, lo, hi)
                if abs(delta) > EDGE_BAND:
                    continue
                key = (pk, int(row["at_bat_number"]), int(row["pitch_number"]))
                t0 = datetime.fromisoformat(start.replace("Z", "+00:00")).timestamp()
                rec = (ump, t0, *key, x, z, lo, hi, int(row["balls"]), int(row["strikes"]),
                       int(row["stand"] == "L"), int(row["description"] == "called_strike"),
                       int(date.replace("-", "")))
                if key in rows and rows[key] != rec:
                    raise ValueError(f"conflicting duplicate pitch {key}")
                rows[key] = rec
    missing = sorted(set(games) - set(exclusions) - seen)
    recs = sorted(rows.values())
    cols = ["umpire", "start", "game", "pa", "pitch", "plate_x", "plate_z", "sz_bot", "sz_top",
            "balls", "strikes", "stand_left", "strike", "date"]
    arr = {c: np.array([r[i] for r in recs]) for i, c in enumerate(cols)}
    arr["umpire"] = arr["umpire"].astype(np.int64)
    OUT.mkdir(parents=True, exist_ok=True)
    out = OUT / f"calls_{year}.npz"
    np.savez_compressed(out, **arr)
    return {"year": year, "pitches": len(recs), "games": int(len(set(arr["game"].tolist()))),
            "umpires": int(len(set(arr["umpire"].tolist()))), "strike_rate": float(arr["strike"].mean()),
            "excluded_games": len(exclusions), "missing_games": len(missing),
            "unmatched_changes": len(changes - matched), "counts": dict(counts),
            "output": str(out), "output_sha256": hashlib.sha256(out.read_bytes()).hexdigest()}


def main() -> None:
    source = Path(sys.argv[1])
    years = [int(y) for y in sys.argv[2:]]
    summary = {"edge_band": EDGE_BAND, "source": str(source), "seasons": [build(source, y) for y in years]}
    summary["source_sha256"] = {p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                                for p in sorted(source.iterdir())
                                if p.suffix in {".csv", ".json", ".zip"} and any(str(y) in p.name for y in years)}
    (HERE / "coverage.json").write_text(json.dumps(summary, indent=2) + "\n")
    for s in summary["seasons"]:
        print(s["year"], s["pitches"], "pitches", s["games"], "games", s["umpires"], "umpires",
              f"strike rate {s['strike_rate']:.3f}", "excluded", s["excluded_games"],
              "missing", s["missing_games"], "unmatched", s["unmatched_changes"])


if __name__ == "__main__":
    main()
