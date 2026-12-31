"""Independent consumer B, a finite, value-independent .obl source emitter.

Only external names are p1, t1..t63 and handle. No producer imports, packet,
chart, specimen matrix, source index, branch driver or selected site argument.
"""
from collections import Counter
import hashlib
import re


def axis(i):
    """Physical partner determined by the installed adjacent pairing."""
    return next(1 << k for k in range(6) if i & (1 << (k ^ 1)))


def body():
    program = []

    def bind(name, expr, kind=""):
        assert name.startswith("cb")
        program.append(f"{kind}{name} = {expr}\n")
        return name

    def xor(*xs):
        assert xs
        if len(xs) == 1:
            return xs[0]
        k = len(xs) // 2
        return f"other({xor(*xs[:k])},{xor(*xs[k:])})"

    def turn(a, b):
        return f"turn({a},{b})"

    def diff(a, b):
        return xor(turn(a, b), b)

    def case(label, xs):
        return bind(label, "[" + ",".join(xs) + "]", "case ")

    def receive(x):
        return turn("cbEF", diff("p1", x))

    def product(v, w_f):
        return diff(v, w_f)

    sites = range(1, 64)
    tags = {i: f"t{i}" for i in sites}
    bind("cbE", xor(*(tags[i] for i in range(1, 8))))
    bind("cbEF", xor("cbE", "p1"))
    bits = []
    for k in range(6):
        p = tags[1 << (k ^ 1)]
        bits.append(bind(f"cbBit{k}", xor(turn(p, "handle"), turn(xor(p, "cbE"), "handle"))))

    def half(prefix, xyz):
        # Seven nonzero indicators using four rank-one products.
        x, y, z = xyz
        yf = bind(prefix + "Y", turn("cbEF", y))
        zf = bind(prefix + "Z", turn("cbEF", z))
        q = bind(prefix + "Q", product(x, yf))
        terms = [bind(prefix + "Xonly", xor(x, q)), bind(prefix + "Yonly", xor(y, q)), q]
        v = {}
        for j, t in enumerate(terms, 1):
            v[j + 4] = bind(prefix + str(j + 4), product(t, zf))
            v[j] = bind(prefix + str(j), xor(t, v[j + 4]))
        v[4] = bind(prefix + "4", xor(z, v[5], v[6], v[7]))
        return v

    lo = half("cbLo", bits[:3])
    hi = half("cbHi", bits[3:])
    s = {}
    for b in hi:
        h = bind(f"cbHigh{b}", turn("cbEF", hi[b]))
        for a in lo:
            j = 8 * b + a
            s[j] = bind(f"cbSelect{j}", product(lo[a], h))
    for b in hi:
        s[8*b] = bind(f"cbSelect{8*b}", xor(hi[b], *(s[8*b+a] for a in lo)))
    for a in lo:
        s[a] = bind(f"cbSelect{a}", xor(lo[a], *(s[8*b+a] for b in hi)))

    # Precharge f + y without assuming any Q or private bit at y.
    keys = {}
    for k in range(6):
        y = 1 << k
        keys[y] = bind(f"cbKey{y}", xor("p1", tags[y], receive(tags[y])))
    pulses, responses, routes = [], [], []
    for i in sites:
        y = axis(i)
        pulse = bind(f"cbPulse{i}", xor(turn(keys[y], s[i]), s[i], turn("cbEF", s[i])))
        active = bind(f"cbActive{i}", turn(pulse, tags[i]))
        restored = bind(f"cbSite{i}", turn(pulse, active))
        responses.append(bind(f"cbReturn{i}", diff(restored, pulse)))
        pulses.append(pulse)
        # Static line arguments must be genuine named ports.
        a = bind(f"cbLeft{i}", f"line(t{i},t{y})", "line ")
        b = bind(f"cbRight{i}", f"line(t{y},t{i ^ y})", "line ")
        routes.append(bind(f"cbRoute{i}", f"compose({a},{b})", "line "))
    bind("cbTag", xor(*responses))
    bind("cbReply", receive("cbTag"))
    bind("cbNext", xor("cbTag", "cbReply", *pulses))
    case("cbLines", routes)
    case("cbSignals", [s[i] for i in sites])
    bind("cbLive", "compare(p1,cbSignals)", "read ")
    for k in sites:
        bind(f"cbAt{k}", f"change(cbLive,compare(t{k},cbLines))", "read ")
    return "".join(program)


def price(fragment):
    counts = Counter(re.findall(r"\b(turn|other|line|compose|compare|change)\(", fragment))
    counts.update({"bytes":len(fragment.encode()),"assignments":fragment.count(" = "),
                   "nominal_lanes":63*63, "output_read_bits":63+63*63,
                   "profile_products":57})
    return dict(sorted(counts.items()), sha256=hashlib.sha256(fragment.encode()).hexdigest())


if __name__ == "__main__":
    print(body(), end="")
