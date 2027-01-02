#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""tracker #220: the State Law's formulas in the companion documents must equal the approved text's.

Since tracker #214 removed the hash of THEORY.md's mathematics, a formula there could change with every check passing
(records/runs/20261113-stable-refs/review.md, note 7: V(W) = L2(W)·L3(W) changed to L2(W) + L3(W) passed). This check
holds no pin: it reads the formulas from the approved text each time and compares the companion documents with them,
by what the formulas say, not by line numbers, hashes or prose.

Authority. theory/CURRENT-POSITION.md. Every formula the extractor below finds there for one of these left-hand sides
is the approved right-hand side:

    V = ...            the product (CURRENT-POSITION: "V(W) = L2(W) · L3(W)")
    V ∈ ...            V's range ("∈ [−1, 1]")
    L3 = ...           L3's definition ("L3(W) = n(gap at t′ − gap at t)")
    L3 ∈ ...           L3's range ("Formal L3 is bounded to `[-1,1]`")
    L2 ∈ ...           L2's range ("known L2 lies in [0, 1]"; "0 < L2 ≤ 1")
    V = 0 ⇔ ...        the zero clause ("V(W) = 0 ⇔ L3(W) = 0")

Each of the six must be found there, or the check fails (it would otherwise compare against nothing). An equation
(V =, L3 =, V = 0 ⇔) must have one right-hand side there; a range may have several (L2 has two, [0, 1] for a known L2
and (0, 1] while A is operative), and a carrier's range must be one of them.

Carriers. theory/THEORY.md, theory/formalization/RULES.md, SIGNATURE.md, SYNTAX.md, ONTOLOGY.md, GAPS.md, LEAN.md and
theory/current.md. In each, every formula with one of those left-hand sides must have an approved right-hand side. A
document that states none of them passes. THEORY.md must state the V formula. Nothing in a carrier is skipped: no
quotation, archived passage, dated note or code block is exempt (no exemption could be written without opening a
hole), so a historical formula that differs fails too and is reported.

What counts as a formula (the extractor; all of it in `formulas`):
  * Lines are read one by one; a $$ display block is read as one line. Within a line, `Q = R`, `Q := R`, `Q ∈ R`,
    `Q lies in R`, `Q is bounded to R`, `a ≤ Q ≤ b` (any mix of ≤ and <, read as the interval [a, b], (a, b], ...) and
    `Q = c ⇔ R` are formulas, for Q one of V, L2, L3, written alone or as Q(W). `Q = R ∈ I` gives both `Q = R` and
    `Q ∈ I`. The right-hand side of `Q = c ⇔ R` is the equation R; that `Q = c` and R are not read as equations of
    their own.
  * A right-hand side runs from the relation to the first of: another relation (= ∈ ⇔ ≤ < ≥ > ∧ ∨ → ⇒ ⊢ ⟹ :), a
    comma, semicolon or full stop at bracket depth 0, a closing bracket at depth 0, a `|` (table cell), or a word of
    prose at depth 0: a word of two or more letters that is not a math name (one letter with digits or primes, all
    capitals such as L2 or IRV, a subscripted letter such as g_start) and is not directly followed by "(". Inside
    brackets everything is kept, words too ("n(gap at t′ − gap at t)"). Brackets are balanced by depth whatever their
    kind, so the intervals (0, 1] and [−1, 1) are read whole.
  * Not read: a reversed equation (`L2 · L3 = V`), a left-hand side other than V, L2, L3 alone or as Q(W) (V_W, V(t)).
  * `Q = c` with c a bare number is a value, not a formula (e.g. "zero net change gives L3 = 0"); it is not compared.
  * Lean definitions with arguments written by juxtaposition (`L3 n W := ...`, `V x y := x * y`) and type
    annotations (`L2 : Window → Option (Set.Icc 0 1)`) are not formulas in this sense and are not compared.

Normalisation (applied to both sides before comparison; all of it in `prepare` and `normal`):
  1. `$` and backticks are removed. \\text{X}, \\mathrm{X}, \\operatorname{X}, \\mathit{X}, \\mathbf{X} become X;
     \\left and \\right are removed; \\, \\; \\! and "\\ " become a space; \\quad and \\qquad become ";".
  2. Products: \\cdot, \\times, ·, ⋅, ×, * and juxtaposition are the same (all removed), so "L2(W) · L3(W)",
     "L2(W)\\,L3(W)" and "L2 × L3" are all L2L3. Addition, subtraction, division and every other operator are kept.
  3. Relations: \\leq, \\le, <= are ≤; \\geq, \\ge, >= are ≥; \\in is ∈; \\Longleftrightarrow, \\Leftrightarrow,
     \\iff, \\leftrightarrow, ↔, ⟺, <=> are ⇔; := is =.
  4. Primes: ', ^\\prime, ^{\\prime}, \\prime and ′ are ′. Minus signs: −, – and \\minus are -. \\Delta is Δ.
  5. Braces { } are removed after the commands above (g_{start} is g_start). Brackets ( ) [ ] are kept as written:
     [0, 1] and (0, 1] differ.
  6. The argument (W) is removed everywhere, so V(W) and V, L3(W) and L3 are the same. Spaces are removed last.
  Nothing else is identified: L3·L2 differs from L2·L3, and a formula written through another name (THEORY.md's
  L3(W) = n(Δg(W)), GAPS.md's L3(W) = n(rawChange(W))) differs from the approved one unless the same document
  defines that name, in which case the definition is substituted (below).

Substitution. If a carrier's right-hand side contains a name N (an identifier other than V, L1, L2, L3, n) and the
same document has exactly one definition `N = R` or `N(W) = R` (read to the end of its clause, words included), R is
substituted for N once, and the
result is compared; it passes if either the written or the substituted form is approved. This identifies nothing the
document itself does not state. A name the approved text does not use (g_start, "residual volume", "the record at")
still differs: the remedy is to say it in the approved text's words.

Remedy, printed with each failure: make the carrier agree with the approved text, or change the approved text with a
change record.

Exit 0 pass, 1 fail. Standard library only. Never writes. Reads the files as they are on disk under --root (default:
this checkout).
Agent-written by ratchet (tracker #220), 2026-11-14.
"""
from __future__ import annotations

import argparse
import re
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
AUTHORITY = "theory/CURRENT-POSITION.md"
CARRIERS = (
    "theory/THEORY.md",
    "theory/formalization/RULES.md",
    "theory/formalization/SIGNATURE.md",
    "theory/formalization/SYNTAX.md",
    "theory/formalization/ONTOLOGY.md",
    "theory/formalization/GAPS.md",
    "theory/formalization/LEAN.md",
    "theory/current.md",
)
# The six left-hand sides, as (quantity, relation). "V=0⇔" is the zero clause.
KEYS = (("V", "="), ("V", "∈"), ("L3", "="), ("L3", "∈"), ("L2", "∈"), ("V=0", "⇔"))
EQUATION_KEYS = {key for key in KEYS if key[1] != "∈"}  # one approved right-hand side each
MUST_STATE = {"theory/THEORY.md": [("V", "=")]}
REMEDY = "make the carrier agree with the approved text, or change the approved text with a change record"

QUANTITIES = ("L2", "L3", "V")
RESERVED = {"V", "L1", "L2", "L3", "n", "W"}


@dataclass(frozen=True)
class Formula:
    path: str
    line: int
    key: tuple[str, str]
    rhs: str          # normalised right-hand side
    written: str      # the right-hand side as prepared, before normalisation (for messages)


# ---------------------------------------------------------------------------------------------------------------- text

_COMMANDS_WITH_ARGUMENT = re.compile(r"\\(?:text|mathrm|operatorname|mathit|mathbf|mathsf)\s*\{([^{}]*)\}")
_REPLACEMENTS = (
    ("^{\\prime}", "′"), ("^\\prime", "′"), (r"\\prime", "′"), ("'", "′"),
    (r"\\left", ""), (r"\\right", ""),
    (r"\\qquad", " ; "), (r"\\quad", " ; "),
    (r"\\,", " "), (r"\\;", " "), (r"\\!", ""), ("\\\\ ", " "),
    (r"\\cdot", " · "), (r"\\times", " · "), ("×", " · "), ("⋅", " · "), ("*", " · "),
    (r"\\Longleftrightarrow", " ⇔ "), (r"\\Leftrightarrow", " ⇔ "), (r"\\iff", " ⇔ "),
    (r"\\leftrightarrow", " ⇔ "), ("↔", " ⇔ "), ("⟺", " ⇔ "), ("<=>", " ⇔ "),
    (r"\\leq", " ≤ "), (r"\\le", " ≤ "), ("<=", " ≤ "), (r"\\geq", " ≥ "), (r"\\ge", " ≥ "), (">=", " ≥ "),
    (r"\\in", " ∈ "), (":=", " = "),
    (r"\\Delta", "Δ"), (r"\\minus", "-"), ("−", "-"), ("–", "-"),
)


def prepare(text: str) -> str:
    """Rule 1, 3, 4 and 5 of the normalisation, keeping spaces (they still separate words)."""
    text = text.replace("$", "").replace("`", "")
    previous = None
    while previous != text:
        previous = text
        text = _COMMANDS_WITH_ARGUMENT.sub(r"\1", text)
    for old, new in _REPLACEMENTS:
        if old.startswith("\\"):
            old = old.replace("\\\\", "\\")
        if old.startswith("\\") and old[-1].isalpha():
            # a LaTeX command word: not followed by a letter, so \in does not eat \infty and \le does not eat \left
            text = re.sub(re.escape(old) + r"(?![A-Za-z])", lambda _, new=new: new, text)
        else:
            text = text.replace(old, new)
    text = re.sub(r"Δ\s+", "Δ", text)
    return text.replace("{", "").replace("}", "")


def normal(text: str) -> str:
    """Rule 2 and 6: products and (W) removed, then spaces."""
    text = text.replace("·", " ")
    text = re.sub(r"\(\s*W\s*\)", "", text)
    return re.sub(r"\s+", "", text)


# ------------------------------------------------------------------------------------------------------------ scanning

_QUANTITY = re.compile(r"(?<![A-Za-z0-9_′.Δ])(L2|L3|V)(\s*\(\s*W\s*\))?(?![A-Za-z0-9_′(])")
_IDENT = re.compile(r"[A-Za-zΔΣ][A-Za-z0-9_′]*")
_NUMBER = re.compile(r"-?\d+(?:\.\d+)?")
_RELATION = re.compile(r"\s*(=|∈|⇔|≤|<|≥|>|∧|∨|→|⇒|⊢|⟹|:(?!=))")
_PROSE_IN = re.compile(r"\s+(?:lies|lie|is|are)\s+(?:in|within|bounded\s+to)\s+")
_STOP = set(",;|")


def _rhs_end(text: str, start: int, words: bool = False) -> int:
    """Index where the right-hand side that starts at ``start`` ends (see the module docstring)."""
    i, depth, last = start, 0, start
    n = len(text)
    while i < n:
        c = text[i]
        if c.isspace():
            i += 1
            continue
        if c in "([":
            depth += 1
            i += 1
            last = i
            continue
        if c in ")]":
            if depth == 0:
                break
            depth -= 1
            i += 1
            last = i
            continue
        if depth > 0:
            i += 1
            last = i
            continue
        if c in _STOP or c in "=∈⇔≤<≥>∧∨→⇒⊢⟹:":
            break
        if c == "." and not (i + 1 < n and text[i + 1].isdigit()):
            break
        m = _IDENT.match(text, i)
        if m:
            word = m.group(0)
            follows = text[m.end():m.end() + 1]
            # a math name: one letter (with digits or primes), all capitals (L2, IRV), or a subscripted letter
            # (g_start); any other word of two or more letters is prose unless "(" follows it directly
            if not words and len(word) >= 2 and follows != "(" \
                    and not re.fullmatch(r"[A-Za-zΔ][0-9′]*|[A-Z][A-Z0-9′]+|[A-Za-zΔ]_[A-Za-z0-9′]+", word):
                break  # a prose word (a definition read for substitution may contain words)
            i = m.end()
            last = i
            continue
        i += 1
        last = i
    return last


def _rhs(text: str, start: int, words: bool = False) -> tuple[str, int]:
    end = _rhs_end(text, start, words)
    # a trailing operator is kept: "L2 · L3 + more words" must not read as L2 · L3
    return re.sub(r"\s+", " ", text[start:end]).strip(), end


def _interval(lo: str, rel_lo: str, rel_hi: str, hi: str) -> str:
    return ("(" if rel_lo == "<" else "[") + lo + "," + hi + (")" if rel_hi == "<" else "]")


def formulas(path: str, text: str) -> tuple[list[Formula], dict[str, list[str]]]:
    """Every formula for the six left-hand sides in ``text``, and every one-name definition (for substitution)."""
    found: list[Formula] = []
    definitions: dict[str, list[str]] = {}
    for number, line in _logical_lines(text):
        line = prepare(line)
        consumed: list[tuple[int, int]] = []  # spans already read: a right-hand side, either side of a ⇔, a chain

        def add(key, rhs, written, span):
            found.append(Formula(path, number, key, rhs, written))
            consumed.append(span)

        # a ≤ Q ≤ b
        for m in re.finditer(r"(-?\d+(?:\.\d+)?)\s*(≤|<)\s*(L2|L3|V)(?:\s*\(\s*W\s*\))?\s*(≤|<)\s*(-?\d+(?:\.\d+)?)",
                             line):
            interval = _interval(m.group(1), m.group(2), m.group(4), m.group(5))
            add((m.group(3), "∈"), interval, f"{interval} (written {m.group(0).strip()})", m.span())
        # Q REL R
        for m in _QUANTITY.finditer(line):
            if any(a <= m.start() < b for a, b in consumed):
                continue
            q = m.group(1)
            prose = _PROSE_IN.match(line, m.end())
            rel = _RELATION.match(line, m.end())
            if prose:
                written, end = _rhs(line, prose.end())
                if written:
                    add((q, "∈"), normal(written), written, (m.start(), end))
                continue
            if not rel or rel.group(1) not in ("=", "∈"):
                continue
            written, end = _rhs(line, rel.end())
            if not written:
                continue
            if rel.group(1) == "∈":
                add((q, "∈"), normal(written), written, (m.start(), end))
                continue
            after = _RELATION.match(line, end)
            if after and after.group(1) == "⇔":
                right, right_end = _equation(line, after.end())
                if right:
                    add((q + "=" + normal(written), "⇔"), normal(right), right, (m.start(), right_end))
                continue
            if _NUMBER.fullmatch(normal(written)):
                continue  # a value, not a formula
            add((q, "="), normal(written), written, (m.start(), end))
            if after and after.group(1) == "∈":
                interval, interval_end = _rhs(line, after.end())
                if interval:
                    add((q, "∈"), normal(interval), interval, (m.start(), interval_end))
        # N = R and N(W) = R, for substitution
        for m in re.finditer(r"(?<![A-Za-z0-9_′])([A-Za-zΔ][A-Za-z0-9_′]*)(?:\s*\(\s*W\s*\))?\s*=(?!=)", line):
            name = m.group(1)
            if name in RESERVED:
                continue
            written, _ = _rhs(line, m.end(), words=True)
            if written:
                definitions.setdefault(name, []).append(normal(written))
    return found, definitions


def _equation(line: str, start: int) -> tuple[str, int]:
    """The equation `Q = R` that starts at ``start`` (the right side of a ⇔)."""
    left, end = _rhs(line, start)
    rel = _RELATION.match(line, end)
    if not left or not rel or rel.group(1) != "=":
        return "", start
    right, end = _rhs(line, rel.end())
    return (left + "=" + right, end) if right else ("", start)


def _logical_lines(text: str):
    """(line number, text) pairs; a $$ display block is one line, numbered by its first line."""
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        line = lines[i]
        if line.strip() == "$$":
            j = i + 1
            while j < len(lines) and lines[j].strip() != "$$":
                j += 1
            yield i + 2, " ".join(lines[i + 1:j])
            i = j + 1
            continue
        yield i + 1, line
        i += 1


def substituted(rhs: str, definitions: dict[str, list[str]]) -> set[str]:
    """``rhs`` with each name the document defines exactly once replaced by its definition (one pass)."""
    out = set()
    for name, values in definitions.items():
        if len(set(values)) == 1 and re.search(r"(?<![A-Za-z0-9_′])" + re.escape(name) + r"(?![A-Za-z0-9_′])", rhs):
            out.add(re.sub(r"(?<![A-Za-z0-9_′])" + re.escape(name) + r"(?![A-Za-z0-9_′])",
                           lambda _: values[0], rhs))
    return out


# --------------------------------------------------------------------------------------------------------------- check

def describe(key: tuple[str, str]) -> str:
    q, rel = key
    return f"{q} ⇔ ..." if rel == "⇔" else f"{q} {rel} ..."


def approved(root: Path) -> tuple[dict[tuple[str, str], dict[str, Formula]], list[str]]:
    text = (root / AUTHORITY).read_text(encoding="utf-8")
    found, _ = formulas(AUTHORITY, text)
    table: dict[tuple[str, str], dict[str, Formula]] = {}
    for f in found:
        if f.key in KEYS:
            table.setdefault(f.key, {}).setdefault(f.rhs, f)
    errors = []
    for key in KEYS:
        if key not in table:
            errors.append(f"{AUTHORITY}: the approved text states no formula for {describe(key)}; the check has "
                          "nothing to compare with (the extractor reads it from there; see check_state_law.py)")
        elif key in EQUATION_KEYS and len(table[key]) > 1:
            lines = "; ".join(f"line {f.line}: {f.written}" for f in table[key].values())
            errors.append(f"{AUTHORITY}: the approved text states {describe(key)} with {len(table[key])} different "
                          f"right-hand sides ({lines})")
    return table, errors


def check(root: Path = ROOT, carriers=CARRIERS) -> tuple[list[str], list[tuple[str, Formula, bool]]]:
    """(errors, rows): rows are (carrier, formula, equal) for the report."""
    table, errors = approved(root)
    rows: list[tuple[str, Formula, bool]] = []
    for path in carriers:
        file = root / path
        if not file.is_file():
            errors.append(f"{path}: missing (a carrier of the State Law's formulas)")
            continue
        found, definitions = formulas(path, file.read_text(encoding="utf-8"))
        stated = set()
        for f in found:
            if f.key not in KEYS:
                continue
            stated.add(f.key)
            allowed = table.get(f.key, {})
            expanded = substituted(f.rhs, definitions)
            ok = f.rhs in allowed or bool(expanded & set(allowed))
            rows.append((path, f, ok))
            if not ok and allowed:
                approved_rhs = " or ".join(a.written for a in allowed.values())
                also = f"; with the document's own definitions substituted: {', '.join(map(repr, sorted(expanded)))}" \
                    if expanded else ""
                errors.append(f"{path}:{f.line}: {describe(f.key)}: the carrier says {f.key[0]} {f.key[1]} "
                              f"{f.written}, the approved text ({AUTHORITY}) says {f.key[0]} {f.key[1]} "
                              f"{approved_rhs} (normalised: {f.rhs!r} vs {' or '.join(map(repr, allowed))}{also}); "
                              f"remedy: {REMEDY}")
        for key in MUST_STATE.get(path, []):
            if key not in stated:
                errors.append(f"{path}: states no formula for {describe(key)}; it must state the approved one "
                              f"({' or '.join(a.written for a in table.get(key, {}).values())})")
    return errors, rows


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--report", action="store_true", help="print every formula found and whether it is equal")
    args = parser.parse_args(argv)
    errors, rows = check(args.root.resolve())
    table, _ = approved(args.root.resolve())
    for key in KEYS:
        for f in table.get(key, {}).values():
            print(f"approved: {describe(key)} -> {f.written}  [{AUTHORITY}:{f.line}]")
    if args.report:
        for path, f, ok in rows:
            print(f"{'equal  ' if ok else 'DIFFERS'} {path}:{f.line}: {describe(f.key)} -> {f.written}")
    print(f"carriers: {len(CARRIERS)}; formulas compared: {len(rows)}; differing: {sum(not ok for *_, ok in rows)}")
    for e in errors:
        print("STATE LAW FORMULA:", e)
    if errors:
        print(f"FAIL: {len(errors)} problem(s)")
        return 1
    print("OK: every State Law formula in the carriers equals the approved text's")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
