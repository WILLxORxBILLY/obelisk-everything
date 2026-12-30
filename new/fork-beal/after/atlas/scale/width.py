"""Reproduce the two finite bounds from WIDTH.md and one explicit bit accounting.

Python standard library only. All theorem comparisons use exact integers.
"""
import argparse
import csv
from html import escape
from io import StringIO
from math import log2
from pathlib import Path


HERE = Path(__file__).resolve().parent


def gamma_size(i):
    """Elias gamma length, for positive integers."""
    if i < 1:
        raise ValueError(i)
    return 2 * i.bit_length() - 1


def budget(n, w, base, exponent, rhs_bits):
    """Largest s with base**exponent * 2**B(n,w,s) < 2**rhs_bits.

    Equivalence uses the bit length of the integer on the left, so exact
    equality is correctly excluded. Only one large power is needed.
    """
    headroom = rhs_bits - (base**exponent).bit_length()

    def fits(s):
        return s * (2*n + s + 1) + w * (n + s + 1) <= headroom

    if not fits(0):
        return None
    lo, hi = 0, 1
    while fits(hi):
        lo, hi = hi, 2 * hi
    while hi-lo > 1:
        mid = (hi+lo)//2
        if fits(mid):
            lo = mid
        else:
            hi = mid
    return lo


def row(n):
    k, N = 2, 2**n
    V, C, L = n+3, n+2*N, n+2*N*(n+1)
    d = (V-1).bit_length()
    header = sum(map(gamma_size, (V, k, C+1)))
    clauses = n * gamma_size(2) + 2*N * gamma_size(n+2)
    encoded = header + clauses + L * (d+1)
    # Test 1. There are 16 labels and four choices of an omitted word each.
    a = budget(n, 4, 3, N, 2*N - 2*2**4)
    # Test 2. Each four-row group admits 4**4 - 4! deficient colorings.
    w = n-k
    groups = (N - 3*2**w)//4
    b = budget(n, w, 232, groups, 8*groups)
    return dict(n=n, k=k, addresses=N, variables=V, clauses=C, literals=L,
                index_bits=d, encoded_bits=encoded, w4=4, budget4=a,
                wide=w, budget_wide=b, free_width=w+1)


def csv_data(data):
    s = StringIO()
    out = csv.DictWriter(s, fieldnames=data[0].keys(), lineterminator="\n")
    out.writeheader()
    out.writerows(data)
    return s.getvalue()


def cells(data):
    """Record the zero-cost tests for every plotted (n,w) pair."""
    results = []
    for d in data:
        n, N = d["n"], d["addresses"]
        omitted_size = (3**N).bit_length()
        for w in range(1, 21):
            B = w * (n+1)
            if w >= n-1:
                result = "projection"
            elif omitted_size + B + 2*2**w <= 2*N:
                result = "test1"
            else:
                groups = (N - 3*2**w)//4
                result = "test2" if (232**groups).bit_length()+B <= 8*groups else "neither"
            results.append(dict(n=n, clauses=d["clauses"], w=w, s=0, verdict=result))
    return results


def validate(data, grid):
    rows = {r["n"]: r for r in data}
    for n, w, s, column in [(12, 4, 28, "budget4"), (18, 16, 25, "budget_wide"),
                            (20, 18, 69, "budget_wide")]:
        assert rows[n][column] == s
        assert w == (4 if column == "budget4" else n-2)
    # Independently test both sides of every integer threshold.
    for r in data:
        n, N = r["n"], r["addresses"]
        for label, w in [("budget4", 4), ("budget_wide", n-2)]:
            last = r[label]
            for t in ([0] if last is None else [last, last+1]):
                b = sum(2*(n+1+i) for i in range(t)) + w*(n+1+t)
                if label == "budget4":
                    result = ((3**N) << (b + 2*2**w)) < 4**N
                else:
                    g = N//16
                    result = ((232**g) << b) < 256**g
                assert result == (last is not None and t <= last), (n, w, last)
    assert len(grid) == 340
    for d in grid:
        if d["verdict"] == "projection":
            assert d["w"] >= d["n"]-1
        if d["w"] == d["n"]-2:
            assert (d["verdict"] == "test2") == (rows[d["n"]]["budget_wide"] is not None)


INK, MUTED, TEAL, RUST = "#172d36", "#485e61", "#08786f", "#bd502e"
PAPER, GRID, SEA, CLAY = "#f8f6ee", "#d7dad1", "#8ccabd", "#edb49d"
GAP = "#d3d6ce"


def draw(data, grid):
    svg = ['<svg xmlns="http://www.w3.org/2000/svg" width="1580" height="950" '
           'viewBox="0 0 1580 950" role="img" aria-labelledby="title desc">',
           '<title id="title">Full records on finite two-bit prefix families</title>',
           '<desc id="desc">Left, the two counting tests plotted against actual clauses. '
           'Right, the width boundary for free panels. At n minus one a projection '
           'can prevent all full records. This chart does not settle uniform complexity.</desc>',
           '<style>text{font-family:"Liberation Sans",Arial,sans-serif;'
           'font-variant-numeric:tabular-nums}.serif{font-family:"Liberation Serif",'
           'Georgia,serif}.mono{font-family:"Liberation Mono",monospace}</style>']

    def rect(x, y, w, h, color, tip=None):
        box = f'<rect x="{x:.2f}" y="{y:.2f}" width="{w:.2f}" height="{h:.2f}" fill="{color}"'
        svg.append(box + ('/>' if tip is None else f'><title>{escape(tip)}</title></rect>'))

    def rule(x, y, u, v, color=GRID, weight=1, style=""):
        svg.append(f'<line x1="{x:.2f}" y1="{y:.2f}" x2="{u:.2f}" y2="{v:.2f}" '
                   f'stroke="{color}" stroke-width="{weight}" {style}/>')

    def text(x, y, label, size=19, fill=INK, weight=400, align="start", font="", space=0):
        svg.append(f'<text x="{x:.2f}" y="{y:.2f}" font-size="{size}" fill="{fill}" '
                   f'font-weight="{weight}" text-anchor="{align}" class="{font}" '
                   f'letter-spacing="{space}">{escape(str(label))}</text>')

    def dot(x, y, color, diamond, tip):
        title = f'<title>{escape(tip)}</title>'
        attrs = f'fill="{color}" stroke="{PAPER}" stroke-width="2"'
        if diamond:
            svg.append(f'<path d="M{x:.2f},{y-9:.2f}l9,9 -9,9 -9,-9z" {attrs}>{title}</path>')
        else:
            svg.append(f'<circle cx="{x:.2f}" cy="{y:.2f}" r="6.5" {attrs}>{title}</circle>')

    rect(0, 0, 1580, 950, PAPER)
    rect(55, 38, 42, 5, TEAL)
    text(112, 47, "OBELISK     /     FINITE WIDTH", 16, TEAL, 700, space=2)
    text(1525, 47, "k = 2     ·     4 ≤ n ≤ 20", 17, MUTED, 400, "end", "mono")
    text(54, 108, "How many changes can a full record survive?", 52, font="serif")
    text(56, 149, "Only n unit signs vary. The fixed chart adds 2 × 2ⁿ clauses per formula. A full record contains all four prefix words.", 23)
    rule(55, 177, 1525, 177, INK, 1.3)
    rule(790, 200, 790, 811, GRID, 1.2)
    for x, letter, header, subtitle in [
        (56, "A", "Certified budget", "Largest integer s passing each sufficient test."),
        (834, "B", "Where width alone suffices", "Each column fixes n. Each row is a panel width at s = 0.")]:
        text(x, 228, letter, 22, TEAL, 700, font="mono")
        text(x+38, 228, header, 30, weight=700)
        text(x, 260, subtitle, 19, MUTED)

    dot(66, 295, TEAL, False, "Test 1")
    text(84, 301, "w = 4  ·  omission test", 18, TEAL, 700)
    dot(361, 295, INK, True, "Test 2")
    text(381, 301, "w = n − 2  ·  group test", 18, INK, 700)

    # Each distinct n is plotted at its exact log2 clause count.
    def axis(x0, x1):
        lo = log2(data[0]["clauses"])
        hi = log2(data[-1]["clauses"])
        return lambda d: x0 + (x1-x0) * (log2(d["clauses"])-lo)/(hi-lo)

    def ticks(x, base):
        for d in data[::4]:
            a = x(d)
            rule(a, base, a, base+5, MUTED)
            text(a, base+26, f'{d["clauses"]:,}', 16.5, INK, 400, "middle")
            text(a, base+49, f'n={d["n"]}', 15, MUTED, 400, "middle", "mono")

    base = 670
    x = axis(119, 698)
    y = lambda s: base - 31.5*log2(s)
    for s in [1,2,4,8,16,32,64,128,256,512,1024]:
        line = y(s)
        rule(114, line, 706, line, MUTED if s == 1 else GRID)
        text(103, line+6, f"{s:,}", 16, MUTED, 400, "end")
    text(56, 338, "Paid changes s", 16, MUTED, 700)
    for d in data[::4]:
        rule(x(d), 355, x(d), base, GRID, 1, 'stroke-dasharray="3 5"')
    ticks(x, base)
    for key, color, diamond in [("budget4", TEAL, False), ("budget_wide", INK, True)]:
        valid = [r for r in data if r[key] is not None]
        coords = " ".join(f"{x(r):.2f},{y(r[key]):.2f}" for r in valid)
        svg.append(f'<polyline points="{coords}" stroke="{color}" stroke-width="2.5" fill="none"/>')
        for d in valid:
            n, s = d["n"], d[key]
            w = d["wide"] if diamond else 4
            dot(x(d), y(s), color, diamond, f"n={n}, w={w}, s={s}, {d['clauses']:,} clauses")
            if (n, w) in {(12,4),(18,16),(20,18)}:
                a, b = x(d), y(s)
                if w == 4:
                    rule(a-6,b-6,a-22,b-22,color,1.3)
                    text(a-29,b-20,"28",23,color,700,"end")
                else:
                    rule(a+3,b+9,a+12,b+22,color,1.3)
                    text(a+16,b+35,str(s),23,color,700)
    text(412, 754, "Clauses per formula   ·   both axes log₂", 18, INK, 700, "middle")
    text(56, 787, "A missing marker means the chosen test gives no bound.", 18, MUTED)
    text(56, 812, "Each dot is an existence result. Lines only guide the eye.", 18, MUTED)

    for a, color, label in [(834, SEA, "Full forced"), (1020, GAP, "Test gap"), (1185, CLAY, "Free projection blocks")]:
        rect(a, 286, 19, 17, color)
        text(a+29,301,label,18,INK,700)
    text(834,338,"Exposed bits w",16,MUTED,700)
    right = axis(898, 1457)
    # Fixed columns represent integer n values, with edges at log-space midpoints.
    centers = [right(r) for r in data]
    edges = [centers[0]-(centers[1]-centers[0])/2]
    edges.extend((a+b)/2 for a,b in zip(centers,centers[1:]))
    edges.append(centers[-1]+(centers[-1]-centers[-2])/2)
    dy = (base-355)/20
    for cell in grid:
        n,w = cell["n"],cell["w"]
        i = n-4
        color = dict(test1=SEA, test2=SEA, projection=CLAY, neither=GAP)[cell["verdict"]]
        rect(edges[i]+0.65, base-w*dy+0.55, edges[i+1]-edges[i]-1.3, dy-1.1,
             color, f"n={n}, w={w}. {cell['verdict']}")
    for w in [1,4,8,12,16,20]:
        text(edges[0]-12,base-(w-0.5)*dy+5,w,16,MUTED,400,"end")
    # Staircase separates the two-row projection from the four-row threshold.
    path = []
    for i, d in enumerate(data):
        h = base-(d["n"]-2)*dy
        path.extend([f"{edges[i]:.2f},{h:.2f}",f"{edges[i+1]:.2f},{h:.2f}"])
    svg.append(f'<polyline points="{" ".join(path)}" stroke="{RUST}" stroke-width="2.5" fill="none"/>')
    ticks(right, base)
    text(1177,754,"Clauses per formula   ·   log₂ scale",18,INK,700,"middle")
    text(834,787,"At w = n − 1, each projected record has only two rows.",18,MUTED)
    text(834,812,"Grey cells pass neither test. Their true status is left open here.",18,MUTED)

    rule(55, 845, 1525, 845, INK, 1.3)
    text(56, 882, "The input length matters", 22, INK, 700)
    text(350, 882, "At n = 20, one formula has 2,097,172 clauses and 283,115,755 bits in the stated encoding.", 21)
    text(56, 919, "A fixed question can scan the chart in polynomial time in the encoding length. These finite bounds do not separate P and NP.", 20, MUTED)
    svg.append("</svg>")
    return "\n".join(svg) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="replace generated files")
    args = parser.parse_args()
    data = [row(n) for n in range(4, 21)]
    grid = cells(data)
    validate(data, grid)
    for name, value in [("width.csv", csv_data(data)), ("cells.csv", csv_data(grid)),
                        ("width.svg", draw(data, grid))]:
        path = HERE / name
        if args.write:
            path.write_bytes(value.encode())
        if path.read_bytes() != value.encode():
            raise RuntimeError(f"{name} differs from generator")
        print("PASS", name, len(value.encode()), "bytes")
    print("17 formula sizes, 34 budget tests, 340 width cells")


if __name__ == "__main__":
    main()
