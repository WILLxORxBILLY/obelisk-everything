"""Rebuild the offline explorer and standalone figures with Python 3.10+."""
from pathlib import Path
from html import escape
from math import log2, log10, floor, ceil
import csv
import json

HERE = Path(__file__).resolve().parent
INK, TEAL, RUST, GRAY, GRID = "#132f34", "#00685d", "#a43817", "#496064", "#d7e1dd"
MINT, PEACH = "#cdf3de", "#ffe3cf"


def svg(width, height, name, body, bg="#ffffff"):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" '
            f'role="img" aria-label="{escape(name)}" font-family="Arial, sans-serif">'
            f'<title>{escape(name)}</title><rect width="{width}" height="{height}" fill="{bg}" rx="12"/>'
            + body + '</svg>')


def text(x, y, s, size=15, color=INK, anchor='middle', bold=False, mono=False):
    font = ' font-family="monospace"' if mono else ''
    return (f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" text-anchor="{anchor}" '
            f'font-weight="{700 if bold else 400}"{font}>{escape(str(s))}</text>')


def line(x, y, xx, yy, c=GRID, w=1, dash=''):
    style = f' stroke-dasharray="{dash}"' if dash else ''
    return f'<line x1="{x}" y1="{y}" x2="{xx}" y2="{yy}" stroke="{c}" stroke-width="{w}"{style}/>'


def rect(x, y, w, h, c, r=6):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>'


def hero():
    b = text(26, 32, 'RETAINED STOPS', 12, '#c5e4dc', 'start', True)
    b += text(195, 32, 'KEEP  A = 1', 12, '#c5e4dc', 'start', True)
    b += text(362, 32, 'READ  B', 12, '#c5e4dc', 'start', True)
    for i, (side, stops, j, bit, color) in enumerate([('Even', '0, 2', 2, 1, '#9dedd1'), ('Odd', '1, 3', 1, 0, '#ffc299')]):
        y = 79 + 74 * i
        b += text(26, y - 7, f'{side}  ·  j ∈ {{{stops}}}', 15, '#ffffff', 'start', True)
        b += text(26, y + 16, '0 0 0 0 0', 18, color, 'start', True, True)
        for x in (157, 306):
            b += line(x, y, x + 25, y, color, 1.6)
            b += f'<path d="M{x+19} {y-5}l6 5-6 5" fill="none" stroke="{color}" stroke-width="1.6"/>'
        b += rect(197, y - 19, 92, 38, '#25494c')
        b += text(243, y + 6, f'j = {j}', 18, '#ffffff', bold=True, mono=True)
        b += rect(360, y - 23, 54, 46, color, 9)
        b += text(387, y + 9, bit, 26, INK, bold=True, mono=True)
    return svg(440, 204, "Both words restore to 00000. Keep A=1 and undo A. B is forced to 1 for even, 0 for odd.", b, INK)


def pipeline():
    b = text(28, 34, "One draw, three probes of the same stop", 23, INK, 'start', True)
    b += text(28, 60, "Read site 2 after each prefix XOR. A repeated XOR restores the word and preserves any filter.", 16, GRAY, 'start')
    for x, title in zip([28, 195, 365, 515, 660, 817], ['Keep parity', 'Undo parity', 'Reuse A', 'Keep A = 1', 'Undo A', 'Reuse B']):
        b += text(x, 100, title, 16, INK, 'start', True)
    for i, (side, pair, j, wa, wb, bit, c, bg) in enumerate([
        ('Even', '0, 2', 2, '11110', '01100', 1, TEAL, MINT),
        ('Odd', '1, 3', 1, '10100', '01000', 0, RUST, PEACH)
    ]):
        y = 146 + 84 * i
        b += rect(16, y-29, 966, 68, bg, 10)
        for x, title, sub in zip([28, 195, 365, 515, 660, 817], [side,'00000',wa, f'j = {j}', '00000', wb],
                [f'j ∈ {{{pair}}}', '(2, 2)', f'for j = {j}', '(1, 1)', '(1, 1)', f'Force B = {bit}']):
            b += text(x,y,title,19,c,'start',True,True)
            b += text(x,y+24,sub,16,INK,'start')
        for x in [152, 318, 461, 611, 767]:
            b += text(x, y+11, '→', 24, c)
    b += text(28, 302, "Uniform j ∈ {0, 1, 2, 3}. Origins for parity = {0, 1, 2}, A = {0, 2}, B = {1}. Pairs give (count, mass).", 16, GRAY, 'start')
    return svg(1000, 327, 'Two histories of filtering and reusing the same length give opposite Force answers.', b)


def graph(split):
    title = "Split each stop by past" if split else "Keep only the margins"
    b = text(210, 31, title, 18, INK, bold=True)
    b += text(210, 55, "4 edges − 6 vertices + 2 trees = 0" if split else "4 edges − 4 vertices + 1 component = 1", 15, GRAY)
    if split:
        p = [(210,118), (210,249)]
        k = [[(64,166), (356,166)], [(64,297), (356,297)]]
    else:
        p = [(210,107), (210,290)]
        k = [[(64,199), (356,199)]]*2
    for a,(x,y) in enumerate(p):
        for j,(s,t) in enumerate(k[a]):
            positive = a == j
            c, bg, sign = (TEAL, MINT, '+') if positive else (RUST, PEACH, '−')
            b += line(x,y,s,t,c,3,'' if positive else '6 4')
            mx,my = (x+s)/2, (y+t)/2
            b += rect(mx-29,my-14,58,28,bg,8)
            b += text(mx,my+5,'2 '+sign+' δ',15,c,bold=True)
    for a,(x,y) in enumerate(p):
        b += f'<circle cx="{x}" cy="{y}" r="25" fill="{INK}"/>'
        b += text(x,y+5,f'a{a}',16,'white',bold=True,mono=True)
        if not split and a:
            continue
        for j,(s,t) in enumerate(k[a]):
            b += rect(s-43,t-19,86,38,'#e7eeec')
            b += text(s,t+5,f'({j}, {a})' if split else f'k{j}',16,INK,bold=True,mono=True)
    b += text(210, 352, "Each (stop, color) leaf reads one cell." if split else "At every vertex, +δ and −δ cancel.", 15, INK)
    return svg(420, 376, title, b)


def support():
    b = graph(False).replace('<svg ', '<svg width="420" height="376" ',1)
    b += graph(True).replace('<svg ', '<svg x="436" width="420" height="376" ',1)
    return svg(856,376,"A square of admissible pairs hides an alternating mass change. Splitting stops removes the cycle.", b, '#edf2ef')


def plot(rows, key, title, unit, limits=False):
    """Use equally spaced log2 x values and a log2 y axis. Keep all raw values in titles."""
    b = text(21, 32, title, 20, INK, 'start', True)
    b += text(21, 57, unit + (" · vertical axis log₂" if limits else " · both axes log₂"), 15, GRAY, 'start')
    series = [('old', 'Wide', RUST), ('new', 'Response classes', TEAL)]
    values = [log2(row[prefix+'_'+key]) for prefix, _, _ in series for row in rows]
    step = max(1, ceil((max(values)-min(values))/5))
    start = max(0, step*floor(min(values)/step))
    end = max(start+step, step*ceil(max(values)/step))
    y = lambda v: round(310 - 198*(v-start)/(end-start), 2)
    x = lambda n: round(106 + (log2(n)-2)*38, 2)
    if limits:
        x = lambda n: round(106 + (n-1)*380/9, 2)
    for exp in range(start, end+1, step):
        b += line(106, y(exp), 486, y(exp))
        b += text(96, y(exp)+5, f'{2**exp:,}', 14, GRAY, 'end')
    for row in rows:
        xx = x(row['stops'])
        b += text(xx, 335, f"{row['stops']:,}", 14, GRAY)
    b += text(296, 362, 'Independently visible sites' if limits else 'Available stops  N', 15, GRAY)
    for i, (prefix, label, color) in enumerate(series):
        left = [22, 154][i]
        b += line(left, 82, left+30, 82, color, 2.5, '6 4' if i else '')
        b += text(left+39, 87, label, 15, color, 'start', True)
        values = [(x(r['stops']), y(log2(r[prefix+'_'+key])), r) for r in rows]
        for (x1,y1,_),(x2,y2,_) in zip(values, values[1:]):
            b += line(x1,y1,x2,y2,color,2.5,'6 4' if i else '')
        for xx, yy, row in [(left+15,82,None),*values]:
            b += '<g>'
            if row:
                b += f"<title>{'Sites' if limits else 'N'} = {row['stops']:,} · {label} · {row[prefix+'_'+key]:,} {unit}</title>"
            if i:
                b += rect(xx-4, yy-4, 8, 8, color, 0)
            else:
                b += f'<circle cx="{xx}" cy="{yy}" r="6" fill="white" stroke="{color}" stroke-width="2.5"/>'
            b += '</g>'
    return svg(526,382,title+'. '+unit+(' versus visible sites.' if limits else ' versus available stops on log scales.'),b)


def main():
    with (HERE.parent/'evidence/scaling.csv').open(encoding='utf-8') as source:
        rows = [{k:int(v) for k,v in row.items()} for row in csv.DictReader(source)]
    assert [r['stops'] for r in rows] == [4,16,64,256,1024,4096]
    for r in rows:
        n = r['stops']
        assert r['draws'] == 64 and r['history_bits'] == (n**64).bit_length()
        assert r['old_bins'] == n and r['new_bins'] == 4
        assert r['old_bits'] == 2*n*(n**63).bit_length()
        assert r['new_bits'] == 8*(n**64//4).bit_length()
    with (HERE.parent/'evidence/limit.csv').open() as file:
        limits = [dict(stops=int(r['sites']),old_bytes=int(r['old_bytes']),new_bytes=int(r['new_bytes'])) for r in csv.DictReader(file)]
    figures = {'limit':plot(limits, 'bytes', 'When the map costs more', 'JSON bytes', True),
               'pipeline':pipeline(), 'support':support(),
               'states':plot(rows,'bins','Saved checkpoint size','Bins'),
               'bits':plot(rows,'bits','Count and mass storage','Coefficient bits'),
               'runtime':plot(rows,'ns','Median continuation time','Nanoseconds')}
    for name, figure in figures.items():
        (HERE/(name+'.svg')).write_text(figure+'\n', encoding='utf-8')
    page = (HERE/'page.html.in').read_text(encoding='utf-8')
    for name,data in {**figures, 'hero':hero(), 'square':graph(False), 'split':graph(True),
                      'nativeRows':(HERE.parent/'evidence/rows.json').read_text().strip(),
                      'data':json.dumps(rows, separators=(',',':'))}.items():
        page = page.replace('@@'+name+'@@', data)
    assert '@@' not in page
    (HERE/'index.html').write_text(page, encoding='utf-8')


if __name__ == '__main__':
    main()
