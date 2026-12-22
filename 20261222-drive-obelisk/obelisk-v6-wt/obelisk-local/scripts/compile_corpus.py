"""Translate the bounded subset of original sources and account for every input file."""

import ast
import collections
import csv
import gzip
import hashlib
import json
import re
from pathlib import Path

from obelisk_local.snapshot import EXT_SHA, extensions, sanitized
from obelisk_local.source_vm import ARITHMETIC, BUILTINS, COMPARE, FIELDS, LIBRARIES, METHODS, UNARY

ROOT = Path(__file__).resolve().parents[1]
ACCESS = ROOT / "docs/extension-access.tsv"
SOURCE = ROOT / "src/obelisk_local"
ATTRS = {n for lib in LIBRARIES.values() for n in lib} | {
    n for group in (FIELDS, METHODS) for names in group.values() for n in names
}
NULL = ["Constant", None]
ADAPTERS = {
    "1000223": "core_krylov",
    "1000529": "core_beta_menu",
    "1000554": "core_fibonacci",
    "1000568": "core_turn",
    "1001758": "core_grid",
    "1001153": "core_link_transport",
    "1000740": "core_interpolation",
    "1001696": "core_gram",
    "1001697": "core_gram",
    "1001700": "core_gram",
}


class Unsupported(Exception):
    pass


def tree(node):
    tag = type(node).__name__
    if isinstance(node, ast.Constant):
        if type(node.value) not in (bool, int, float, str, type(None)):
            raise Unsupported(tag + ":" + type(node.value).__name__)
        if (
            type(node.value) is str
            and len(node.value) > 4096
            or type(node.value) is int
            and node.value.bit_length() > 512
        ):
            raise Unsupported("constant_limit")
        return [tag, node.value]
    if isinstance(node, ast.Name):
        return [tag, node.id]
    if isinstance(node, (ast.List, ast.Tuple, ast.Set)):
        return [tag, [tree(x) for x in node.elts]]
    if isinstance(node, ast.Dict) and all(k is not None for k in node.keys):
        return [tag, [[tree(k), tree(v)] for k, v in zip(node.keys, node.values)]]
    if isinstance(node, ast.Attribute):
        if node.attr in ATTRS and node.attr != "format":
            return [tag, tree(node.value), node.attr]
        raise Unsupported("attribute:" + node.attr)
    if isinstance(node, ast.Subscript):
        return [tag, tree(node.value), tree(node.slice)]
    if isinstance(node, ast.Slice):
        return [tag, *(tree(p) if p is not None else None for p in (node.lower, node.upper, node.step))]
    if isinstance(node, ast.BinOp) and type(node.op).__name__ in ARITHMETIC:
        return [tag, type(node.op).__name__, tree(node.left), tree(node.right)]
    if isinstance(node, ast.UnaryOp) and type(node.op).__name__ in UNARY:
        return [tag, type(node.op).__name__, tree(node.operand)]
    if isinstance(node, ast.BoolOp):
        return [tag, type(node.op).__name__, [tree(x) for x in node.values]]
    if isinstance(node, ast.Compare):
        return [
            tag,
            tree(node.left),
            [
                [type(op).__name__, tree(rhs)]
                for op, rhs in zip(node.ops, node.comparators)
                if type(op).__name__ in COMPARE
            ],
        ]
    if isinstance(node, ast.IfExp):
        return [tag, tree(node.test), tree(node.body), tree(node.orelse)]
    if isinstance(node, ast.Call) and all(k.arg is not None for k in node.keywords):
        return [
            tag,
            tree(node.func),
            [
                [isinstance(v, ast.Starred), tree(v.value if isinstance(v, ast.Starred) else v)]
                for v in node.args
            ],
            [[k.arg, tree(k.value)] for k in node.keywords],
        ]
    if isinstance(node, (ast.ListComp, ast.GeneratorExp, ast.SetComp, ast.DictComp)) and not any(
        g.is_async for g in node.generators
    ):
        head = [tree(node.key), tree(node.value)] if isinstance(node, ast.DictComp) else tree(node.elt)
        return [
            tag,
            head,
            [[tree(g.target), tree(g.iter), [tree(x) for x in g.ifs]] for g in node.generators],
        ]
    if isinstance(node, ast.Lambda):
        return ["Closure", signature(node.args, [["Return", tree(node.body)]])]
    if isinstance(node, ast.FunctionDef) and not node.decorator_list:
        return ["LocalDef", node.name, signature(node.args, list(map(tree, node.body)))]
    if isinstance(node, ast.Raise) and node.cause is None and isinstance(node.exc, ast.Call):
        if isinstance(node.exc.func, ast.Name) and node.exc.func.id in {
            "ValueError",
            "RuntimeError",
            "AssertionError",
        }:
            return ["Reject"]
    if isinstance(node, ast.Return):
        return [tag, NULL if node.value is None else tree(node.value)]
    if isinstance(node, (ast.Pass, ast.Break, ast.Continue)):
        return [tag]
    if isinstance(node, (ast.Expr, ast.Assert)):
        return [tag, tree(node.value if isinstance(node, ast.Expr) else node.test)]
    if isinstance(node, ast.Assign):
        return [tag, [tree(v) for v in node.targets], tree(node.value)]
    if isinstance(node, ast.AugAssign) and type(node.op).__name__ in ARITHMETIC:
        # Restrict to side-effect-free index expressions. Avoid evaluating a source call twice.
        if any(isinstance(x, ast.Call) for x in ast.walk(node.target)):
            raise Unsupported("augmented_target")
        return [tag, tree(node.target), type(node.op).__name__, tree(node.value)]
    if isinstance(node, (ast.If, ast.While)):
        return [tag, tree(node.test), list(map(tree, node.body)), list(map(tree, node.orelse))]
    if isinstance(node, ast.For):
        return [
            tag,
            tree(node.target),
            tree(node.iter),
            list(map(tree, node.body)),
            list(map(tree, node.orelse)),
        ]
    raise Unsupported(tag)


def signature(args, body):
    if args.vararg or args.kwarg or args.kwonlyargs or args.posonlyargs:
        raise Unsupported("unsupported_signature")
    names = [v.arg for v in args.args]
    return [
        names,
        {k: tree(v) for k, v in zip(names[len(names) - len(args.defaults) :], args.defaults)},
        body,
    ]


def loads(nodes):
    result = set()

    def scan(node):
        if isinstance(node, ast.Raise):
            return
        if isinstance(node, ast.Name) and isinstance(node.ctx, ast.Load):
            result.add(node.id)
        for sub in ast.iter_child_nodes(node):
            scan(sub)

    for root in nodes:
        scan(root)
    return result


def bind(target, value):
    if isinstance(target, ast.Name):
        return [(target.id, value)]
    if (
        isinstance(target, (ast.List, ast.Tuple))
        and isinstance(value, (ast.List, ast.Tuple))
        and len(target.elts) == len(value.elts)
    ):
        return [pair for t, v in zip(target.elts, value.elts) for pair in bind(t, v)]
    return []


def python_source(raw):
    try:
        module = ast.parse(raw)
    except (ValueError, SyntaxError) as error:
        return {}, {"<module>": f"parse_error:{getattr(error, 'lineno', 0)}"}
    imports = {}
    trans = {}
    deps = {}
    blocked = {}
    bindings = collections.Counter()
    function_lines = {}
    constants = {}
    for node in module.body:
        if isinstance(node, ast.Import):
            for imp in node.names:
                name = imp.asname or imp.name.split(".")[0]
                bindings[name] += 1
                if imp.name in LIBRARIES:
                    imports[name] = [imp.name, None]
        if isinstance(node, ast.ImportFrom):
            for imp in node.names:
                name = imp.asname or imp.name
                bindings[name] += 1
                if not node.level and imp.name in LIBRARIES.get(node.module, {}):
                    imports[name] = [node.module, imp.name]
        if isinstance(node, ast.Assign):
            for target in node.targets:
                pairs = bind(target, node.value)
                if pairs:
                    for name, value in pairs:
                        bindings[name] += 1
                        try:
                            constants[name] = tree(value)
                            deps[name] = loads([value])
                        except Unsupported:
                            pass
                else:
                    bindings.update(
                        x.id
                        for x in ast.walk(target)
                        if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store)
                    )
        if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            bindings[node.name] += 1
        if not isinstance(node, ast.FunctionDef):
            continue
        name = node.name
        try:
            args = node.args
            # Cache decorators would only alter evaluation frequency, but stay with undecorated functions.
            if node.decorator_list or args.vararg or args.kwarg or args.kwonlyargs or args.posonlyargs:
                raise Unsupported("signature_or_decorator")
            names = [v.arg for v in args.args]
            local = set(names) | {
                x.id for x in ast.walk(node) if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store)
            }
            local.update(x.name for x in ast.walk(node) if isinstance(x, ast.FunctionDef) and x is not node)
            local.update(x.arg for x in ast.walk(node) if isinstance(x, ast.arg))
            params = names[len(names) - len(args.defaults) :]
            body = node.body
            if (
                body
                and isinstance(body[0], ast.Expr)
                and isinstance(body[0].value, ast.Constant)
                and type(body[0].value.value) is str
            ):
                body = body[1:]
            trans[name] = [names, {k: tree(v) for k, v in zip(params, args.defaults)}, list(map(tree, body))]
            deps[name] = (loads(body) - local) | loads(args.defaults)
            function_lines[name] = [node.lineno, node.end_lineno]
        except Unsupported as e:
            blocked[name] = str(e)

    # Detect writes from module setup that projected functions cannot reproduce.
    def base_name(node):
        while isinstance(node, (ast.Attribute, ast.Subscript)):
            node = node.value
        return node.id if isinstance(node, ast.Name) else None

    def writes(node):
        if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef, ast.Lambda)):
            return
        if isinstance(node, (ast.Assign, ast.AnnAssign, ast.AugAssign)):
            targets = node.targets if isinstance(node, ast.Assign) else [node.target]
            for target in targets:
                for current in ast.walk(target):
                    if isinstance(current, ast.Name) and isinstance(current.ctx, ast.Store):
                        yield current.id
                    elif isinstance(current, (ast.Attribute, ast.Subscript)):
                        yield base_name(current)
        if (
            isinstance(node, ast.Call)
            and isinstance(node.func, ast.Attribute)
            and node.func.attr
            in {
                "add",
                "append",
                "extend",
                "pop",
                "remove",
                "clear",
                "sort",
                "reverse",
                "insert",
                "discard",
                "update",
                "setdefault",
            }
        ):
            yield base_name(node.func.value)
        for child in ast.iter_child_nodes(node):
            yield from writes(child)

    endangered = set()
    for node in module.body:
        # Exact literal assignment bindings were already accounted for.
        if isinstance(node, ast.Assign) and all(bind(t, node.value) for t in node.targets):
            endangered.update(writes(node.value))
        elif isinstance(node, ast.If) and "__name__" in loads([node.test]):
            continue
        else:
            endangered.update(writes(node))
    # Global setup with direct assignment following an import or another assignment is ambiguous.
    duplicates = {n for n, c in bindings.items() if c > 1 or n in endangered}
    for n in duplicates:
        if n in trans:
            blocked[n] = "rebound_definition"
        trans.pop(n, None)
        imports.pop(n, None)
        constants.pop(n, None)
    other_global = bindings.keys() - (imports.keys() | constants.keys() | trans.keys())

    def closure(entry):
        seen = set()
        stack = [entry]
        while stack:
            name = stack.pop()
            if name in seen:
                continue
            seen.add(name)
            if name in trans or name in constants:
                stack.extend(sorted(deps[name], reverse=True))
            elif name not in imports and (name not in BUILTINS or name in other_global):
                raise Unsupported("binding:" + name)
        return seen

    usable = {}
    for name in trans:
        try:
            reach = closure(name)
            if not trans[name][0]:
                raise Unsupported("no_data_parameters")
            usable[name] = [function_lines[name], sorted(reach)]
        except Unsupported as e:
            blocked[name] = str(e)
    needed = {n for _, reach in usable.values() for n in reach}
    return {
        "entries": usable,
        "functions": {n: trans[n] for n in needed & trans.keys()},
        "imports": {n: imports[n] for n in needed & imports.keys()},
        "constants": {n: constants[n] for n in needed & constants.keys()},
    }, blocked


def text_source(raw, ext):
    text = raw.decode()
    if ext in (".js", ".cjs", ".cpp"):
        symbols = re.findall(r"(?m)^\s*(?:export\s+)?(?:async\s+)?function\s+([\w$]+)\s*\(", text)
        symbols += re.findall(r"(?m)^\s*(?:auto|void|bool|int|long long)\s+([A-Za-z_]\w*)\s*\(", text)
    else:
        symbols = re.findall(r"(?m)^#{1,4}\s+(.+)|^\\(?:sub)*section\{([^}]+)\}", text)
        symbols = [a or b for a, b in symbols]
    return [x.strip()[:160] for x in symbols if x.strip()][:45]


def main():
    evidence = ROOT / "docs/lean-corpus-evidence.json.gz"
    lean = json.loads(gzip.decompress(evidence.read_bytes())) if evidence.is_file() else {}
    catalogue = {}
    programs = {}
    with extensions() as archive:
        for row in csv.DictReader(ACCESS.open(), delimiter="\t"):
            if row["direct_access"] != "source only":
                continue
            sid, name, digest = (row[k] for k in ("id", "canonical_source", "packaged_sha256"))
            raw = archive.read(name)
            if hashlib.sha256(raw).hexdigest() != digest:
                raise SystemExit("Coverage source digest mismatch")
            ext = Path(name).suffix
            entry = {"source": name, "sha256": digest, "kind": ext[1:], "status": "indexed"}
            if ext == ".py":
                p, blocked = python_source(raw)
                if p.get("entries"):
                    programs[sid] = p
                    entry["entries"] = {
                        n: {
                            "line": lines[0],
                            "end_line": lines[1],
                            "parameters": p["functions"][n][0],
                            "optional": sorted(p["functions"][n][1]),
                        }
                        for n, (lines, _) in p["entries"].items()
                    }
                    entry["status"] = "partial_encoding" if blocked else "encoded_functions"
                else:
                    entry["status"] = "no_eligible_function"
                entry["deferred"] = blocked
            elif ext == ".lean":
                entry.update(lean.get(sid, {"status": "proof_pending"}))
            else:
                entry["source_outline"] = text_source(raw, ext)
                entry["status"] = (
                    "reference_text" if ext in (".md", ".tex") else "language_translation_pending"
                )
            if ext in (".js", ".cjs", ".cpp") and sid not in ADAPTERS:
                text = raw.decode()
                if re.search(r"\b(document|querySelector|createElement|innerHTML)\b", text):
                    entry["role"] = "browser_render_or_mixed"
                elif re.search(r"\b(readFileSync|writeFileSync|spawnSync|execSync)\b", text):
                    entry["role"] = "build_test_or_mixed"
                elif re.match(r"\s*(?:const|var|let)\s+\w+\s*=\s*[\[{]", text):
                    entry["role"] = "generated_data_or_mixed"
                else:
                    entry["role"] = "untranslated_source"
            if sid in ADAPTERS:
                entry["adapter"] = ADAPTERS[sid]
                if entry["status"] == "language_translation_pending":
                    entry["status"] = "reviewed_adapter"
            if "diagnostic" in entry:
                entry["diagnostic"] = sanitized(entry["diagnostic"])
            entry.update(bytes=len(raw), lines=len(raw.splitlines()))
            catalogue[sid] = entry
    if len(catalogue) != 1910:
        raise SystemExit("Corpus count changed")
    raw = json.dumps(
        {"snapshot": EXT_SHA, "files": catalogue, "programs": programs},
        ensure_ascii=True,
        allow_nan=False,
        sort_keys=True,
        separators=(",", ":"),
    ).encode()
    (SOURCE / "_corpus.json.gz").write_bytes(gzip.compress(raw, compresslevel=9, mtime=0))
    with (ROOT / "docs/corpus-coverage.tsv").open("w") as out:
        w = csv.writer(out, delimiter="\t", lineterminator="\n")
        w.writerow(
            (
                "id",
                "path",
                "sha256",
                "type",
                "status",
                "encoded_functions",
                "deferred_functions",
                "adapter",
                "dependency_issue",
            )
        )
        for sid, entry in catalogue.items():
            reason = ", ".join(entry.get("imports", entry.get("dependencies", [])))
            w.writerow(
                (
                    sid,
                    entry["source"],
                    entry["sha256"],
                    entry["kind"],
                    entry["status"],
                    len(entry.get("entries", [])),
                    len(entry.get("deferred", [])),
                    entry.get("adapter", ""),
                    reason,
                )
            )
    print(len(catalogue), len(programs), sum(len(x["entries"]) for x in programs.values()))
    print(dict(collections.Counter(c["status"] for c in catalogue.values())))


if __name__ == "__main__":
    main()
