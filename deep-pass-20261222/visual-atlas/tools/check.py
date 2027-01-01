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
        if m and re.match(r'## \d+\. The [\w-]+ (?:wave|round)', sec):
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


def twins_checks():
    """the twin worlds, checked with other means than tools/twins.py used"""
    say()
    say('4f. The twin worlds')
    import twins as tw
    from collections import Counter
    X = read_js('twins.js')
    P, N, src = X['pairs'], X['notes'], jload(os.path.join(HERE, 'twins_notes.json'))
    made = dict(O1=tw.progress(), O2=tw.source(), O3=tw.sign(), O4=tw.measure())
    ok('each pair: the faces computed from the two worlds are equal, and they are the face on the page', all(t['face'](t['worlds'][0]) == t['face'](t['worlds'][1]) == P[o]['face'] for o, t in made.items()), '4 pairs')
    ok('each pair: the fact holds in the first world and not in the second', all([t['fact'](w) for w in t['worlds']] == [True, False] == [w['holds'] for w in P[o]['worlds']] for o, t in made.items()))
    # O1: read the record off the face, and test every act of it again
    rows = [r[1].split(' meets ') for r in P['O1']['face']['rows']]
    mean = lambda t: {'x': 1, 'y': 2}.get(t) or mean(split(t)[0]) ^ mean(split(t)[1])
    deep = lambda t: 0 if t in 'xy' else 1 + max(map(deep, split(t)))

    def split(t):
        d, t = 0, t[1:-1]
        for i, c in enumerate(t):
            d += (c == '[') - (c == ']')
            if c == ' ' and not d:
                return t[:i], t[i + 1:]
    there, done, good = ['x', 'y'], [], True
    left = lambda: [(u, v) for u in there for v in there if mean(u) != mean(v) and (u, v) not in done]
    for u, v in map(tuple, rows):
        least = min(max(deep(a), deep(b)) for a, b in left())
        good &= (u, v) in left() and max(deep(u), deep(v)) == least
        done.append((u, v))
        there.append('[%s %s]' % (u, v))
    least = min(max(deep(a), deep(b)) for a, b in left())
    ready = sum(max(deep(a), deep(b)) == least for a, b in left())
    ok('O1: each act of the record joins two that are there and are other, once, the less deep first', good and len(done) == 6)
    same('O1: pairs that stand ready when the record ends', 'Ready to act next: %d pairs' % ready, P['O1']['face']['foot'])
    parts = lambda o, k, name: sum(len(g['data']) for g in P[o]['worlds'][k]['groups'] if g['name'] == name)
    same('O1: acts after the record in the two worlds', [parts('O1', k, 'thing made by an act after the record') for k in (0, 1)], [4, 0])
    # O2: every way to do the requested call with at most five turns and exchanges, by brute force
    B = lambda p, q: p != q and p and q
    step = {'left': lambda l, r: ((l[0] ^ r[0], l[1]), r) if B(l[0], r[0]) else None, 'right': lambda l, r: (l, (r[0] ^ l[0], r[1])) if B(l[0], r[0]) else None, 'exchange': lambda l, r: (r, l)}
    hit, n = Counter(), 0
    for k in range(1, 6):
        for w in itertools.product(step, repeat=k):
            s = ((1, 'A'), (2, 'B'))
            for o in w:
                s = s and step[o](*s)
            if s and (s[0][0], s[1][0]) == (3, 1):
                n += 1
                t = sum(o != 'exchange' for o in w)
                hit[(s[0][1] + s[1][1] == 'BA', t % 2 == 1, (t + w.count('exchange')) % 2 == 0)] += 1
    ok('O2: of all programs that give the asked readings, some keep the bearers and some exchange them, and the parity of the turns decides (R45-03)', set(hit) == {(True, True, True), (False, False, True)}, '%d programs: %d exchange, %d do not' % (n, hit[True, True, True], hit[False, False, True]))
    g = [[x[1] for x in r[1:3]] if False else r[1:3] for r in P['O2']['face']['rows']]
    xor = {'a': 1, 'b': 2, 'c': 3}
    ok('O2: each row follows from the one before: p, q becomes p + q, p', all((xor[g[i + 1][0]], xor[g[i + 1][1]]) == (xor[g[i][0]] ^ xor[g[i][1]], xor[g[i][0]]) for i in range(3)) and g[3] == g[0], g)
    # O3: with four anticommuting 8 x 8 integer matrices
    kron = lambda P_, Q_: [[a * b for a in r for b in t] for r in P_ for t in Q_]
    I, Xm, Z, Y = [[1, 0], [0, 1]], [[0, 1], [1, 0]], [[1, 0], [0, -1]], [[0, -1], [1, 0]]
    m = [kron(kron(Xm, I), I), kron(kron(Z, I), I), kron(kron(Y, Y), Xm), kron(kron(Y, Y), Z)]
    mul = lambda P_, Q_: [[sum(a * b for a, b in zip(r, t)) for t in zip(*Q_)] for r in P_]
    plus = lambda p, q: [[a + b for a, b in zip(r, t)] for r, t in zip(p, q)]
    U, V = plus(m[0], m[1]), plus(m[2], m[3])
    uv, vu = mul(U, V), mul(V, U)
    conj = lambda a, b: [next((j + 1, s) for j in range(4) for s in (1, -1) if mul(mul(a, m[i]), b) == [[4 * s * v for v in r] for r in m[j]]) for i in range(4)]
    ok('O3: by matrices, the two acts are opposite and move every mark alike, as on the face', uv == [[-v for v in r] for r in vu] and conj(uv, vu) == conj(vu, uv) == [(int(r[1]), 1 if r[2] == 'same side' else -1) for r in P['O3']['face']['rows']])
    # O4: play back every act of both schedules
    bad, M, E = [], 10, list(itertools.combinations(range(5), 2))
    third = lambda a, b: E.index(tuple(sorted(set(E[a]) ^ set(E[b])))) if len(set(E[a]) & set(E[b])) == 1 else None
    T3 = [[third(a, b) for b in range(M)] for a in range(M)]
    for r in made['O4']['worlds']:
        K, log, full, used = r['kinds'], r['log'], r['full'], set()
        warm = len(K) - len(log)
        last = {}
        for t, (i, j) in enumerate(log):
            w = K[warm + t]
            if not (i < j < warm + t and j >= full and T3[K[i]][K[j]] == w and (i, j) not in used and (j, i) > last.get(w, (-1, -1))):
                bad.append((t, i, j))
            used.add((i, j))
            last[w] = (j, i)
        wait = sum(1 for j in range(full, 400) for i in range(j) if T3[K[i]][K[j]] is not None and (i, j) not in used) if full < 400 else 0
        older = 0                                            # does any pair that is older than the last one served still wait?
        seen = [0] * M
        cnt = Counter((K[p[0]], K[p[1]]) for p in used)
        for w, (J, i0) in last.items():
            c = [0] * M
            tot = 0
            for j in range(J + 1):
                u = next((u for u in range(M) if T3[u][K[j]] == w), None)
                if u is not None and j >= full:
                    tot += c[u] if j < J else sum(1 for i in range(i0 + 1) if K[i] == u)
                c[K[j]] += 1
            older += tot - sum(1 for t in range(len(log)) if K[warm + t] == w)
        if wait or older:
            bad.append(('waiting', wait, older))
    ok('O4: every act of both schedules is allowed, uses a new pair, and serves the oldest waiting pair with that output', not bad, bad[:3] or '%s acts played back' % format(sum(len(r['log']) for r in made['O4']['worlds']), ','))
    sh = P['O4']['numbers']['share']
    ok('O4: the shares lie within one hundredth of a tenth in the first world, and one meaning has more than four tenths in the second', max(abs(s - .1) for s in sh[0]) < .01 and max(sh[1]) > .4 and abs(sum(sh[1]) - 1) < 1e-3, 'largest %.3f and %.3f' % (max(sh[0]), max(sh[1])))
    hgt = [[d[4] for g in w['groups'] if g['kind'] == 'slab' for d in g['data']] for w in P['O4']['worlds']]
    ok('O4: the height of each pile is its share, on one scale', all(abs(h / 160 - s) < 1e-4 for a, b in zip(hgt, sh) for h, s in zip(a, b)))
    C = {n['id']: n for n in read_js('claims.js')['nodes']}
    R = read_js('claims.js')['records']
    adds = [(o, a) for o, n in N.items() for a in n['adds']]
    ok('every addition is supplied or a price, never forced, and says what is known about a smaller one', all((C[a['node']]['status'] if a['node'] else a['role']) in ('supplied', 'price') and a['least'] and a['kind'] in ('rule', 'reading') for _, a in adds), '%d additions' % len(adds))
    ok('every claim and every record that a pair cites exists', all(i in C for n in N.values() for i in n['claims'] + [a['node'] for a in n['adds'] if a['node']]) and all(i in R for n in N.values() for i in n['cites'] + [c for a in n['adds'] for c in a['cites']]))
    ok('every pair shows a countermodel of its own obligation from the claim graph', all(any(C[i]['status'] == 'countermodel' and C[i]['obligation'] == o for i in n['claims']) for o, n in N.items()))
    lines = read(os.path.join(AUDIT, 'AUDIT.md')).splitlines()
    ok('what the audit says about sharpness is quoted word for word', all(lines[int(p['sharp']['at'].split(':')[1]) - 1] == '- ' + p['sharp']['text'] for p in P.values()))
    ok('the texts on the page are the reviewed texts', N == {k: v for k, v in src.items() if not k.startswith('_')})
    t = read(os.path.join(ATLAS, 'plates', 'twins.svg'))
    same('twins.svg: worlds drawn, and the parts of each', dict(re.findall(r'data-object="(O\d-\d)" data-parts="(\d+)"', t)), {'%s-%d' % (o, k): str(sum(len(g['data']) for g in w['groups'])) for o, p in P.items() for k, w in enumerate(p['worlds'])})


def shares_checks():
    """the shares, checked with other means than tools/shares.py used"""
    say()
    say('4g. The shares')
    import shares as sh
    from collections import Counter
    from fractions import Fraction as Fr
    X, src, M = read_js('shares.js'), jload(os.path.join(HERE, 'shares_notes.json')), sh.make()
    N = X['notes']
    pt = lambda c: sh.point(sh.group(c))
    near = lambda a, b, e=2e-6: len(a) == len(b) and all(abs(u - v) <= e for u, v in zip(a, b))
    # a comparison written down by hand: two pairs of bits, 1 with 2 and 4 with 8
    other = lambda a, b: bool((((a & 1) * (b >> 1 & 1)) ^ ((a >> 1 & 1) * (b & 1)) ^ ((a >> 2 & 1) * (b >> 3 & 1)) ^ ((a >> 3 & 1) * (b >> 2 & 1))))
    things, sizes = [1, 2, 4, 8, 5], [5]
    for _ in range(3):                                                                     # build the things one by one
        things = [1, 2, 4, 8, 5] + [a ^ b for a in things for b in things if other(a, b)]
        sizes.append(len(things))
    n = Counter(things)
    sizes.append(5 + sum(n[a] * n[b] for a in n for b in n if other(a, b)))
    same('the start with five things: things after rounds 0 to 4, built one by one', X['sizes'][:5], [str(v) for v in sizes])
    says = re.findall(r'gives ([\d, and]+) things', N['rounds']['recomputed'])
    same('the numbers in the text are those numbers', re.findall(r'\d[\d,]*\d', says[0]), [format(v, ',') for v in sizes[1:]])
    ans = lambda v: 2 * other(v, 1) + other(v, 2)
    c3 = Counter(ans(v) for v in things)
    ok('the four shares after three rounds, counted on the things themselves', near(X['rounds'][0]['path'][3][:4], [c3[a] / len(things) for a in range(4)]), dict(c3))
    def slow(c, d):                                                                        # every ordered pair of meanings, added to the meaning that it makes
        o = [0] * 16
        for a in range(1, 16):
            for b in range(1, 16):
                if other(a, b):
                    o[a ^ b] += c[a] * d[b]
        return o
    bad = 0
    for (_, p), r in zip(M['rounds'] + [('', M['swing'])], X['rounds'] + [X['swing']]):
        for i in range(1, 7):
            bad += slow(p[i - 1], p[i - 1]) != [v - b for v, b in zip(p[i], p[0])]
        bad += not all(near(pt(c), q) for c, q in zip(p, r['path'])) or len(p) != len(r['path'])
    ok('rounds: every run follows the round law, and the page holds the computed shares', not bad, '%d runs' % (len(X['rounds']) + 1))
    w = sorted(r['off'][-1] for r in X['rounds'])
    ok('rounds: after twelve rounds most starts are within one hundredth of even, and each start is closer than it was at first', w[40] < .01 and all(r['off'][-1] < .25 * r['off'][0] for r in X['rounds']), 'median %.4f, last %.2f' % (w[32], w[-1]))
    z = [q[1] for q in X['swing']['path'][4:]]
    ok('with three meanings the shares go back and forth between two points', max(abs(z[i] - z[i + 2]) for i in range(len(z) - 2)) < 1e-5 and abs(z[0] - z[1]) > .2, [round(v, 4) for v in z[:3]])
    # one act at a time
    bad = []
    for r, q in zip(M['single'], X['single']):
        used = dict(enumerate(M['used']))
        for a, b in zip(r['path'], r['path'][1:]):
            ready = slow(a, a)
            for v in range(1, 16):
                used[v] += b[v] - a[v]
                if b[v] < a[v] or used[v] >= ready[v]:
                    bad.append((r['name'], v))
        if not all(near(pt(c), p) for c, p in zip(r['path'], q['path'])) or max(abs(a - b) for a, b in zip(q['path'][-1][:4], q['target'])) > .005:
            bad.append(r['name'])
    ok('one at a time: at every stage a pair waits for each request, and all fifteen runs end within half a percent of their targets', not bad and len(X['single']) == 15, bad[:3] or '15 targets')
    # level by level: nothing but free acts, all of them used by the end, and no closer walk of the same kind fits
    bad, steps = [], 0
    for name, runs in M['sets'].items():
        x, old = sh.counts(sh.START), [0] * 16
        for r, q in zip(runs, X['levels'][name]):
            new = [a - b for a, b in zip(x, old)]
            uneq, free = [a + b for a, b in zip(slow(new, old), slow(old, new))], slow(new, new)
            T = [a + b for a, b in zip(x, uneq)]
            end = [a + b for a, b in zip(T, free)]
            p = r['path']
            good = p[0] == sh.group(x) and p[1] == sh.group(T) and p[-1] == sh.group(end) and all(all(v >= u for u, v in zip(a, b)) for a, b in zip(p, p[1:]))
            good &= all(near(sh.point(h), v) for h, v in zip(p, q['path'])) and len(p) == len(q['path']) == r['stops'] + 3 - (not r['stops'] and 0)
            if not good:
                bad.append((name, r['level']))
            steps += len(p)
            old, x = x, end
    ok('level by level: every walk uses only the free acts of its level, and every level is completed', not bad, bad[:3] or '4 sets, %d states' % steps)
    allw = M['sets']['all']
    want, got = sh.lattice(9), [sh.share(h) for h in allw[-1]['path']]
    far = max(min(max(abs(a - b) for a, b in zip(p, g)) for g in got) for p in want)
    ok('the last walk through everything comes close to every point of its grid', far < 1 / 36 and len(want) == 220 == allw[-1]['stops'], '220 points, farthest %.4f in any one share' % far)
    frames = [max(h[0] / sum(h) for h in r['path']) for r in M['sets']['edges'] if r['stops']]
    ok('each level comes closer to the corners than the level before', all(a < b for a, b in zip(frames, frames[1:])), [str(round(1 - float(v), 12)) for v in frames])
    lv = M['levels']
    ok('no closer walk of the same kind fits in the free acts', sh.walk(lv[-1], [sh.toward(p, Fr(1, 40)) for p in sh.lattice(10)]) is None and sh.walk(lv[6], [sh.toward(p, Fr(1, 12)) for p in sh.lattice(3)]) is None, 'levels 7 and 10, one step finer')
    same('digits of the last number of things, as the text says', re.search(r'has (\d+) digits', N['levels']['recomputed'])[1], str(len(str(sum(sh.group(lv[-1]['after']))))))
    # how far back a rule must look: groups built from explicit shapes, for four rounds
    shape, cnt, rounds_ = [()], [Counter([1, 2, 4, 8, 5])], [0]
    for r in range(1, 5):
        new = [(i, j) for i in range(len(shape)) if rounds_[i] == r - 1 for j in range(i + 1)]
        for i, j in new:
            k = Counter()
            for a, u in cnt[i].items():
                for b, v in cnt[j].items():
                    if other(a, b):
                        k[a ^ b] += u * v * (1 if i == j else 2)
            shape.append((i, j)); cnt.append(k); rounds_.append(r)
    def seen(i, k):
        return rounds_[i] if k == 0 or not shape[i] else (seen(shape[i][0], k - 1), seen(shape[i][1], k - 1))
    mine = []
    for k in (0, 1, 2, 3, 4, 99):
        row = []
        for r in range(1, 5):
            g = Counter()
            for i in range(len(shape)):
                if rounds_[i] == r:
                    g[seen(i, k) if k < 99 else i] += sum(cnt[i].values())
            row.append(max(g.values()) / sizes[r])
        mine.append(row)
    ok('the largest group that a rule cannot tell apart, from explicit shapes, rounds 1 to 4', all(near(a, b['part'][:4], 1e-6) for a, b in zip(mine, X['look']['rows'])), '%d groups' % len(shape))
    rep = N['rule']['reported']
    same('all 36 heights against the log of the framework lane, to its four decimals', [[round(v, 4) for v in r['part']] for r in X['look']['rows']], rep['rows'])
    lg = os.environ.get('ATLAS_LANES_GIT')
    if lg:
        commit, path, line = rep['source'].split(':')
        t = subprocess.run(['git', '-C', lg, 'show', '%s:%s' % (commit, path)], capture_output=True, text=True, env={**os.environ, 'GIT_NO_LAZY_FETCH': '1'}).stdout.splitlines()
        same('the log itself, looked up again in git', [[float(v) for v in re.search(r'\[(.*)\]', l)[1].split(', ')] for l in t[int(line) - 1:int(line) + 5]], rep['rows'])
    big = [sum(c) for c in M['shape']]
    ok('by a rule: no thing is lost, and the last row ends with all things of six rounds', all(a <= b for a, b in zip(big, big[1:])) and M['shape'][-1] == sh.rounds(sh.counts(sh.START), 6)[-1], '%d states' % len(big))
    bad = [i for i, (p, w) in enumerate(M['lot']) if sum(p[-1]) != 30005 or w != sum(slow(p[-1], p[-1])) - 30000 or not all(near(pt(c), q) for c, q in zip(p, X['lot'][i]['path']))]
    ok('by lot: each run has 30,000 acts, and every pair is counted once: drawn or waiting', not bad, 'three simulated runs')
    # the texts
    C, R = {n['id']: n for n in read_js('claims.js')['nodes']}, read_js('claims.js')['records']
    cases = [k for k in N if k != 'free']
    role = {k: C[N[k]['claim']]['status'] if N[k]['claim'] else N[k]['role'] for k in cases}
    same('the role of each order is the role of its claim', role, dict(rounds='derived', single='countermodel', levels='countermodel', rule='price', lot='price'))
    ok('an order without a place in the claim graph takes the role of its record', R['R29-22']['role'] == N['levels']['role'] and 'R29-22' in N['levels']['cites'])
    ok('each order says what decides it, on which terms, and with which records', all(N[k]['order'] and N[k]['conditions'] and N[k]['cites'] and all(c in R for c in N[k]['cites']) for k in cases), '%d orders' % len(cases))
    ok('no order is called forced, and each page text says that the order is supplied', not any(re.search(r'\b(is|are) forced\b', N[k]['lead'] + N[k]['order']) for k in cases) and 'It is supplied.' in read(os.path.join(ATLAS, 'assets', 'shares.js')))
    ok('the texts on the page are the reviewed texts', N == {k: v for k, v in src.items() if not k.startswith('_')})
    link = dict(re.findall(r"'([\w-]+)': '(\w+)'", re.search(r'const SHARES = \{([^}]*)\}', read(os.path.join(ATLAS, 'assets', 'claims.js')))[1]))
    ok('the links from the claim graph go to the order that shows the claim', all(i in C and (N[c]['claim'] == i or i in N[c]['premises']) for i, c in link.items()), link)
    P = X['place']
    d = [sum((P[a][k] - P[b][k]) ** 2 for k in range(3)) for a in range(4) for b in range(a)]
    ok('the four corners are equally far apart, so no answer is favoured by the drawing', max(d) - min(d) < 1e-6)
    t = read(os.path.join(ATLAS, 'plates', 'shares.svg'))
    same('shares.svg: orders and sets drawn, and the runs of each', dict(re.findall(r'data-case="([^"]+)" data-runs="(\d+)"', t)), {'rounds': '64', 'single': '15', 'levels': '10', 'rule': '2', 'lot': '3', 'levels/knot': '10', 'levels/edges': '10', 'levels/point': '10'})
    same('shares.svg: bars', len(re.findall(r'data-part=', t)), 36)


def lanes_checks():
    """who read whom, worked out again with other means: plain sets and a count of arrows, where the builder uses bits and a search"""
    say()
    say('4e. Who read whom')
    import base64, shutil
    from collections import defaultdict, Counter
    X, notes = read_js('lanes.js'), jload(os.path.join(HERE, 'lanes_notes.json'))
    rows = lambda f: [l.split('\t') for l in read(os.path.join(ATLAS, 'data', f)).splitlines() if not l.startswith('#')]
    K, E = rows('lanes-commits.tsv'), rows('lanes-reading.tsv')
    lane, L = {t[0]: t[1] for t in K}, X['lanes']
    down = {t[0]: [(p, lane[p] != t[1]) for p in (t[2].split() if len(t) > 2 else [])] for t in K}
    for x, y, how, *_ in E:
        if how != 'lists':
            down[x].append((y, True))
    need, up = {h: len(v) for h, v in down.items()}, defaultdict(list)
    for h, v in down.items():
        for y, s in v:
            up[y].append((h, s))
    rank, todo = {h: 0 for h in down}, [h for h, n in need.items() if not n]
    done = 0
    while todo:
        y = todo.pop()
        done += 1
        for h, s in up[y]:
            rank[h] = max(rank[h], rank[y] + s)
            need[h] -= 1
            if not need[h]:
                todo.append(h)
    same('commits that stand in one order of reading, with no circle', done, len(K))
    want = [(r, b, c[:9]) for r, b, c, _ in pins()]
    got = [(p['round'], l['branch'], p['commit']) for l in L for p in l['pins']]
    same('pinned commits shown, and the lines of PINNED-COMMITS.tsv', Counter(g for g in got if g[0] != 'audit') == Counter(want) and len(want), len(want))
    full = {h[:9]: h for h in lane}
    ok('every pinned commit was written by the lane whose branch is pinned, or is the place where that lane starts', all(lane[full[c]] == b for _, b, c in got), [(b, c) for _, b, c in got if lane[full[c]] != b][:3] or '%d pins' % len(got))
    seq = sorted(lane, key=lambda h: (rank[h], h))
    ok('ranks shown are the ranks of the tables', [rank[h] for h in seq] == X['ranks'] and [L[i]['branch'] for i in X['of']] == [lane[h] for h in seq], 'highest %d' % max(rank.values()))
    bad, pasts = [], {}
    for l in L:
        for p in l['pins']:
            c = full[p['commit']]
            seen, st = {c}, [c]
            while st:
                for y, _ in down[st.pop()]:
                    if y not in seen:
                        seen.add(y)
                        st.append(y)
            pasts[p['commit']] = seen
            n, top = Counter(lane[h] for h in seen), defaultdict(lambda: -1)
            for h in seen:
                top[lane[h]] = max(top[lane[h]], rank[h])
            b = int.from_bytes(base64.b64decode(p['past']), 'little')
            direct = defaultdict(int)
            for x, y, how, *_ in E:
                if lane[x] == l['branch'] and x in seen:
                    direct[lane[y]] = max(direct[lane[y]], dict(starts=4, merges=4, names=3, file=3, lists=2)[how])
            t = [4 if m is l else max(direct[m['branch']], 1 if n[m['branch']] else 0) for m in L]
            if p['known'] != [n[m['branch']] for m in L] or p['cut'] != [top[m['branch']] for m in L] or {seq[i] for i in range(len(seq)) if b >> i & 1} != seen or p['tight'] != t or p['rank'] != rank[c]:
                bad.append(p['commit'])
    ok('the past of every pinned commit: the set, the count for each lane, the highest rank and how direct it is', not bad, bad[:4] or '%d pasts, %d counts' % (len(pasts), len(pasts) * len(L)))
    last = [l['pins'][-1]['commit'] for l in L]
    ok('lanes stand in the order of the rank of their last pinned commit, then by name', L == sorted(L, key=lambda l: (l['pins'][-1]['rank'], l['id'].lower())))
    apart = [(L[i]['id'], L[j]['id']) for i in range(len(L)) for j in range(i) if not pasts[last[i]] & pasts[last[j]]]
    ok('the sentence "each pair of lanes shares a past" is true', not apart, '%d pairs' % (len(L) * (len(L) - 1) // 2))
    dag = jload(os.path.join(AUDIT, 'dag.json'))
    A = X['agree']
    same('agreements judged, and relations of the kind "agrees" in dag.json', [(a['source'], a['target']) for a in A], [(e['source'], e['target']) for e in dag['edges'] if e['kind'] == 'agrees'])
    wrong = []
    for a in A:
        for t in a['tests']:
            x, y = full[t['ca']], full[t['cb']]
            reach = lambda c: pasts.get(c[:9]) or pasts.setdefault(c[:9], walk(down, c))
            px, py = reach(x), reach(y)
            say_ = 'same' if lane[x] == lane[y] else 'had' if y in px or x in py else 'earlier' if any(lane[h] == lane[y] for h in px) or any(lane[h] == lane[x] for h in py) else 'shared' if px & py else 'none'
            ch = t.get('chain') or []
            links = all(ch[i][1] == ch[i + 1][0] or full[ch[i + 1][0]] in reach(full[ch[i][1]]) for i in range(len(ch) - 1))
            goal = y if t.get('who') == 'a' else x              # the chain ends at the other commit, or at a later one of its lane that holds it
            if say_ != t['say'] or not links or (t['say'] == 'had' and not (ch and lane[full[ch[-1][1]]] == lane[goal] and goal in reach(full[ch[-1][1]]))):
                wrong.append((a['source'], a['target'], t['a'], t['b'], t['say'], say_))
    ok('every comparison of an agreement says what the sets say, and its chain leads to the other side', not wrong, wrong[:3] or '%d comparisons' % sum(len(a['tests']) for a in A))
    rk = ['none', 'shared', 'earlier', 'same', 'had']
    ok('no agreement is shown as more independent than its most dependent comparison', all(a['tests'] and a['verdict'] == max((t['say'] for t in a['tests']), key=rk.index) for a in A), dict(Counter(a['verdict'] for a in A)))
    ok('each place where a lane names a file, but no commit, was read by hand', all(notes['files'].get('%s %s' % (r[0], r[1])) == 'yes' for r in E if r[2] == 'file'), '%d places, and %d left out with a reason' % (sum(r[2] == 'file' for r in E), sum(v != 'yes' for v in notes['files'].values())))
    with tempfile.TemporaryDirectory() as d:
        os.mkdir(os.path.join(d, 'data'))
        for f in ('claims.js', 'meta.js', 'lanes-files.tsv'):
            shutil.copy(os.path.join(ATLAS, 'data', f), os.path.join(d, 'data', f))
        r = random.Random(3)
        for f in ('lanes-commits.tsv', 'lanes-reading.tsv'):
            l = read(os.path.join(ATLAS, 'data', f)).splitlines()
            head, body = [x for x in l if x.startswith('#')], [x for x in l if not x.startswith('#')]
            r.shuffle(body)
            open(os.path.join(d, 'data', f), 'w', encoding='utf8').write('\n'.join(head + body) + '\n')
        q = subprocess.run([sys.executable, '-I', os.path.join(HERE, 'build_lanes.py')], env={**os.environ, 'ATLAS_DIR': d}, capture_output=True, text=True)
        ok('nothing invented: the same view when the rows of both tables are shuffled', q.returncode == 0 and read(os.path.join(d, 'data', 'lanes.js')) == read(os.path.join(ATLAS, 'data', 'lanes.js')), q.stderr[-200:])
    clone = os.environ.get('ATLAS_LANES_GIT')
    if clone and '--fast' not in sys.argv:
        g = subprocess.Popen(['git', '-C', clone, 'cat-file', '--batch', '--buffer'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, env={**os.environ, 'GIT_NO_LAZY_FETCH': '1'})
        import threading
        R = [r for r in E if r[2] in ('names', 'lists', 'file')]
        threading.Thread(target=lambda: (g.stdin.write(''.join('%s:%s\n' % (r[0], r[3]) for r in R).encode()), g.stdin.close()), daemon=True).start()
        lost = []
        for r in R:
            h = g.stdout.readline().split()
            t = g.stdout.read(int(h[2])).decode('utf8', 'replace') if len(h) == 3 and h[1] == b'blob' else ''
            g.stdout.read(1) if t else None
            s = (t.split('\n') + [''] * int(r[4]))[int(r[4]) - 1]
            if not (r[1][:7] in s if r[2] != 'file' else re.search(r'20261\d{3}|new/', s)):
                lost.append(r[:5])
        ok('every named commit stands in the file and the line that the table gives, looked up again in git', not lost, lost[:2] or '%d places' % len(R))
        par = {l.split(' ')[0][:12]: [p[:12] for p in l.split(' ')[1:]] for l in subprocess.run(['git', '-C', clone, 'log', '--format=%H %P', *[h for h in last]], capture_output=True, text=True).stdout.splitlines()}
        ok('every start and every merge is a parent in git', all(r[1] in par.get(r[0], [r[1]]) for r in E if r[2] in ('starts', 'merges')) and all(r[0] in par for r in E if r[2] in ('starts', 'merges')), '%d places' % sum(r[2] in ('starts', 'merges') for r in E))
    else:
        say('  note the places of reading were not looked up again in git: set ATLAS_LANES_GIT to a clone that holds the lanes\' branches')
    t = read(os.path.join(ATLAS, 'plates', 'lanes.svg'))
    m = re.search(r'data-object="table" data-rows="(\d+)" data-fills="(\d+)" data-lists="(\d+)"', t)
    same('lanes.svg: rows, filled cells, bare lists', [int(v) for v in m.groups()], [len(L), sum(k > 0 and i != j for i, l in enumerate(L) for j, k in enumerate(l['pins'][-1]['known'])), sum(v == 2 for l in L for v in l['pins'][-1]['tight'])])
    same('lanes.svg: agreements listed', len(re.findall(r'data-agree="', t)), len(A))


def walk(down, c):
    seen, st = {c}, [c]
    while st:
        for y, _ in down[st.pop()]:
            if y not in seen:
                seen.add(y)
                st.append(y)
    return seen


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
    lanes_page(P['lanes'])
    twins_page(P['twins'])
    shares_page(P['shares'])
    stills_check()
    g = read_js('lanes.js')['agree']
    same('claims: each line of the kind "agrees" says whether its two sides are independent', [(a, b, t.startswith('Not independent')) for a, b, t in e['agree']], [(a['source'], a['target'], a['verdict'] != 'none') for a in g])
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


def stills_check():
    """the pictures of the home page: one for each built view that has a card, light and dark, all of one size"""
    def size(f):
        b = open(f, 'rb').read(40)
        if b[12:16] == b'VP8L':
            n = int.from_bytes(b[21:25], 'little')
            return [(n & 0x3fff) + 1, (n >> 14 & 0x3fff) + 1]
        if b[12:16] == b'VP8X':
            return [int.from_bytes(b[24:27], 'little') + 1, int.from_bytes(b[27:30], 'little') + 1]
        return [int.from_bytes(b[26:28], 'little') & 0x3fff, int.from_bytes(b[28:30], 'little') & 0x3fff]  # the path-traced picture of the algebra, in the lossy form
    ids = re.findall(r"\{ id: '(\w+)', href: '[\w.]+', big: true", read(os.path.join(ATLAS, 'assets', 'atlas.js')))
    got = {'%s-%s' % (i, t): size(os.path.join(ATLAS, 'stills', '%s-%s.webp' % (i, t))) for i in ids for t in ('light', 'dark')}
    ok('home page: every built view has a picture in light and in dark, each 1680 by 720, cut from the stage itself', len(ids) >= 5 and all(v == [1680, 720] for v in got.values()), ', '.join(ids))


def shares_page(p):
    import shares as sh
    X, q = read_js('shares.js'), p['probe']
    want = {k: dict(runs=len(v), points=sum(len(r['path']) for r in v)) for k, v in [('rounds', X['rounds'] + [X['swing']]), ('single', X['single']), ('rule', X['rule']), ('lot', X['lot'])] + [('levels/' + s, v) for s, v in X['levels'].items()]}
    same('shares: runs and states in 3D', {k: dict(runs=v['runs'], points=v['points']) for k, v in q['cases'].items()}, want)
    same('shares: the role of each order on the page', {k: v['role'] for k, v in q['cases'].items()}, {k: {'rounds': 'derived', 'single': 'countermodel', 'rule': 'price', 'lot': 'price'}.get(k, 'countermodel') for k in want})
    ok('shares, same shape: the place of a mix is the mix of the places', q['linear'] < 1e-9, 'largest difference %.0e' % q['linear'])
    ok('shares, nothing invented: another order of the runs in the file draws the same lines', q['same'])
    ok('shares: the recipe in the page and the recipe in the tool give the same run for all fifteen targets', q['ask'] < 2e-6, 'largest difference %.0e' % q['ask'])
    off = [s for s in q['solid'] if s[2] != s[3]]
    ok('shares, nothing hidden: at each place of the slider exactly the acts up to it are solid', not off and len(q['solid']) == 24, off[:3] or '24 places')
    R_, worst, n = {**{k: X[k] for k in ('single', 'rule', 'lot')}, 'rounds': X['rounds'] + [X['swing']], **{'levels/' + s: v for s, v in X['levels'].items()}}, 0, 0
    for b in q['beads']:                                                                   # where should the bead be? By counting things, not by the formula of the page
        path, d = R_[b['key']][b['k']]['path'], b['d']
        j = max([i for i, v in enumerate(path) if v[4] <= d] or [0])
        a = path[j]
        if b['key'] != 'rounds' and j + 1 < len(path) and d > a[4]:
            z = path[j + 1]
            g = 10 ** (a[4] - z[4])                                                        # things at the earlier stop, for one thing at the later stop
            m = 10 ** (d - z[4])
            a = [(a[i] * g + (z[i] - a[i] * g) * (m - g) / (1 - g)) / m for i in range(4)]
        worst, n = max([worst] + [abs(sum(a[c] * X['place'][c][k] for c in range(4)) * 100 - b['at'][k]) for k in range(3)]), n + 1
    ok('shares: each bead sits at the shares for that number of things', worst < .02 and n >= 40, '%d beads, farthest %.4f of 100' % (n, worst))
    same('shares: heights of the bars on the page', q['look'], [r['part'] for r in X['look']['rows']])
    c = p['counts']['stats']
    ok('shares: drawing budget', c['calls'] <= 90 and c['triangles'] <= 1000000, '%d draw calls, %d triangles' % (c['calls'], c['triangles']))
    for k in p['keys']:
        ok('shares, keyboard: ' + k['name'], {'Enter on a tab opens the order': 'In rounds', 'F shows the front': 'Front', 'A number key opens an order': 'Equal at each completed level', 'An arrow key moves the slider': 'level 10'}[k['name']] in str(k['got']), k['got'])


def twins_page(p):
    X, q = read_js('twins.js'), p['probe']
    same('twins: parts inside each box in 3D', {o: v['parts'] for o, v in q.items()}, {o: [sum(len(g['data']) for g in w['groups']) for w in t['worlds']] for o, t in X['pairs'].items()})
    ok('twins: face on, the two boxes of each pair are equal in every pixel of the face', all(v['face'] == 0 for v in q.values()), ', '.join('%s %d of %s differ' % (o, v['face'], format(v['total'], ',')) for o, v in q.items()))
    ok('twins: turned, and from behind, they are not', all(min(v['turned'], v['behind']) > 5000 for v in q.values()), ', '.join('%s %s' % (o, format(v['turned'], ',')) for o, v in q.items()))
    bad = [(o, i) for o, v in q.items() for i, (a, b) in enumerate(zip(v['adds'], X['notes'][o]['adds'])) if not (a['kind'] == b['kind'] and (a['face'] > 500 and a['gone'] == [False, False] if b['kind'] == 'reading' else a['gone'] == [k != b['leaves'] for k in (0, 1)]))]
    ok('twins: a reading makes the faces differ, and a rule leaves the world that the text names', not bad and sum(len(v['adds']) for v in q.values()) == sum(len(n['adds']) for n in X['notes'].values()), bad or '%d additions' % sum(len(v['adds']) for v in q.values()))
    c = p['counts']['stats']
    ok('twins: drawing budget', c['calls'] <= 90 and c['triangles'] <= 900000, '%d draw calls, %d triangles' % (c['calls'], c['triangles']))
    for k in p['keys']:
        ok('twins, keyboard: ' + k['name'], {'Enter on a tab opens the pair': '12 first, then 34', 'F shows the boxes face on': 'Face on', 'A number key opens a pair': 'The shares even out'}[k['name']] in str(k['got']), k['got'])


def lanes_page(p):
    X = read_js('lanes.js')
    L, c, q = X['lanes'], p['counts'], p['probe']
    same('lanes: lanes in the table, in the list and as threads', [c['lanes'], c['rows'], c['three']['threads']], [len(L)] * 3)
    same('lanes: filled cells and bare lists in the table', [c['cells'], c['lists']], [sum(k > 0 and i != j for i, l in enumerate(L) for j, k in enumerate(l['pins'][-1]['known'])), sum(v == 2 for l in L for v in l['pins'][-1]['tight'])])
    same('lanes: beads in 3D, one for each pinned commit', c['three']['beads'], sum(len(l['pins']) for l in L))
    same('lanes: dark threads and lines of the chosen commit in 3D', [q['one']['drawn']['past'][0], q['one']['drawn']['ties']], [q['one']['want']['past'], q['one']['want']['ties']])
    same('lanes: two chosen commits in 3D, filled and outlined threads', q['two']['drawn'], q['two']['want'])
    ok('lanes: nothing hidden. Every single change of a fact changes exactly its own cell', not q['changed']['miss'] and q['changed']['tried'] > 60, q['changed']['miss'][:3] or '%d changes tried' % q['changed']['tried'])
    s = q['sets']
    ok('lanes: the page counts each past right, and says of two commits what the sets say', not (s['bad'] or s['top'] or s['off']) and s['pairs'] == 400, '%d pasts; %d pairs of commits: %s' % (s['pins'], s['pairs'], s['verdicts']))
    a = X['agree']
    same('lanes: agreements in the panel', [q['agree']['rows'], q['agree']['said']], [len(a), '%d agreements, %s independent' % (len(a), sum(v['verdict'] == 'none' for v in a) or 'none')])
    ok('lanes: drawing budget', c['stats']['calls'] <= 90 and c['stats']['triangles'] <= 900000, '%d draw calls, %d triangles' % (c['stats']['calls'], c['stats']['triangles']))
    bad = [h for h in p['hover'] if h['want'] != h['got']]
    ok('lanes: pointing at a bead finds its lane', p['hover'] and not bad, bad or '%d of %d' % (len(p['hover']), len(p['hover'])))
    for k in p['keys']:
        ok('lanes, keyboard: ' + k['name'], {'Arrow keys read out a cell of the table': 'reading report-parity', 'Enter opens the places of that cell': 'finster ten words reading report-parity', 'Search opens the agreements': 'agreements'}[k['name']] in str(k['got']), k['got'])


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
    pats = PRIVATE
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
                    if f in ('check.py', 'common.py') or allow.search(m.group(0)):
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
    twins_checks()
    shares_checks()
    lanes_checks()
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
