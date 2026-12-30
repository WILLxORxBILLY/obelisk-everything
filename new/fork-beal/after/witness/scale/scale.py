"""Exact encoder, finite witness controls and figure for Fix.lean.

All non-graphical checks use integers and the Python standard library.
Run python3 -IB scale.py --render to check all outputs including the PNG.
Omit --render to check without Playwright. Pass --write to regenerate.
Recorded environment used Python 3.12.14, Playwright 1.62.0, Chromium
156.0.8078.79 and Liberation Sans, Serif and Mono. Pixel identity depends
on the browser and fonts.

sizes.csv records d=1..128 with zero, d-1 and d distinct negative fixes,
using the initial suffix positions in order. Counts are exact decimal
integers. All assigned variables, including the prefix, count toward
assignment_bits. masks.json records all 30 formulas through d=4 with
complete serializations and suffix sets. See Fix.lean and FIX.md in the
parent folder for the proof and the gamma coding convention.
"""
import argparse
import csv
from html import escape
from io import StringIO
import itertools
import json
from math import log2
from pathlib import Path

HERE = Path(__file__).resolve().parent


def gamma(n):
    assert n > 0
    return '0' * (n.bit_length() - 1) + format(n, 'b')


def formula(d, positions):
    """One forced prefix x and d suffix positions numbered 0 to d-1."""
    assert d >= 1 and all(0 <= i < d for i in positions)
    return [[(0, 1)], [(1 + i, 1) for i in range(d)]] + [
        [(1 + i, 0)] for i in positions]


def encode(v, clauses):
    width = (v - 1).bit_length()
    parts = [gamma(v), gamma(1), gamma(len(clauses) + 1)]
    for clause in clauses:
        parts.append(gamma(len(clause) + 1))
        for i, sign in clause:
            assert 0 <= i < v and sign in (0, 1)
            parts.append(format(i, f'0{width}b') + str(sign))
    return ''.join(parts)


def decode(bits):
    cursor = iter(bits)

    def number():
        n = 1
        while next(cursor) == '0':
            n *= 2
        return n + sum(int(next(cursor)) * (1 << j)
                       for j in range(n.bit_length() - 2, -1, -1))

    v, k, c = number(), number(), number() - 1
    assert v >= 2 and k == 1
    index = (v - 1).bit_length()
    clauses = []
    for _ in range(c):
        clause = []
        for _ in range(number() - 1):
            i = int(''.join(next(cursor) for _ in range(index)), 2)
            assert i < v
            clause.append((i, int(next(cursor))))
        clauses.append(clause)
    assert next(cursor, None) is None
    return v, clauses


def size_row(d, positions):
    v, r, t = d + 1, len(positions), len(set(positions))
    def g(x):
        return 2 * (x.bit_length() - 1) + 1

    index = d.bit_length()
    headers = g(v) + g(1) + g(3 + r)
    lengths = (1 + r) * g(2) + g(d + 1)
    count = (1 << (d - t)) - 1
    cost = headers + lengths + (1 + d + r) * (1 + index)
    cnf = formula(d, positions)
    bits = encode(v, cnf)
    assert len(bits) == cost and decode(bits) == (v, cnf)
    return dict(d=d, units_added=r, distinct=t, clauses=2 + r, literals=1 + d + r,
                index_bits=index, encoded_bits=cost, assignment_bits=v,
                completions=count, parity=count % 2, promised=int(count > 0))


def test_case(d, mask):
    positions = [i for i, a in enumerate(mask) if a == '1']
    row = size_row(d, positions)
    bits = encode(d + 1, formula(d, positions))
    v, cnf = decode(bits)
    # Evaluate the serialized clauses on all prefix and suffix assignments.
    ok = []
    for word in itertools.product((0, 1), repeat=v):
        sat = all(any(word[i] == sign for i, sign in clause) for clause in cnf)
        model = word[0] == 1 and any(word[1:]) and all(
            word[1+i] == 0 for i in positions)
        assert sat == model
        if sat:
            ok.append(''.join(map(str, word[1:])))
    assert len(ok) == row['completions']
    assert bool(ok) == (len(positions) < d)
    return dict(**row, mask=mask, encoded=bits, suffixes=ok)


def checks():
    data = []
    examples = []
    trials = 0
    for d in range(1, 129):
        for t in sorted({0, d - 1, d}):
            data.append(size_row(d, range(t)))
        # A duplicate contributes syntax and no additional restriction.
        repeated = size_row(d, [0, 0])
        once = size_row(d, [0])
        assert repeated['completions'] == once['completions']
        assert repeated['encoded_bits'] > once['encoded_bits']
        if d <= 7:
            for m in range(1 << d):
                mask = format(m, f'0{d}b')
                result = test_case(d, mask)
                trials += 1 << (d + 1)
                if d <= 4:
                    examples.append(result)
    assert [p['encoded_bits'] for p in examples if p['d'] == 2] == [22, 30, 30, 36]
    assert trials == 43688
    output = StringIO()
    writer = csv.DictWriter(output, fieldnames=data[0].keys(), lineterminator='\n')
    writer.writeheader()
    writer.writerows(data)
    info = {
        'variable_order': 'x z0 ... z(d-1)',
        'format': 'gamma(V) gamma(1) gamma(C+1) then for each clause gamma(length+1) '
                  'and its literals as fixed-width unsigned index then one positive-sign bit',
        'mask': 'A 1 at position i appends the unit negating z_i. Units in ascending index order.',
        'suffixes': 'All satisfying suffixes under x=1. No x=0 model.',
        'controls': examples,
    }
    print('PASS 128 suffix lengths, 254 masks,', trials, 'assignments, 128 duplicate-unit controls')
    return output.getvalue(), info, data


PAPER, INK, TEAL, SEA, MUTED = '#f8f6ee', '#172d36', '#08786f', '#d8ede7', '#485e61'
RUST, CLAY, GRID = '#b44525', '#f3dfd3', '#d6d9d3'


def draw(data, examples):
    svg = [
        '<svg xmlns="http://www.w3.org/2000/svg" width="1440" height="944" '
        'viewBox="0 0 1440 944" role="img" aria-labelledby="title desc">',
        '<title id="title">When the last variable fixing breaks a promise</title>',
        '<desc id="desc">The first chart measures actual encoded formula bits. '
        'The second shows satisfaction under all sixteen subsets of four separate fixings. '
        'Only taking all four together removes the final witness.</desc>',
        '<style>text{font-family:"Liberation Sans",Arial,sans-serif;'
        'font-variant-numeric:tabular-nums}.serif{font-family:"Liberation Serif",'
        'Georgia,serif}.mono{font-family:"Liberation Mono",monospace}</style>']

    def rect(x, y, w, h, color, tip=''):
        svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{color}">'
                   + (f'<title>{escape(tip)}</title>' if tip else '') + '</rect>')

    def line(x, y, u, v, color=GRID, sw=1):
        svg.append(f'<line x1="{x}" y1="{y}" x2="{u}" y2="{v}" '
                   f'stroke="{color}" stroke-width="{sw}"/>')

    def text(x, y, msg, size=17, color=INK, weight=400, align='start', font=''):
        svg.append(f'<text x="{x:.2f}" y="{y:.2f}" font-size="{size}" fill="{color}" '
                   f'font-weight="{weight}" text-anchor="{align}" class="{font}">'
                   f'{escape(str(msg))}</text>')

    rect(0, 0, 1440, 944, PAPER)
    rect(45, 36, 38, 5, TEAL)
    text(99, 45, 'OBELISK    /    FORK & BEAL    /    WITNESSES', 16, TEAL, 700, font='mono')
    text(1395, 45, 'FIX.CLASSIFICATION    ·    FIX.COUNT', 16, MUTED, 400, 'end', 'mono')
    text(44, 105, 'Every proper subset works. The full set fails.', 50, font='serif')
    text(46, 148, 'A unit forces x = 1. One clause requires at least one of d suffix bits to be 1. Each new unit fixes one suffix bit to 0.', 22)
    line(45, 178, 1395, 178, INK)
    line(713, 200, 713, 810)
    text(45, 226, 'A', 22, TEAL, 700, font='mono')
    text(80, 226, 'Size of the encoded input', 28, weight=700)
    text(45, 260, 'Each point includes all headers, literal indices and signs.', 18, MUTED)
    for start, color, label in [(45, TEAL, 'Base CNF'), (220, RUST, 'After d units'), (435, INK, 'Full assignment')]:
        line(start, 296, start + 24, 296, color, 4)
        text(start + 34, 302, label, 17, color, 700)
    text(45, 338, 'Bits', 15, MUTED, 700)
    rows = {(r['d'], r['units_added']): r for r in data}
    x = lambda d: 110 + (534/7) * log2(d)
    y = lambda n: 694 - 31 * (log2(n) - 1)
    for e in range(1, 13):
        lev = 2**e
        line(110, y(lev), 644, y(lev), MUTED if lev == 2 else GRID)
        text(98, y(lev) + 5, f'{lev:,}', 15, MUTED, 400, 'end')
    for e in range(8):
        d = 2**e
        line(x(d), 353, x(d), 700)
        text(x(d), 720, d, 16, INK, 700, 'middle')
        text(x(d), 744, d + 2, 15, RUST, 400, 'middle')
    text(85, 720, 'd', 16, INK, 700, 'end')
    text(85, 744, 'C', 16, RUST, 700, 'end')
    for color in [TEAL, RUST, INK]:
        points = []
        dots = []
        for d in range(1, 129):
            row = rows[d, d if color == RUST else 0]
            value = row['assignment_bits'] if color == INK else row['encoded_bits']
            a, b = x(d), y(value)
            points.append(f'{a:.2f},{b:.2f}')
            if d & (d - 1) == 0:
                dots.append(f'<circle cx="{a:.2f}" cy="{b:.2f}" r="5" fill="{color}" '
                            f'stroke="{PAPER}" stroke-width="1.4"><title>d={d}, {value} bits</title></circle>')
        svg.append(f'<polyline points="{" ".join(points)}" stroke="{color}" '
                   'stroke-width="2.8" fill="none"/>')
        svg.extend(dots)
    text(45, 782, 'd = suffix length. C = clauses at first failure, d + 2.', 17, INK, 700)
    text(45, 810, 'The base always has 2 clauses. Both axes use log₂ scales.', 17, MUTED)

    text(750, 226, 'B', 22, TEAL, 700, font='mono')
    text(784, 226, 'All restrictions at d = 4', 28, weight=700)
    text(750, 260, 'A 1 in the mask fixes that position to 0. Each row is a formula.', 18, MUTED)
    for left, color, msg in [(750, TEAL, 'Witness'), (913, GRID, 'Excluded'), (1070, CLAY, 'No witness remains')]:
        rect(left, 286, 18, 16, color)
        text(left + 28, 301, msg, 17, INK, 700)
    for left, msg in [(784, 'Mask'), (1029, 'Suffix value in binary order'), (1243, 'Count'), (1304, 'Clauses'), (1371, 'Bits')]:
        text(left, 335, msg, 15, MUTED, 700, 'middle')
    for j in range(16):
        text(837 + j*24, 355, j, 13, MUTED, 400, 'middle', 'mono')
    controls = sorted((e for e in examples if e['d'] == 4),
                      key=lambda e: (e['distinct'], e['mask']))
    for i, row in enumerate(controls):
        top = 363 + 24*i
        if not row['promised']:
            rect(742, top - 1, 653, 23, CLAY)
        color = INK if row['promised'] else RUST
        text(784, top + 16, row['mask'], 16, color, 700, 'middle', 'mono')
        for j in range(16):
            word = format(j, '04b')
            ok = word in row['suffixes']
            rect(826 + 24*j, top, 22, 21, TEAL if ok else GRID,
                 f"Mask {row['mask']}, suffix {word}, " + ('valid' if ok else 'excluded'))
        for left, value in [(1243, 'completions'), (1304, 'clauses'), (1371, 'encoded_bits')]:
            text(left, top + 16, row[value], 16, color, 700, 'middle', 'mono')
    text(750, 782, 'Each of the four single restrictions leaves seven witnesses.', 17, INK, 700)
    text(750, 810, 'Column 0 is 0000. Column 15 is 1111. Each witness has x = 1.', 17, MUTED)
    line(45, 838, 1395, 838, INK)
    text(45, 877, 'PROVED', 16, TEAL, 700, font='mono')
    text(165, 877, 'After t distinct fixings the exact number of completions is 2^(d − t) − 1. The final unit removes the only witness left.', 19)
    text(45, 912, 'OPEN', 16, RUST, 700, font='mono')
    text(165, 912, 'This obstruction to combining restrictions leaves the uniform ambiguity cap for arbitrary promised formulas unresolved.', 19, MUTED)
    svg.append('</svg>')
    return '\n'.join(svg) + '\n'

def render(svg, executable):
    from playwright.sync_api import sync_playwright
    with sync_playwright() as pw:
        browser = pw.chromium.launch(executable_path=executable)
        page = browser.new_page(viewport={'width': 1440, 'height': 944})
        page.set_content('<!DOCTYPE html><meta charset=utf-8><body style="margin:0">' + svg)
        page.evaluate('document.fonts.ready')
        labels, failures = page.evaluate("""
            () => {
              const labels = [...document.querySelectorAll('svg text')];
              const bad = [];
              labels.forEach((t,i) => {
                const b = t.getBoundingClientRect();
                if(b.left < 10 || b.right > 1430 || b.top < 10 || b.bottom > 934)
                  bad.push(t.textContent);
                for(let u of labels.slice(0,i)) {
                  const a = u.getBoundingClientRect();
                  if(b.left<a.right && a.left<b.right && a.top<b.bottom && b.top<a.bottom)
                    bad.push([t.textContent,u.textContent]);
                }
              });
              return [labels.length,bad];
            }
        """)
        image = page.screenshot()
        print('Chromium', browser.version, 'labels', labels, 'layout failures', failures)
        assert not failures
        browser.close()
        return image


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--render', action='store_true')
    parser.add_argument('--write', action='store_true')
    parser.add_argument('--chromium', default='/usr/bin/chromium')
    args = parser.parse_args()
    csv_text, info, data = checks()
    svg = draw(data, info['controls'])
    files = {'sizes.csv': csv_text.encode(),
             'masks.json': (json.dumps(info, indent=2) + '\n').encode(),
             'fix.svg': svg.encode()}
    if args.render:
        files['fix.png'] = render(svg, args.chromium)
    for name, payload in files.items():
        path = HERE / name
        if args.write:
            path.write_bytes(payload)
        assert path.read_bytes() == payload, f'{name} differs'
        print('PASS', name, len(payload), 'bytes')


if __name__ == '__main__':
    main()
