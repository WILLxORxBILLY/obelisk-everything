"""Query the pinned Lean dependency graph and bounded hypothesis checks. Data only."""

import gzip
import hashlib
import json
from collections import deque

from .boundary import Invalid
from .snapshot import ROOT, schema

DIGEST = "51d2b03c0da11451df66d66e3c0158ae53f1914f30dc21e12fe3a5dbaf202d1f"
AREAS = [
    "Sandwich boundary",
    "Memory minimal models",
    "Gödel and square class",
    "Emergence",
    "Games",
    "Memory law",
    "Knots and braids",
    "Information",
    "GR and tunnelling",
    "Toric code",
]
SCOPE = (
    "Extracted with v6 DepGraph.lean and Sat.lean on the staged live build. "
    "sat means the bounded test found satisfiable hypotheses. open, open-data and open-prop are inconclusive. "
    "This lookup does no fresh checking. Use lean_declaration to inspect a theorem."
)


def graph():
    data = (ROOT / "_graph.json.gz").read_bytes()
    if hashlib.sha256(data).hexdigest() != DIGEST:
        raise Invalid("Dependency data integrity check failed.")
    return json.loads(gzip.decompress(data))


def _supplied(data):
    nodes = data["nodes"]
    if data.get("view") == "bridges" or "hypotheses" in data:
        raise Invalid("Hypothesis audit records are available only on the pinned graph.")
    keys = [r["name"] for r in nodes]
    if len(keys) != len(set(keys)):
        raise Invalid("Node names must be distinct.")
    rows = {}
    degrees = []
    for row in nodes:
        links = row.get("statement", [])
        more = row.get("body", [])
        if len(set(links + more)) != len(links) + len(more) or any(j >= len(keys) for j in links + more):
            raise Invalid("Use distinct zero-based dependency indices in the supplied graph.")
        rows[row["name"]] = [
            "supplied",
            row.get("kind", "theorem"),
            None,
            None,
            [keys[i] for i in links],
            [keys[i] for i in more],
        ]
        degrees.append(len(links) + len(more))
    # The graph is data. No names from it enter the Lean kernel or the trusted index.
    used_by = [[] for _ in nodes]
    for i, node in enumerate(nodes):
        for j in node.get("statement", []) + node.get("body", []):
            used_by[j].append(i)
    queue = deque(i for i, degree in enumerate(degrees) if not degree)
    layers = [0] * len(nodes)
    while queue:
        i = queue.popleft()
        for j in used_by[i]:
            degrees[j] -= 1
            layers[j] = max(layers[j], layers[i] + 1)
            if not degrees[j]:
                queue.append(j)
    return {
        "rows": rows,
        "meta": {
            "decls": len(rows),
            "statement_edges": sum(len(v[4]) for v in rows.values()),
            "body_edges": sum(len(v[5]) for v in rows.values()),
            "acyclic": not any(degrees),
        },
        "summary": [None if d else layers[i] for i, d in enumerate(degrees)],
    }


def lookup(data):
    custom = "nodes" in data
    scope = (
        "User-supplied dependency graph. Layers are zero-based and null for nodes in or depending on cycles. No Lean checking."
        if custom
        else SCOPE
    )
    if custom:
        index = _supplied(data)
    elif data.get("view") == "bridges":
        from .bridge_audit import audit

        return audit(data)
    else:
        index = graph()
    rows = index["rows"]
    if custom and data.get("view", "summary") == "summary":
        return {"graph": index["meta"], "layers": index["summary"], "scope": scope}

    start = data.get("offset", 0)
    mode = data.get("view", "summary")
    if mode == "summary":
        return {
            "graph": index["meta"],
            "layers": index["summary"],
            "audit_all_theorem_constants": index["audit"],
            "numbered_areas": {str(i): v for i, v in enumerate(AREAS, 1)},
            "area_pairs": index["joins"],
            "scope": scope,
        }
    name = data.get("name")
    if mode == "search":
        term = data.get("query", "").casefold()
        hits = [
            {"name": n, "module": m, "kind": k, "line": ln, "hypotheses": status}
            for n, (m, k, ln, status, _, _) in rows.items()
            if term in (n + " " + m).casefold() and data.get("hypotheses", status) == status
        ]
        return {
            "matches": len(hits),
            "items": hits[start : start + 30],
            "next_offset": start + 30 if start + 30 < len(hits) else None,
            "scope": scope,
        }
    if name not in rows:
        raise Invalid("Select an exact graph name using lean_graph with view search.")
    module, kind, line, status, ty, pf = rows[name]
    info = {"name": name, "module": module, "kind": kind, "line": line, "hypotheses": status, "scope": scope}
    if mode == "direct":
        links = [["statement", n] for n in ty] + [["proof_or_body", n] for n in pf]
    elif mode == "users":
        links = [
            ["statement" if name in t else "proof_or_body", n]
            for n, (*_, t, p) in rows.items()
            if name in t or name in p
        ]
    else:
        dest = data.get("target")
        if dest not in rows:
            raise Invalid("Select a target from the same graph.")
        # Breadth first search from the user to what it depends upon.
        parents = {name: None}
        q = deque([name])
        while q and dest not in parents:
            node = q.popleft()
            if node not in rows:
                continue
            for child in rows[node][4] + rows[node][5]:
                if child not in parents:
                    parents[child] = node
                    q.append(child)
        path = []
        if dest in parents:
            while dest is not None:
                path.append(dest)
                dest = parents[dest]
        return {**info, "depends_on_target": bool(path), "path": list(reversed(path))}
    return {
        **info,
        "links": links[start : start + 60],
        "count": len(links),
        "next_offset": start + 60 if start + 60 < len(links) else None,
    }


_NAME = {"type": "string", "minLength": 1, "maxLength": 120}
_INDEX_LIST = {"type": "array", "maxItems": 128, "items": {"type": "integer", "minimum": 0, "maximum": 255}}
_NODES = {
    "type": "array",
    "minItems": 1,
    "maxItems": 256,
    "items": schema(
        {
            "name": {"type": "string", "minLength": 1, "maxLength": 64, "pattern": "^[a-zA-Z0-9_.-]+$"},
            "statement": _INDEX_LIST,
            "body": _INDEX_LIST,
            "kind": {"enum": ["theorem", "definition"]},
        },
        "name",
    ),
}
TOOLS = {
    "lean_graph": (
        "Trace dependencies, hypotheses and joins in live v6. view summary for areas, search by query, direct or users by exact name, path from name to target. Use bridges for the separate core-only hypothesis audit. Optionally supply nodes with statement and body dependency indices for local graph analysis only.",
        schema(
            {
                "view": {
                    "type": "string",
                    "enum": ["summary", "search", "direct", "users", "path", "bridges"],
                },
                "nodes": _NODES,
                "name": _NAME,
                "target": _NAME,
                "query": _NAME,
                "hypotheses": {"type": "string", "enum": ["sat", "open", "open-prop", "open-data", "unsat"]},
                "offset": {"type": "integer", "minimum": 0, "maximum": 100000},
            }
        ),
        lookup,
    )
}
