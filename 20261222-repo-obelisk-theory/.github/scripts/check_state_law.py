#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
r"""tracker #220: the State Law's formulas in the companion documents must equal the approved text's.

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

Carriers. theory/THEORY.md, theory/formalization/RULES.md, SIGNATURE.md, SYNTAX.md, ONTOLOGY.md, ONTOLOGY.json,
GAPS.md, LEAN.md and theory/current.md. In each, every formula with one of those left-hand sides must have an
approved right-hand side. A document that states none of them passes. THEORY.md must state the V formula. Nothing in
a carrier is skipped: no quotation, archived passage, dated note or code block is exempt (no exemption could be
written without opening a hole), so a historical formula that differs fails too and is reported. ONTOLOGY.json is
read string by string (every string value, however deep, with the line it sits on); a quantity's own node (id V, L2
or L3) is read as if its `plain` text began "<id> =" when that text is a bare expression ("L2 × L3."), and its
`plain`, `basis` and `status_note` as "<id> ∈ I" where they say "in [a, b]".

What counts as a formula (the extractor; all of it in `formulas`):
  * Lines are read one by one; a $$ display block is one line; a line that ends in a relation or an operator, or whose
    next line begins with a relation, is joined to its neighbour (a formula wrapped across two lines is one formula).
    Within a line, `Q = R`, `Q := R`, `Q ∈ R`, `Q lies in R` (also is in, belongs to, takes values in, ranges over,
    and "in" directly before an interval), `a ≤ Q ≤ b` and `b ≥ Q ≥ a` (any mix of ≤ and <, read as the interval
    [a, b], (a, b], ...), `|Q| ≤ c` (read as [−c, c]) and `Q = c ⇔ R` are formulas, for Q one of V, L2, L3, written
    alone or as Q(W), Q W, Q_W, or with another single name as its argument (V(W′), L3(w)); that argument is removed
    from both sides. `Q = R ∈ I` gives both `Q = R` and `Q ∈ I`. The right-hand side of `Q = c ⇔ R` is the equation R;
    that `Q = c` and R are not read as equations of their own. `A = c ⇔ Q = d` is also read from the right, as
    `Q = d ⇔ A = c`.
  * A reversed equation (`R = Q`, the quantity alone on the right) is the formula `Q = R`, provided R is more than a
    bare number, a bare quantity name or one letter. A quantity that sits inside a longer expression on the left of its
    own `=` (the L3 of `L2 · L3 = V`) is a part of that expression and is not read as the start of an equation.
  * Spellings of the quantity: V, L2, L3, L_3, L_{3}, L₃, \mathrm{L3}, \mathit{V}, *V*, **V**, _V_, V_W. Spellings of
    the relation: =, :=, ≔, ≝, ≜, ≡, \coloneqq, \triangleq, \equiv, &= (the & of an aligned block is dropped),
    "equals", "is equal to", "is defined as", "is defined to be", "is set to", "is given by". "iff" and "if and only
    if" are ⇔. Words for the operators between two quantities: times, multiplied by, plus, minus, divided by; and
    "V is the product (sum, difference, quotient) of X and Y".
  * Formulas in a table row (`| V | L2 × L3 |`: a cell that is exactly the quantity, then a cell that is a bare
    expression, or an interval, which is read as ∈; `| V | = | L2 × L3 |`), in a code span, in $...$ or $$...$$, in a
    diagram label (`"V = L2 + L3"`, `|V = L2 + L3|` on an edge, `[V = L2 + L3]` in a node) are read as any other. The
    end of a code span or of a math span ends the right-hand side, unless a relation or operator follows it.
  * Lean definitions. `Q x y := body` (arguments by juxtaposition), `Q : T := body` and `Q : T` (a type) are read: the
    `Q = body` as an equation and `Option [a, b]`, `Option (Set.Icc a b)` (also Ioc, Ico, Ioo) in the type as
    `Q ∈ [a, b]`. `f <$> x` and `f ∘ g` are f(x) and f(g); a trailing window argument W is dropped; `(·×·)` is
    `x × y`. The arguments of V other than n and W are named, in order, for the quantities in the approved product's
    right-hand side (so `V x y := x * y` is V = L2 · L3, which is the `reading x y (V x y)` pattern of RULES.md;
    `V x y := x + y` is V = L2 + L3 and fails). A name the document defines, or, if it defines none, the carriers
    together define exactly once (rawChange, defined in RULES.md D7), is substituted. One gloss is applied, to those
    definitions and to nothing else (LEAN_GLOSS below): "gap in the record at" reads "gap at". It identifies the gap
    in the record with the gap for the order of the two terms only (T11 separates them: "true gap"), and removing it
    is one line in this file. `Q W = some x → a ≤ x ≤ b` is read as `Q ∈ [a, b]`.
    A Lean equation written with `=` and juxtaposed arguments other than a single W (`L3 n W = ...`: T5, T11) is a
    theorem about readings, not a definition, and is not read.
  * A right-hand side runs from the relation to the first of: another relation (= ∈ ⇔ ≤ < ≥ > ∧ ∨ → ⇒ ⊢ ⟹ :), a
    comma, semicolon or full stop at bracket depth 0, a closing bracket at depth 0, a `|` (table cell), a quote, or a
    word of prose at depth 0: a word of two or more letters that is not a math name (one letter with digits or primes,
    all capitals such as L2 or IRV, a subscripted letter such as g_start) and is not directly followed by "(". Inside
    brackets everything is kept, words too ("n(gap at t′ − gap at t)"). Brackets are balanced by depth whatever their
    kind, so the intervals (0, 1] and [−1, 1) are read whole.
  * Not read: a left-hand side other than V, L2, L3 alone or with one name as its argument; `Q = c` with c a bare
    number (a value, not a formula: "zero net change gives L3 = 0"); prose that states a formula in words not listed
    above ("V is the minimum of ...").

Normalisation (applied to both sides before comparison; all of it in `prepare` and `normal`):
  1. `$` and backticks are removed. \text{X}, \mathrm{X}, \operatorname{X}, \mathit{X}, \mathbf{X} become X;
     \left and \right are removed; \, \; \! and "\ " become a space; \quad and \qquad become ";".
  2. Products: \cdot, \times, ·, ⋅, ∗, ∙, ×, * and juxtaposition are the same (all removed), so "L2(W) · L3(W)",
     "L2(W)\,L3(W)" and "L2 × L3" are all L2L3. Addition, subtraction, division and every other operator are kept.
  3. Relations: \leq, \le, <=, ⩽, ≦ are ≤; \geq, \ge, >=, ⩾, ≧ are ≥; \in, ∊ are ∈; \Longleftrightarrow,
     \Leftrightarrow, \iff, \leftrightarrow, ↔, ⟺, <=>, iff are ⇔; := ≔ ≝ ≜ ≡ are =.
  4. Primes: ', ’, ʹ, ^\prime, ^{\prime}, \prime and ′ are ′. Minus signs: −, –, ‐, ‑, ‒ and \minus are -. \Delta is
     Δ. L_3, L_{3}, L₃ are L3 (likewise L2).
  5. Braces { } are removed after the commands above (g_{start} is g_start). Brackets ( ) [ ] are kept as written:
     [0, 1] and (0, 1] differ.
  6. The argument (W) is removed everywhere, so V(W) and V, L3(W) and L3 are the same; so is the argument the left-hand
     side was written with. Spaces are removed last.
  Nothing else is identified: L3·L2 differs from L2·L3, and a formula written through another name (THEORY.md's
  L3(W) = n(Δg(W)), GAPS.md's L3(W) = n(rawChange(W))) differs from the approved one unless the same document
  defines that name, in which case the definition is substituted (below).

Substitution. If a carrier's right-hand side contains a name N (an identifier other than V, L1, L2, L3, n) and the
same document has exactly one definition `N = R`, `N(W) = R` or `N W := R` (read to the end of its clause, words
included), R is substituted for N once, and the result is compared; it passes if either the written or the
substituted form is approved. This identifies nothing the document itself does not state. A name the approved text
does not use (g_start, "residual volume", "the record at") still differs: the remedy is to say it in the approved
text's words.

Known limits (what this check cannot see): a quantity spelled in a way not listed above (an image, a Greek letter);
a relation stated only in prose not listed ("V is the minimum of ..."); a Lean theorem with juxtaposed arguments and
`=` (T5, T11: not definitions); documents that are not carriers (TRACE.md, REVIEW.md, STATUS.md,
theory/formalization/draft/, records/). Each is closed by adding the file or the spelling here, with a planted test.

Remedy, printed with each failure: make the carrier agree with the approved text, or change the approved text with a
change record.

Exit 0 pass, 1 fail. Standard library only. Never writes. Reads the files as they are on disk under --root (default:
this checkout).
Agent-written by ratchet (tracker #220), 2026-11-14.
"""
from __future__ import annotations

import argparse
import json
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
    "theory/formalization/ONTOLOGY.json",
    "theory/formalization/GAPS.md",
    "theory/formalization/LEAN.md",
    "theory/current.md",
)
# The six left-hand sides, as (quantity, relation). "V=0" is the zero clause.
KEYS = (("V", "="), ("V", "∈"), ("L3", "="), ("L3", "∈"), ("L2", "∈"), ("V=0", "⇔"))
EQUATION_KEYS = {key for key in KEYS if key[1] != "∈"}  # one approved right-hand side each
MUST_STATE = {"theory/THEORY.md": [("V", "=")]}
REMEDY = "make the carrier agree with the approved text, or change the approved text with a change record"

QUANTITIES = ("L2", "L3", "V")
RESERVED = {"V", "L1", "L2", "L3", "n", "W"}
# The one gloss on Lean-style definitions (see the docstring): the gap in the record is read as the gap.
LEAN_GLOSS = (("gap in the record at", "gap at"),)
LEAN_PARAMETERS = {"n", "W", "w"}


@dataclass(frozen=True)
class Formula:
    path: str
    line: int
    key: tuple[str, str]
    rhs: str          # normalised right-hand side
    written: str      # the right-hand side as written (prepared), for messages
    raw: str = ""     # the prepared right-hand side before normalisation (Lean definitions: before naming arguments)
    arg: str = ""     # the argument the left-hand side was written with, removed from both sides
    binders: tuple = ()   # a Lean definition's arguments, in order
    lean: bool = False


# ---------------------------------------------------------------------------------------------------------------- text

_COMMANDS_WITH_ARGUMENT = re.compile(r"\\(?:text|mathrm|operatorname|mathit|mathbf|mathsf)\s*\{([^{}]*)\}")
_REPLACEMENTS = (
    ("^{\\prime}", "′"), ("^\\prime", "′"), (r"\\prime", "′"), ("'", "′"), ("’", "′"), ("ʹ", "′"),
    (r"\\left", ""), (r"\\right", ""),
    (r"\\qquad", " ; "), (r"\\quad", " ; "),
    (r"\\,", " "), (r"\\;", " "), (r"\\!", ""), ("\\\\ ", " "),
    (r"\\cdot", " · "), (r"\\times", " · "), ("×", " · "), ("⋅", " · "), ("∗", " · "), ("∙", " · "), ("*", " · "),
    (r"\\Longleftrightarrow", " ⇔ "), (r"\\Leftrightarrow", " ⇔ "), (r"\\iff", " ⇔ "),
    (r"\\leftrightarrow", " ⇔ "), ("↔", " ⇔ "), ("⟺", " ⇔ "), ("<=>", " ⇔ "),
    (r"\\leq", " ≤ "), (r"\\le", " ≤ "), ("<=", " ≤ "), ("⩽", " ≤ "), ("≦", " ≤ "),
    (r"\\geq", " ≥ "), (r"\\ge", " ≥ "), (">=", " ≥ "), ("⩾", " ≥ "), ("≧", " ≥ "),
    (r"\\in", " ∈ "), ("∊", " ∈ "),
    (r"\\coloneqq", " = "), (r"\\triangleq", " = "), (r"\\equiv", " = "),
    (":=", " = "), ("≔", " = "), ("≝", " = "), ("≜", " = "), ("≡", " = "),
    (r"\\Delta", "Δ"), (r"\\minus", "-"), ("−", "-"), ("–", "-"), ("‐", "-"), ("‑", "-"), ("‒", "-"),
)
# what may follow the end of a code span or math span for the formula to continue past it
_CONTINUES = re.compile(r"\s*(?:[=∈⇔≤<≥>≡+\-−–·×*/^∘]|\\(?:in|leq?|geq?|cdot|times|iff|Leftrightarrow)(?![A-Za-z])"
                        r"|(?:is|are|lies|lie|equals|belongs|takes|ranges|in|iff|if)\b)")
_OPERAND = r"(?:L2|L3|V|n|[A-Za-z][A-Za-z0-9_′]*)(?:\s*\([^()]*\))?"
_QUANTITY_RAW = r"\b(L2|L3|V)(\s*\([^()]*\))?"
_OP_WORDS = (("times", "·"), ("multiplied by", "·"), ("plus", "+"), ("minus", "-"), ("divided by", "/"))
_NOUN_OPS = {"product": "·", "sum": "+", "difference": "-", "quotient": "/", "ratio": "/"}


def _spans(text: str, mark: str) -> str:
    """Remove ``mark`` (` or $) delimiters; the end of a span ends a right-hand side unless an operator follows."""
    out, last, opened = [], 0, False
    for m in re.finditer(re.escape(mark) + "+", text):
        out.append(text[last:m.start()])
        if opened and not _CONTINUES.match(text, m.end()):
            out.append(" ; ")
        else:
            out.append(" ")
        opened = not opened
        last = m.end()
    out.append(text[last:])
    return "".join(out)


def prepare(text: str) -> str:
    """Rules 1, 3, 4 and 5 of the normalisation, and the spellings of the docstring, keeping spaces."""
    text = text.replace("<$>", " ⊛ ")
    text = _spans(_spans(text, "`"), "$")
    text = re.sub(r"<br\s*/?>", " ; ", text)
    text = re.sub(r"\\(?:begin|end)\{[A-Za-z*]+\}", " ", text)
    text = text.replace("\\\\", " ; ").replace("&", " ")
    previous = None
    while previous != text:
        previous = text
        text = _COMMANDS_WITH_ARGUMENT.sub(r"\1", text)
    # Markdown emphasis around a quantity, and subscripted spellings of the quantity
    text = re.sub(r"(?<![A-Za-z0-9*_])(\*{1,3}|_{1,3})(L2|L3|V)(\([^()]*\))?\1(?![A-Za-z0-9*_])", r"\2\3", text)
    text = re.sub(r"\bL\\?_\s*\{?\s*([23])\s*\}?", r"L\1", text)
    text = re.sub(r"\bL([₂₃])", lambda m: "L" + str("₂₃".index(m.group(1)) + 2), text)
    text = re.sub(r"\b(L2|L3|V)\\?_\s*\{?\s*(W[0-9′]*)\s*\}?", r"\1(\2)", text)
    # words for the relations and the operators, bound to a quantity so that prose elsewhere is left alone
    text = re.sub(_QUANTITY_RAW + r"\s+(?:is|=|equals)\s+the\s+(product|sum|difference|quotient|ratio)\s+of\s+("
                  + _OPERAND + r")\s+and\s+(" + _OPERAND + r")",
                  lambda m: f"{m.group(1)}{m.group(2) or ''} = {m.group(4)} {_NOUN_OPS[m.group(3)]} {m.group(5)}",
                  text)
    text = re.sub(_QUANTITY_RAW + r"\s+(?:equals|is equal to|is defined as|is defined to be|is set to|is given by)\s+",
                  lambda m: f"{m.group(1)}{m.group(2) or ''} = ", text)
    for word, op in _OP_WORDS:
        text = re.sub(r"\b(L2|L3|V)(\s*\([^()]*\))?\s+" + word + r"\s+(?=(?:L2|L3|V|n)\b)",
                      lambda m, op=op: f"{m.group(1)}{m.group(2) or ''} {op} ", text)
    text = re.sub(r"\s(?:iff|if and only if)\s", " ⇔ ", text)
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


def normal(text: str, arg: str = "") -> str:
    """Rules 2 and 6: products and (W) removed (and the left-hand side's own argument), then spaces."""
    text = text.replace("·", " ")
    text = re.sub(r"\(\s*W\s*\)", "", text)
    if arg and arg != "W":
        text = re.sub(r"\(\s*" + re.escape(arg) + r"\s*\)", "", text)
    return re.sub(r"\s+", "", text)


# ------------------------------------------------------------------------------------------------------------ scanning

_QUANTITY = re.compile(r"(?<![A-Za-z0-9_′.Δ])(L2|L3|V)(?:\s*\(\s*([A-Za-z][A-Za-z0-9_′]*)\s*\)"
                       r"|\s+(W)(?![A-Za-z0-9_′]))?(?![A-Za-z0-9_′(])")
_IDENT = re.compile(r"[A-Za-zΔΣ][A-Za-z0-9_′]*")
_NUMBER = re.compile(r"-?\d+(?:\.\d+)?")
_RELATION = re.compile(r"\s*(=|∈|⇔|≤|<|≥|>|∧|∨|→|⇒|⊢|⟹|:(?!=))")
_PROSE_IN = re.compile(r"\s+(?:(?:lies|lie|is|are)\s+(?:in|within|bounded\s+to|contained\s+in)|belongs?\s+to"
                       r"|takes\s+(?:its\s+)?values\s+in|ranges\s+(?:over|in)|in(?=\s+[\[(]\s*-?\d))\s+")
_STOP = set(',;|"')
_MATH_NAME = re.compile(r"[A-Za-zΔ][0-9′]*|[A-Z][A-Z0-9′]+|[A-Za-zΔ]_[A-Za-z0-9′]+")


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
            if not words and len(word) >= 2 and follows != "(" and not _MATH_NAME.fullmatch(word):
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


def _lhs_start(text: str, end: int) -> int:
    """Index where the expression that ends at ``end`` (just before a `=`) begins: the mirror of ``_rhs_end``."""
    i, depth, start = end, 0, end
    while i > 0:
        c = text[i - 1]
        if c.isspace():
            i -= 1
            continue
        if c in ")]":
            depth += 1
            i -= 1
            start = i
            continue
        if c in "([":
            if depth == 0:
                break
            depth -= 1
            i -= 1
            start = i
            continue
        if depth > 0:
            i -= 1
            start = i
            continue
        if c in _STOP or c in "=∈⇔≤<≥>∧∨→⇒⊢⟹:":
            break
        if c == "." and not (i >= 2 and text[i - 2].isdigit() and i < len(text) and text[i].isdigit()):
            break
        if c.isalnum() or c in "_′ΔΣ":
            j = i
            while j > 0 and (text[j - 1].isalnum() or text[j - 1] in "_′ΔΣ"):
                j -= 1
            word = text[j:i]
            follows = text[i:i + 1]
            if word[0].isalpha() and len(word) >= 2 and follows != "(" and not _MATH_NAME.fullmatch(word):
                break
            i = j
            start = i
            continue
        i -= 1
        start = i
    return start


def _interval(lo: str, rel_lo: str, rel_hi: str, hi: str) -> str:
    return ("(" if rel_lo == "<" else "[") + lo + "," + hi + (")" if rel_hi == "<" else "]")


def _bare_math(text: str) -> str:
    """The prepared text if it is nothing but an expression (no prose word), else ''."""
    p = prepare(text).strip().rstrip(".;,").strip()
    return p if p and _rhs_end(p, 0) >= len(p) else ""


def _logical_lines(text: str):
    """(line number, text) pairs; a $$ display block is one line, numbered by its first line; a line that ends in a
    relation or operator, or whose next line begins with a relation, is joined with its neighbour."""
    lines = text.splitlines()
    out = []
    i = 0
    while i < len(lines):
        line = lines[i]
        if line.strip() == "$$":
            j = i + 1
            while j < len(lines) and lines[j].strip() != "$$":
                j += 1
            out.append((i + 2, " ".join(lines[i + 1:j])))
            i = j + 1
            continue
        out.append((i + 1, line))
        i += 1
    return _joined(out)


_ENDS_OPEN = re.compile(r"(?:[=∈⇔≤≥≡+\-−·×*/∘]|:=|≔|\\(?:in|leq?|geq?|cdot|times|iff|Leftrightarrow|coloneqq))\s*$")
_STARTS_RELATION = re.compile(r"\s*(?:=|:=|≔|∈|⇔|≡|\\(?:in|iff|Leftrightarrow|coloneqq|equiv))(?![A-Za-z=])")


def _joined(items):
    out = []
    for number, line in items:
        if out and line.strip() and out[-1][1].strip() and not out[-1][1].lstrip().startswith(("|", "#")):
            prev = out[-1][1]
            if _ENDS_OPEN.search(prev.rstrip()) or _STARTS_RELATION.match(line):
                out[-1] = (out[-1][0], prev.rstrip() + " " + line.strip())
                continue
        out.append((number, line))
    return out


# --------------------------------------------------------------------------------------------------------- ONTOLOGY.json

def _json_lines(text: str):
    """(line number, string) for every string value of the JSON text, with the file line it sits on; and, for a
    quantity's own node, the lines that read "<id> = <plain>" and "<id> ∈ <interval>"."""
    data = json.loads(text)
    raw = text.splitlines()
    seen: dict[str, int] = {}

    def locate(s: str) -> int:
        enc = json.dumps(s, ensure_ascii=False)
        nth = seen[enc] = seen.get(enc, 0) + 1
        count = 0
        for n, line in enumerate(raw, 1):
            if enc in line:
                count += 1
                if count == nth:
                    return n
        return 1

    out = []

    def walk(x):
        if isinstance(x, dict):
            if x.get("id") in QUANTITIES and x.get("kind") == "quantity":
                for field in ("plain", "basis", "status_note"):
                    s = x.get(field)
                    if not isinstance(s, str):
                        continue
                    n = locate(s)
                    if field == "plain" and _bare_math(s):
                        out.append((n, f"{x['id']} = {s}"))
                    for m in re.finditer(r"\bin\s+((?:\[|\()\s*-?\d[^\]\)]*[\]\)])", s):
                        out.append((n, f"{x['id']} ∈ {m.group(1)}"))
                    seen[json.dumps(s, ensure_ascii=False)] -= 1  # the strings below are read by walk
            for v in x.values():
                walk(v)
        elif isinstance(x, list):
            for v in x:
                walk(v)
        elif isinstance(x, str):
            n = locate(x)
            for piece in x.split("\n"):
                out.append((n, piece))

    walk(data)
    return sorted(out, key=lambda t: t[0])


# ---------------------------------------------------------------------------------------------------------------- Lean

_LEAN_BINDER = re.compile(r"(?<![A-Za-z0-9_′.])(L2|L3|V)((?:\s+[A-Za-z][A-Za-z0-9_′]*)+)\s*:=\s*(.+)$")
_LEAN_TYPED = re.compile(r"(?<![A-Za-z0-9_′.])(L2|L3|V)\s*:(?!=)\s*([^=|]*?)\s*(?::=\s*(.+))?$")
_LEAN_SOME = re.compile(r"(?<![A-Za-z0-9_′.])(L2|L3|V)(?:\s+n)?(?:\s*\(\s*W\s*\)|\s+W)\s*=\s*some\s+(\w+)\s*(?:→|⇒|->)\s*"
                        r"([-−]?\d+(?:\.\d+)?)\s*(≤|<)\s*\2\s*(≤|<)\s*([-−]?\d+(?:\.\d+)?)")
_TYPE_RANGE = re.compile(r"Option\s*(?:\(\s*Set\.(Icc|Ioc|Ico|Ioo)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s*\)"
                         r"|(\[[^\]]*\]|\([^)]*\]))")


def _lean_rhs(body: str) -> tuple[str, tuple]:
    """A Lean body as a prepared right-hand side, and the arguments it implies (`(·×·)` has two)."""
    body = re.sub(r"--.*$", "", body).strip()
    binders: tuple = ()
    if re.search(r"\(\s*·\s*[×*+\-−/]\s*·\s*\)", body):
        body = re.sub(r"\(\s*·\s*([×*+\-−/])\s*·\s*\)", r"x \1 y", body)
        binders = ("x", "y")
    body = re.sub(r"^(\w[\w′]*)\s*<\$>\s*(.+)$", r"\1(\2)", body)
    body = re.sub(r"^(\w[\w′]*)\s*∘\s*(.+)$", r"\1(\2)", body)
    body = re.sub(r"\s+W(?![A-Za-z0-9_′])", "", body)
    return prepare(body).strip().rstrip("."), binders


def _lean(path: str, number: int, line: str) -> list[Formula]:
    found = []
    segments = re.findall(r"`([^`]*)`", line) + [re.sub(r"`[^`]*`", " ", line)]
    for seg in segments:
        seg = re.sub(r"--.*$", "", seg)
        seg = seg.split("|")[0] if "|" in seg else seg
        for m in _LEAN_SOME.finditer(seg):
            interval = _interval(m.group(3).replace("−", "-"), m.group(4), m.group(5), m.group(6).replace("−", "-"))
            found.append(Formula(path, number, (m.group(1), "∈"), interval, interval, interval, lean=True))
        m = _LEAN_BINDER.search(seg)
        if m:
            q, binders, body = m.group(1), tuple(m.group(2).split()), m.group(3)
            raw, extra = _lean_rhs(body)
            if raw:
                written = f"{body.strip()}   (Lean: {q} {' '.join(binders)} := ...)"
                found.append(Formula(path, number, (q, "="), normal(raw), written, raw, "", binders + extra, True))
            continue
        m = _LEAN_TYPED.search(seg)
        if m and re.search(r"→|Option|Set\.|ℝ", m.group(2)):
            q, typ, body = m.group(1), m.group(2), m.group(3)
            r = _TYPE_RANGE.search(typ)
            if r:
                interval = _interval(r.group(2), "<" if r.group(1) in ("Ioc", "Ioo") else "≤",
                                     "<" if r.group(1) in ("Ico", "Ioo") else "≤", r.group(3)) if r.group(1) \
                    else prepare(r.group(4)).replace(" ", "")
                found.append(Formula(path, number, (q, "∈"), normal(interval), interval, interval, lean=True))
            if body:
                raw, binders = _lean_rhs(body)
                if raw:
                    found.append(Formula(path, number, (q, "="), normal(raw), f"{body.strip()}   (Lean: {q} := ...)", raw, "",
                                         binders, True))
    return found


def _gloss(text: str) -> str:
    for old, new in LEAN_GLOSS:
        text = text.replace(old, new)
    return text


# --------------------------------------------------------------------------------------------------------- the extractor

def _table_pairs(path: str, number: int, line: str) -> list[Formula]:
    """`| V | L2 × L3 |`: a cell that is exactly a quantity, then a cell that is an expression or an interval."""
    if line.count("|") < 2:
        return []
    cells = [c.strip().strip("`*_ ") for c in line.split("|")]
    out = []
    for a, b in zip(cells, cells[1:]):
        m = re.fullmatch(r"(L2|L3|V)(?:\s*\(\s*([A-Za-z][A-Za-z0-9_′]*)\s*\))?", prepare(a).strip())
        expr = _bare_math(b) if m else ""
        if not expr or _NUMBER.fullmatch(normal(expr)) or normal(expr).startswith(("=", "∈")):
            continue
        q, arg = m.group(1), m.group(2) or ""
        if re.fullmatch(r"[\[(]\s*-?\d[^\]\)]*[\])]", expr):
            out.append(Formula(path, number, (q, "∈"), normal(expr, arg), expr, expr, arg))
        else:
            out.append(Formula(path, number, (q, "="), normal(expr, arg), expr, expr, arg))
    return out


def _lines(path: str, text: str):
    return _json_lines(text) if path.endswith(".json") else _logical_lines(text)


def formulas(path: str, text: str) -> tuple[list[Formula], dict[str, list[str]]]:
    """Every formula for the six left-hand sides in ``text``, and every one-name definition (for substitution)."""
    found: list[Formula] = []
    definitions: dict[str, list[str]] = {}
    for number, raw_line in _lines(path, text):
        found.extend(_lean(path, number, raw_line))
        found.extend(_table_pairs(path, number, raw_line))
        line = re.sub(r"\|\s*(=|:=|≔|∈)\s*\|", r" \1 ", raw_line)
        line = prepare(line)
        consumed: list[tuple[int, int]] = []  # spans already read: a right-hand side, either side of a ⇔, a chain

        def add(key, rhs, written, span, arg="", reverse=False):
            found.append(Formula(path, number, key, rhs, written, written, arg))
            consumed.append(span)

        # a ≤ Q ≤ b, b ≥ Q ≥ a, |Q| ≤ c
        num = r"(-?\d+(?:\.\d+)?)"
        quantity = r"(L2|L3|V)(?:\s*\(\s*[A-Za-z][A-Za-z0-9_′]*\s*\))?"
        for m in re.finditer(num + r"\s*(≤|<)\s*" + quantity + r"\s*(≤|<)\s*" + num, line):
            interval = _interval(m.group(1), m.group(2), m.group(4), m.group(5))
            add((m.group(3), "∈"), interval, f"{interval} (written {m.group(0).strip()})", m.span())
        for m in re.finditer(num + r"\s*(≥|>)\s*" + quantity + r"\s*(≥|>)\s*" + num, line):
            interval = _interval(m.group(5), "<" if m.group(4) == ">" else "≤", "<" if m.group(2) == ">" else "≤",
                                 m.group(1))
            add((m.group(3), "∈"), interval, f"{interval} (written {m.group(0).strip()})", m.span())
        for m in re.finditer(r"\|(L2|L3|V)(?:\([^()]*\))?\|\s*(≤|<)\s*" + num, line):
            c = m.group(3)
            lo = c[1:] if c.startswith("-") else "-" + c
            interval = _interval(lo, m.group(2), m.group(2), c)
            add((m.group(1), "∈"), interval, f"{interval} (written {m.group(0).strip()})", m.span())
        # Q REL R
        for m in _QUANTITY.finditer(line):
            if any(a <= m.start() < b for a, b in consumed):
                continue
            q, arg = m.group(1), m.group(2) or m.group(3) or ""
            before = line[:m.start()].rstrip()
            # reversed equation: R = Q, the quantity alone on the right
            if before.endswith("=") and not before.endswith(("==", "!=")) and not _rhs(line, m.end())[0]:
                left_start = _lhs_start(line, len(before) - 1)
                left = re.sub(r"\s+", " ", line[left_start:len(before) - 1]).strip()
                norm = normal(left, arg)
                if norm and not _NUMBER.fullmatch(norm) and not re.fullmatch(r"[A-Za-z]|L2|L3|V", norm):
                    add((q, "="), norm, left, (left_start, m.end()), arg)
                    continue
            if _inside_expression(before):
                continue  # inside a longer expression: not the start of an equation
            prose = _PROSE_IN.match(line, m.end())
            rel = _RELATION.match(line, m.end())
            if prose:
                written, end = _rhs(line, prose.end())
                if written:
                    add((q, "∈"), normal(written, arg), written, (m.start(), end), arg)
                continue
            if not rel or rel.group(1) not in ("=", "∈"):
                continue
            written, end = _rhs(line, rel.end())
            if not written:
                continue
            if rel.group(1) == "∈":
                add((q, "∈"), normal(written, arg), written, (m.start(), end), arg)
                continue
            after = _RELATION.match(line, end)
            if after and after.group(1) == "⇔":
                right, right_end = _equation(line, after.end())
                if right:
                    add((q + "=" + normal(written, arg), "⇔"), normal(right, arg), right, (m.start(), right_end), arg)
                    other = re.fullmatch(r"(L2|L3|V)(?:\([^()]*\))?=(.+)", normal(right, arg))
                    if other:  # the same clause read from the right: `A = c ⇔ Q = d` as `Q = d ⇔ A = c`
                        found.append(Formula(path, number, (other.group(1) + "=" + other.group(2), "⇔"),
                                             q + "=" + normal(written, arg), f"{q} = {written}", "", arg))
                continue
            if _NUMBER.fullmatch(normal(written, arg)):
                continue  # a value, not a formula
            add((q, "="), normal(written, arg), written, (m.start(), end), arg)
            if after and after.group(1) == "∈":
                interval, interval_end = _rhs(line, after.end())
                if interval:
                    add((q, "∈"), normal(interval, arg), interval, (m.start(), interval_end), arg)
        # N = R, N(W) = R and N W := R, for substitution
        for m in re.finditer(r"(?<![A-Za-z0-9_′])([A-Za-zΔ][A-Za-z0-9_′]*)(?:\s*\(\s*W\s*\)|\s+W(?![A-Za-z0-9_′]))?"
                             r"\s*=(?!=)", line):
            name = m.group(1)
            if name in RESERVED:
                continue
            written, _ = _rhs(line, m.end(), words=True)
            if written and not re.match(r"(?:some|none)\b", written) and not _NUMBER.fullmatch(normal(written)):
                definitions.setdefault(name, []).append(normal(_gloss(written)))  # a value is not a definition
    return found, definitions


def _inside_expression(before: str) -> bool:
    """True if the text ends in an operator that follows a math operand (`L2 ·`, `x +`, `(a) −`)."""
    if not before or before[-1] not in "·+-/^∘⊛":
        return False
    rest = before[:-1].rstrip()
    if not rest:
        return False
    if rest[-1] in ")]′" or rest[-1].isdigit():
        return True
    m = re.search(r"[A-Za-zΔΣ][A-Za-z0-9_′]*$", rest)
    return bool(m and _MATH_NAME.fullmatch(m.group(0)))


def _equation(line: str, start: int) -> tuple[str, int]:
    """The equation `Q = R` that starts at ``start`` (the right side of a ⇔)."""
    left, end = _rhs(line, start)
    rel = _RELATION.match(line, end)
    if not left or not rel or rel.group(1) != "=":
        return "", start
    right, end = _rhs(line, rel.end())
    return (left + "=" + right, end) if right else ("", start)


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
        if f.key in KEYS and not f.lean:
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


def _named(f: Formula, allowed: dict[str, Formula]) -> str:
    """A Lean definition's right-hand side with its arguments named for the quantities of the approved formula."""
    names = [b for b in f.binders if b not in LEAN_PARAMETERS]
    order: list[str] = []
    for rhs in allowed:
        order = re.findall(r"L2|L3|V", rhs)
        break
    raw = f.raw
    if names and len(names) == len(order):
        mapping = dict(zip(names, order))
        raw = re.sub(r"(?<![A-Za-z0-9_′])(" + "|".join(map(re.escape, names)) + r")(?![A-Za-z0-9_′(])",
                     lambda m: mapping[m.group(1)], raw)
    return normal(_gloss(raw), f.arg)


def check(root: Path = ROOT, carriers=CARRIERS) -> tuple[list[str], list[tuple[str, Formula, bool]]]:
    """(errors, rows): rows are (carrier, formula, equal) for the report."""
    table, errors = approved(root)
    rows: list[tuple[str, Formula, bool]] = []
    parsed = {}
    pooled: dict[str, list[str]] = {}
    for path in carriers:
        file = root / path
        if not file.is_file():
            errors.append(f"{path}: missing (a carrier of the State Law's formulas)")
            continue
        try:
            parsed[path] = formulas(path, file.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            errors.append(f"{path}: not valid JSON ({exc}); the check cannot read its formulas")
            continue
        for name, values in parsed[path][1].items():
            pooled.setdefault(name, []).extend(values)
    for path, (found, definitions) in parsed.items():
        stated = set()
        for f in found:
            if f.key not in KEYS:
                continue
            stated.add(f.key)
            allowed = table.get(f.key, {})
            rhs = _named(f, allowed) if f.lean and f.key[1] == "=" else f.rhs
            expanded = substituted(rhs, definitions)
            if f.lean:  # a Lean encoding is one namespace across the carriers: what no document defines, they do
                expanded |= substituted(rhs, {k: v for k, v in pooled.items() if k not in definitions})
            ok = rhs in allowed or bool(expanded & set(allowed))
            rows.append((path, f, ok))
            if not ok and allowed:
                approved_rhs = " or ".join(a.written for a in allowed.values())
                also = f"; with the document's own definitions substituted: {', '.join(map(repr, sorted(expanded)))}" \
                    if expanded else ""
                errors.append(f"{path}:{f.line}: {describe(f.key)}: the carrier says {f.key[0]} {f.key[1]} "
                              f"{f.written}, the approved text ({AUTHORITY}) says {f.key[0]} {f.key[1]} "
                              f"{approved_rhs} (normalised: {rhs!r} vs {' or '.join(map(repr, allowed))}{also}); "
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
    per_file = {}
    for path, _, _ in rows:
        per_file[path] = per_file.get(path, 0) + 1
    print("per file: " + "; ".join(f"{p}: {per_file.get(p, 0)}" for p in CARRIERS))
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
