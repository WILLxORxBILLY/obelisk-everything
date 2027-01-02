"""Build the explicit source-to-capability inventory. No research code is imported."""

import ast
import csv
import hashlib
from pathlib import Path

from obelisk_local.snapshot import EXT_BASE, extensions, extra_access

ROOT = Path(__file__).resolve().parents[1]


def main():
    with extensions() as z, (ROOT / "docs/extension-access.tsv").open("w") as out:
        w = csv.writer(out, delimiter="\t", lineterminator="\n")
        w.writerow(
            ["id", "canonical_source", "packaged_sha256", "direct_access", "top_level_python_functions"]
        )
        for i, name in enumerate(sorted(z.namelist()), EXT_BASE):
            meta = extra_access(name)
            direct = meta.get("check_with") or meta.get("numerical_tool") or "source only"
            raw = z.read(name)
            functions = ""
            if name.endswith(".py"):
                try:
                    tree = ast.parse(raw)
                    functions = ",".join(
                        n.name for n in tree.body if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef))
                    )
                except SyntaxError:
                    functions = "unparsed"
            w.writerow([i, name, hashlib.sha256(raw).hexdigest(), direct, functions])


if __name__ == "__main__":
    main()
