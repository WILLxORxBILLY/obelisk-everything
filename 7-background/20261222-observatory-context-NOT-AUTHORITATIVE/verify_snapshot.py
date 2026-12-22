"""Read-only integrity checks for the private Observatory snapshot. Python 3.9+."""
from pathlib import Path
import base64
import collections
import gzip
import hashlib
import json
import re

HERE = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise SystemExit("FAIL  " + message)


def read(path):
    return (HERE / path).read_text(encoding="utf-8")


def verify_manifest():
    seen = set()
    total = 0
    for record in read("SHA256SUMS").splitlines():
        expected, name = record.split("  ", 1)
        path = HERE / name
        require(name not in seen and path.resolve().is_relative_to(HERE), name)
        require(path.is_file() and not path.is_symlink(), name)
        seen.add(name)
        data = path.read_bytes()
        require(hashlib.sha256(data).hexdigest() == expected, name)
        total += len(data)
    print(f"OK  {len(seen):,} files, {total:,} bytes, excluding the manifest itself")
    return seen


def verify_conversation():
    messages = [json.loads(line) for line in read("conversation/messages.jsonl").splitlines()]
    require([m["number"] for m in messages] == list(range(1, 223)), "message order")
    counts = collections.Counter(m["role"] for m in messages)
    require(counts == dict(user=25, commentary=180, final_answer=17), "roles")
    images = [i for m in messages for i in m["images"]]
    require(len(images) == 2, "screenshots")
    for name in images:
        require((HERE / "conversation" / name).is_file(), name)
    chapters = sorted((HERE / "conversation").glob("[0-9][0-9].md"))
    require(len(chapters) == 18, "conversation chapter count")
    chapters_text = "\n".join(p.read_text(encoding="utf-8") for p in chapters)
    numbers = re.findall(r"^## (\d{3}) · (?:User|Answer|Progress)$", chapters_text, re.M)
    require(list(map(int, numbers)) == list(range(1, 223)), "reading order")
    for url in re.findall(r"\]\((\.\./[^)#]+)", chapters_text):
        require((HERE / "conversation" / url).exists(), url)
    print("OK  222 messages, 18 chapters and 2 screenshots")


def verify_paths():
    source = json.loads(read("WholePicture/sources.json"))["D"]
    coverage = json.loads(read("WholePicture/coverage.json"))
    for k, n, turns in (("R", 374, 58), ("P", 426, 46)):
        require(len(source[k]) == coverage[k]["nMessages"] == n, k)
        require(coverage[k]["nTurns"] == turns, k)
    require(source["R"][:162] == source["P"][:162], "inherited prefix")
    ids = {(m["loc"], m["line"]) for path in source.values() for m in path}
    require(len(ids) == 638, "distinct source positions")
    images = {i for path in source.values() for m in path for i in m["imgs"]}
    require(len(images) == 8, "notebook reader image count")
    for img in images:
        require((HERE / "WholePicture" / img).is_file(), img)
    print("OK  RECOVERY and PLAN, 638 distinct positions and 8 images")


def verify_readers():
    for directory, expected in (("GrandFinal", 163), ("GrandRead", 226)):
        timeline = json.loads(read(directory + "/timeline.json"))
        reader = read(directory + "/index.html")
        blocks = re.findall(r'"raw":"([A-Za-z0-9+/]+=*)"', reader)
        require(len(blocks) == expected, directory + " embedded records")
        sizes = []
        missing = 0
        for payload in blocks:
            rows = json.loads(gzip.decompress(base64.b64decode(payload, validate=True)))
            sizes.append(len(rows))
            missing += sum(row[-1] == "[excluded]" for row in rows)
        require(sizes[:len(timeline)] == [r["cases"] for r in timeline], directory + " chronology")
        if directory == "GrandRead":
            require(len(timeline) == 178 and sum(sizes[:178]) == 32508, "history total")
            require(missing == sum(r["omitted"] for r in timeline) == 1395, "exclusions")
            require(len(sizes[178:]) == 48 and sum(sizes[178:]) == 391, "additional sources")
        print(f"OK  {directory} reader, {expected} compressed records")


if __name__ == "__main__":
    files = verify_manifest()
    verify_conversation()
    verify_paths()
    verify_readers()
    print("OK ", sum(name.endswith(".obl") for name in files), ".obl files")
