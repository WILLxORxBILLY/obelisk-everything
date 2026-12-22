# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""Linear rational inequality checker.

Constraints are normalized to ``expr <= 0`` or ``expr < 0`` and tested with
Fourier-Motzkin elimination over exact fractions. Nonlinear atoms are skipped
rather than guessed, so a hit is a proved contradiction, not a keyword match.
"""

from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction


class Nonlinear(Exception):
    """The atom is outside the linear fragment."""


@dataclass(frozen=True)
class Lin:
    terms: tuple[tuple[str, Fraction], ...]
    const: Fraction

    def coeff(self, name: str) -> Fraction:
        for var, coef in self.terms:
            if var == name:
                return coef
        return Fraction(0)

    def variables(self) -> set[str]:
        return {var for var, _ in self.terms}

    def add(self, other: Lin) -> Lin:
        acc = {var: coef for var, coef in self.terms}
        for var, coef in other.terms:
            acc[var] = acc.get(var, Fraction(0)) + coef
        const = self.const + other.const
        items = tuple(sorted((var, coef) for var, coef in acc.items() if coef != 0))
        return Lin(items, const)

    def scale(self, factor: Fraction) -> Lin:
        if factor == 0:
            return Lin((), Fraction(0))
        items = tuple(
            (var, coef * factor) for var, coef in self.terms if coef * factor != 0
        )
        return Lin(items, self.const * factor)

    def neg(self) -> Lin:
        return self.scale(Fraction(-1))


def _mul(left: Lin, right: Lin) -> Lin:
    if not left.terms:
        return right.scale(left.const)
    if not right.terms:
        return left.scale(right.const)
    raise Nonlinear("product of variables")


def _div(left: Lin, right: Lin) -> Lin:
    if right.terms or right.const == 0:
        raise Nonlinear("non-constant divisor")
    return left.scale(Fraction(1, 1) / right.const)


class _Parser:
    def __init__(self, text: str) -> None:
        self.text = text
        self.i = 0
        self.n = len(text)

    def skip(self) -> None:
        while self.i < self.n and self.text[self.i].isspace():
            self.i += 1

    def peek(self) -> str:
        self.skip()
        if self.i >= self.n:
            return ""
        return self.text[self.i]

    def parse(self) -> Lin:
        expr = self._expr()
        self.skip()
        if self.i != self.n:
            raise Nonlinear("trailing input")
        return expr

    def _expr(self) -> Lin:
        left = self._term()
        while True:
            op = self.peek()
            if op == "+":
                self.i += 1
                left = left.add(self._term())
            elif op == "-":
                self.i += 1
                left = left.add(self._term().neg())
            else:
                return left

    def _term(self) -> Lin:
        left = self._factor()
        while True:
            op = self.peek()
            if op == "*":
                self.i += 1
                left = _mul(left, self._factor())
            elif op == "/":
                self.i += 1
                left = _div(left, self._factor())
            else:
                return left

    def _factor(self) -> Lin:
        op = self.peek()
        if op == "+":
            self.i += 1
            return self._factor()
        if op == "-":
            self.i += 1
            return self._factor().neg()
        if op == "(":
            self.i += 1
            inner = self._expr()
            if self.peek() != ")":
                raise Nonlinear("unclosed parenthesis")
            self.i += 1
            return inner
        if self.i < self.n and self.text[self.i].isdigit():
            return self._number()
        if self.i < self.n and _ident_start(self.text[self.i]):
            return self._ident()
        raise Nonlinear("bad factor")

    def _number(self) -> Lin:
        start = self.i
        while self.i < self.n and self.text[self.i].isdigit():
            self.i += 1
        return Lin((), Fraction(int(self.text[start : self.i]), 1))

    def _ident(self) -> Lin:
        start = self.i
        self.i += 1
        while self.i < self.n and _ident_cont(self.text[self.i]):
            self.i += 1
        name = self.text[start : self.i]
        return Lin(((name, Fraction(1)),), Fraction(0))


def _ident_start(char: str) -> bool:
    return char.isalpha() or char == "_"


def _ident_cont(char: str) -> bool:
    return char.isalnum() or char in "_'"


_OPS = ("<=", ">=", "!=", "≤", "≥", "≠", "<", ">", "=")


def split_comparison(text: str) -> tuple[str, str, str] | None:
    """Split one comparison at depth 0. Longer operators win over ``<`` and ``=``."""
    depth = 0
    i = 0
    while i < len(text):
        char = text[i]
        if char in "([{":
            depth += 1
            i += 1
            continue
        if char in ")]}":
            depth = max(0, depth - 1)
            i += 1
            continue
        if depth == 0:
            for op in _OPS:
                if text.startswith(op, i):
                    return text[:i].strip(), op, text[i + len(op) :].strip()
        i += 1
    return None


def _split_top(text: str, tokens: tuple[str, ...]) -> list[str]:
    parts: list[str] = []
    depth = 0
    start = 0
    i = 0
    while i < len(text):
        char = text[i]
        if char in "([{":
            depth += 1
            i += 1
            continue
        if char in ")]}":
            depth = max(0, depth - 1)
            i += 1
            continue
        if depth == 0:
            matched = False
            for token in tokens:
                if text.startswith(token, i):
                    parts.append(text[start:i].strip())
                    i += len(token)
                    start = i
                    matched = True
                    break
            if matched:
                continue
        i += 1
    parts.append(text[start:].strip())
    return [part for part in parts if part]


def conjuncts(text: str) -> list[str]:
    return _split_top(text, ("∧", "/\\"))


@dataclass
class _Ineq:
    expr: Lin
    strict: bool


def _parse_lin(text: str) -> Lin | None:
    try:
        return _Parser(text).parse()
    except (Nonlinear, ValueError, ZeroDivisionError):
        return None


def _ineqs_from_atom(atom: str) -> tuple[list[_Ineq], Lin | None]:
    """Return inequalities, and a disequality difference if the atom is ``!=``."""
    split = split_comparison(atom)
    if split is None:
        return [], None
    lhs_src, op, rhs_src = split
    lhs = _parse_lin(lhs_src)
    rhs = _parse_lin(rhs_src)
    if lhs is None or rhs is None:
        return [], None
    diff = lhs.add(rhs.neg())
    if op in ("!=", "≠"):
        return [], diff
    if op == "=":
        return [_Ineq(diff, False), _Ineq(diff.neg(), False)], None
    if op in ("<=", "≤"):
        return [_Ineq(diff, False)], None
    if op == "<":
        return [_Ineq(diff, True)], None
    if op in (">=", "≥"):
        return [_Ineq(diff.neg(), False)], None
    if op == ">":
        return [_Ineq(diff.neg(), True)], None
    return [], None


def _unsat(ineqs: list[_Ineq]) -> bool:
    current = list(ineqs)
    variables = sorted({var for ineq in current for var in ineq.expr.variables()})
    for var in variables:
        positive: list[_Ineq] = []
        negative: list[_Ineq] = []
        rest: list[_Ineq] = []
        for ineq in current:
            coef = ineq.expr.coeff(var)
            if coef > 0:
                positive.append(ineq)
            elif coef < 0:
                negative.append(ineq)
            else:
                rest.append(ineq)
        combined = list(rest)
        for pos in positive:
            for neg in negative:
                cp = pos.expr.coeff(var)
                cn = neg.expr.coeff(var)
                expr = pos.expr.scale(-cn).add(neg.expr.scale(cp))
                if expr.coeff(var) != 0:
                    kept = tuple(
                        (name, coef) for name, coef in expr.terms if name != var
                    )
                    expr = Lin(kept, expr.const)
                combined.append(_Ineq(expr, pos.strict or neg.strict))
        current = combined
        if len(current) > 400:
            return False
    for ineq in current:
        if ineq.expr.terms:
            continue
        if ineq.strict and ineq.expr.const >= 0:
            return True
        if not ineq.strict and ineq.expr.const > 0:
            return True
    return False


_BOOL_SKIP = {
    "Not",
    "Rat",
    "Nat",
    "Int",
    "Bool",
    "Prop",
    "Type",
    "Sort",
    "True",
    "False",
    "Unit",
    "Empty",
}


def _bool_neg(atom: str) -> str | None:
    text = atom.strip()
    for prefix in ("Not", "¬"):
        if text == prefix or not text.startswith(prefix):
            continue
        rest = text[len(prefix) :].strip()
        if rest.startswith("(") and rest.endswith(")"):
            rest = rest[1:-1].strip()
        if rest and _is_ident(rest):
            return rest
    return None


def _is_ident(text: str) -> bool:
    if not text or not _ident_start(text[0]):
        return False
    return all(_ident_cont(char) for char in text[1:])


def contradiction_reason(hypotheses: list[str]) -> str | None:
    """Return a stable reason if ``hypotheses`` are contradictory, else None."""
    atoms: list[str] = []
    for hyp in hypotheses:
        atoms.extend(conjuncts(hyp))
    positives: set[str] = set()
    negatives: set[str] = set()
    ineqs: list[_Ineq] = []
    disequalities: list[Lin] = []
    for atom in atoms:
        atom = atom.strip()
        if not atom:
            continue
        negated = _bool_neg(atom)
        if negated is not None and split_comparison(atom) is None:
            negatives.add(negated)
            continue
        if split_comparison(atom) is None:
            if _is_ident(atom) and atom not in _BOOL_SKIP:
                positives.add(atom)
            continue
        parsed, diseq = _ineqs_from_atom(atom)
        ineqs.extend(parsed)
        if diseq is not None:
            disequalities.append(diseq)
    reasons: list[str] = []
    both = sorted(positives & negatives)
    if both:
        shown = ", ".join(f"{name} and Not {name}" for name in both)
        reasons.append(f"boolean pair {shown}")
    for diff in disequalities:
        if not diff.terms and diff.const == 0:
            reasons.append("disequality of identical expressions")
            break
    if ineqs and _unsat(ineqs):
        reasons.append("unsatisfiable rational inequalities")
    if not reasons:
        return None
    return "; ".join(reasons)
