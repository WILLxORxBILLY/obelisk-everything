"""Rebuild the two December Pluto releases from a committed checkout and capture archive."""

import argparse
import errno
import hashlib
import json
import os
from pathlib import Path
import socket
import subprocess
import sys
import tarfile

REF = Path("lab/pluto_reference")
BLIND = Path("lab/pluto_blind_reading")
EVIDENCE = BLIND / "evidence"
AUDIT = Path("reviews/pluto-offline")


def read_json(path):
    return json.loads(path.read_bytes())


def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def check(path, expected):
    actual = sha(path)
    if actual != expected:
        raise ValueError(f"{path}: expected {expected}, got {actual}")
    return actual


def check_list(path, base):
    for line in path.read_text().splitlines():
        digest, name = line.split(maxsplit=1)
        check(base / name, digest)


def verify(archive, out):
    # The enclosing OS network policy applies to these probes and all child processes.
    for host in ("127.0.0.1", "192.0.2.1"):
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            error = sock.connect_ex((host, 9))
        if error not in (errno.EPERM, errno.EACCES):
            raise RuntimeError(f"Network-denial probe for {host} returned {error}")
    print("Network access denied on loopback and external IPv4", flush=True)
    root = Path(__file__).resolve().parents[2]
    head = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=root, text=True).strip()
    subprocess.run(["git", "diff", "--quiet", "HEAD", "--"], cwd=root, check=True)
    out.mkdir(parents=True, exist_ok=False)
    stage = out / "workspace"
    stage.mkdir()
    with subprocess.Popen(
        ["git", "archive", head, "engine", str(REF), str(BLIND), str(AUDIT)],
        cwd=root, stdout=subprocess.PIPE
    ) as process:
        with tarfile.open(fileobj=process.stdout, mode="r|") as tree:
            tree.extractall(stage, filter="data")
        if process.wait():
            raise RuntimeError("Could not export the committed inputs")

    index = read_json(stage / AUDIT / "archive.json")
    check(archive, index["sha256"])
    with tarfile.open(archive, "r:gz") as bundle:
        members = bundle.getmembers()
        names = sorted(member.name for member in members)
        if names != sorted(index["members"]) or not all(m.isfile() for m in members):
            raise ValueError("Capture archive inventory mismatch")
        bundle.extractall(stage, members=members, filter="data")
    for name, digest in index["members"].items():
        check(stage / name, digest)
    subprocess.run(["git", "apply", str(stage / AUDIT / "frozen-engine.patch")],
                   cwd=stage, check=True)
    for manifest, base in [(BLIND / "seal.sha256", BLIND),
                           (BLIND / "readers/SHA256SUMS", Path(".")),
                           (BLIND / "replay/FREEZE.sha256", Path(".")),
                           (EVIDENCE / "source/SHA256SUMS", EVIDENCE / "source")]:
        check_list(stage / manifest, stage / base)

    env = {**os.environ, "PYTHONPATH": str(stage), "PYTHONNOUSERSITE": "1",
           "PYTHONDONTWRITEBYTECODE": "1"}
    def run(*args):
        subprocess.run([sys.executable, "-B", *args], cwd=stage, env=env, check=True)

    run(REF / "data/verify.py")
    run(EVIDENCE / "source/verify.py")
    ref_receipt = read_json(stage / AUDIT / "reference-release.json")["inputs"]
    blind_receipt = read_json(stage / EVIDENCE / "final-verification.json")
    for arm, flags in [("principal", []), ("withheld", ["--withhold", "wiki-71593296-lead"])]:
        run("-m", "lab.pluto_reference.simulate", "--record", out / "records",
            "--out", out / arm, *flags)
    reference = out / "reference.html"
    run("-m", "lab.pluto_reference.build_replay", "--model", out / "principal/model.json",
        "--withheld-model", out / "withheld/model.json", "--out", reference)
    for name in ("lab", "artifact"):
        expected = ref_receipt[name]["sha256"]
        check(stage / ref_receipt[name]["path"], expected)
        check(reference, expected)

    packet = EVIDENCE / "source/packet.jsonl"
    check(stage / packet, blind_receipt["heldout_packet_sha256"])
    keys = [EVIDENCE / name / "labels.jsonl" for name in ("key-a", "key-b")]
    pred = out / "pred"
    run("-m", "lab.pluto_blind_reading.readers.run", "--packet", packet, "--out", pred)
    for name, digest in read_json(stage / EVIDENCE / "predictions-fingerprint.json").items():
        check(stage / EVIDENCE / "predictions" / name, digest)
        check(pred / name, digest)
    scores = out / "scores.json"
    run(BLIND / "run.py", "--packet", packet, "--key1", keys[0], "--key2", keys[1],
        "--keyword", pred / "keyword.jsonl", "--text", pred / "context.jsonl",
        "--state", pred / "lag.jsonl", "--out", scores)
    check(stage / EVIDENCE / "scores-0.json", blind_receipt["score_sha256"])
    check(scores, blind_receipt["score_sha256"])
    run("-m", "lab.pluto_blind_reading.replay.compare", "--packet", packet, "--keys", *keys,
        "--stream", f"keyword={pred}/keyword.jsonl", "--stream", f"text={pred}/context.jsonl",
        "--stream", f"lag={pred}/lag.jsonl", "--out", out / "blind")
    check(stage / BLIND / "replay.html", blind_receipt["html_sha256"])
    check(out / "blind/replay.html", blind_receipt["html_sha256"])
    result = dict(source_commit=head, archive_sha256=index["sha256"],
                  archive_members=len(index["members"]), reference_html_sha256=sha(reference),
                  blind_html_sha256=sha(out / "blind/replay.html"), scores_sha256=sha(scores),
                  packet_n=read_json(scores)["packet_n"], consensus_n=read_json(scores)["agreement"]["consensus_n"])
    print(json.dumps(result, indent=2), flush=True)
    (out / "result.json").write_text(json.dumps(result, indent=2) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("new_output_directory", type=Path)
    args = parser.parse_args()
    verify(args.archive.resolve(), args.new_output_directory.resolve())
