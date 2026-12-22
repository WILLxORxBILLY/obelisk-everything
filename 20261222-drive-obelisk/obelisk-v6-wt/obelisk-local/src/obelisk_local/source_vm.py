"""Data-only interpreter for the sealed source translations."""

import itertools
import math
import operator
from dataclasses import dataclass
from fractions import Fraction

from .boundary import Invalid

LIMIT = 8192
STEPS = 180_000
ARITHMETIC = {
    "Add": operator.add,
    "Sub": operator.sub,
    "Mult": operator.mul,
    "Div": operator.truediv,
    "FloorDiv": operator.floordiv,
    "Mod": operator.mod,
    "Pow": operator.pow,
    "LShift": operator.lshift,
    "RShift": operator.rshift,
    "BitAnd": operator.and_,
    "BitOr": operator.or_,
    "BitXor": operator.xor,
}
COMPARE = {
    "Eq": operator.eq,
    "NotEq": operator.ne,
    "Lt": operator.lt,
    "LtE": operator.le,
    "Gt": operator.gt,
    "GtE": operator.ge,
    "In": lambda a, b: a in b,
    "NotIn": lambda a, b: a not in b,
    "Is": operator.is_,
    "IsNot": operator.is_not,
}
UNARY = {"USub": operator.neg, "UAdd": operator.pos, "Invert": operator.invert, "Not": operator.not_}
LIBRARIES = {
    "math": {
        n: getattr(math, n)
        for n in [
            "gcd",
            "lcm",
            "isqrt",
            "sqrt",
            "ceil",
            "floor",
            "exp",
            "log",
            "log2",
            "sin",
            "cos",
            "atan2",
            "hypot",
            "copysign",
            "pi",
            "e",
            "tau",
        ]
    },
    "itertools": {
        n: getattr(itertools, n)
        for n in [
            "combinations",
            "permutations",
            "combinations_with_replacement",
            "product",
            "chain",
            "pairwise",
            "count",
        ]
    },
    "fractions": {"Fraction": Fraction},
}
SIMPLE = {
    "abs": abs,
    "bool": bool,
    "divmod": divmod,
    "float": float,
    "int": int,
    "str": str,
    "len": len,
    "round": round,
    "complex": complex,
}
BUILTINS = set(SIMPLE) | {
    "range",
    "list",
    "tuple",
    "set",
    "frozenset",
    "dict",
    "sum",
    "all",
    "any",
    "sorted",
    "enumerate",
    "reversed",
    "zip",
    "map",
    "filter",
    "min",
    "max",
    "bin",
}
METHODS = {
    int: {"bit_count", "bit_length"},
    list: {"append", "extend", "pop", "index", "count", "sort", "reverse", "copy"},
    tuple: {"index", "count"},
    dict: {"get", "items", "keys", "values", "pop", "setdefault", "update", "copy"},
    set: {
        "add",
        "discard",
        "remove",
        "update",
        "intersection",
        "union",
        "difference",
        "issubset",
        "isdisjoint",
        "copy",
    },
    frozenset: {"intersection", "union", "difference", "issubset", "isdisjoint"},
    str: {
        "join",
        "split",
        "strip",
        "startswith",
        "endswith",
        "count",
        "replace",
        "lower",
        "upper",
        "isdigit",
        "format",
    },
}
FIELDS = {
    Fraction: {"numerator", "denominator"},
    complex: {"real", "imag"},
    float: {"real", "imag"},
    int: {"real", "imag"},
}
SEQUENCES = (str, list, tuple, range)
_RETURN = object()
_BREAK = object()
_CONTINUE = object()


@dataclass(frozen=True, slots=True)
class Operation:
    kind: str
    args: tuple


class SourceVM:
    def __init__(self, program):
        self.program = program
        self.constants = {}
        self.fuel = STEPS
        self.depth = 0

    def spend(self):
        self.fuel -= 1
        if self.fuel < 0:
            raise Invalid("Source calculation exceeded its step budget.")

    def size_check(self, value):
        kind = type(value)
        if kind is int and value.bit_length() > LIMIT:
            raise Invalid("Source integer exceeds the bit limit.")
        if kind is Fraction:
            self.size_check(value.numerator)
            self.size_check(value.denominator)
        if kind in (float, complex) and not (math.isfinite(value.real) and math.isfinite(value.imag)):
            raise Invalid("Source calculation produced a nonfinite number.")
        if kind in (*SEQUENCES, set, frozenset, dict) and len(value) > LIMIT:
            raise Invalid("Source collection exceeds the size limit.")
        return value

    def arithmetic(self, op, a, b):
        if op in ("Pow", "LShift", "RShift") and (
            type(b) not in (bool, int, float, Fraction) or abs(b) > 1024
        ):
            raise Invalid("Source exponent or shift exceeds the limit.")
        if op == "Pow" and type(a) in (int, Fraction) and type(b) is int:
            if max(a.numerator.bit_length(), a.denominator.bit_length()) * abs(b) > LIMIT:
                raise Invalid("Source power exceeds the bit limit.")
        if op == "Mult":
            if type(a) is int and type(b) is int and a.bit_length() + b.bit_length() > LIMIT + 1:
                raise Invalid("Source product exceeds the bit limit.")
            if (
                type(a) in SEQUENCES
                and type(b) is int
                and len(a) * b > LIMIT
                or type(b) in SEQUENCES
                and type(a) is int
                and len(b) * a > LIMIT
            ):
                raise Invalid("Source repetition exceeds the collection limit.")
        if op == "Mod" and (type(a) is str or type(b) is str):
            raise Invalid("String interpolation is outside the source arithmetic.")
        return self.size_check(ARITHMETIC[op](a, b))

    def ordering(self, v):
        t = type(v)
        if t in (int, bool, Fraction, float):
            return (0, v, t.__name__)
        if t is type(None):
            return (1,)
        if t is str:
            return (2, v)
        if t is tuple:
            return (3, tuple(self.ordering(x) for x in v))
        if t in (set, frozenset):
            return (4, tuple(sorted(map(self.ordering, v))))
        raise Invalid("Unsupported value in deterministic set traversal.")

    def iterate(self, value):
        if type(value) in (set, frozenset):
            value = sorted(value, key=self.ordering)
        for i, item in enumerate(value):
            if i >= LIMIT:
                raise Invalid("Source iteration exceeds the collection limit.")
            self.spend()
            yield item

    def materialize(self, value):
        return list(self.iterate(value))

    def get(self, name, local):
        if name in local:
            return local[name]
        if name in self.program["functions"] or name in BUILTINS:
            return Operation("function", (name,))
        if name in self.program["imports"]:
            lib, field = self.program["imports"][name]
            if field:
                item = LIBRARIES[lib][field]
                return Operation("library", (lib, field)) if callable(item) else item
            return Operation("module", (lib,))
        if name in self.program["constants"]:
            if name not in self.constants:
                self.constants[name] = self.expr(self.program["constants"][name], {})
            return self.constants[name]
        raise Invalid("Source binding is unavailable.")

    def assign(self, node, value, local):
        tag, *fields = node
        if tag == "Name":
            local[fields[0]] = value
        elif tag in ("List", "Tuple"):
            items = self.materialize(value)
            if len(items) != len(fields[0]):
                raise Invalid("Source unpacking length does not match.")
            for sub, item in zip(fields[0], items):
                self.assign(sub, item, local)
        elif tag == "Subscript":
            container = self.expr(fields[0], local)
            key = self.expr(fields[1], local)
            if isinstance(key, slice):
                value = self.materialize(value)
            container[key] = value
            self.size_check(container)
        else:
            raise Invalid("Unsupported assignment target.")

    def attrs(self, value, name):
        if isinstance(value, Operation) and value.kind == "module":
            (lib,) = value.args
            field = LIBRARIES[lib][name]
            return Operation("library", (lib, name)) if callable(field) else field
        if name in FIELDS.get(type(value), ()):
            return getattr(value, name)
        if name in METHODS.get(type(value), ()):
            return Operation("method", (value, name))
        raise Invalid("Source attribute is outside the supported data operations.")

    def expr(self, node, local):
        self.spend()
        tag, *a = node
        read = lambda x: self.expr(x, local)
        if tag == "Constant":
            return a[0]
        if tag == "Name":
            return self.get(a[0], local)
        if tag in ("List", "Tuple", "Set"):
            return {"List": list, "Tuple": tuple, "Set": set}[tag](map(read, a[0]))
        if tag == "Dict":
            return {read(k): read(v) for k, v in a[0]}
        if tag == "Attribute":
            return self.attrs(read(a[0]), a[1])
        if tag == "Subscript":
            return read(a[0])[read(a[1])]
        if tag == "Slice":
            return slice(*(read(x) if x is not None else None for x in a))
        if tag == "BinOp":
            return self.arithmetic(a[0], read(a[1]), read(a[2]))
        if tag == "UnaryOp":
            return self.size_check(UNARY[a[0]](read(a[1])))
        if tag == "BoolOp":
            for item in a[1]:
                result = read(item)
                if bool(result) == (a[0] == "Or"):
                    break
            return result
        if tag == "Compare":
            left = read(a[0])
            for op, other in a[1]:
                right = read(other)
                if not COMPARE[op](left, right):
                    return False
                left = right
            return True
        if tag == "IfExp":
            return read(a[1] if read(a[0]) else a[2])
        if tag == "Closure":
            return Operation("closure", (a[0], local))
        if tag == "Call":
            fn = read(a[0])
            args = []
            for spread, value in a[1]:
                result = read(value)
                args.extend(self.iterate(result)) if spread else args.append(result)
                self.size_check(args)
            return self.call(fn, args, {k: read(v) for k, v in a[2]})
        if tag in ("ListComp", "SetComp", "DictComp", "GeneratorExp"):

            def evaluate(level, scope):
                if level == len(a[1]):
                    yield (
                        self.expr(a[0], scope)
                        if tag != "DictComp"
                        else tuple(self.expr(x, scope) for x in a[0])
                    )
                    return
                target, iter_node, tests = a[1][level]
                for item in self.iterate(self.expr(iter_node, scope)):
                    self.assign(target, item, scope)
                    if all(self.expr(cond, scope) for cond in tests):
                        yield from evaluate(level + 1, scope.copy())

            values = evaluate(0, local.copy())
            if tag == "GeneratorExp":
                return values
            return {"ListComp": list, "SetComp": set, "DictComp": dict}[tag](self.iterate(values))
        raise Invalid("Unsupported source expression.")

    def block(self, body, local):
        read = lambda x: self.expr(x, local)
        for tag, *a in body:
            self.spend()
            if tag == "Return":
                return _RETURN, read(a[0])
            if tag == "Break":
                return _BREAK, None
            if tag == "Continue":
                return _CONTINUE, None
            if tag == "Pass":
                continue
            if tag == "Reject":
                raise Invalid("The original function rejects these inputs.")
            if tag == "LocalDef":
                local[a[0]] = Operation("closure", (a[1], local))
            elif tag == "Expr":
                read(a[0])
            elif tag == "Assert":
                if not read(a[0]):
                    raise Invalid("An original source assertion failed on these inputs.")
            elif tag in ("Assign", "AugAssign"):
                targets, value = a if tag == "Assign" else ([a[0]], ["BinOp", a[1], a[0], a[2]])
                result = read(value)
                for target in targets:
                    self.assign(target, result, local)
            elif tag == "If":
                result = self.block(a[1] if read(a[0]) else a[2], local)
                if result is not None:
                    return result
            elif tag in ("For", "While"):
                if tag == "For":
                    target, iter_node, yes, no = a
                    source = self.iterate(read(iter_node))
                else:
                    cond, yes, no = a
                    source = iter(lambda cond=cond: None if read(cond) else False, False)
                for item in source:
                    if tag == "For":
                        self.assign(target, item, local)
                    result = self.block(yes, local)
                    self.spend()
                    if result is None or result[0] is _CONTINUE:
                        continue
                    if result[0] is _BREAK:
                        break
                    return result
                else:
                    result = self.block(no, local)
                    if result is not None:
                        return result
            else:
                raise Invalid("Unsupported source statement.")
        return None

    def call(self, fn, args, kwargs):
        self.spend()
        if not isinstance(fn, Operation):
            raise Invalid("Only a sealed operation can be called.")
        if fn.kind == "closure":
            definition, scope = fn.args
            return self.user_call(definition, scope, args, kwargs)
        if fn.kind == "function":
            (name,) = fn.args
            if name in self.program["functions"]:
                return self.user_call(self.program["functions"][name], {}, args, kwargs)
            return self.builtin(name, args, kwargs)
        if fn.kind == "method":
            value, name = fn.args
            if name == "format":
                raise Invalid("Source format strings are not executed.")
            if name in ("append", "extend", "add", "update", "setdefault") and len(value) >= LIMIT:
                raise Invalid("Source collection exceeds the size limit.")
            if (
                name in ("extend", "update", "union", "difference", "intersection", "join")
                and args
                and type(args[0]) is not dict
            ):
                args = [self.materialize(args[0]), *args[1:]]
            if name == "sort" and "key" in kwargs:
                key = kwargs["key"]
                kwargs = {**kwargs, "key": lambda x: self.call(key, [x], {})}
            if name in ("replace", "join") and args and (len(value) + 1) * max(1, len(args[-1])) > LIMIT:
                raise Invalid("Source string expansion exceeds the limit.")
            result = getattr(value, name)(*args, **kwargs)
            self.size_check(value)
            return self.size_check(result)
        if fn.kind == "library":
            lib, name = fn.args
            f = LIBRARIES[lib][name]
            if lib == "itertools":
                if name == "product":
                    if type(kwargs.get("repeat", 1)) is not int or not 0 <= kwargs.get("repeat", 1) <= 64:
                        raise Invalid("Source product repeat exceeds the limit.")
                    args = [self.materialize(x) for x in args]
                    if sum(map(len, args)) * kwargs.get("repeat", 1) > LIMIT:
                        raise Invalid("Source product input exceeds the limit.")
                elif name in ("combinations", "permutations", "combinations_with_replacement"):
                    args = [self.materialize(args[0]), *args[1:]]
                    if len(args) > 1 and args[1] is not None and args[1] < 0:
                        raise Invalid("Expected a nonnegative source tuple size.")
                    if len(args) > 1 and args[1] is not None and args[1] > 64:
                        raise Invalid("Source tuple size exceeds the limit.")
                elif name != "count":
                    args = [self.iterate(x) for x in args]
            return self.size_check(f(*args, **kwargs))
        raise Invalid("Unknown source call.")

    def user_call(self, definition, scope, args, kwargs):
        params, defaults, body = definition
        assigned = dict(zip(params, args))
        if len(args) > len(params) or set(kwargs) - set(params) or set(assigned) & set(kwargs):
            raise Invalid("Arguments do not match the source signature.")
        assigned.update(kwargs)
        for p in params:
            if p not in assigned:
                if p not in defaults:
                    raise Invalid("Required source argument is missing.")
                assigned[p] = self.expr(defaults[p], scope)
        local = {**scope, **assigned}
        self.depth += 1
        if self.depth > 48:
            raise Invalid("Source call depth exceeds the limit.")
        try:
            result = self.block(body, local)
            return None if result is None else result[1]
        finally:
            self.depth -= 1

    def builtin(self, name, args, kwargs):
        if name in SIMPLE:
            if name == "int" and args and type(args[0]) is str and len(args[0]) > 1024:
                raise Invalid("Source integer text exceeds the limit.")
            return self.size_check(SIMPLE[name](*args, **kwargs))
        if name in ("range", "bin"):
            return self.size_check({"range": range, "bin": bin}[name](*args, **kwargs))
        if name in ("enumerate", "reversed", "zip"):
            if name == "enumerate":
                return enumerate(self.iterate(args[0]), *args[1:], **kwargs)
            if name == "reversed":
                return reversed(self.materialize(args[0]))
            return zip(*(self.iterate(x) for x in args), **kwargs)
        if name == "map":
            return (self.call(args[0], list(xs), {}) for xs in zip(*(self.iterate(x) for x in args[1:])))
        if name == "filter":

            def passes(x):
                return x if args[0] is None else self.call(args[0], [x], {})

            return (x for x in self.iterate(args[1]) if passes(x))
        if name in ("sum", "all", "any"):
            return self.size_check(
                {"sum": sum, "all": all, "any": any}[name](self.iterate(args[0]), *args[1:], **kwargs)
            )
        if name in ("list", "tuple", "set", "frozenset", "dict"):
            f = {"list": list, "tuple": tuple, "set": set, "frozenset": frozenset, "dict": dict}[name]
            if name == "dict" and args and type(args[0]) is dict:
                return self.size_check(dict(args[0], **kwargs))
            return self.size_check(f(*(self.materialize(x) for x in args), **kwargs))
        if name in ("min", "max", "sorted"):
            f = {"min": min, "max": max, "sorted": sorted}[name]
            if "key" in kwargs and kwargs["key"] is not None:
                key = kwargs["key"]
                kwargs = {**kwargs, "key": lambda x: self.call(key, [x], {})}
            return f(self.iterate(args[0]), **kwargs) if len(args) == 1 else f(*args, **kwargs)
        raise Invalid("Unknown source primitive.")

    def output(self, result, parents=()):
        self.spend()
        if len(parents) > 20 or id(result) in parents:
            raise Invalid("Source result is cyclic or too deeply nested.")
        chain = (*parents, id(result))
        self.size_check(result)
        typ = type(result)
        if result is None or typ in (str, bool, float):
            return result
        if typ is int:
            return result if abs(result) < 2**53 else {"integer": str(result)}
        if typ is Fraction:
            return {"rational": [str(result.numerator), str(result.denominator)]}
        if typ is complex:
            return {"complex": [result.real, result.imag]}
        if typ is dict:
            if all(type(k) is str for k in result):
                return {k: self.output(v, chain) for k, v in self.iterate(result.items())}
            return {
                "entries": [
                    [self.output(k, chain), self.output(v, chain)] for k, v in self.iterate(result.items())
                ]
            }
        return [self.output(x, chain) for x in self.iterate(result)]
