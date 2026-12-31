"""Re-execute six pinned unedited Blueprint 13 programs, without running upstream tooling."""
from hashlib import sha256
import argparse
import json
import os
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import check_output

PIN = "4612506b8e35fbcd73c82e186bb8be203c27221f"
CLI = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PINS = {
    "native/Live": "60244d3079e610f685ee64544c9c9a5b003ed9a32243553b8c56f542827c8295",
    "native/Suppress": "48dbb918a2580d7a75986a86d41046108d255ca3bee7512f61c7f1c3bb7ddb1c",
    "native/Substitute": "72908c54cf53557a3dd3ee93e6c00be6c89b38c4b8d1ed33c72a89b7d4541353",
    "consumer/Sample1": "251cafe00aa8e589f3254337ca6d00c780402f9fbd1ecb76a8c0b316fe207e54",
    "consumer/Bypass": "46e0d2997d0264d74567a2e13156052e820659ab2b7d878f4a5a5c5add76e2d7",
    "consumer/NoReturn": "232c36d3e183e1b150f3af303b0aab6e9b40946670da6c71e7cc9fb8d08e2700",
}
HERE = Path(__file__).resolve().parent


def replay(binary):
    assert sha256(binary.read_bytes()).hexdigest() == CLI
    runs, logs = {}, {}
    with TemporaryDirectory() as w:
        for path, expected in PINS.items():
            src = check_output(["git", "show", f"{PIN}:new/blueprint-reference/{path}.obl"],cwd=os.environ.get("OBELISK_PEER_REPO",HERE))
            assert sha256(src).hexdigest() == expected
            f = Path(w) / (Path(path).name + ".obl")
            f.write_bytes(src)
            raw = check_output([binary,"run",f.name],cwd=w,timeout=60)
            msg = json.loads(raw)["payload"]
            assert msg["input"]["source_sha256"] == expected and msg["result"]["all_satisfied"]
            runs[f.stem] = msg["result"]["values"]
            logs[f.stem] = dict(source=expected, output=sha256(raw).hexdigest(), bytes=len(src))
    a,b,c = [runs[k] for k in ("Sample1","Bypass","NoReturn")]
    assert a.keys() == b.keys() == c.keys()
    changed = lambda x: sorted(k for k in a if x[k] != a[k])
    assert changed(b) == ["cbActive15","traceProbe3"]
    assert a["cbActive15"] == c["cbActive15"] and b["cbActive15"] == a["cbSite15"]
    assert a["cbSite15"]["answers"] == a["cbTag"]["answers"]
    assert [x["cbActive15"]["answers"][15] for x in [a,b,c]] == [1,0,1]
    assert [x["cbReply"]["answers"][0] for x in [a,b,c]] == [1,1,0]
    consumers = [{"name":name, "active":r["cbActive15"]["answers"][15],
                  "reply":r["cbReply"]["answers"][0],"changed":changed(r)}
                 for name,r in zip(("Sample1","Bypass","NoReturn"),(a,b,c))]
    x,y,z = [runs[k] for k in ("Live","Suppress","Substitute")]
    assert all(x[k] == z[k] for k in ("echoTag","seen","carry"))
    assert z["returned"]["name"] in x["returned"]["item_representatives"]
    assert x["echoTag"] == y["echoTag"] and x["seen"] != y["seen"]
    assert [v["bySlot"][4] for v in [x,y,z]] == [1,0,0]
    assert [v["byF"][5] for v in [x,y,z]] == [1,0,0]
    assert [v["byF"][1] for v in [x,y,z]] == [1,0,1]
    issuers = [{"name":name, "active":r["bySlot"][4], "private":r["byF"][1],
                "probes":{k:r[k] for k in ("byF","byY","bySlot")}}
               for name,r in zip(("Live","Suppress","Substitute"),(x,y,z))]
    return dict(pin=PIN,cli=CLI,runs=logs,consumer=consumers,issuer=issuers)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    doc = (json.dumps(replay(args.binary.resolve()),indent=2)+"\n").encode()
    dst = HERE/"peer.json"
    if args.record:
        dst.write_bytes(doc)
    assert dst.read_bytes()==doc
    print("Six Blueprint 13 runs, site 15 bypass and missing return, site 26 suppress and substitute")
    print(sha256(doc).hexdigest(), " peer.json")
