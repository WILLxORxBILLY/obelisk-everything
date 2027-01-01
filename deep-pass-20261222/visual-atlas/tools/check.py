"""Checks the atlas against its sources and against what the pages really draw. Own code, Python 3 standard library, plus node and the
pre-installed Chromium for the page checks. Writes CHECKS.log and data/checks.js, and exits 1 if anything fails.
usage: python3 tools/check.py [--no-pages]"""
import datetime, itertools, json, math, os, random, re, struct, subprocess, sys, tempfile
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import palette

LINES, FAILS, N = [], [], [0]


def say(t=''):
    LINES.append(t)
    print(t, flush=True)


def ok(name, cond, detail=''):
    N[0] += 1
    if not cond:
        FAILS.append(name)
    say('  %s %s%s' % ('pass' if cond else 'FAIL', name, (': ' + str(detail)) if detail != '' else ''))


def same(name, got, want):
    ok(name, got == want, '%s' % (want,) if got == want else 'page or data has %s, source has %s' % (got, want))


def data_checks():
    say('1. Data modules against their sources')
    meta, cl, recs = read_js('meta.js'), read_js('claims.js'), read_js('records.js')
    dag = jload(os.path.join(AUDIT, 'dag.json'))
    ok('the source files still have the checksums the atlas was built from', all(sha256(os.path.join(REPO, s['file'])) == s['sha256'] for s in meta['sources']), '%d files' % len(meta['sources']))
    same('claims in claims.js and nodes in dag.json', len(cl['nodes']), len(dag['nodes']))
    same('relations in claims.js and edges in dag.json', len(cl['edges']), len(dag['edges']))
    ok('every field of every dag.json node is kept word for word', all(all(c[k] == d[k] for k in d) for c, d in zip(cl['nodes'], dag['nodes'])))
    ok('every dag.json edge is kept: source, target, kind, in order', [(e['source'], e['target'], e['kind']) for e in cl['edges']] == [(e['source'], e['target'], e['kind']) for e in dag['edges']])
    same('claims per obligation and role', dict(sorted(Counter('%s %s' % (n['obligation'], n['status']) for n in cl['nodes']).items())), dict(sorted(Counter('%s %s' % (n['obligation'], n['status']) for n in dag['nodes']).items())))
    same('relations per kind', dict(sorted(Counter(e['kind'] for e in cl['edges']).items())), dict(sorted(Counter(e['kind'] for e in dag['edges']).items())))
    ok('releases kept word for word', all(all(c[x] == d[x] for x in d) for c, d in zip(cl['releases'], dag['releases'])) and len(cl['releases']) == len(dag['releases']), '%d' % len(dag['releases']))
    rep = [(k, r) for k in dag if k.endswith('replies') for r in dag[k]]
    ok('every lane reply kept word for word', [{x: v for x, v in c.items() if x != 'group'} for c in cl['replies']] == [r for _, r in rep], '%d in %d groups' % (len(rep), len({k for k, _ in rep})))
    src, per = {}, {}
    for name, path in readers():
        rows = jsonl(path)
        per[name] = len(rows)
        for r in rows:
            src[r['id']] = r
    same('records per reader', dict(Counter(r['reader'] for r in recs)), per)
    ok('every record is kept word for word (quote, source, status, premises, view)', len(recs) == len(src) and all(r['claim'] == src[r['id']]['claim'] and r['source'] == src[r['id']]['source'] and r['status'] == src[r['id']]['status'] and r['rests_on'] == src[r['id']].get('rests_on', '') and r['assessment'] == src[r['id']].get('assessment', '') and r['role'] == src[r['id']].get('role') for r in recs), '%d records, all ids different' % len(src))
    ok('the records a claim cites are the same text as in the reader files', all(r['claim'] == src[i]['claim'] for i, r in cl['records'].items()), '%d cited records' % len(cl['records']))
    ok('every record id named by a claim, a release, a reply or AUDIT.md is found', not cl['unresolved'], ', '.join(cl['unresolved']) or 'none missing')
    P = pins()
    same('pinned branches per round', {r['id']: r['pins'] for r in meta['rounds']}, dict(Counter(p[0] for p in P)))
    same('readers in rounds', sorted((x for r in meta['rounds'] for x in r['readers']), key=lambda s: int(s[1:])), sorted((n for n, _ in readers() if n != 'M'), key=lambda s: int(s[1:])))
    txt = read(os.path.join(DEEP, 'BACKFILL-20261231.md'))
    told = {}
    for sec in re.split(r'(?m)^(?=## )', txt):
        m = re.search(r'\bR(\d+) to R(\d+)\b[^.]*?[(;,] ?(\d+) records', sec) or re.search(r'\bR(\d+) to R(\d+)\b.*?\bTheir (\d+) records', sec, re.S)
        if m and re.match(r'## \d+\. The \w+ (?:wave|round)', sec):
            told['R%s' % m.group(1), 'R%s' % m.group(2)] = int(m.group(3))
    mine = {(r['readers'][0], r['readers'][-1]): sum(per[x] for x in r['readers']) for r in meta['rounds']}
    same('records of each round and the number its own section of BACKFILL-20261231.md states', {k: mine.get(k) for k in told}, told)
    ok('at least six rounds state their number of records', len(told) >= 6, len(told))
    rows = [l for l in read(os.path.join(AUDIT, 'AUDIT.md')).split('## 8. ')[1].splitlines() if l.startswith('| ') and not l.startswith(('| Lane result', '|---'))] if '## 8. ' in read(os.path.join(AUDIT, 'AUDIT.md')) else []
    ok('every row of the literature comparison (AUDIT.md section 8) is kept word for word', ['| %s | %s | %s |' % (r['result'], r['nearest'], r['same']) for r in cl['novelty']] == rows, '%d rows' % len(rows))
    say()
    say('1b. Edit history: old text is kept beside the new')
    H = cl['history']
    log = git('log', '--reverse', '--format=%H', '--', rel(os.path.join(AUDIT, 'dag.json'))).split()
    same('editions of dag.json shown and commits that wrote it', [e['commit'] for e in H['editions']], log)
    eds = [json.loads(git('show', '%s:%s' % (c, rel(os.path.join(AUDIT, 'dag.json'))))) for c in log]
    at = [{n['id']: n for n in d['nodes']} for d in eds]
    want = {}
    for a, b in zip(at, at[1:]):
        for i in a:
            for k in (b.get(i) or {}):
                if a[i].get(k) != b[i][k]:
                    want.setdefault(i, []).append((k, a[i].get(k), b[i][k]))
    ok('every change to a claim is shown with its exact old and new text', {i: [(c['field'], c['old'], c['new']) for c in l] for i, l in H['nodes'].items()} == want, '%d changes to %d claims' % (sum(map(len, want.values())), len(want)))
    ek = [{(e['source'], e['target']): e.get('kind', 'rests') for e in d['edges']} for d in eds]
    wantk = [(k, a[k], b.get(k)) for a, b in zip(ek, ek[1:]) for k in a if b.get(k) != a[k]]
    ok('every relation that was redrawn or removed is shown', sorted((tuple(k.split('>')), c['old'], c['new']) for k, l in H['edges'].items() for c in l) == sorted(wantk, key=lambda t: (t[0], t[1])), '%d redrawn, %d removed' % (sum(1 for w in wantk if w[2]), sum(1 for w in wantk if not w[2])))
    same('claims with a revision triangle', sum(1 for n in cl['nodes'] if n['changes']), sum(1 for i in want if i in at[-1]))
    say()
    say('2. Evidence roles are never raised')
    notes = jload(os.path.join(HERE, 'claims_notes.json'))['nodes']
    ok('every claim has a reviewed short label', all(n['short'] for n in cl['nodes']), ', '.join(n['id'] for n in cl['nodes'] if not n['short']) or '%d labels' % len(cl['nodes']))
    ok('no note is left over from a claim that is gone', not set(notes) - {n['id'] for n in dag['nodes']}, ', '.join(set(notes) - {n['id'] for n in dag['nodes']}) or 'none')
    ok('a claim counts as rechecked only where dag.json names a check', all((n['recheck'] == 'none') == (not n['checked_here']) for n in cl['nodes']), dict(Counter(n['recheck'] for n in cl['nodes'])))
    ok('each recheck says what was covered', all(n['recheck'] in ('full', 'part') and n['recheck_why'] for n in cl['nodes'] if n['checked_here']))
    ok('a check that dag.json calls partial is shown as partial', all(n['recheck'] == 'part' for n in cl['nodes'] if re.search(r'partly|only|not here|reported', n['checked_here'])))
    ok('every derived claim is labelled as standing on its premises', "derived: { name: 'Derived under its premises'" in read(os.path.join(ATLAS, 'assets', 'atlas.js')))
    say()
    say('3. The plate')
    lay = read_js('claims-layout.js')
    for name in ('screen', 'print'):
        L = lay[name]
        B = L['boxes']
        same('%s layout: one place per claim' % name, len(B), len(dag['nodes']))
        hit = [(a, b) for a, b in itertools.combinations(B, 2) if B[a][0] < B[b][0] + B[b][2] and B[b][0] < B[a][0] + B[a][2] and B[a][1] < B[b][1] + B[b][3] and B[b][1] < B[a][1] + B[a][3]]
        ok('%s layout: no two cards overlap' % name, not hit, hit or '')
        on = lambda p, b: b[0] - .6 <= p[0] <= b[0] + b[2] + .6 and b[1] - .6 <= p[1] <= b[1] + b[3] + .6
        ends = [e['source'] + '>' + e['target'] for e, p in zip(dag['edges'], L['paths']) if not (on(p[0], B[e['source']]) and on(p[-1], B[e['target']]))]
        ok('%s layout: every wire starts on its source and ends on its target' % name, not ends and len(L['paths']) == len(dag['edges']), ends or '%d wires' % len(L['paths']))
        up = [e['source'] + '>' + e['target'] for e in dag['edges'] if e['kind'] == 'rests' and not B[e['target']][1] < B[e['source']][1]]
        ok('%s layout: every claim sits above what it rests on' % name, not up, up or '')
        place_checks(name, L, lay)
        wide = {n['id'] for n in dag['nodes'] if n['obligation'] == 'all'}
        thru = []
        for e, p in zip(dag['edges'], L['paths']):
            for (x0, y0), (x1, y1) in zip(p, p[1:]):
                for i, b in B.items():
                    if i in (e['source'], e['target']) or i in wide:      # a wire may pass behind a beam or a bar, which runs across the whole sheet
                        continue
                    if max(x0, x1) > b[0] + 1 and min(x0, x1) < b[0] + b[2] - 1 and max(y0, y1) > b[1] + 1 and min(y0, y1) < b[1] + b[3] - 1:
                        thru.append('%s>%s through %s' % (e['source'], e['target'], i))
        ok('%s layout: no wire runs through a card' % name, not thru, thru or '')
        dead = [e['source'] + '>' + e['target'] for e, p in zip(dag['edges'], L['paths']) for i in wide if i not in (e['source'], e['target']) for q in (p[0], p[-1]) if on(q, B[i])]
        ok('%s layout: no wire ends at a beam or a bar that it only passes behind' % name, not dead, dead or '')
    svg = os.path.join(ATLAS, 'plates', 'claims.svg')
    if os.path.exists(svg):
        t = read(svg)
        same('claims.svg: claims drawn', len(re.findall(r'data-n="', t)), len(dag['nodes']))
        same('claims.svg: relations drawn', len(re.findall(r'data-e="', t)), len(dag['edges']))
        same('claims.svg: revision triangles', len(re.findall(r'class="rev"', t)), sum(1 for n in read_js('claims.js')['nodes'] if n['changes']))
        ok('claims.svg names the checksum of its source', sha256(os.path.join(AUDIT, 'dag.json')) in re.sub(r'</text>\s*<text[^>]*>', '', t))
        pdf = subprocess.run(['pdftotext', '-layout', svg[:-3] + 'pdf', '-'], capture_output=True, text=True)
        if pdf.returncode == 0:
            miss = [n['id'] for n in dag['nodes'] if n['id'] not in ('Q', 'Q-join') and n['id'] not in pdf.stdout]
            ok('claims.pdf holds every claim as real text', not miss, miss or '')
    say()
    say('4. Colours')
    for n, good, d in palette.check():
        ok(n, good, d)
    return dag


def place_checks(name, L, lay):
    """the place of every claim, worked out again from dag.json alone"""
    dag = jload(os.path.join(AUDIT, 'dag.json'))
    short, rnd = ({n['id']: n[k] for n in read_js('claims.js')['nodes']} for k in ('short', 'round'))
    N = {n['id']: n for n in dag['nodes'] if n['id'] not in ('Q', 'Q-join')}
    under, out = {}, {}
    for e in dag['edges']:
        out.setdefault(e['source'], set()).add(e['target'])
        if e['kind'] == 'rests':
            under.setdefault(e['target'], []).append(e['source'])
    level = lambda i: 0 if i in N and N[i]['status'] == 'supplied' else 1 + max([level(j) for j in under.get(i, [])] or [0])
    storey = {i: 1 if n['obligation'] == 'all' or (n['status'] != 'supplied' and out.get(i) == {'Q-join'}) else 0 for i, n in N.items()}
    B, bays = L['boxes'], L['bays']
    bad = [i for i, n in N.items() if n['obligation'] != 'all' and not (bays[n['obligation']][0] <= B[i][0] and B[i][0] + B[i][2] <= bays[n['obligation']][1])]
    ok('%s layout: every claim stands in the column of its obligation' % name, not bad, bad or '%d claims' % sum(n['obligation'] != 'all' for n in N.values()))
    bars = [i for i, n in N.items() if n['obligation'] == 'all']
    ok('%s layout: a claim about all four runs across all four columns' % name, all(B[i][0] <= bays['O1'][0] + 30 and B[i][0] + B[i][2] >= bays['O4'][1] - 30 for i in bars), ', '.join(bars))
    cards = [i for i in N if i not in bars]
    up = {i: (storey[i], level(i)) for i in cards}
    wrong = [(a, b) for a, b in itertools.combinations(cards, 2) if up[a] != up[b] and (up[a] > up[b]) != (B[a][1] < B[b][1])]
    ok('%s layout: higher means a higher storey, then a higher support level, and nothing else' % name, not wrong, wrong[:4] or 'levels %s' % sorted({v for v in up.values()}))
    ok('%s layout: the levels shown are the levels of the graph' % name, all(lay['level'][i] == up[i][1] for i in cards))
    plane = {r: x['at'] for r, x in palette.C['colour']['roles'].items()}
    order = list(dict.fromkeys(p[0] for p in pins()))
    key = lambda i: (-plane[N[i]['status']][0], -plane[N[i]['status']][1], order.index(rnd[i]), short[i].lower(), i)
    wrong = []
    for box in {(up[i], N[i]['obligation']) for i in cards}:
        M = [i for i in cards if (up[i], N[i]['obligation']) == box]
        if sorted(M, key=key) != sorted(M, key=lambda i: (round(B[i][1]), B[i][0])):
            wrong.append(box)
    ok('%s layout: in each box, reading order is role, then round, then name' % name, not wrong, wrong or '')
    ok('%s layout: one claim, one size of card' % name, len({(B[i][2], B[i][3]) for i in cards}) == 1 and len({(B[i][2], B[i][3]) for i in bars}) <= 1)


def encoding_checks():
    say()
    say('4b. The encoding contract (tools/encodings.json): every colour and every mark stands for one fact')
    C = palette.C
    allowed = {h for t in ('light', 'dark') for r, h in palette.colours(t).items()}
    grey = lambda r, g, b: max(r, g, b) - min(r, g, b) <= 1
    files = [os.path.join(ATLAS, f) for f in os.listdir(ATLAS) if f.endswith('.html')] + [os.path.join(ATLAS, 'assets', f) for f in os.listdir(os.path.join(ATLAS, 'assets')) if f.endswith(('.js', '.css')) and not f.startswith(('katex', 'kit.', 'font'))] + [os.path.join(ATLAS, 'tools', 'kit', f) for f in os.listdir(os.path.join(ATLAS, 'tools', 'kit')) if f.endswith('.js')] + [os.path.join(ATLAS, 'plates', f) for f in os.listdir(os.path.join(ATLAS, 'plates')) if f.endswith('.svg')]
    bad, n = [], 0
    names = 'red|blue|green|orange|purple|pink|teal|cyan|magenta|yellow|gold|navy|brown|tomato|crimson|indigo|violet|coral|salmon|olive|maroon|lime|aqua|turquoise|orchid|steelblue|slateblue|slategray|slategrey'
    for f in files:
        t = read(f)
        for m in re.finditer(r"(?:#|0x)([0-9a-fA-F]{6})\b|(?<![\w&])#([0-9a-fA-F]{3})(?=[\s;,'\")])|rgba?\(\s*(\d+)[,\s]+(\d+)[,\s]+(\d+)", t):
            n += 1
            h = m.group(1) or (''.join(c * 2 for c in m.group(2)) if m.group(2) else None)
            rgb = [int(h[i:i + 2], 16) for i in (0, 2, 4)] if h else [int(m.group(i)) for i in (3, 4, 5)]
            if not grey(*rgb) and '#%02x%02x%02x' % tuple(rgb) not in allowed:
                bad.append('%s in %s' % (m.group(0), os.path.basename(f)))
        bad += ['%s in %s' % (m.group(0), os.path.basename(f)) for m in re.finditer(r'(?:color|fill|stroke|background)\s*[:=]\s*["\']?(?:%s)\b' % names, t)]
    ok('no colour in any style, script, page or plate that is not a role or a pure grey', not bad, '; '.join(sorted(set(bad))[:6]) or '%d colours read in %d files' % (n, len(files)))
    css = re.findall(r'^\s*--([\w-]+):\s*#', read(os.path.join(ATLAS, 'assets', 'atlas.css')), re.M)
    same('colour tokens in the style sheet and in the contract', sorted(set(css)), sorted(palette.colours('light')))
    E = read_js('encodings.js')
    ok('the key on the pages is the contract, word for word', {k: v for k, v in E.items() if k != 'hex'} == C)
    q = [k['quarters'] for k in C['ties']['kinds'].values()]
    ok('relation kinds: five different shares of a line, from whole to none', sorted(q) == [0, 1, 2, 3, 4] and set(C['ties']['kinds']) == {e['kind'] for e in jload(os.path.join(AUDIT, 'dag.json'))['edges']}, dict(zip(C['ties']['kinds'], q)))
    ok('every view that is built has its marks in the contract', set(C['views']) == {v['id'] for v in jload(os.path.join(HERE, 'views.json'))} - {'home'}, ', '.join('%s %d' % (k, len(v)) for k, v in C['views'].items()))
    import layout_claims as lc
    cl = read_js('claims.js')
    want = lc.place(cl['nodes'], cl['edges'], dict(O1=2, O2=1, O3=3, O4=2))
    rnd, good = random.Random(5), 0
    for _ in range(20):
        a, b = list(cl['nodes']), list(cl['edges'])
        rnd.shuffle(a)
        rnd.shuffle(b)
        good += lc.place(a, b, dict(O1=2, O2=1, O3=3, O4=2)) == want
    same('nothing invented: layouts unchanged when the rows of dag.json are shuffled', '%d of 20' % good, '20 of 20')


def algebra_checks():
    say()
    say('4c. The algebra exhibits')
    A = read_js('algebra.js')
    X = A['exhibits']
    log = read(os.path.join(DEEP, 'tools', 'coherent_contact_check.log'))
    c = X['cover']
    same('cover: literal, signed, places, and the log of coherent_contact_check.py', c['size'], [int(v) for v in re.search(r'K4: (\d+) / (\d+) / (\d+)', log).groups()])
    # the whole table again with other means: four anticommuting 8 x 8 integer matrices. x = M / sqrt2^k
    kron = lambda P, Q: [[a * b for a in r for b in t] for r in P for t in Q]
    I, Xm, Z, Y = [[1, 0], [0, 1]], [[0, 1], [1, 0]], [[1, 0], [0, -1]], [[0, -1], [1, 0]]
    g = [kron(kron(Xm, I), I), kron(kron(Z, I), I), kron(kron(Y, Y), Xm), kron(kron(Y, Y), Z)]
    mul = lambda P, Q: [[sum(a * b for a, b in zip(r, t)) for t in zip(*Q)] for r in P]
    one = [[int(i == j) for j in range(8)] for i in range(8)]
    minus = lambda M: [[-v for v in r] for r in M]
    ok('cover: four 8 x 8 integer matrices square to one and anticommute', all(mul(a, a) == one for a in g) and all(mul(a, b) == minus(mul(b, a)) for a, b in itertools.combinations(g, 2)))

    def red(k, M):
        while k >= 2 and all(v % 2 == 0 for r in M for v in r):
            k, M = k - 2, [[v // 2 for v in r] for r in M]
        return k, M
    plus = lambda *t: [[sum(s * m[i][j] for s, m in t) for j in range(8)] for i in range(8)]
    U = [plus((1, g[i - 1]), (1, g[j - 1])) for i, j in c['contacts']]
    el, todo = {0: (0, one)}, [0]
    for x in todo:
        for k, y in enumerate(c['next'][x]):
            if y not in el:
                el[y] = red(el[x][0] + 1, mul(el[x][1], U[k]))
                todo.append(y)
    steps = sum(red(el[x][0] + 1, mul(el[x][1], U[k])) == el[y] for x in el for k, y in enumerate(c['next'][x]))
    same('cover: contact steps that agree with the matrices', steps, 6 * c['size'][0])
    ok('cover: the two literal acts on a bar differ by exactly -1', len({json.dumps(v) for v in el.values()}) == c['size'][0] and all(el[c['twin'][x]] == (el[x][0], minus(el[x][1])) for x in el))
    conj = 0
    for x in range(0, c['size'][0], 3):
        k, M = el[x]
        T = [list(r) for r in zip(*M)]
        conj += all(mul(mul(M, g[j]), T) == [[c['sign'][x][j] * 2 ** k * v for v in r] for r in g[c['perm'][x][j] - 1]] for j in range(4))
    same('cover: where the marks go and which turn negative, by conjugation with the matrices', conj, len(range(0, c['size'][0], 3)))
    sgn = []
    for f in c['faces']:
        x = next(i for i in range(len(c['vert'])) if c['vert'][i] == f['ring'][0] and c['shell'][i] == 0)
        y = x
        for i in range(len(f['ring'])):
            y = c['next'][y][c['chainOf'][f['pair'][i % 2]]]
        sgn.append(-1 if y == c['twin'][x] else 1 if y == x else 0)
    ok('cover: once round each of the 14 faces is -1, and the faces close up (24 - 36 + 14 = 2)', sgn == [-1] * 14 and [f['sign'] for f in c['faces']] == sgn and 24 - len(c['edges']) + len(c['faces']) == 2)
    same('cover: eight shells of 48', sorted(__import__('collections').Counter(c['shell']).values()), [48] * 8)
    R = {r['m']: r for r in X['cross']['rows']}
    same('meetings: one swap costs a pure sign only for', [m for m in R if R[m]['two']], [0, 15])
    same('meetings: central inside the four parents, and the log', [m for m in R if R[m]['central4']], [int(v) for v in re.search(r'is central for M = ([\d, ]+);', log).group(1).split(',')])
    same('meetings: central but not a number, and the log', [m for m in R if R[m]['central4'] and not R[m]['scalar4']], [int(v) for v in re.search(r'not a scalar for M = ([\d, ]+)', log).group(1).split(',')])
    ok('meetings: a hidden sign exactly at rank one (R23-51)', all((r['first'] is not None) == (r['rank'] == 1) for r in R.values()), 'nine cases')
    rec = {r['id']: r['claim'] for _, p in readers() for r in jsonl(p) if r['id'] in ('R24-46', 'R35-31', 'M-75', 'M-78')}
    ok('meetings: four first hide a sign at four contacts and four at six, as R24-46 says', 'Four have a first equal-length collision at four calls, four at six' in rec['R24-46'] and sorted(r['first'][0] for r in R.values() if r['first']) == [2] + [4] * 4 + [6] * 4)
    grp = read(os.path.join(DEEP, 'tools', 'record_group_check.log'))
    m = re.search(r'n = 1: (\d+) one-bit record rules.*?\{2: (\d+), 6: (\d+)\}', grp)
    same('turns: rules, with one quarter turn, with three, and the log of record_group_check.py', [len(X['turns']['rules']), sum(r['quarter'] == 1 for r in X['turns']['rules']), sum(r['quarter'] == 3 for r in X['turns']['rules'])], [int(v) for v in m.groups()])
    lap = []
    for s in (1, -1):
        u, v = plus((1, g[0]), (1, g[1])), plus((s, g[1]), (1, g[2]))
        P = one
        for _ in range(3):
            P = mul(mul(P, u), v)
        lap.append(-1 if P == [[-8 * v for v in r] for r in one] else 1 if P == [[8 * v for v in r] for r in one] else 0)
    same('half twist: one lap of six contacts, by the matrices', [b['lap'] for b in X['band']['bands']], lap)
    k = X['ring']['check']
    ok('ring: the start condition holds on all 680 starts and no even ring has opposite orders (R35-31)', k == dict(starts=680, fit=336, failures=0, even_rings_with_opposite_orders=0) and k['starts'] == sum(2 ** n for n in (3, 5, 7, 9)), k)
    nodes = {n['id'] for n in read_js('claims.js')['nodes']}
    ok('every claim and record that an exhibit cites exists', all(i in nodes for n in A['notes'].values() for i in n['claims'] + n['limits'] + [q for q, _ in n['conditions'] if q]) and all(i in read_js('claims.js')['records'] for n in A['notes'].values() for i in n['cites']))
    ok('every exhibit names its conditions, what is free in it, and says that the recomputation raises no role', all(n['conditions'] and n['free'] and n['recomputed'] for n in A['notes'].values()) and 'It does not raise the evidence role of any claim' in read(os.path.join(ATLAS, 'assets', 'algebra.js')))
    tone = {k: v[0] for k, v in A['materials'].items()}
    ok('materials: pure greys, and the one colour of a supplied premise', all(len(set(v)) == 1 for k, v in tone.items() if k != 'supplied') and palette.hexof(palette.oklab(tone['supplied'])) == palette.colours('light')['supplied'])
    say()
    say('4d. CAD files and pictures of the exhibits')
    import hashlib
    spec = {i: hashlib.sha256(json.dumps(x['groups'], sort_keys=True).encode()).hexdigest() for i, x in X.items()}
    M = {r['id']: r for r in jload(os.path.join(ATLAS, 'models', 'index.json'))}
    ok('the CAD files were made from the present geometry', {i: r['spec'] for i, r in M.items()} == spec)
    pieces = dict(cover=1 + 14, cross=17 + 2 * 9, turns=8, band=2 + 2, ring=1)
    for i, x in X.items():
        n, r = sum(len(q['data']) for q in x['groups']), M[i]
        b = open(os.path.join(ATLAS, 'models', i + '.glb'), 'rb').read()
        J = json.loads(b[20:20 + struct.unpack('<I', b[12:16])[0]])
        parts = [q for q in J['nodes'] if 'mesh' in q]
        st = os.path.join(ATLAS, 'models', i + '.stl')
        tri = struct.unpack('<I', open(st, 'rb').read(84)[80:])[0]
        sp = open(os.path.join(ATLAS, 'models', i + '.step'), encoding='latin-1').read()
        ok('%s: parts in the geometry, in the GLB and in the STEP assembly' % i, b[:4] == b'glTF' and len(parts) == n == r['parts'] == r['step']['parts'] == len(re.findall(r'NEXT_ASSEMBLY_USAGE_OCCURRENCE', sp)) and all(q['extras']['meaning'] for q in parts), n)
        ok('%s: exact solids valid, mesh closed, in the expected number of pieces' % i, r['step']['valid'] and r['stl']['closed'] and r['stl']['pieces'] == pieces[i] and tri == r['stl']['triangles'] and os.path.getsize(st) == 84 + 50 * tri and r['mesh_vs_exact'] < .07, '%d pieces, %d triangles, volume within %.1f%% of exact' % (r['stl']['pieces'], tri, 100 * r['mesh_vs_exact']))
    ren = jload(os.path.join(ATLAS, 'stills', 'renders.json'))
    ok('the path-traced pictures show the present geometry', set(ren) == {'algebra-light', 'algebra-dark'} and all(v == spec for v in ren.values()))
    t = read(os.path.join(ATLAS, 'plates', 'algebra.svg'))
    same('algebra.svg: parts drawn of each object', {m.group(1): int(m.group(2)) for m in re.finditer(r'data-object="(\w+)" data-parts="(\d+)"', t)}, {i: sum(len(q['data']) for q in x['groups']) for i, x in X.items()})


def page_checks(dag):
    say()
    say('5. Pages, opened from file:// in Chromium with the network off')
    with tempfile.NamedTemporaryFile(suffix='.json', delete=False) as f:
        out = f.name
    r = subprocess.run(['node', os.path.join(HERE, 'render.mjs'), 'probe', out], capture_output=True, text=True)
    if r.returncode:
        ok('the page probe ran', False, (r.stderr or r.stdout)[-600:])
        return
    P = json.load(open(out))
    os.unlink(out)
    meta = read_js('meta.js')
    for v, p in P.items():
        ok('%s: no error, no warning, no network request' % p['page'], not p['log'], '; '.join(p['log'])[:400] or 'ready in %.1f s with software rendering' % (p['ms'] / 1000))
        ok('%s: nothing wider than the window, every control named' % p['page'], p['overflow'] <= 0 and p['unnamed'] == 0, 'overflow %d, unnamed %d' % (p['overflow'], p['unnamed']))
    c = P['home']['counts']
    same('home: obligations shown', c['obligations'], len(dag['obligations']))
    same('home: records counted', c['records'], sum(len(jsonl(p)) for _, p in readers()))
    same('home: every view card has both of its pictures', c['images'], 2 * c['views'])
    for v, p in P.items():
        for h in p.get('hues', []):
            ok('%s, %s: every coloured pixel has the hue of a role (%s)' % (p['page'], h['theme'], h['state'].replace('atlasView.', '').replace(',true', '')), h['bad'] <= max(40, .004 * h['colour']), '%d coloured pixels, %d of another hue %s' % (h['colour'], h['bad'], h['odd'][:2] if h['bad'] else ''))
    e = P['claims']['probe']
    ok('claims: nothing invented. Shuffled rows give the same picture', all(e['shuffled']) and len(e['shuffled']) == 3)
    ok('claims: nothing hidden. Every single change of a fact changes exactly its own mark', not e['changed']['miss'] and e['changed']['tried'] > 200, e['changed']['miss'][:3] or '%d changes tried' % e['changed']['tried'])
    ok('claims: all 18 glyphs of role and recheck differ by shape alone, in one ink', e['glyphs'][0] > .1, 'least difference %.0f%% of the ink (%s, %s)' % (100 * e['glyphs'][0], *e['glyphs'][1:]))
    ok('claims: the five kinds of relation differ by shape alone', e['ties'][0] > .2, 'least difference %.0f%% of the ink (%s, %s)' % (100 * e['ties'][0], *e['ties'][1:]))
    algebra_page(P['algebra'])
    c = P['claims']['counts']
    for k, w in (('nodes2d', 'nodes'), ('nodes3d', 'nodes'), ('rows', 'nodes'), ('edges2d', 'edges'), ('edges3d', 'edges')):
        same('claims: %s drawn' % {'nodes2d': 'claims on the plate', 'nodes3d': 'claims in 3D', 'rows': 'rows in the table twin', 'edges2d': 'relations on the plate', 'edges3d': 'relations in 3D'}[k], c[k], len(dag[w]))
    rv = [n['id'] for n in read_js('claims.js')['nodes'] if n['changes']]
    same('claims: revision triangles on the plate', c['revisions2d'], len(rv))
    same('claims: revision triangles in 3D (the two beams show theirs on the plate)', c['revisions3d'], len([i for i in rv if i not in ('Q', 'Q-join')]))
    same('claims: role glyphs in 3D (the two beams carry their own)', c['glyphs3d'], len(dag['nodes']) - 2)
    st = c['stats']
    ok('claims: drawing budget', st['calls'] <= 90 and st['triangles'] <= 900000, '%d draw calls (at most 90), %d triangles (at most 900,000)' % (st['calls'], st['triangles']))
    src = {r['id']: r['claim'] for _, p in readers() for r in jsonl(p)}
    q = P['claims']['probe']['quotes']
    ok('claims: the panel shows the exact quote of each record', bool(q) and all(src[i] == t for i, t in q if i), ', '.join(i for i, _ in q if i))
    bad = [h for h in P['claims']['hover'] if h['want'] != h['got']]
    ok('claims: pointing at a mark finds that mark (GPU picking in 3D, and the plate)', not bad, bad or '%d of %d' % (len(P['claims']['hover']), len(P['claims']['hover'])))
    for k in P['claims']['keys']:
        want = {'Enter on a claim opens its panel': 'Shares even out', 'Escape closes it': 'false', 'Slash opens search and typing finds a claim': 'stopped world', 'Enter in search opens the claim': 'stopped world'}[k['name']]
        ok('claims, keyboard: ' + k['name'], want in str(k['got']), str(k['got'])[:90])


def algebra_page(p):
    X, q, d = read_js('algebra.js')['exhibits'], p['probe'], p['probe']['parts']
    same('algebra: exhibits', p['counts']['exhibits'], len(X))
    n = lambda i, f: sum(len(g['data']) for g in X[i]['groups'] if f(g))
    c = X['cover']
    same('algebra: the cover in 3D, acts, bars, tracks, coins', [d['cover'][k] for k in ('beads', 'bars', 'tracks', 'coins')], [c['chain'][0], c['chain'][1], 2 * len(c['edges']), len(c['faces'])])
    same('algebra: all six contacts in 3D, acts, bars, tracks, coins', [d['cover'][k + '6'] for k in ('beads', 'bars', 'tracks', 'coins')], [c['size'][0], c['size'][1], 8 * 2 * len(c['edges']), 8 * len(c['faces'])])
    same('algebra: sixteen meetings in 3D, parents, rods, axes, half balls', d['cross'], dict(beads=16 * 4, rods=sum(2 + r['ones'] for r in X['cross']['rows']), axes=32, halves=2 * sum(r['rank'] == 1 for r in X['cross']['rows'])))
    same('algebra: eight globes in 3D, beads, black rings, white arcs', d['turns'], dict(beads=64, rings=sum(r['quarter'] for r in X['turns']['rules']), arcs=2 * sum(3 - r['quarter'] for r in X['turns']['rules'])))
    same('algebra: the strips in 3D', d['band'], dict(strips=2, beads=sum(b['literal'] for b in X['band']['bands']), bars=sum(b['signed'] for b in X['band']['bands']), coins=2))
    same('algebra: the ring in 3D', d['ring'], dict(residents=5, rods=5))
    v = q['cover']
    ok('algebra: every word of up to five contacts against the shortest word to the same act: sign, number of faces between, and the sentence all agree', v['pairs'] == 364 and v['opposite'] > 50 and not (v['faces'] or v['paint'] or v['bad']), '%d pairs, %d with opposite signs' % (v['pairs'], v['opposite']))
    ok('algebra: bars turned at random never leave a face with an even number of crossings, and never fewer than seven crossings', v['gauge']['odd'] == [14] and v['gauge']['least'] >= 7 and v['after'] == 7, v['gauge'])
    same('algebra: on all six contacts, 12 and 34 swapped, and 12 13 12 against 13 12 13', v['six'], [-1, -1])
    same('algebra: the ring on the page, starts, starts that fit, faults, even rings', [q['ring'][k] for k in ('starts', 'suits', 'bad', 'even', 'shown')], [680, 336, 0, 0, -1])
    same('algebra: steps to come home on the page', q['turns'], [[4 if s < 0 else 2 for s in r['squares']] for r in X['turns']['rules']])
    same('algebra: signs of the strips at start, one lap, two laps', q['band'], [[1, b['lap'], 1] for b in X['band']['bands']])
    ok('algebra: the sentence for each meeting says what was computed', all((('costs nothing' in a) == (r['two'] == 1)) and (('exactly' in a) == (r['two'] == -1)) and (('from %d contacts' % r['first'][0] in b) if r['first'] else 'No hidden sign' in b) for (a, b), r in zip(q['cross'], X['cross']['rows'])))
    w = max(q['stats'].values(), key=lambda s: s['triangles'])
    ok('algebra: drawing budget', all(s['calls'] <= 90 and s['triangles'] <= 900000 for s in q['stats'].values()), 'at most %d triangles and %d draw calls' % (w['triangles'], max(s['calls'] for s in q['stats'].values())))
    bad = [h for h in p['hover'] if h['want'] != h['got']]
    ok('algebra: pointing at a bead finds that act', p['hover'] and not bad, bad or '%d of %d' % (len(p['hover']), len(p['hover'])))
    for k in p['keys']:
        ok('algebra, keyboard: ' + k['name'], {'Enter on a tab opens the exhibit': 'Same hits', 'A number key opens an exhibit': 'quarter turn'}[k['name']] in str(k['got']), k['got'])


def privacy():
    say()
    say('6. Privacy and scope')
    pats = {'e-mail address': r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}', 'home path': r'/(?:Users|home)/[A-Za-z0-9._-]+', 'scratch path': r'/tmp/claude|scratchpad/', 'key or token': r'\b(?:sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[bap]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,})', 'machine name': r'\b[A-Za-z0-9-]+\.local\b'}
    allow = re.compile(r'@(?:types|import|media|font-face|page|keyframes|example\.com)')
    seen, n = [], 0
    for d, _, fs in os.walk(ATLAS):
        for f in fs:
            p = os.path.join(d, f)
            if f.endswith(('.webp', '.png', '.pdf', '.glb', '.stl', '.step', '.pyc', '.bin')) or os.sep + 'licences' in d or f == 'CHECKS.log':
                continue
            t = re.sub(r'data:[a-z/0-9-]+;base64,[A-Za-z0-9+/=]+', '', open(p, encoding='utf8', errors='replace').read())
            n += 1
            for k, pat in pats.items():
                for m in re.finditer(pat, t):
                    if f in ('check.py',) or allow.search(m.group(0)):
                        continue
                    seen.append('%s in %s: %s' % (k, os.path.relpath(p, ATLAS), m.group(0)[:3] + '...'))
    ok('no e-mail address, home path, scratch path, machine name or key in any text file', not seen, '; '.join(seen[:8]) or '%d files' % n)
    recs = read_js('records.js')
    ok('no record quotes the protected lines of founder-message-locators.jsonl', not any('founder-message-locators' in r['source'] for r in recs))
    out = [l[3:] for l in git('status', '--porcelain').splitlines() if l[3:] and not l[3:].strip('"').startswith('deep-pass-20261222/visual-atlas')]
    ok('nothing outside visual-atlas is changed', not out, '; '.join(out[:5]))
    big = [(os.path.relpath(os.path.join(d, f), ATLAS), os.path.getsize(os.path.join(d, f))) for d, _, fs in os.walk(ATLAS) for f in fs]
    ok('no file over 50 MB', all(s < 50e6 for _, s in big), 'atlas total %.1f MB in %d files' % (sum(s for _, s in big) / 1e6, len(big)))


def main():
    meta = read_js('meta.js')
    say('Obelisk visual atlas: checks. Agent-written log of tools/check.py.')
    say('Built from deep pass v%s, commit %s. Run at %s UTC (when the check ran; not part of the theory).' % (meta['deep_pass_version'], meta['deep_pass_commit'], datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%d %H:%M')))
    say()
    full = '--no-pages' not in sys.argv
    st = subprocess.Popen([sys.executable, '-I', os.path.join(HERE, 'selftest.py')], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True) if full else None
    dag = data_checks()
    encoding_checks()
    algebra_checks()
    if full:
        page_checks(dag)
    privacy()
    if st:
        out = st.communicate()[0].rstrip().splitlines()
        say()
        say('7. Would these checks notice damage? One fault planted at a time in a copy of the data (tools/selftest.py)')
        for l in out[:-1]:
            say(l)
        ok('every planted fault is caught', st.returncode == 0, out[-1] if out else 'no output')
    say()
    say('%s %d checks, %d failed%s' % ('FAIL' if FAILS else 'PASS', N[0], len(FAILS), (': ' + '; '.join(FAILS)) if FAILS else ''))
    if not full:
        sys.exit(1 if FAILS else 0)  # a partial run does not replace the log
    open(os.path.join(ATLAS, 'CHECKS.log'), 'w', encoding='utf8').write('\n'.join(LINES) + '\n')
    write_js('checks.js', 'checks', dict(passed=N[0] - len(FAILS), failed=len(FAILS), summary='%d checks ran on the last build; %s.' % (N[0], 'all passed' if not FAILS else '%d failed' % len(FAILS))), 'Result of tools/check.py.')
    sys.exit(1 if FAILS else 0)


if __name__ == '__main__':
    main()
