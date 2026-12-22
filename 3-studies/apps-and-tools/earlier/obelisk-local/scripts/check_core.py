"""Apply Obelisk recovery, closure and composition to the signed word product itself."""

import itertools
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def call(tool, **data):
    raw = json.dumps({"tool": tool, "input": data}).encode()
    return json.loads(subprocess.check_output([ROOT / "obelisk", "run", "--receipt"], input=raw, timeout=50))


def main():
    if not __debug__:
        raise SystemExit("Use assertions for this replay")
    words = [
        {"x": str(x), "z": str(z), "p": p} for x, z, p in itertools.product(range(2), range(2), range(4))
    ]
    pairs = list(itertools.product(range(16), repeat=2))
    products = []
    for i in (0, 128):
        products += call("core_algebra", words=words, products=pairs[i : i + 128])["result"]["products"]
    ids = [words.index(w) for w in products]
    table = [ids[i : i + 16] for i in range(0, 256, 16)]
    for i, j in pairs:
        for k in range(16):
            assert table[table[i][j]][k] == table[i][table[j][k]]
    print(
        "record\tcurrent_classes\tclosed_states\tfull_word_recovered_after_closure\tcomposition_checks\tsha256"
    )
    for label, records, size in [
        ("position", [w["x"] for w in words], 2),
        ("both_masks", [[w["x"], w["z"]] for w in words], 4),
        ("central_sign_bit", [w["p"] // 2 for w in words], 16),
        ("full_word", words, 16),
    ]:
        report = call("core_compile", records=records, targets=words, table=table)
        r = report["result"]
        m = r["memory"]
        c = m["state_ids"]
        assert m["states"] == size
        out = call(
            "core_apply", program=m["compose"], ids=[c[i] for i, j in pairs], right=[c[j] for i, j in pairs]
        )["result"]["outputs"]
        assert out == [c[t] for t in ids]
        if size == 16:
            assert call("core_apply", program=m["target"]["decoder"], ids=out)["result"]["outputs"] == ids
        else:
            i, j = m["target"]["collision"]
            assert c[i] == c[j] and words[i] != words[j]
        print(label, len(set(r["record_ids"])), size, int(size == 16), len(out), report["sha256"], sep="\t")


if __name__ == "__main__":
    main()
