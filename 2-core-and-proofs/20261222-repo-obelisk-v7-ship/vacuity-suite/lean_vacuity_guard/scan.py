# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""Comment blanking and a small declaration scanner for the fixture dialect."""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path


_KEYWORDS = {
    "theorem",
    "lemma",
    "def",
    "structure",
    "class",
    "instance",
    "example",
    "axiom",
    "inductive",
    "namespace",
    "section",
    "end",
}

_DECL_KINDS = {
    "theorem",
    "lemma",
    "def",
    "structure",
    "class",
    "instance",
    "example",
    "axiom",
    "inductive",
}


def blank_comments(src: str) -> str:
    """Replace comments and string contents with spaces. Newlines stay put."""
    out: list[str] = []
    i = 0
    n = len(src)
    while i < n:
        if src.startswith("--", i):
            while i < n and src[i] != "\n":
                out.append(" ")
                i += 1
            continue
        if src.startswith("/-", i):
            out.append(" ")
            out.append(" ")
            i += 2
            depth = 1
            while i < n and depth:
                if src.startswith("/-", i):
                    depth += 1
                    out.append("  ")
                    i += 2
                    continue
                if src.startswith("-/", i):
                    depth -= 1
                    out.append("  ")
                    i += 2
                    continue
                out.append("\n" if src[i] == "\n" else " ")
                i += 1
            continue
        if src[i] == '"':
            out.append('"')
            i += 1
            while i < n and src[i] != '"':
                if src[i] == "\\" and i + 1 < n:
                    out.append(" ")
                    out.append(" ")
                    i += 2
                    continue
                out.append("\n" if src[i] == "\n" else " ")
                i += 1
            if i < n:
                out.append('"')
                i += 1
            continue
        out.append(src[i])
        i += 1
    return "".join(out)


def _ident_at(src: str, i: int) -> tuple[str, int] | None:
    if i >= len(src) or not (src[i].isalpha() or src[i] == "_"):
        return None
    if i > 0 and (src[i - 1].isalnum() or src[i - 1] in "_'"):
        return None
    j = i + 1
    while j < len(src) and (src[j].isalnum() or src[j] in "_'"):
        j += 1
    return src[i:j], j


def _line_of(src: str, index: int) -> int:
    return src.count("\n", 0, index) + 1


@dataclass(frozen=True)
class Decl:
    kind: str
    name: str
    line: int
    header: str
    proof: str
    file: str
    path: Path


def _word_at(src: str, i: int, word: str) -> bool:
    if not src.startswith(word, i):
        return False
    end = i + len(word)
    if i > 0 and (src[i - 1].isalnum() or src[i - 1] in "_'"):
        return False
    if end < len(src) and (src[end].isalnum() or src[end] in "_'"):
        return False
    return True


def _split_header_proof(span: str) -> tuple[str, str]:
    depth = 0
    i = 0
    while i < len(span):
        char = span[i]
        if char in "([{":
            depth += 1
            i += 1
            continue
        if char in ")]}":
            depth = max(0, depth - 1)
            i += 1
            continue
        if depth == 0 and span.startswith(":=", i):
            return span[:i], span[i + 2 :]
        if depth == 0 and _word_at(span, i, "where"):
            return span[:i], span[i + 5 :]
        i += 1
    return span, ""


def _read_ident(text: str, i: int) -> tuple[str, int] | None:
    if i >= len(text) or not (text[i].isalpha() or text[i] == "_"):
        return None
    j = i + 1
    while j < len(text) and (text[j].isalnum() or text[j] in "_'"):
        j += 1
    return text[i:j], j


def split_name(kind: str, after_keyword: str) -> tuple[str, str]:
    rest = after_keyword.lstrip()
    leading = after_keyword[: len(after_keyword) - len(rest)]
    if kind in ("instance", "example"):
        if not rest or rest[0] in ":([{":
            return "", after_keyword
        found = _read_ident(rest, 0)
        if found is None:
            return "", after_keyword
        name, end = found
        tail = rest[end:].lstrip()
        if tail.startswith((":", "(", "{", "[")):
            return name, leading + rest[end:]
        return "", after_keyword
    found = _read_ident(rest, 0)
    if found is None:
        return "", after_keyword
    name, end = found
    return name, leading + rest[end:]


def _matching(text: str, start: int, open_ch: str, close_ch: str) -> tuple[str, int]:
    depth = 1
    i = start
    while i < len(text) and depth:
        char = text[i]
        if text.startswith(open_ch, i) and len(open_ch) > 1:
            depth += 1
            i += len(open_ch)
            continue
        if text.startswith(close_ch, i) and (
            len(close_ch) > 1 or char == close_ch
        ):
            depth -= 1
            if depth == 0:
                return text[start:i], i + len(close_ch)
            i += len(close_ch)
            continue
        if char == open_ch and len(open_ch) == 1:
            depth += 1
        elif char == close_ch and len(close_ch) == 1:
            depth -= 1
            if depth == 0:
                return text[start:i], i + 1
        i += 1
    return text[start:], len(text)


def _names_and_type(inner: str) -> tuple[list[str], str]:
    depth = 0
    for i, char in enumerate(inner):
        if char in "([{":
            depth += 1
        elif char in ")]}":
            depth = max(0, depth - 1)
        elif char == ":" and depth == 0:
            names: list[str] = []
            j = 0
            left = inner[:i]
            while j < len(left):
                if left[j].isspace():
                    j += 1
                    continue
                found = _read_ident(left, j)
                if found is None:
                    j += 1
                    continue
                name, j = found
                names.append(name)
            return names, inner[i + 1 :].strip()
    return [], inner.strip()


def iter_binders(header: str, kind: str) -> list[tuple[list[str], str]]:
    _, rest = split_name(kind, _strip_keyword(header))
    binders: list[tuple[list[str], str]] = []
    i = 0
    n = len(rest)
    while i < n:
        while i < n and rest[i].isspace():
            i += 1
        if i >= n:
            break
        if rest.startswith("{{", i):
            inner, i = _matching(rest, i + 2, "{{", "}}")
            binders.append(_names_and_type(inner))
            continue
        if rest[i] == "(":
            inner, i = _matching(rest, i + 1, "(", ")")
            binders.append(_names_and_type(inner))
            continue
        if rest[i] == "{":
            inner, i = _matching(rest, i + 1, "{", "}")
            binders.append(_names_and_type(inner))
            continue
        if rest[i] == "[":
            inner, i = _matching(rest, i + 1, "[", "]")
            binders.append(([], inner.strip()))
            continue
        break
    return binders


def _strip_keyword(header: str) -> str:
    i = 0
    while i < len(header) and header[i].isspace():
        i += 1
    found = _read_ident(header, i)
    if found is None:
        return header
    word, end = found
    if word in _DECL_KINDS:
        return header[end:]
    return header


def statement_type(header: str, kind: str) -> str:
    _, rest = split_name(kind, _strip_keyword(header))
    i = 0
    n = len(rest)
    while i < n:
        while i < n and rest[i].isspace():
            i += 1
        if i >= n:
            break
        if rest.startswith("{{", i):
            _, i = _matching(rest, i + 2, "{{", "}}")
            continue
        if rest[i] in "({[":
            close = {"(": ")", "{": "}", "[": "]"}[rest[i]]
            _, i = _matching(rest, i + 1, rest[i], close)
            continue
        break
    tail = rest[i:].lstrip()
    if tail.startswith(":"):
        return tail[1:].strip()
    return ""


def binder_map(decl: Decl) -> dict[str, str]:
    mapped: dict[str, str] = {}
    for names, typ in iter_binders(decl.header, decl.kind):
        for name in names:
            mapped[name] = typ
    return mapped


def hypothesis_types(decl: Decl) -> list[str]:
    types = [typ for _names, typ in iter_binders(decl.header, decl.kind) if typ]
    types.extend(_arrow_hypotheses(statement_type(decl.header, decl.kind)))
    return types


def _arrow_hypotheses(typ: str) -> list[str]:
    if not typ:
        return []
    parts = _split_arrows(typ)
    hyps = parts[:-1]
    extra: list[str] = []
    for part in list(hyps):
        stripped = part.lstrip()
        if stripped.startswith("∀") or stripped.startswith("forall"):
            extra.extend(
                typ for _names, typ in iter_binders("theorem " + stripped, "theorem") if typ
            )
    return hyps + extra


def _split_arrows(typ: str) -> list[str]:
    parts: list[str] = []
    depth = 0
    start = 0
    i = 0
    while i < len(typ):
        char = typ[i]
        if char in "([{":
            depth += 1
            i += 1
            continue
        if char in ")]}":
            depth = max(0, depth - 1)
            i += 1
            continue
        if depth == 0 and typ.startswith("→", i):
            parts.append(typ[start:i].strip())
            i += 1
            start = i
            continue
        if depth == 0 and typ.startswith("->", i):
            parts.append(typ[start:i].strip())
            i += 2
            start = i
            continue
        i += 1
    parts.append(typ[start:].strip())
    return parts


def parse_decls(src: str, path: Path) -> list[Decl]:
    """Parse top-level declarations. ``src`` should already have comments blanked."""
    marks: list[tuple[int, int, str]] = []
    depth = 0
    i = 0
    n = len(src)
    while i < n:
        char = src[i]
        if char in "([{":
            depth += 1
            i += 1
            continue
        if char in ")]}":
            depth = max(0, depth - 1)
            i += 1
            continue
        if depth == 0:
            found = _ident_at(src, i)
            if found is not None:
                word, end = found
                if word in _KEYWORDS:
                    marks.append((i, end, word))
                i = end
                continue
        i += 1
    decls: list[Decl] = []
    namespace: list[str] = []
    for index, (start, _end, word) in enumerate(marks):
        stop = marks[index + 1][0] if index + 1 < len(marks) else n
        span = src[start:stop]
        if word == "namespace":
            rest = span[len(word) :]
            found = _read_ident(rest.lstrip(), 0)
            if found is not None:
                namespace.append(found[0])
            continue
        if word == "end":
            if namespace:
                namespace.pop()
            continue
        if word == "section":
            continue
        if word not in _DECL_KINDS:
            continue
        header, proof = _split_header_proof(span)
        name, _rest = split_name(word, header[len(word) :])
        qual = ".".join([*namespace, name]) if name else ""
        decls.append(
            Decl(
                kind=word,
                name=name,
                line=_line_of(src, start),
                header=header,
                proof=proof,
                file=qual or name,
                path=path,
            )
        )
    return decls


def _is_boundary(char: str) -> bool:
    return bool(char) and (char.isalnum() or char in "_'")


def contains_name(text: str, name: str) -> bool:
    if not name:
        return False
    start = 0
    while True:
        found = text.find(name, start)
        if found < 0:
            return False
        before = text[found - 1] if found > 0 else ""
        after_at = found + len(name)
        after = text[after_at] if after_at < len(text) else ""
        if not _is_boundary(before) and not _is_boundary(after):
            return True
        start = found + 1
    return False
