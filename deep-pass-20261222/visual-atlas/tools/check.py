"""Checks the atlas against its sources and against what the pages really draw. Own code, Python 3 standard library, plus node and the
pre-installed Chromium for the page checks. Writes CHECKS.log and data/checks.js, and exits 1 if anything fails.
usage: python3 tools/check.py [--no-pages] [--labels-read]
Some checks need more than the repository: ATLAS_LANES_GIT, a read-only clone that holds the lanes' branches. Without it they are listed as not run."""
import datetime, hashlib, io, itertools, json, math, multiprocessing, os, random, re, shutil, struct, subprocess, sys, tempfile, zipfile
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
import palette

LINES, FAILS, N, LEFT, QUIET = [], [], [0], [], []
READS, NOW = {}, []


def watch(event, args):
    """notes each file of the atlas that is opened, or named to another program"""
    if event in ('open', 'subprocess.Popen'):
        for p in args[:1] if event == 'open' else args[1] if isinstance(args[1], (list, tuple)) else ():
            if isinstance(p, str) and p.startswith(ATLAS + os.sep):
                NOW.append(os.path.relpath(p, ATLAS))


def part(f, *a):
    """one part of the checks, and the files that it reads. For a planted fault only those parts run that read a changed file: the others cannot give another result than before"""
    only = os.environ.get('ATLAS_ONLY')
    if only is not None and f.__name__ not in only.split(','):
        return None
    NOW.clear()
    r = f(*a)
    READS[f.__name__] = sorted(set(NOW))
    return r


def alone(name):
    """one part in a process of its own"""
    del LINES[:], FAILS[:], LEFT[:]
    N[0] = 0
    READS.clear()
    QUIET.append(1)
    part(globals()[name])
    return LINES[:], FAILS[:], LEFT[:], N[0], dict(READS)


def together(names, first=('gaussian_checks', 'results_checks', 'lanes_checks', 'corrections_checks')):
    """the parts do not depend on each other. So they run side by side, the longest first, and the log keeps their order. A part that breaks stops the check"""
    if os.environ.get('ATLAS_ONLY') is not None:                # a planted fault: only few parts run, and four faults already run side by side
        return [part(globals()[n]) for n in names]
    with ProcessPoolExecutor(os.cpu_count(), mp_context=multiprocessing.get_context('fork')) as ex:
        runs = {n: ex.submit(alone, n) for n in sorted(names, key=lambda n: first.index(n) if n in first else 99)}
        for n in names:
            lines, fails, left, count, reads = runs[n].result()
            for l in lines:
                say(l)
            FAILS.extend(fails)
            LEFT.extend(left)
            N[0] += count
            READS.update(reads)


def say(t=''):
    LINES.append(t)
    if not QUIET:
        print(t, flush=True)


def ok(name, cond, detail=''):
    N[0] += 1
    if not cond:
        FAILS.append(name)
    say('  %s %s%s' % ('pass' if cond else 'FAIL', name, (': ' + str(detail)) if detail != '' else ''))
    if not cond and os.environ.get('ATLAS_EXPECT') and os.environ['ATLAS_EXPECT'] in LINES[-1]:
        os._exit(1)                                             # a planted fault has been noticed by the check that must notice it: no need to go on


def skip(name, why):
    """a check that could not run here. The last line of the log counts these, so that a partial run never looks complete"""
    LEFT.append(name)
    say('  skip %s: %s' % (name, why))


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
        m = re.search(r'\bR(\d+) to R(\d+)((?: and R\d+)*)\b[^.]*?[(;,] ?(\d+) records', sec) or re.search(r'\bR(\d+) to R(\d+)(\b).*?\bTheir (\d+) records', sec, re.S)
        if m and re.match(r'## \d+\. The [\w-]+(?: \d+)? (?:wave|round)', sec):
            told['R%s' % m.group(1), 'R%s' % m.group(2), *re.findall(r'R\d+', m.group(3))] = int(m.group(4))
            for k, n in re.findall(r'\bReader (R\d+) \((\d+) records', sec):      # a reader that the section names apart
                told[k, k] = int(n)
    span = lambda a, b, *more: ['R%d' % k for k in range(int(a[1:]), int(b[1:]) + 1)] + list(more)
    mine = {k: sum(per[x] for x in span(*k)) if any(set(span(*k)) <= set(r['readers']) for r in meta['rounds']) else None for k in told}
    same('records of each round and the number its own section of BACKFILL-20261231.md states', mine, told)
    ok('every reader of a round that has a section is in one of these numbers', {x for r in meta['rounds'][1:] for x in r['readers']} - {x for k in told for x in span(*k)} <= {'R%d' % k for k in range(14, 20)}, 'the section of R14 to R19 states no number')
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
    need_ = {e['target'] for e in dag['edges'] if e['kind'] == 'rests'}
    bare = {n['id'] for n in dag['nodes'] if n['status'] != 'supplied' and n['id'] not in need_}
    ok('every claim without support in the graph, and no other, names what it assumes in the words of its label, or says that its label names nothing', all((n['terms'] is not None) == (n['id'] in bare) and (n['terms'] or '') in n['label'] for n in cl['nodes']), '%d claims, %d of them name something' % (len(bare), sum(bool(n['terms']) for n in cl['nodes'])))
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
        words = re.sub(r'\s+', ' ', ' '.join(re.findall(r'<text[^>]*>([^<]*)</text>', t)))
        whole = lambda s: re.sub(r'\s+', ' ', s).replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')
        lost = [n['id'] for n in dag['nodes'] if n['id'] not in ('Q', 'Q-join') and whole(n['label']) not in words]
        ok('claims.svg: the full claim of dag.json stands on every card, word for word', not lost, lost or '%d cards and bars' % (len(dag['nodes']) - 2))
        same('claims.svg: revision triangles', len(re.findall(r'class="rev"', t)), sum(1 for n in read_js('claims.js')['nodes'] if n['changes']))
        ok('claims.svg names the checksum of its source', sha256(os.path.join(AUDIT, 'dag.json')) in re.sub(r'</text>\s*<text[^>]*>', '', t))
        pdf = subprocess.run(['pdftotext', '-layout', svg[:-3] + 'pdf', '-'], capture_output=True, text=True) if shutil.which('pdftotext') else None
        if not pdf:
            skip('claims.pdf holds every claim as real text', 'pdftotext is not installed')
        elif pdf.returncode == 0:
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
    flat = {}                                                  # a height may differ from row to row on the plate only, for the longest text in the row
    for i in cards:
        flat.setdefault(round(B[i][1], 2), set()).add(B[i][3])
    ok('%s layout: one width of card, and one height in each row' % name, len({B[i][2] for i in cards}) == 1 and all(len(v) == 1 for v in flat.values()) and (name == 'print' or len(set().union(*flat.values())) == 1) and len({(B[i][2], B[i][3]) for i in bars}) <= 1)


def headline_checks():
    """what the largest words of the atlas say, against the audit and the foundations file. Each reading here is made apart from tools/build_data.py"""
    say()
    say('2b. Headlines, badges and labels')
    cl, meta = read_js('claims.js'), read_js('meta.js')
    lines = read(os.path.join(AUDIT, 'AUDIT.md')).splitlines()
    path, _, no = cl['verdict_at'].rpartition(':')
    line = lines[int(no) - 1]
    ok('the verdict is the line of AUDIT.md that it names, word for word', path == rel(os.path.join(AUDIT, 'AUDIT.md')) and line.strip('* ') == cl['verdict'], cl['verdict_at'])
    ok('the short verdict says what that line says', 'under the existing primitives, none of the four is forced' in line and cl['verdict_short'] == 'Under the existing primitives none of the four obligations is forced')
    did, left = line.split('I rechecked those for ')[1].split('. Those for ')
    left = left.split(' are written proofs')[0]
    dag = jload(os.path.join(AUDIT, 'dag.json'))
    byid = {n['id']: n for n in cl['nodes']}
    want = {}
    for o in ('O1', 'O2', 'O3', 'O4'):
        holds = [byid[e['source']] for e in dag['edges'] if e['target'] == 'Q' and e['kind'] == 'rests' and byid[e['source']]['obligation'] == o]
        want[o] = 'none' if o in left else 'full' if any(n['recheck'] == 'full' for n in holds) else 'part'
        if (o in did) == (o in left):
            want[o] = 'unclear'
    same('the badge of each question is what the verdict says about its check', {o: e['state'] for o, e in cl['evidence'].items()}, want)
    ok('F1 and F2 are quoted word for word, each from the line that it names', len(meta['primitives']) == 4 and all(p['text'] in read(os.path.join(REPO, p['at'].rpartition(':')[0])).splitlines()[int(p['at'].rpartition(':')[2]) - 1] for p in meta['primitives']), ', '.join(p['at'].split('/')[-2] + ':' + p['at'].rpartition(':')[2] for p in meta['primitives']))
    mark = {n['id']: hashlib.sha256((n['label'] + '|' + n['short'] + '|' + n['status']).encode()).hexdigest()[:16] for n in cl['nodes']}
    p = os.path.join(HERE, 'claims_read.tsv')
    if '--labels-read' in sys.argv:
        with open(p, 'w', encoding='utf8') as f:
            f.write('# An AI agent read each short label beside the full claim and its role. The mark is a checksum of the three. If one of them changes, read the pair again, then run check.py --labels-read\n' + ''.join('%s\t%s\n' % t for t in mark.items()))
    lock = dict(l.split('\t') for l in read(p).splitlines() if not l.startswith('#'))
    new = [i for i in mark if lock.get(i) != mark[i]]
    ok('no short label, full claim or role has changed since the three were last read together', not new and set(lock) == set(mark), ', '.join(new[:6]) or '%d claims' % len(mark))
    force = re.compile(r'\b(forces?|forced|must|proves?|proved)\b', re.I)
    deny = re.compile(r'\b(no|not|none|nothing|never|cannot|without|nobody)\b', re.I)
    bad = [n['id'] for n in cl['nodes'] if n['status'] in ('countermodel', 'open', 'supplied') and force.search(n['short']) and not deny.search(n['short']) and n['id'] != 'L-covar']
    ok('no label of a countermodel, an open question or a supply says that something is forced', not bad, bad or 'the one label with "must" (L-covar) names a supplied demand')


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
    ok('the key on the pages is the contract, word for word', {k: v for k, v in E.items() if k != 'hex'} == {**C, 'words': jload(os.path.join(HERE, 'words.json'))})
    q = [k['quarters'] for k in C['ties']['kinds'].values()]
    ok('relation kinds: five different shares of a line, from whole to none', sorted(q) == [0, 1, 2, 3, 4] and set(C['ties']['kinds']) == {e['kind'] for e in jload(os.path.join(AUDIT, 'dag.json'))['edges']}, dict(zip(C['ties']['kinds'], q)))
    ok('every view that is built has its marks in the contract', set(C['views']) == {v['id'] for v in jload(os.path.join(HERE, 'views.json'))} - {'gaussian'}, ', '.join('%s %d' % (k, len(v)) for k, v in C['views'].items()))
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
    # worlds that break a rule on purpose: the face must say so
    w4 = made['O4']['worlds'][0]
    face4, seen = made['O4']['face'], []
    say_of = lambda r: [v[1] for v in face4(r)['rows']]
    good = say_of(w4)
    log, kinds = w4['log'], w4['kinds']
    k = next(t for t in range(500, len(log)) if log[t][0] != log[t - 1][0])
    for name, row, log2, kinds2 in (('a pair acts twice', 1, log[:k] + [log[k - 1]] + log[k + 1:], kinds), ('a silent pair acts', 0, log[:k] + [(log[k][0], next(j for j in range(w4['full'], 2000) if j != log[k][0] and len({*itertools.combinations(range(5), 2)} and set(list(itertools.combinations(range(5), 2))[kinds[j]]) & set(list(itertools.combinations(range(5), 2))[kinds[log[k][0]]])) != 1))] + log[k + 1:], kinds),
                                    ('two acts for one meaning change places', 2, (lambda a, b: [*log[:a], log[b], *log[a + 1:b], log[a], *log[b + 1:]])(*[t for t in range(800, 1200) if kinds[len(kinds) - len(log) + t] == 3][:2]), kinds), ('an old pair is left out', 3, [q for q in log if q != log[2]], kinds[:len(kinds) - len(log) + 2] + kinds[len(kinds) - len(log) + 3:])):
        seen.append((name, good[row] == '0', say_of({**w4, 'log': log2, 'kinds': kinds2})[row] != '0'))
    ok('O4: the face is counted. In four worlds that break a rule on purpose the face says so', all(a and b for _, a, b in seen), '; '.join(n for n, _, _ in seen))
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
    text = [' '.join(q[0] for q in w['words']) for w in P['O4']['worlds']]
    ok('O4: the numbers written in the boxes are the shares', 'now %d%%, in the limit 50%%' % round(100 * max(sh[1])) in text[1] and 'each goes to 10%' in text[0] and max(P['O4']['numbers']['target'][1]) == .5, text[1])
    less = P['O4']['numbers']
    ok('O4: both drawn worlds break the rule "less deep partners first" in most of their acts, as the text says', all(2 * a > b for a, b in zip(less['shallow'], less['scheduled'])), ', '.join('%s of %s' % (format(a, ','), format(b, ',')) for a, b in zip(less['shallow'], less['scheduled'])))
    ok('each pair names what is added first and what its face leaves out', all(n['given'] and n['omits'] for n in N.values()))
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
    mine4 = [[round(v, 4) for v in r['part']] for r in X['look']['rows']]
    off = {(k, r + 1): (a, b) for k, (m4, t4) in enumerate(zip(mine4, rep['rows'])) for r, (a, b) in enumerate(zip(m4, t4)) if a != b}
    same('34 of the 36 heights agree with the log of the framework lane; the two that differ are the two that the page names', off, {(3, 5): (.2568, .2168), (4, 6): (.0944, .0617)})
    ok('the page says so', all(w in N['rule']['recomputed'] for w in ('34 agree', '25.7% and 9.4%', '21.7% and 6.2%')))
    def views(k, last):                                                                    # once more, with classes of things built by what the rule sees, and never split by a number
        st, new, out = {(0,) + ('s',) * k: [0] + [[1, 2, 4, 8, 5].count(v) for v in range(1, 16)]}, None, []
        new = list(st)
        for r in range(1, last + 1):
            add, nw = {}, set(new)
            for a, ca in st.items():
                for b, cb in st.items():
                    if a in nw or b in nw:
                        p = [0] + [sum(ca[u] * cb[u ^ w] for u in near16[w]) for w in range(1, 16)]
                        if any(p):
                            key = (max(a[0], b[0]) + 1,) + tuple(tuple(sorted((a[i], b[i]), key=repr)) for i in range(k))
                            t = add.setdefault(key, [0] * 16)
                            for w in range(1, 16):
                                t[w] += p[w]
            new = list(add)
            st.update(add)
            g = Counter()
            for key in new:
                g[key[k]] += sum(st[key])
            out.append(max(g.values()) / sum(map(sum, st.values())))
        return out
    near16 = [[u for u in range(1, 16) if other(u, w)] for w in range(16)]
    ok('the heights for a look-back of zero to three steps, from classes of equal views, rounds 1 to 5', all(near(views(k, 5), X['look']['rows'][k]['part'][:5], 2e-6) for k in range(4)), 'with the corrected 0.2568')
    big2 = sh.rounds(sh.counts(sh.START), 8)
    low = []
    for k in range(5):
        for r in (7, 8):
            c = [a - b for a, b in zip(big2[r - k], big2[r - k - 1])]
            for _ in range(k):
                c = slow(c, c)
            low.append(abs(sum(c) / sum(big2[r]) - X['look']['rows'][k]['least'][r - 7]) < 1e-6)
    ok('the lower bounds for rounds 7 and 8: acts whose makers, for as many steps, are all as deep as they can be', all(low) and not X['look']['rows'][5]['least'], '%d bars' % len(low))
    alt = M['otherwise']
    ok('ranked otherwise: each state lies between two complete rounds, and the least share is below half of even in every round that is drawn', all(all(a <= b <= c for a, b, c in zip(alt[i - 1], alt[i], alt[i + 1])) for i in range(2, len(alt) - 1, 2)) and all(15 * min(c[1:]) < sum(c) / 2 for c in alt[2::2]) and alt[1::2] == sh.rounds(sh.counts(sh.START), 10)[1:], '%d rounds' % len(alt[2::2]))
    lg = os.environ.get('ATLAS_LANES_GIT')
    if lg:
        commit, path, line = rep['source'].split(':')
        t = subprocess.run(['git', '-C', lg, 'show', '%s:%s' % (commit, path)], capture_output=True, text=True, env={**os.environ, 'GIT_NO_LAZY_FETCH': '1'}).stdout.splitlines()
        same('the log itself, looked up again in git', [[float(v) for v in re.search(r'\[(.*)\]', l)[1].split(', ')] for l in t[int(line) - 1:int(line) + 5]], rep['rows'])
    else:
        skip('the log of the framework lane, looked up again in git', 'set ATLAS_LANES_GIT to a clone that holds the lanes\' branches')
    big = [sum(c) for c in M['shape']]
    ok('by a rule: no thing is lost, and the last row ends with all things of six rounds', all(a <= b for a, b in zip(big, big[1:])) and M['shape'][-1] == sh.rounds(sh.counts(sh.START), 6)[-1], '%d states' % len(big))
    bad = [i for i, (p, w) in enumerate(M['lot']) if sum(p[-1]) != 30005 or w != sum(slow(p[-1], p[-1])) - 30000 or not all(near(pt(c), q) for c, q in zip(p, X['lot'][i]['path']))]
    ok('by lot: each run has 30,000 acts, and every pair is counted once: drawn or waiting', not bad, 'three simulated runs')
    L1000 = M['lots']
    some = random.Random(read_js('meta.js')['deep_pass_commit']).sample(range(1, 1001), 12)
    ok('by lot: twelve of the 1,000 seeds, chosen by the commit of the deep pass, run again with the same counts', all(sh.counted(s) == L1000[s] for s in some), some)
    ok('by lot: every run has all its things counted at each mark, and the page holds the counts of the file', len(L1000) == 1000 and all(sum(h) == 5 + t for g in L1000.values() for h, t in zip(g, sh.MARKS)) and X['lots']['runs'] == [[v for h in g for v in h[:3]] for _, g in sorted(L1000.items())])
    ok('by lot: a run is drawn without a role, for a simulation proves nothing', "role: 'simulated'" in read(os.path.join(ATLAS, 'assets', 'shares2d.js')))
    # the texts
    C, R = {n['id']: n for n in read_js('claims.js')['nodes']}, read_js('claims.js')['records']
    cases = [k for k in N if k != 'free']
    role = {k: C[N[k]['claim']]['status'] if N[k]['claim'] else N[k]['role'] for k in cases}
    same('the role of each order is the role of its claim, and a simulation has none', role, dict(rounds='derived', single='countermodel', levels='countermodel', rule='price', lot='simulated'))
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
    same('shares.svg: bars, exact and at least', [len(re.findall(r'data-part=', t)), len(re.findall(r'data-least=', t))], [36, 10])


def places_checks():
    """where else a record is shown: worked out again from the reviewed texts, and every link has an end"""
    say()
    say('4d3. Where the atlas shows a record')
    X, want = read_js('claims.js'), {}
    add = lambda i, u: want.setdefault(i, set()).add(u)
    note = lambda f: jload(os.path.join(HERE, f + '_notes.json'))
    for n in X['nodes']:
        for i in n['cites']:
            add(i, 'claims.html#n=' + n['id'])
    for f, page in (('twins', 'twins.html#'), ('shares', 'shares.html#')):
        for k, n in note(f).items():
            if isinstance(n, dict) and k in (('O1', 'O2', 'O3', 'O4') if f == 'twins' else read_js('shares.js')['notes']):
                for i in re.findall(r'"((?:R\d+|M)-\d+)"', json.dumps(n)):
                    add(i, page + k)
    for k, n in note('algebra')['exhibits'].items():
        for i in n['cites']:
            add(i, 'algebra.html#e=' + k)
    J = read_js('join.js')
    for c in J['cases'] + J['likes'] + J['facts']:
        for i in c['records']:
            add(i, 'join.html' + ('#t=' + c['id'] if 'id' in c else ''))
    text = read(os.path.join(ATLAS, 'RESULTS.md'))
    for i in set(re.findall(r'\b(?:R\d+|M)-\d+\b', text)):
        want.setdefault(i, set())
    got = {i: {s[0] for s in r['seen'] if not s[0].startswith('results')} for i, r in X['records'].items()}
    same('records: cards whose places differ from what the reviewed texts cite', sorted(i for i in X['records'] if got[i] != want.get(i, set())), [])
    ids = {'claims': {n['id'] for n in X['nodes']}, 'twins': {'O1', 'O2', 'O3', 'O4'}, 'shares': set(read_js('shares.js')['notes']), 'algebra': set(read_js('algebra.js')['exhibits']), 'join': {c['id'] for c in J['cases']}, 'results': {b['id'] for s in read_js('results.js')['doc'] for b in s['blocks'] if b.get('id')}}
    dead = sorted({s[0] for r in X['records'].values() for s in r['seen'] if '#' in s[0] and re.sub('^.*?=', '', s[0].split('#')[1]) not in ids[s[0].split('.')[0]]})
    ok('records: every place on a card exists', not dead, dead or '%d places on %d cards' % (sum(len(r['seen']) for r in X['records'].values()), len(X['records'])))
    inres = {i for i, r in X['records'].items() if any(s[0].startswith('results') for s in r['seen'])}
    same('records: cards that lead to the results page, and records that RESULTS.md cites', sorted(inres), sorted(i for i in set(re.findall(r'\b(?:R\d+|M)-\d+\b', text)) if i in X['records']))


def join_checks():
    """the trials of the join: every sentence of the deep pass where it stands, every record, the list complete, and what the headline says"""
    say()
    say('4d2. The join: which supplies were tried together')
    X, N = read_js('join.js'), jload(os.path.join(HERE, 'join_notes.json'))
    R = {r['id']: r for _, p in readers() for r in jsonl(p)}
    both = lambda l: {c['records'][0]: {k: c.get(k) for k in ('id', 'name', 'sets', 'out', 'records', 'sides', 'say', 'words', 'why')} for c in l}
    ok('join: the trials, the analogies and the general facts are those of tools/join_notes.json', all(both(X[k]) == both(N[k]) and len(X[k]) == len(N[k]) for k in ('cases', 'likes', 'facts')), '%d, %d, %d' % tuple(len(X[k]) for k in ('cases', 'likes', 'facts')))
    every = X['cases'] + X['likes'] + X['facts']
    dag = {n['label']: n['sources'] for n in jload(os.path.join(AUDIT, 'dag.json'))['nodes']}
    bad = []
    for c in every:
        f, n = c['at'].rsplit(':', 1)
        l = read(os.path.join(REPO, f)).splitlines()[int(n) - 1]
        cited = l + ' '.join(s for t, s in dag.items() if c['words'] in t) if f.endswith('dag.json') else l
        if c['words'] not in l or c['records'][0] not in cited:
            bad.append(c['records'][0])
    same('join: entries whose sentence does not stand word for word in the line of the deep pass that is named, beside its record', bad, [])
    hue = lambda t: next(iter(k)) if len(k := {w for w in ('derived', 'supplied', 'countermodel', 'open', 'price', 'control') if re.search(r'(?<![a-z])%s(?![a-z])' % w, (t or '').lower())}) == 1 else ''
    same('join: entries whose role, obligations or lane are not those of the record', [c['records'][0] for c in every if c['role'] != hue(R[c['records'][0]].get('role')) or c['tags'] != sorted(R[c['records'][0]].get('obligations') or []) or not all(i in R for i in c['records'])], [])
    flat = lambda t: re.sub(r'[*`]', '', t).replace('\u2019', "'")
    texts = ' '.join(flat(read(p)) for p in (os.path.join(AUDIT, 'AUDIT.md'), os.path.join(DEEP, 'BACKFILL-20261231.md')))
    moved = [c for c in X['cases'] if sorted(c['sets']) != c['tags']]
    lost = [q for c in moved for q in re.findall('“([^”]+)”', c.get('why') or '') if flat(q) not in texts and not any(flat(q) in flat(str(v)) for i in c['records'] for v in R[i].values()) and not re.search(re.escape(flat(q).rstrip('.')), flat(str(R[c['records'][0]])))]
    ok('join: a trial stands at the obligations that its record names, or the panel says why not, in words that are in the sources', all(c.get('why') for c in moved) and not lost and all(not c.get('why') for c in X['cases'] if c not in moved), lost or '%d of %d stand elsewhere, each with its reason' % (len(moved), len(X['cases'])))
    # the list is complete: every record that the deep pass names in a paragraph on the join
    said = [l for p in (os.path.join(AUDIT, 'AUDIT.md'), os.path.join(DEEP, 'BACKFILL-20261231.md')) for l in read(p).splitlines() if re.match(r"(- )?\*\*(The join\b|What stays open\*\* is the join|My reading of the join|Blueprint 24's composed price|A kept record against another target)", l)]
    have = {i for c in every for i in c['records']} | set(X['left'])
    out = sorted({i for l in said for i in re.findall(r'\b(?:R\d+|M)-\d+\b', l)} - have)
    same('join: records that the deep pass names in its paragraphs on the join and that the view does not hold', [len(said) > 14, out], [True, []])
    sub = [s for n in range(1, 5) for s in itertools.combinations(('O1', 'O2', 'O3', 'O4'), n)]
    cnt = Counter(tuple(sorted(r.get('obligations') or [])) for r in R.values())
    same('join: the fifteen ways to take some of four, the trials of each, and the records that name just these', [[s['of'], [X['cases'][i]['id'] for i in s['cases']], s['named']] for s in X['sets']], [[list(s), [c['id'] for c in X['cases'] if tuple(c['sets']) == s], cnt[s]] for s in sub])
    rank = [(sub.index(tuple(c['sets'])), ('fits', 'clash', 'record', 'ask').index(c['out']), *map(int, re.findall(r'\d+', c['records'][0]))) for c in X['cases']]
    ok('join: in each place first what fits, then what does not, then the kept records, each by the number of the record', rank == sorted(rank) and len(set(rank)) == len(rank))
    ok('join: no trial of all four, and none of three with the measure', all(len(c['sets']) < 4 and not (len(c['sets']) == 3 and 'O4' in c['sets']) for c in X['cases']))
    names = [i for i, r in R.items() if len(r.get('obligations') or []) == 4 or (len(r.get('obligations') or []) == 3 and 'O4' in r['obligations'])]
    ok('join: sixty-one records name all four, or three with the measure, as the panel says', len(names) == 61 and X['scope'].startswith('Sixty-one records'), len(names))
    t = read(os.path.join(ATLAS, 'plates', 'join.svg'))
    same('join.svg: trials in space, in the grid and by name', [int(re.search(r'data-object="join" data-trials="(\d+)"', t).group(1)), len(re.findall(r'class="tk"', t)), sorted(re.findall(r'data-trial="([\w]+)"', t))], [len(X['cases'])] * 2 + [sorted(c['id'] for c in X['cases'])])
    nodes = {n['id'] for n in read_js('claims.js')['nodes']}
    js = read(os.path.join(ATLAS, 'assets', 'claims.js'))
    links = dict(re.findall(r"'([\w-]+)': '(?:t=(\w+))?'", js[js.index('const JOIN = {'):].split('}')[0]))
    ok('join: the claims that lead to this view exist, and each leads to a trial that exists', set(links) <= set(X['claims']) <= nodes and all(not v or v in {c['id'] for c in X['cases']} for v in links.values()), links)


def worlds_checks():
    """all small worlds, counted again: own code, apart from tools/worlds.py and the page, and the census logs of the deep pass beside it"""
    say()
    say('4d4. Every world with up to six things')
    X = read_js('worlds.js')
    W, ends = X['worlds'], X['ends']
    fact = lambda n: 1 if n < 2 else n * fact(n - 1)
    edges = {n: list(itertools.combinations(range(n), 2)) for n in range(2, 7)}
    P = {n: list(itertools.permutations(range(n))) for n in range(2, 7)}
    def burnside(n):                                    # how many tables are there, up to the names of the things? The mean, over all renamings, of the tables that stay the same
        total = 0
        for p in P[n]:
            left, rings = set(edges[n]), 0
            while left:
                e = left.pop()
                rings += 1
                f = tuple(sorted((p[e[0]], p[e[1]])))
                while f != e:
                    left.discard(f)
                    f = tuple(sorted((p[f[0]], p[f[1]])))
            total += 2 ** rings
        return total // fact(n) - 1
    same('worlds: how many there are with two, three, four, five and six things, by the formula of Burnside', [sum(w[0] == n for w in W) for n in range(2, 7)], [burnside(n) for n in range(2, 7)])
    pairs = [[e for i, e in enumerate(edges[w[0]]) if w[1] >> i & 1] for w in W]
    sets = [{frozenset(e) for e in p} for p in pairs]
    keep = [sum(all(frozenset((p[a], p[b])) in s for a, b in q) for p in P[w[0]]) for w, q, s in zip(W, pairs, sets)]
    same('worlds: renamings that change nothing', [w[6] for w in W], keep)
    same('worlds: with these numbers the worlds cover every table exactly once', [sum(fact(n) // w[6] for w in W if w[0] == n) for n in range(2, 7)], [2 ** len(edges[n]) - 1 for n in range(2, 7)])
    def shape(n, s):                                    # a name that two tables share exactly if one is the other with its things renamed
        return min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in map(tuple, s))) for p in P[n])
    small = [(w[0], shape(w[0], s)) for w, s in zip(W, sets)]
    ok('worlds: no two are the same up to names', len(set(small)) == len(W), len(W))
    form = lambda u, v: sum((u >> 2 * k & 1) * (v >> 2 * k + 1 & 1) + (u >> 2 * k + 1 & 1) * (v >> 2 * k & 1) for k in range(3)) & 1   # the symplectic form, with two bits for each axis
    bad = [i for i, (w, s) in enumerate(zip(W, sets)) if any(form(w[3][a], w[3][b]) != (frozenset((a, b)) in s) for a, b in edges[w[0]]) or any(bool(c) != any(j in e for e in s) for j, c in enumerate(w[3]))]
    same('worlds: the places of the things have the comparisons of the table, and only what is other to nothing is silent', bad, [])
    def reach(codes):
        got, new = set(), [c for c in codes if c]
        while new:
            c = new.pop()
            if c not in got:
                new += [c ^ d for d in got if form(c, d)]
                got.add(c)
        return sorted(got)
    same('worlds: what each can reach is the set of places of its group', [i for i, w in enumerate(W) if reach(w[3]) != ends[w[2]]['places']], [])
    log = read(os.path.join(DEEP, 'tools', 'whole_fibre_check.log'))
    theirs = [[a == 'True', int(b), c, int(d), int(e)] for a, b, c, d, e in re.findall(r'^  (True|False)\s+(\d+)\s+([\d.]+|None)\s+(\d+)\s+(\d+)$', log, re.M)]
    good = lambda e: e['fates'].get('all/equal', 0) + e['fates'].get('tie/equal', 0)
    same('worlds: the census of the deep pass (whole_fibre_check.log): hangs together, meanings, how the gap shrinks, worlds, and how many end equal', [[len(e['parts']) == 1, len(e['places']), (str(round(e['shrink'][0][0] / e['shrink'][0][1], 4)) if len(e['parts']) == 1 else '-'), e['worlds'], good(e)] for e in sorted(ends, key=lambda e: (len(e['parts']) > 1, len(e['places'])))], [[a, b, c if a else '-', d, e] for a, b, c, d, e in theirs])
    log = read(os.path.join(DEEP, 'tools', 'sequential_forcing_check.log'))
    one, none = re.search(r'forced steps \{0: (\d+), 1: (\d+)\}', log).groups()[::-1]
    step, go = re.search(r"forced steps, over 202 starts: \{0: \d+, 1: (\d+), 'never stops \(30 checked\)': (\d+)\}", log).groups()
    no, several = re.search(r"\(0, 'no act fixed'\): (\d+), \(0, 'several acts fixed'\): (\d+), \(1,", log).groups()
    fixed = [sum(all(frozenset((p[a], p[b])) == frozenset((a, b)) for p in P[w[0]] if all(frozenset((p[c], p[d])) in s for c, d in q)) for a, b in q) for w, q, s in zip(W, pairs, sets)]
    same('worlds: pairs that every symmetry leaves in place', [w[5] for w in W], fixed)
    same('worlds: the log on single acts (sequential_forcing_check.log): one act only, symmetry leaves none, exactly one, several', [sum(len(q) == 1 for q in pairs), sum(k == 0 for k in fixed), sum(k == 1 for k in fixed), sum(k > 1 for k in fixed)], [int(one), int(no), int(step) + int(go), int(several)])
    # the law, thing by thing: every pair of things acts once, in two rounds. And the long run, from exact fractions
    def by_things(codes, many, law='once'):
        things, done, out, n0 = list(codes), set(), [], len(codes)
        for _ in range(many):
            new = [(i, j) for i in range(len(things)) for j in range(i) if form(things[i], things[j])]
            if law == 'once': new = [e for e in new if e not in done]
            if law == 'first': new = [e for e in new if e not in done and max(e) < n0]
            if law == 'meanings': new = [e for e in {tuple(sorted((things[i], things[j]))): (i, j) for i, j in new}.values() if tuple(sorted((things[e[0]], things[e[1]]))) not in {tuple(sorted((things[a], things[b]))) for a, b in done}]
            done |= set(new)
            things += [things[i] ^ things[j] for i, j in new]
            out.append(Counter(things))
        return out
    import worlds as wo
    off = [(i, law) for i, w in enumerate(W) for law in ('once', 'again', 'meanings', 'first') if w[0] < 6 and [Counter(x) for x in wo.rounds(w[3], 3 if law != 'again' else 2, law)[1:]] != by_things(w[3], 3 if law != 'again' else 2, law)]
    same('worlds: the numbers of things after three rounds (two if all pairs act in every round), against a count of single things, for the four laws (all worlds with up to five things)', off, [])
    def ended(w):                                        # each pair of meanings once: where it ends, whatever the order, is the start and one thing for each pair that makes the meaning
        e = ends[w[2]]['places']
        made = Counter(a ^ b for a, b in itertools.combinations(e, 2) if form(a, b))
        run = wo.rounds(w[3], 12, 'meanings')
        for seed in range(3 if w[0] < 6 else 0):         # and one act at a time, in an order drawn by lot
            lot, got, done = random.Random(seed), Counter(w[3]), set()
            while left := [e for e in itertools.combinations(sorted(got), 2) if form(*e) and e not in done]:
                e = lot.choice(left)
                done.add(e)
                got[e[0] ^ e[1]] += 1
            if dict(got) != run[-1]:
                return False
        return run[-1] == run[-2] == dict(Counter(w[3]) + made) and all(len({made[c] for c in p}) == 1 for p in ends[w[2]]['parts'])
    four = re.search(r'witnesses\): equal on every meaning of each piece of the closure in (\d+) of (\d+) starts', read(os.path.join(DEEP, 'tools', 'contract_check.log'))).groups()
    same('worlds: each pair of meanings once: it ends with the number that the deep pass gives (contract_check.log), and what comes is even in each part', [all(ended(w) for w in W), sum(ended(w) for w in W if w[0] < 6), sum(w[0] < 6 for w in W)], [True, int(four[0]), int(four[1])])
    def long_run(w, law='once'):                                     # how far apart are the largest and the smallest share of a leading part? After four more rounds the gap is less than half, or it is the same
        e, run = ends[w[2]], wo.rounds(w[3], 13, law)
        new = [{c: run[r][c] - run[r - 1].get(c, 0) for c in e['places']} for r in (9, 13)]
        size = [sum(new[1][c] for c in p) for p in e['parts']]
        top = [p for p, z in zip(e['parts'], size) if z == max(size)]
        gap = [[float(Fraction(max(n[c] for c in p), min(n[c] for c in p)) - 1) for n in new] for p in top]
        flat = all(b <= a / 2 for a, b in gap)
        if not flat and not all(a > 0.02 and abs(b / a - 1) < 0.01 for a, b in gap):
            return 'neither: %s' % gap
        return ('all' if len(e['parts']) == 1 else 'tie' if len(top) > 1 else 'one') + ('/equal' if flat else '/swing')
    same('worlds: what the shares do, from the exact numbers of rounds nine and thirteen', [i for i, w in enumerate(W) if long_run(w) != w[4]], [])
    same('worlds: what they do if all pairs act in every round, from the same rounds', [i for i, w in enumerate(W) if long_run(w, 'again') != w[7]], [])
    def one_piece(w, q):
        seen, go = set(), [0]
        while go:
            a = go.pop()
            if a not in seen:
                seen.add(a)
                go += [b for e in q if a in e for b in e]
        return len(seen) == w[0]
    log = re.search(r'3-meaning connected starts: (\d+) reach exactly 1/3 \(their counts become equal\), (\d+) swing; connected starts with more than 3 meanings: (\d+) reach equal weight', read(os.path.join(DEEP, 'tools', 'enlistment_check.log'))).groups()
    whole = [(w[2], w[7]) for w, q in zip(W, pairs) if one_piece(w, q)]
    # here each two things act once, in one order. On the page Shares and in RESULTS.md x with y and y with x are two acts. The long run must not depend on that
    import worlds as wo
    both = [wo.fate(dict(codes=w[3]), dict(places=set(ends[w[2]]['places'])), 'both') for w in W]
    same('worlds: if both orders of a pair act, each world has the same fate', both, [w[4] for w in W])
    five = next(w[3] for w in W if (w[0], w[1]) == (5, 153))
    same('worlds: five things in a line after some rounds, one act for a pair and two acts for a pair, as the two pages say', [[sum(r.values()) for r in wo.rounds(five, 4, l)] for l in ('once', 'both')], [[5, 9, 25, 169, 7513], [5, 13, 85, 3653, 6982501]])
    same('worlds: the same, for the worlds that hang together at the start, against the log on repeat rounds (enlistment_check.log)', [whole.count((0, 'all/equal')), whole.count((0, 'all/swing')), sum(e > 0 and f == 'all/equal' for e, f in whole), len(whole)], [*map(int, log), sum(map(int, log))])
    same('worlds: how many of each group do what if all pairs act in every round', [e['again'] for e in ends], [dict(sorted(Counter(w[7] for w in W if w[2] == k).items())) for k, e in enumerate(ends)])
    same('worlds: how many of each group do what', [e['fates'] for e in ends], [dict(sorted(Counter(w[4] for w in W if w[2] == k).items())) for k, e in enumerate(ends)])
    asks = dict(one=sum(len(q) == 1 for q in pairs), alone=sum(k == 1 for k in fixed), equal=sum(good(e) for e in ends), swing=sum(w[4].endswith('swing') for w in W), parts=sum(len(ends[w[2]]['parts']) > 1 for w in W))
    same('worlds: the numbers beside the questions', {a['id']: a['worlds'] for a in X['asks']}, asks)
    def srg(p):
        k = {sum(form(a, b) for b in p) for a in p}
        both = [{sum(form(a, c) * form(b, c) for c in p) for a in p for b in p if a < b and form(a, b) == t} for t in (1, 0)]
        return [len(p)] + [sorted(x) for x in [k] + both]
    same('worlds: the numbers of the regular graph of each part', [[[v, [k], [l], [m] if v > 3 else []] for v, k, l, m in e['regular']] for e in ends], [[srg(p) for p in e['parts']] for e in ends])
    ok('worlds: every work that the page names has a DOI', len(X['refs']) >= 6 and all(re.fullmatch(r'10\.\d{4,}/\S+', r['doi']) for r in X['refs']), len(X['refs']))
    t = read(os.path.join(ATLAS, 'plates', 'worlds.svg'))
    drawn = [(w, g) for w, g in re.findall(r'<g data-world="([\d-]+)">(.*?)</g>', t)]
    same('worlds.svg: every world once, in the order of its number, with its things and pairs', [[w, g.count('<circle'), g.count('M')] for w, g in drawn], [['%d-%d' % (w[0], w[1]), w[0], len(q)] for w, q in zip(W, pairs)])
    same('worlds.svg: the places of each group', [[i, sorted(map(int, re.findall(r'data-place="(\d+)"', g)))] for i, g in re.findall(r'<g data-end="([^"]+)">(.*?)</g>', t)], [[e['id'], e['places']] for e in ends])
    runs = re.findall(r'<g data-run="(\d-\d+)/(\w+)/(\d+)">(.*?)</g>', t)
    codes = {'%d-%d' % (w[0], w[1]): w[3] for w in W}
    same('worlds.svg: the balls of the worlds that run', [[i, law, sorted(map(int, re.findall(r'data-ball="(\d+)"', g)))] for i, law, _, g in runs], [[i, law, sorted(wo.rounds(codes[i], int(r), law)[-1])] for i, law, r, _ in runs])


def ledger_checks():
    """what each result costs: every premise and every sentence where it stands, and no premise too many or too few. Own code, apart from tools/ledger.py"""
    say()
    say('4d3. The ledger: what each result costs, and who supplied it')
    X, N = read_js('ledger.js'), jload(os.path.join(HERE, 'ledger_notes.json'))
    L = read(os.path.join(DEEP, 'PREMISE-LEDGER.md')).splitlines()
    line = lambda at: read(os.path.join(REPO, at.rsplit(':', 1)[0])).splitlines()[int(at.rsplit(':', 1)[1]) - 1]
    cells = lambda l: [c.strip() for c in l.strip()[1:-1].split(' | ')]
    table = [cells(l) for l in L if re.match(r'\| (W \(|I \(|P1 \(|P2 \||S\d+ \|)', l)]
    own = [[c[0].split()[0], c[1]] + ([c[2]] if c[0].startswith(('W', 'I', 'P1')) else [c[3]]) for c in table if len(c) == 4]
    same('ledger: the premises with a sign, their words and their status, as the two tables of PREMISE-LEDGER.md have them', [[p['id'], p['text'], p['status']] for p in X['premises'] if p['kind'] != 'unnumbered'], own)
    same('ledger: how many readings, premises of sessions, and premises without a number', [sum(p['kind'] == k for p in X['premises']) for k in ('reading', 'session', 'unnumbered')], [3, 20, len(N['unnumbered'])])
    gave = [cells(l) for l in L[L.index('## From the register (R)'):L.index(next(l for l in L if l.startswith('## Readings')))] if re.match(r'\| (?!Premise \||-)', l)]
    same('ledger: the stones are the rows of its table on the register', [[s['text'], s['where']] for s in X['stones']], [c[:2] for c in gave])
    same('ledger: entries whose words do not stand word for word in the line that is named', [x['words'][:60] for x in [q for r in X['results'] for q in r['quotes']] + [p for p in X['premises'] if p['kind'] == 'unnumbered'] + X['left'] + list(X['sayings'].values()) if x['words'] not in line(x['at'])] + [p['id'] for p in X['premises'] if p['kind'] != 'unnumbered' and not (line(p['at']).startswith('| ' + p['id']) and p['text'] in line(p['at']))] + [s['id'] for s in X['stones'] if s['text'] not in line(s['at'])], [])
    # which premises does a sentence name? Read letter by letter, with "S0 to S5" written out
    nn, bad = {r['id']: r for r in N['results']}, []
    for r in X['results']:
        t = ' '.join(q['words'] for q in r['quotes'])
        for a, b in re.findall(r'S(\d+) to S(\d+)', t):
            t = t.replace('S%s to S%s' % (a, b), ' '.join('S%d' % i for i in range(int(a), int(b) + 1)))
        words = set(re.split(r'[^A-Za-z0-9]+', re.sub(r'\bI(?= of\b)|`[^`]*`', ' ', t)))
        says = {i for i in words if re.fullmatch(r'W|I|P[12]|S\d+', i)} | set(nn[r['id']].get('means', {}))
        if says - set(nn[r['id']].get('not', [])) != set(r['needs']) or any(w not in ' '.join(q['words'] for q in r['quotes']) for w in nn[r['id']].get('means', {}).values()):
            bad.append([r['id'], sorted(says ^ set(r['needs']))])
    same('ledger: results whose sentences name other premises than the tower has', bad, [])
    ok('ledger: a premise that a sentence names only to set it aside is under no such result', all(not set(nn[r['id']].get('not', [])) & set(r['needs']) for r in X['results']) and sum(len(r.get('not', [])) for r in N['results']) >= 6)
    cost = [len(r['needs']) for r in X['results']]
    ok('ledger: fewest premises first, and no result twice', cost == sorted(cost) and len({r['id'] for r in X['results']}) == len(cost), ' '.join(map(str, cost)))
    used = {i for r in X['results'] for i in r['needs']}
    same('ledger: which premises are used, not needed here, or withdrawn', {p['id']: p['state'] for p in X['premises']}, {p['id']: 'withdrawn' if p.get('status', '').startswith('Withdrawn') else 'used' if p['id'] in used else 'idle' for p in X['premises']})
    S_ = read(os.path.join(DEEP, 'STATE.md')).splitlines()
    chain = [l for l in S_[S_.index('## The current chain'):] if l.startswith('| ')]
    chain = [cells(l)[0] for l in chain[:next((i for i, l in enumerate(chain) if l.startswith('| ---')), len(chain))] if not l.startswith('| Step')]
    ids = {r['id'] for r in X['results']} | {p['id'] for p in X['premises']}
    ok('ledger: each row of the chain in STATE.md is there, as a result or as the premise that it names', len(chain) == len(N['chain']) >= 10 and all(c.startswith(w) and l and set(l) <= ids for c, (w, l) in zip(chain, N['chain'])), '%d rows' % len(chain))
    part = [r['id'] for r in X['results'] if r['range'][0] == 'list']
    same('ledger.svg: a cut through the ball of each result that was computed for a list of cases, on its tower and in its text', read(os.path.join(ATLAS, 'plates', 'ledger.svg')).count('class="cut"'), 2 * len(part))
    logs = [[c, read(os.path.join(DEEP, 'tools', c + '.log')).rstrip().splitlines()[-1][:400]] for r in X['results'] for c, _ in r['check']]
    ok('ledger: the last line of every log of the deep pass is the one shown, and says PASS', logs == [c for r in X['results'] for c in r['check']] and all('PASS' in l and 'FAIL' not in l for _, l in logs), '%d logs' % len(logs))
    X28 = read_js('worlds.js')
    ids_, asks_, laws_ = {'%d-%d' % (w[0], w[1]) for w in X28['worlds']}, {a['id'] for a in X28['asks']}, {l['id'] for l in X28['laws']}
    link = lambda h: dict(x.split('=') for x in h.split('&'))
    to = [link(r['world'][0]) for r in X['results'] if r['world']]
    ok('ledger: each link to a small world names a world, a law and a question that exist', len(to) >= 6 and all(l['w'] in ids_ and l.get('ask', 'one') in asks_ and l.get('law', 'once') in laws_ for l in to), '%d links' % len(to))
    num = {'%d-%d' % (w[0], w[1]): i + 1 for i, w in enumerate(X28['worlds'])}
    again = {r['id']: [int(k) for k in re.findall(r'\b(\d+)\b', r['second'])] for r in X['results'] if r['second']}
    whole_ = [w for w in X28['worlds'] if w[2] > 0 and (lambda q, go, seen: [seen.add(a) or go.extend(b for e in q if a in e for b in e if b not in seen) for a in go] and len(seen) == w[0])([e for k, e in enumerate(itertools.combinations(range(w[0]), 2)) if w[1] >> k & 1], [0], set())]
    fix = [w[5] for w in X28['worlds']]
    same('ledger: the numbers that this atlas counted again', again, {'only': [next(a['worlds'] for a in X28['asks'] if a['id'] == 'one'), len(fix)], 'repeat': [len(whole_)], 'equal': [len(fix)], 'fixed': [sum(k == 0 for k in fix), len(fix), sum(k > 1 for k in fix), sum(k == 1 for k in fix), sum(k == 1 for k in fix)]})
    ok('ledger: the numbers of worlds that these links name are right', all(int(m) == num[l['w']] for r, l in ((r, link(r['world'][0])) for r in X['results'] if r['world']) for m in re.findall(r'World (\d+)', r['world'][1])))
    ok('ledger: the role of a result is countermodel for the one that says what is not forced, and derived for the others', [r['id'] for r in X['results'] if r['role'] != 'derived'] == ['static'] and X['results'][0]['role'] == 'countermodel')
    t = read(os.path.join(ATLAS, 'plates', 'ledger.svg'))
    want = sorted('%s/%s' % (r['id'], i) for r in X['results'] for i in r['needs'])
    same('ledger.svg: cages in the towers, cages in the grid, results, stones, entries below, and how many results each premise carries', [sorted(re.findall(r'data-cage="([^"]+)"', t)), sorted(re.findall(r'data-cell="([^"]+)"', t)), re.findall(r'data-result="(\w+)"', t), len(re.findall(r'data-stone=', t)), re.findall(r'data-entry="(\w+)"', t), re.findall(r'data-carries="([^"]+)"', t)], [want, want, [r['id'] for r in X['results']], len(X['stones']), [r['id'] for r in X['results']], ['%s/%d' % (p['id'], sum(p['id'] in r['needs'] for r in X['results'])) for p in X['premises'] if p['state'] == 'used']])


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
        skip('every named commit stands in the file and the line that the table gives', 'set ATLAS_LANES_GIT to a clone that holds the lanes\' branches')
        skip('every start and every merge is a parent in git', 'the same')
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
    # the signs of the three lifts are a choice. All eight once more: the faces by the matrices, and the fewest crossings by a search through all 2^14 sets of odd faces
    V3 = [U[k] for k in c['chainOf']]
    def round_(f, l):
        P = one
        for i in range(len(f['ring'])):
            a = f['pair'][i % 2]
            P = mul(P, [[l[a] * v for v in r] for r in V3[a]])
        return 1 if P == [[abs(P[0][0]) * v for v in r] for r in one] else -1 if P == [[-abs(P[0][0]) * v for v in r] for r in one] else 0
    same('cover: for each choice of the signs of the lifts, the faces that cost -1', [q['minus'] for q in c['signs']], [[i for i, f in enumerate(c['faces']) if round_(f, q['lifts']) == -1] for q in c['signs']])
    same('cover: the eight choices, each once', sorted(map(tuple, (q['lifts'] for q in c['signs']))), sorted(itertools.product((-1, 1), repeat=3)))
    square = [i for i, f in enumerate(c['faces']) if len(f['ring']) == 4]
    ok('cover: no choice of signs takes the minus from a face with four sides, and some choice takes it from all eight with six sides', len(square) == 6 and all(set(square) <= set(q['minus']) for q in c['signs']) and any(q['minus'] == square for q in c['signs']), [len(q['minus']) for q in c['signs']])
    rim = [{frozenset((a, b)) for a, b in zip(f['ring'], f['ring'][1:] + f['ring'][:1])} for f in c['faces']]
    hit = [sum(1 << i for i, r in enumerate(rim) if frozenset(e[:2]) in r) for e in c['edges']]
    dist, todo = {0: 0}, [0]
    for x in todo:
        for h in hit:
            if x ^ h not in dist:
                dist[x ^ h] = dist[x] + 1
                todo.append(x ^ h)
    same('cover: the fewest crossings for each choice, by a search', [q['least'] for q in c['signs']], [dist[sum(1 << i for i in q['minus'])] for q in c['signs']])
    out_ = {c['vert'][x]: x for x in range(len(c['vert'])) if c['shell'][x] == 0 and c['side'][x] == 1}
    def crossed(q):
        o = {v: c['twin'][x] if q['turn'][v] else x for v, x in out_.items()}
        return sum((c['twin'][c['next'][o[a]][c['chainOf'][k]]] if q['lifts'][k] < 0 else c['next'][o[a]][c['chainOf'][k]]) != o[b] for a, b, k in c['edges'])
    same('cover: the way to hold the bars that has so few crossings', [crossed(q) for q in c['signs']], [q['least'] for q in c['signs']])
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
    def lap_(q, p, r):
        """two contacts in turn, with the signs p and r in front of their lifts, until every mark is home"""
        (a, b), (d, e) = q['pair']
        u, v = plus((p, g[a - 1]), (p, g[b - 1])), plus((r * (q['shared'] or 1), g[d - 1]), (r, g[e - 1]))
        P, n = one, 0
        while True:
            P, n = mul(P, (u, v)[n % 2]), n + 1
            if all(P[y][x] == (P[0][0] if x == y else 0) for y in range(8) for x in range(8)):
                return n, 1 if P[0][0] > 0 else -1
    T = X['band']['bands']
    same('half twist: contacts of one lap, and its sign, by the matrices', [[q['n'], q['lap']] for q in T], [list(lap_(q, 1, 1)) for q in T])
    same('half twist: the sign of a lap for all four choices of the signs of the two lifts', [q['flip'] for q in T], [[[lap_(q, p, r)[1] for r in (1, -1)] for p in (1, -1)] for q in T])
    ok('half twist: a sign of a lift makes each of the first two strips the other one, and never changes the third', [q['flip'] for q in T] == [[[-1, 1], [1, -1]], [[1, -1], [-1, 1]], [[-1, -1], [-1, -1]]] and [len({m for p in q['pair'] for m in p}) for q in T] == [3, 3, 4], 'two contacts on three marks, and two on four')
    chart_checks(X['charts'], log, g, mul, one, minus, red, plus)
    lap_checks(X['lap'])
    apart_checks(X['apart'], log, g, mul, one, minus)
    k = X['ring']['check']
    ok('ring: the start condition holds on all 680 starts and no even ring has opposite orders (R35-31)', k == dict(starts=680, fit=336, failures=0, even_rings_with_opposite_orders=0) and k['starts'] == sum(2 ** n for n in (3, 5, 7, 9)), k)
    nodes = {n['id'] for n in read_js('claims.js')['nodes']}
    ok('every claim and record that an exhibit cites exists', all(i in nodes for n in A['notes'].values() for i in n['claims'] + n['limits'] + [q for q, _ in n['conditions'] if q]) and all(i in read_js('claims.js')['records'] for n in A['notes'].values() for i in n['cites']))
    same('claims: the solid objects that the panel of a claim leads to, and what the exhibits say they show, stand on and are limited by', sorted((n['id'], i, how) for n in read_js('claims.js')['nodes'] for i, _, how in n['solid']), sorted((c, i, how) for i, n in A['notes'].items() for how, l in (('shows', n['claims']), ('limited', n['limits']), ('stands', [q for q, _ in n['conditions'] if q])) for c in l))
    ok('every exhibit names its conditions, what is free in it, and says that the recomputation raises no role', all(n['conditions'] and n['free'] and n['recomputed'] for n in A['notes'].values()) and 'It does not raise the evidence role of any claim' in read(os.path.join(ATLAS, 'assets', 'algebra.js')))
    tone = {k: v[0] for k, v in A['materials'].items()}
    ok('materials: pure greys, and the one colour of a supplied premise', all(len(set(v)) == 1 for k, v in tone.items() if k != 'supplied') and palette.hexof(palette.oklab(tone['supplied'])) == palette.colours('light')['supplied'])
    say()
    say('4d. CAD files and pictures of the exhibits')
    import hashlib
    import twins
    TW = read_js('twins.js')
    both = {**X, 'families': read_js('worlds.js')['solid'], 'verdict': read_js('verdict.js')['solid'], 'insulator': read_js('papers.js')['solid'], **{s['id']: s for s in (twins.solid(TW, o) for o in TW['pairs'])}}
    spec = {i: hashlib.sha256(json.dumps(x['groups'], sort_keys=True).encode()).hexdigest() for i, x in both.items()}
    M = {r['id']: r for r in jload(os.path.join(ATLAS, 'models', 'index.json'))}
    ok('the CAD files were made from the present geometry', {i: r['spec'] for i, r in M.items()} == spec)
    pieces = dict(cover=1 + 14, cross=17 + 2 * 9, turns=8, band=3 + 3, ring=1, charts=153 + 4, lap=1 + 1 + 4 + 1, apart=1 + 24, families=5, verdict=3 + 1 + 2 * 8 + 1, insulator=1, **{'twin-o1': 7, 'twin-o2': 10, 'twin-o3': 6, 'twin-o4': 22})     # the lap: the free chart, the tetrahedron with the ring, four beads in the faces, the middle with its coin. apart: the cube in the cube, and 24 coins. verdict: the parts O1, O4, and O2 with O3, for a rod goes up between them; the open frame; eight corners of each of two premises; and one dash
    for i, x in both.items():
        n, r = sum(len(q['data']) for q in x['groups']), M[i]
        letters = sum(len(q['data']) for q in x['groups'] if q['kind'] == 'text')      # STEP holds the plates without the letters
        b = open(os.path.join(ATLAS, 'models', i + '.glb'), 'rb').read()
        J = json.loads(b[20:20 + struct.unpack('<I', b[12:16])[0]])
        parts = [q for q in J['nodes'] if 'mesh' in q]
        st = os.path.join(ATLAS, 'models', i + '.stl')
        tri = struct.unpack('<I', open(st, 'rb').read(84)[80:])[0]
        sp = open(os.path.join(ATLAS, 'models', i + '.step'), encoding='latin-1').read()
        ok('%s: parts in the geometry, in the GLB and in the STEP assembly' % i, b[:4] == b'glTF' and len(parts) == n == r['parts'] and n - letters == r['step']['parts'] == len(re.findall(r'NEXT_ASSEMBLY_USAGE_OCCURRENCE', sp)) and all(q['extras']['meaning'] for q in parts), n)
        u = open(os.path.join(ATLAS, 'models', i + '.usdz'), 'rb').read()          # a zip file without compression that holds one file, which begins at a multiple of 64
        z = zipfile.ZipFile(io.BytesIO(u)).infolist()
        at, faces = z[0].header_offset + 30 + sum(struct.unpack('<HH', u[z[0].header_offset + 26:z[0].header_offset + 30])), [J['accessors'][J['meshes'][q['mesh']]['primitives'][0]['indices']]['count'] // 3 for q in parts]
        ok('%s: the USDZ file was made from this GLB, and has its parts and triangles' % i, len(z) == 1 and z[0].filename == i + '.usdc' and not z[0].compress_type and at % 64 == 0 and u[at:at + 8] == b'PXR-USDC' and zipfile.ZipFile(io.BytesIO(u)).testzip() is None and (r['usdz']['meshes'], r['usdz']['triangles'], r['usdz']['bytes'], r['usdz']['glb']) == (n, sum(faces), len(u), hashlib.sha256(b).hexdigest()), '%d parts, %d triangles, %d kB' % (n, sum(faces), len(u) // 1024))
        ok('%s: exact solids valid, mesh closed, in the expected number of pieces' % i, r['step']['valid'] and r['stl']['closed'] and r['stl']['pieces'] == pieces[i] and tri == r['stl']['triangles'] and os.path.getsize(st) == 84 + 50 * tri and r['mesh_vs_exact'] < .07, '%d pieces, %d triangles, volume within %.1f%% of exact' % (r['stl']['pieces'], tri, 100 * r['mesh_vs_exact']))
    # the twin boxes: the same from the front, word for word, and the words of the page; on the back the one fact in which the two differ
    bad, rows = [], 0
    for o, pair in TW['pairs'].items():
        G = both['twin-' + o.lower()]['groups']
        front = [sorted((g['name'].split(': ', 1)[1], g['mat'], [round(d[0] + s * (TW['box'][0] / 2 + 13), 3), *d[1:]], t) for g in G if g['name'].startswith(side) and g['name'].endswith(('words on the face', 'the face: what can be read there')) for d, t in zip(g['data'], g['tags'])) for side, s in (('left', 1), ('right', -1))]
        lines = [t for g in G if g['name'] == 'left box: words on the face' for t in g['tags']]
        want = [pair['face']['title'], *(t for t in twins.HEADS.get(o, ()) if t), *(t for r in pair['face']['rows'] for t in r if t), pair['face']['foot']]
        back = [t for side in ('left', 'right') for g in G if g['name'] == side + ' box: words on the back' for t in g['tags']]
        rows += len(lines)
        if front[0] != front[1] or lines != want or back != [w[0] for w in TW['notes'][o]['worlds']] or back[0] == back[1]:
            bad.append(o)
    ok('twin boxes as solid objects: both fronts are the same, word for word, with the words of the page, and the backs name the fact that differs', not bad, bad or '%d lines on four fronts' % rows)
    js = read(os.path.join(ATLAS, 'assets', 'twins2d.js'))
    there = lambda name: re.search(r'%s = \{(.*?)\}\);' % name, js)[1]
    ok('twin boxes as solid objects: the words stand in the columns of the page', {k: [(int(a), b) for a, b in re.findall(r"\[(-?\d+), '(\w+)'\]", v)] for k, v in re.findall(r'(O\d): \[(\[.*?\])\]', there('TWIN_COLS'))} == twins.COLS and {k: re.findall(r"'([^']*)'", v) for k, v in re.findall(r'(O\d): \[(.*?)\]', there('TWIN_HEADS'))} == twins.HEADS, len(twins.COLS))
    ren = jload(os.path.join(ATLAS, 'stills', 'renders.json'))
    eye = ren.pop('verdict-at', {})
    ok('the path-traced pictures show the present geometry', ren == {n + '-' + t: {i: h for i, h in spec.items() if (i in X if n == 'algebra' else i == n)} for n in ('algebra', 'families', 'insulator', 'verdict', *('twin-' + o.lower() for o in TW['pairs'])) for t in ('light', 'dark')})
    same('the page knows where the camera of the picture of the verdict saw each claim', read_js('meta.js')['eye'], eye)
    t = read(os.path.join(ATLAS, 'plates', 'algebra.svg')) + read(os.path.join(ATLAS, 'plates', 'algebra-2.svg'))
    m = re.search(r'data-squares="(\d+)" data-white="(\d+)"', t)
    same('algebra.svg: the flat map of the charts in which every two contacts share a mark, all and white', [int(v) for v in m.groups()], [X['charts']['steps'][3], X['charts']['steps'][4]])
    same('algebra.svg: the five ways to hold the two acts of the real lap, and the fifteen operators', [[int(v) for v in re.findall(r'data-hold="(\d+)"', t)], int(re.search(r'data-grid="(\d+)"', t).group(1))], [[h['m'] for h in X['lap']['held']], len(X['lap']['points'])])
    same('algebra-2.svg: the squares between an order and its reverse', int(re.search(r'data-steps="(\d+)"', t).group(1)), 3)
    same('algebra.svg and algebra-2.svg: parts drawn of each object', {m.group(1): int(m.group(2)) for m in re.finditer(r'data-object="(\w+)" data-parts="(\d+)"', t)}, {i: sum(len(q['data']) for q in x['groups']) for i, x in X.items()})


def sign_chart(i):
    """the sign chart of block i, from the text of the contract alone: {contact: (sign, sign)}. Own code, apart from tools/algebra.py and the page"""
    ch = {}
    for c, (a, b) in zip((i // 625 - 12, i // 25 % 25 - 12, i % 25 - 12), ((12, 34), (13, 24), (14, 23))):
        s = [(1, 1), (1, -1), (-1, -1), (-1, 1)]                               # the order of the four pairs of signs on an axis
        n = abs(c)
        if 1 <= n <= 4:
            ch[a if c < 0 else b] = s[n - 1]
        elif n:
            near, far = s[n - 5] if n < 9 else s[12 - n], 0 if n < 9 else 1     # further out both contacts are there
            ch.update({a: s[3 - far], b: near} if c < 0 else {a: s[far], b: s[3 - s.index(near)]})
    return ch


def hides_sign(ch):
    """the rule of the source (M-78): two contacts without a common mark, or equal signs at a common mark"""
    for e, f in itertools.combinations(ch, 2):
        common = set(str(e)) & set(str(f))
        if not common or any(ch[e][str(e).index(v)] == ch[f][str(f).index(v)] for v in common):
            return True
    return False


def chart_checks(c, log, g, mul, one, minus, red, plus):
    """all 15,625 sign charts again: the counts against the log of the deep pass, the rule on every chart, and some whole groups with integer matrices"""
    m = re.search(r'charts checked: all (\d+).*?kernel \{\+-1\} in (\d+), trivial in (\d+)', log)
    t = re.search(r'summed over charts: (\d+) .*?summed: (\d+)', log)
    size = {chr(97 + i): (L, G) for i, (L, G, _) in enumerate(c['sizes'])}
    L, G = [size[x][0] for x in c['cells']], [size[x][1] for x in c['cells']]
    hidden = [a > b for a, b in zip(L, G)]
    same('sign charts: all, those that hide a sign, those that do not, and the log of coherent_contact_check.py', [len(c['cells']), sum(hidden), hidden.count(False)], [int(v) for v in m.groups()])
    same('sign charts: both totals of the source, and the log', [sum(L), sum(G)], [int(v) for v in t.groups()])
    every = [sign_chart(i) for i in range(5 ** 6)]
    ok('sign charts: 15,625 places, 15,625 different charts, and one step along an axis is one change', len({tuple(sorted(q.items())) for q in every}) == 5 ** 6 and all(sum(a.get(e) is None or b.get(e) is None or sum(x != y for x, y in zip(a[e], b[e])) for e in set(a) | set(b) if a.get(e) != b.get(e)) == 1
       for i, a in enumerate(every) for j in (i + 625, i + 25, i + 1) if (j < 5 ** 6 if j == i + 625 else j // 625 == i // 625 if j == i + 25 else j // 25 == i // 25) for b in [every[j]]))
    same('sign charts: places where the rule of the source gives another answer than the groups', sum(hides_sign(q) != h for q, h in zip(every, hidden)), 0)
    step = [sum(all(abs(v) < 5 for v in (i // 625 - 12, i // 25 % 25 - 12, i % 25 - 12)[:k]) for i in range(5 ** 6)) for k in range(4)]
    same('sign charts: what is left after each step', c['steps'], step + [hidden.count(False)])
    clear = [q for q, h in zip(every, hidden) if not h]
    shape = lambda q: (len(q), len({v for e in q for v in str(e)}))
    same('sign charts: 153 is 1 + 24 + 96 + 32', [sum(shape(q) == s for q in clear) for s in ((0, 0), (1, 2), (2, 3), (3, 3))], [1, 24, 96, 32])
    ok('sign charts: 1 + 4 n(n-1)/2 + 32 n(n-1)(n-2)/6 for 2 to 7 marks, as found by search', [r[2] for r in c['any']] == [1 + 2 * n * (n - 1) + 16 * n * (n - 1) * (n - 2) // 3 for n in range(2, 8)] and [r[1] for r in c['any']] == [5 ** (n * (n - 1) // 2) for n in range(2, 8)])
    same('sign charts: the table by kinds adds up', [sum(k[x] for k in c['kinds']) for x in ('graphs', 'charts', 'clear')], [64, 5 ** 6, hidden.count(False)])
    good, tried = 0, []
    for x in sorted(size):                                                     # one chart of each size, with 8 x 8 integer matrices
        i = c['cells'].rindex(x)
        U = [plus((s[0], g[int(str(e)[0]) - 1]), (s[1], g[int(str(e)[1]) - 1])) for e, s in every[i].items()]
        el, todo = {json.dumps((0, one))}, [(0, one)]
        for k, M in todo:
            for u in U:
                y = red(k + 1, mul(M, u))
                if json.dumps(y) not in el:
                    el.add(json.dumps(y))
                    todo.append(y)
        good += len(el) == size[x][0] and (json.dumps((0, minus(one))) in el) == hidden[i]
        tried.append(len(el))
    same('sign charts: one whole group of each size again with matrices, and whether it holds -1', good, len(size))


def apart_checks(E, log, g, mul, one, minus):
    """contacts that share no mark, again with other means: signs counted from the order alone, two contacts as integer matrices, and the spectrum behind the least number of crossings"""
    U = [[[a + b for a, b in zip(r, t)] for r, t in zip(g[0], g[1])], [[a - b for a, b in zip(r, t)] for r, t in zip(g[2], g[3])]]             # contacts 12 and 34 on four marks, times the root of 2
    ok('no shared mark: two such contacts square to one and anticommute, as integer matrices', all(mul(u, u) == [[2 * v for v in r] for r in one] for u in U) and mul(U[0], U[1]) == minus(mul(U[1], U[0])))
    turn = lambda w: sum(a > b for a, b in itertools.combinations(w, 2)) % 2                                                                  # the parity of an order
    def sign(s, i):                                                                                                                          # the set s in rising order, then contact i
        return -1 if turn([j for j in range(4) if s >> j & 1] + [i]) else 1
    seen = {}
    for k in range(1, 5):
        Q = E['squares'][k - 1]
        ring = {(q['ring'][0], *q['pair']) for q in Q}
        good = all(q['ring'] == [s, s | 1 << i - 1, s | 1 << i - 1 | 1 << j - 1, s | 1 << j - 1] and q['sign'] == sign(s, i - 1) * sign(s | 1 << i - 1, j - 1) * sign(s, j - 1) * sign(s | 1 << j - 1, i - 1) == -1 for q in Q for s, (i, j) in [(q['ring'][0], q['pair'])])
        seen[k] = (len(Q), len(ring), good)
    same('no shared mark: squares of the cube for 1 to 4 contacts, each once, each at -1', seen, {k: (k * (k - 1) * 2 ** k // 8,) * 2 + (True,) for k in range(1, 5)})
    least = []
    for k in range(1, 5):
        M = [[sign(min(a, b), (a ^ b).bit_length() - 1) if bin(a ^ b).count('1') == 1 else 0 for b in range(1 << k)] for a in range(1 << k)]
        assert mul(M, M) == [[k * (a == b) for b in range(1 << k)] for a in range(1 << k)]                                                   # the signed steps, squared, are k times one. So no choice beats k - root of k
        x = [-1 if v in E['turned'][k - 1] else 1 for v in range(1 << k)]
        cross = sum(M[a][b] * x[a] * x[b] < 0 for a in range(1 << k) for b in range(a))
        floor = math.ceil(2 ** (k - 2) * (k - math.sqrt(k)) - 1e-9)
        least.append((cross, floor, E['least'][k - 1], E['bound'][k - 1]))
    same('no shared mark: fewest crossings. The bars of the page reach them, and the spectrum allows no fewer', least, [(0, 0, 0, 0), (1, 1, 1, 1), (3, 3, 3, 3), (8, 8, 8, 8)])
    ok('no shared mark: 24 and 60 for five and six contacts, from the squares', E['bound'][4:] == [24, 60] and all(b >= 2 ** (k - 2) * (k - math.sqrt(k)) for k, b in enumerate(E['bound'], 1)), E['bound'])
    same('no shared mark: signed and literal acts, and the least size of matrices', [E['size'], E['dim']], [[[2 ** (k + 1), 2 ** k] for k in range(1, 7)], [1, 2, 2, 4, 4, 8]])
    ok('no shared mark: the log of the deep pass has the same law', re.search(r'graded concurrency law for k disjoint pairs:\s+u\^x u\^y = \(-1\)\^\(sum_\{i>j\} x_i y_j\) u\^\(x\+y\).*failures 0', log))


def lap_checks(L):
    """the real lap again with other means: products of four generators as bit masks with a power of i, no matrices. Then the places, and the words of the source"""
    P, unit = [3, 35, 4, 68], [1, 1j, -1, -1j]
    of = {}
    for m in range(1, 16):
        g = 0
        for i in range(4):
            g ^= P[i] * (m >> i & 1)
        of[g] = m
    fit = lambda m: int(bin(m).count('1') in (2, 3))                          # a product of two or of three generators takes a factor i, so that its square is one
    power = lambda a, b: (2 * sum(bin(a >> i + 1).count('1') for i in range(4) if b >> i & 1) + fit(a) + fit(b) - fit(a ^ b)) % 4

    def prod(A, B):
        out = {}
        for a, x in A.items():
            for b, y in B.items():
                out[a ^ b] = out.get(a ^ b, 0) + x * y * unit[power(a, b)]
        return {m: v for m, v in out.items() if v}
    other = lambda x, y: power(of[x], of[y]) != power(of[y], of[x])
    hit = lambda a, x: x ^ a if other(a, x) else x
    name = {m: g for g, m in of.items()} | {0: 0}
    pts = {p['v']: p for p in L['points']}
    same('the real lap: fifteen meanings, each the sum of its parents, and who is other to whom', {v: (sorted(p['sum']), sorted(p['other'])) for v, p in pts.items()}, {g: (sorted(P[i] for i in range(4) if m >> i & 1), sorted(y for y in of if other(g, y))) for g, m in of.items()})
    form = lambda x, y: sum(bin(L['table'][i] & y).count('1') * (x >> i & 1) for i in range(8)) % 2 == 1
    ok('the real lap: the table of the roster gives the same comparisons', all(form(x, y) == other(x, y) for x in of for y in of))
    way = [7]
    for a in (32, 64, 32, 64):
        way.append(hit(a, way[-1]))
    ok('the real lap: 32, 64, 32, 64 lead 7 to 39, 103, 71 and home; the four add up to zero; neighbours are other, opposite ones silent', way == [7, 39, 103, 71, 7] == L['round'] + [7] and 7 ^ 39 ^ 103 ^ 71 == 0 and all(other(way[i], way[i + 1]) for i in range(4)) and not other(7, 103) and not other(39, 71) and not other(32, 64))
    got, mirror = [], 0
    for h in L['held']:
        left = set()
        for s in itertools.product((1, -1), repeat=4):
            U, V = {of[p]: e for p, e in zip(h['u'], s)}, {of[p]: e for p, e in zip(h['v'], s[2:])}
            VU = prod(V, U)
            W = prod(VU, VU)
            turned = prod(prod(V, {m: -e for m, e in U.items()}), VU)
            (m, e), = W.items()
            assert abs(e) == 4 and turned == {m: -e}
            left.add((name[m], e / 4))
            mirror += sum(list(prod(prod(A, {of[x]: 1}), A)) != [of[hit(a, x)]] for a, A in ((32, U), (64, V)) for x in of)
        word, = {w for w, _ in left}
        got.append([[int(other(a, b)) for a in h['u'] for b in h['v']], word, int(next(iter(left))[1].real) if word == 0 and len(left) == 1 else 0])
    same('the real lap: what it leaves in each of the five cases, for all 16 choices of the signs', [[h['cross'], h['word'], h['sign']] for h in L['held']], got)
    same('the real lap: the cases are -1, a word, a word, +1, -1', [(w, s) for _, w, s in got], [(0, -1), (32, 0), (96, 0), (0, 1), (0, -1)])
    same('the real lap: meanings that an act takes elsewhere when other parents hold it', mirror, 0)
    words = lambda i: prod(prod({of[64]: 1}, {of[32]: i}), prod({of[64]: 1}, {of[32]: i}))
    same('the real lap: kept as words, with equal and with opposite squares', [words(1), words(1j)], [{0: 1}, {0: -1}])
    at = lambda v: pts[v]['at']
    gap = lambda a, b: math.dist(a, b)
    ok('the real lap: each meaning stands in the middle of its parents, and the parents at the corners of a regular tetrahedron', all(gap(at(v), [sum(at(q)[i] for q in p['sum']) / len(p['sum']) for i in range(3)]) < 2e-3 for v, p in pts.items()) and len({round(gap(at(a), at(b)), 2) for a, b in itertools.combinations(P, 2)}) == 1)
    flat = lambda a, b, c: gap([0, 0, 0], [(b[i] - a[i]) * (c[j] - a[j]) - (b[j] - a[j]) * (c[i] - a[i]) for i, j in ((1, 2), (2, 0), (0, 1))]) < .2
    line = [t for t in itertools.combinations(pts, 3) if flat(*map(at, t))]
    ok('the real lap: three beads on a straight line add up to zero', len(line) == L['lines'][0] == 25 and all(a ^ b ^ c == 0 for a, b, c in line) and L['lines'][1] == 35, '%d lines drawn straight, of 35' % len(line))
    c = L['centre']
    ok('the real lap: the act is the mirror image in space, for all fifteen and both acts', all(gap([p - 2 * sum((q - r) * m for q, r, m in zip(at(x), c, n)) * k / sum(m * m for m in n) for p, k in zip(at(x), n)], at(hit(a, x))) < 3e-3 for a, n in ((32, L['mirror']['32']), (64, L['mirror']['64'])) for x in pts))
    free = next(g['data'] for g in L['groups'] if g['name'] == 'a mark of the free chart')
    ok('the real lap is a flat square and the free chart a regular tetrahedron', len({round(gap(a, b), 2) for a, b in itertools.combinations(free, 2)}) == 1 and len({round(gap(at(way[i]), at(way[i + 1])), 2) for i in range(4)}) == 1 and abs(gap(at(7), at(103)) - gap(at(39), at(71))) < .01 and flat(at(7), at(103), L['centre']) and flat(at(39), at(71), L['centre']))
    rec = {r['id']: re.sub(r'[*`]', '', r['claim']).replace('\u2019', "'") for _, p in readers() for r in jsonl(p) if r['id'] in ('R26-15', 'R36-29', 'R21-07', 'R23-12')}
    page = read(os.path.join(ATLAS, 'assets', 'algebra.js')).replace('\\u2019', "'") + read(os.path.join(ATLAS, 'assets', 'algebra2d.js')).replace('\\u2019', "'")
    ok('the real lap: the words of record R36-29 on the page and on the plate are in the record', all(q in rec['R36-29'] and page.count(q) >= 2 for q in ("Kept as words, with equal squares, Origin's lap is hidden from the sign too.", 'If the two squares differ, the lap of four shows')) and 'no sign if they are kept as words, and minus one if they are kept as sums of parents' in rec['R26-15'])
    lg = os.environ.get('ATLAS_LANES_GIT')
    if lg:
        show = lambda s: subprocess.run(['git', '-C', lg, 'show', s], capture_output=True, text=True).stdout.splitlines()
        src = show(L['held_at'])
        same('the real lap: the five ways to hold the acts, as the source has them, line by line', [src[h['line'] - 1] for h in L['held']], ['| %d,%d | %d,%d | %s | %s |' % (*h['u'], *h['v'], ''.join(map(str, h['cross'])), h['says']) for h in L['held']])
        ok('the real lap: the table of the roster stands in the file that record R23-12 names', any('B_8=(%s)' % ','.join(map(str, L['table'])) in l for l in show('c81cebcb7cc2a973c47df31e82aa25c7dcf1ac4c:new/correspondences/10/Contacts.md')))
    else:
        skip('the five ways to hold the acts of the real lap, in the words of the source', 'set ATLAS_LANES_GIT to a clone that holds the lanes\' branches')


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
    tour_check(P.pop('tour'))
    G = P.pop('places')
    ok('records: a place that a record card names really shows that record', len(G) >= 18 and all(g[2] and not g[3] for g in G), [g for g in G if not g[2] or g[3]] or '%d links followed, in %d views' % (len(G), len({g[1].split('.')[0] for g in G})))
    for v, p in P.items():
        ok('%s: no error, no warning, no network request' % p['page'], not p['log'], '; '.join(p['log'])[:400] or 'ready in %.1f s with software rendering' % (p['ms'] / 1000))
        q = p['phone']
        ok('%s on a phone: no wider than the screen, no name of a button is cut, the current tab is in sight, and a 3D picture is at least 320 points high' % p['page'], q['wide'] <= 0 and not q['cut'] and q['tab'] and all(h >= 320 for h in q['stage']), q)
        hid = {k: v for k, v in p['names'].items() if v['under'] or v['cut'] or not v['all']}
        ok('%s: in every 3D view no name lies under the hint, and the edge cuts none' % p['page'], not hid, hid or '%d views, %d names' % (len(p['names']), sum(v['all'] for v in p['names'].values())))
        ok('%s: no word for a tone stands there with its braces' % p['page'], not p['raw'], p['raw'])
        ok('%s: nothing wider than the window, every control named' % p['page'], p['overflow'] <= 0 and p['unnamed'] == 0, 'overflow %d, unnamed %d' % (p['overflow'], p['unnamed']))
    c = P['home']['counts']
    same('home: obligations shown', c['obligations'], len(dag['obligations']))
    same('home: records counted', c['records'], sum(len(jsonl(p)) for _, p in readers()))
    same('home: every view card has both of its pictures', c['images'], 2 * c['views'])
    same('home: the picture of the first screen, light and dark', c['hero'], 2)
    say_, t = {4: 'Four', 5: 'Five', 8: 'Eight', 9: 'Nine', 40: 'Forty', 41: 'Forty-one'}, read(os.path.join(ATLAS, 'assets', 'atlas.js'))
    k = {'pairs of worlds': len(dag['obligations']), 'objects, exact': len(read_js('algebra.js')['exhibits']), 'trials, each with its record': len(read_js('join.js')['cases']), 'orders in exact whole numbers': 5}
    ok('home: the counts in words on the cards are the counts of the data', all(re.search(r"count: '%s %s" % (say_.get(n, n), w), t) for w, n in k.items()), k)
    same('home: a link to every print sheet, and to nothing else', sorted(c['sheets']), sorted('plates/' + f for f in os.listdir(os.path.join(ATLAS, 'plates')) if f.endswith(('.pdf', '.svg'))))
    for v, p in P.items():
        for h in p.get('hues', []):
            ok('%s, %s: every coloured pixel has the hue of a role (%s)' % (p['page'], h['theme'], h['state'].replace('atlasView.', '').replace(',true', '')), h['bad'] <= max(40, next((x for x in jload(os.path.join(HERE, 'views.json')) if x['page'] == p['page']), {}).get('edges', .004) * h['colour']), '%d coloured pixels, %d of another hue %s' % (h['colour'], h['bad'], h['odd'][:2] if h['bad'] else ''))
    e = P['claims']['probe']
    ok('claims: nothing invented. Shuffled rows give the same picture', all(e['shuffled']) and len(e['shuffled']) == 3)
    ok('claims: nothing hidden. Every single change of a fact changes exactly its own mark', not e['changed']['miss'] and e['changed']['tried'] > 200, e['changed']['miss'][:3] or '%d changes tried' % e['changed']['tried'])
    ok('claims: all 18 glyphs of role and recheck differ by shape alone, in one ink', e['glyphs'][0] > .1, 'least difference %.0f%% of the ink (%s, %s)' % (100 * e['glyphs'][0], *e['glyphs'][1:]))
    ok('claims: the five kinds of relation differ by shape alone', e['ties'][0] > .2, 'least difference %.0f%% of the ink (%s, %s)' % (100 * e['ties'][0], *e['ties'][1:]))
    algebra_page(P['algebra'])
    lanes_page(P['lanes'])
    join_page(P['join'])
    ledger_page(P['ledger'])
    worlds_page(P['worlds'])
    twins_page(P['twins'])
    shares_page(P['shares'])
    results_page(P['results'])
    results_page(P['gaussian'], 'gaussian')
    papers_page(P['papers'])
    islands_page(P['islands'])
    corrections_page(P['corrections'])
    home_page(P['home'])
    stills_check()
    g = read_js('lanes.js')['agree']
    same('claims: the panel of a claim leads to its solid objects', e['solid'], [[n['id'], [i for i, _, _ in n['solid']]] for n in read_js('claims.js')['nodes'] if n['solid']])
    same('claims: each line of the kind "agrees" says whether its two sides are independent', [(a, b, t.startswith('Not independent')) for a, b, t in e['agree']], [(a['source'], a['target'], a['verdict'] != 'none') for a in g])
    c = P['claims']['probe']['counts']
    for k, w in (('nodes2d', 'nodes'), ('nodes3d', 'nodes'), ('rows', 'nodes'), ('edges2d', 'edges'), ('edges3d', 'edges')):
        same('claims: %s drawn' % {'nodes2d': 'claims on the plate', 'nodes3d': 'claims in 3D', 'rows': 'rows in the table twin', 'edges2d': 'relations on the plate', 'edges3d': 'relations in 3D'}[k], c[k], len(dag[w]))
    rv = [n['id'] for n in read_js('claims.js')['nodes'] if n['changes']]
    same('claims: revision triangles on the plate', c['revisions2d'], len(rv))
    same('claims: revision triangles in 3D (the two beams show theirs on the plate)', c['revisions3d'], len([i for i in rv if i not in ('Q', 'Q-join')]))
    same('claims: role glyphs in 3D (the two beams carry their own)', c['glyphs3d'], len(dag['nodes']) - 2)
    v, rounds_, cards_ = P['claims']['probe']['names'], len({n['round'] for n in read_js('claims.js')['nodes'] if n['id'] not in ('Q', 'Q-join')}), len(dag['nodes']) - 2
    same('claims in 3D: the names that each direction shows', {d: {k: n for k, n in x['count'].items() if k != 'level'} for d, x in v.items() if d != 'near'},
         {'angle': dict(round=rounds_, answer=1, beam=5), 'front': dict(answer=1, beam=5), 'side': dict(round=rounds_, answer=1, beam=5), 'top': dict(round=rounds_, roof=4)})
    ok('claims in 3D: from every direction no name is under 11.9 pixels, no two touch, and all stand inside the picture', all(x['least'] >= 11.9 and not x['touch'] and not x['outside'] for d, x in v.items() if d != 'near'), {d: (round(x['least'], 1), x['touch'][:3], x['outside'][:3]) for d, x in v.items() if d != 'near'})
    ok('claims in 3D: from far away the glyphs speak and no card shows words; from near every card does, and no word is under 7 pixels', all(x['words'][0] == 0 for d, x in v.items() if d != 'near') and v['near']['words'][0] == cards_ and v['near']['words'][1] >= 7, {d: x['words'] for d, x in v.items()})
    st = c['stats']
    ok('claims: drawing budget', st['calls'] <= 90 and st['triangles'] <= 900000, '%d draw calls (at most 90), %d triangles (at most 900,000)' % (st['calls'], st['triangles']))
    src = {r['id']: r['claim'] for _, p in readers() for r in jsonl(p)}
    o, B = P['claims']['probe'], {n['id']: n for n in read_js('claims.js')['nodes']}
    ok('claims: no label of a card is cut', o['opens']['cut'] == [], o['opens']['cut'][:4] or '%d cards' % len(dag['nodes']))
    ok('claims: the page opens on the plate alone, no word is under 11 pixels, and a key is in sight', o['opens']['mode'] == '2d' and o['opens']['least'] >= 10.999 and o['opens']['key'] == len(read_js('encodings.js')['colour']['roles']) + 6, o['opens'])
    down, todo = set(), ['S-lift']                            # what rests on the withdrawn premise, counted here from dag.json
    while todo:
        x = todo.pop()
        new = {e['target'] for e in dag['edges'] if e['kind'] == 'rests' and e['source'] == x} - down
        down |= new
        todo += new
    down -= {'Q', 'Q-join'}
    same('claims: what falls when a premise is withdrawn', o['fell'], sorted(down))
    ok('claims: the withdrawn premise and what falls are crossed out, in grey or black and not in a role colour', o['struck'] == sorted(down | {'S-lift'}) and all(len(set(re.findall(r'\d+', c)[:3])) == 1 for c in o['ink']), o['ink'])
    q = P['claims']['probe']['quotes']
    ok('claims: the panel shows the exact quote of each record', bool(q) and all(src[i] == t for i, t in q if i), ', '.join(i for i, _ in q if i))
    bad = [h for h in P['claims']['hover'] if h['want'] != h['got']]
    ok('claims: pointing at a mark finds that mark (GPU picking in 3D, and the plate)', not bad, bad or '%d of %d' % (len(P['claims']['hover']), len(P['claims']['hover'])))
    # the gaps in the record: one break line for each claim that is no premise and under which dag.json draws nothing that it rests on
    under = lambda i: [e['source'] for e in dag['edges'] if e['kind'] == 'rests' and e['target'] == i]
    gaps = {n['id'] for n in dag['nodes'] if n['status'] != 'supplied' and not under(n['id'])}
    same('claims: a break line under each claim without support, on the plate and in 3D', [c['breaks2d'], c['breaks3d']], [len(gaps), len(gaps)])
    ok('claims: the answer to \u201cwhat falls\u201d says what it does not cover', 'This does not cover the %d claims with a break line' % len(gaps) in o['warn'] and all(B[i]['short'] in o['warn'] for i in gaps if re.search(r'\blifts?\b', B[i]['terms'])), o['warn'][-160:])
    deep = lambda i: [x for s in under(i) for x in [s] + deep(s)]
    same('claims, close-up: each claim stands on exactly what dag.json says, step by step, with its break lines', [[i, sorted(t), sorted(g)] for i, t, g, _ in o['near']['each']], [[n['id'], sorted(deep(n['id'])), sorted(x for x in [n['id']] + deep(n['id']) if x in gaps)] for n in dag['nodes'] if n['id'] != 'Q'])
    say_ = []
    for ob in ('O1', 'O2', 'O3', 'O4'):
        L = [i for i in under('Q') if B[i]['obligation'] == ob]
        k = sum(B[i]['recheck'] != 'none' for i in L)
        say_.append([ob, '%d countermodels, %s.' % (len(L), 'rechecked here' if k == len(L) else '%d of %d rechecked here' % (k, len(L)) if k else 'reported, none rechecked here'), sorted(x for i in L for x in [i] + deep(i))])
    same('claims, close-up: the verdict in four columns, with no more checking than its countermodels have', [[x[0], x[1], sorted(x[2])] for x in o['near']['cols']], say_)
    ok('claims, close-up: the panel stays closed for the verdict, and no word is under 12 pixels', not o['near']['panel'] and o['near']['least'] >= 12, [o['near']['panel'], o['near']['least']])
    for k in P['claims']['keys']:
        want = {'Enter on a claim opens its panel': 'Shares even out', 'Escape closes it': 'false', 'Slash opens search and typing finds a claim': 'stopped world', 'Enter in search opens the claim': 'stopped world'}[k['name']]
        ok('claims, keyboard: ' + k['name'], want in str(k['got']), str(k['got'])[:90])


def made_from(page, wish):
    """the same checksum as in tools/render.mjs: the page, all that it loads, and the wish in views.json"""
    f = re.split(r'[?#]', page)[0]
    loads = [x for x in re.findall(r'(?:src|href)="((?:assets|data)/[\w.-]+\.(?:js|css))"', read(os.path.join(ATLAS, f))) if x != 'data/checks.js']
    t = '\n'.join('%s %s' % (x, sha256(os.path.join(ATLAS, x))) for x in [f] + loads) + '\n' + json.dumps(wish, ensure_ascii=False, separators=(',', ':'))
    return hashlib.sha256(t.encode()).hexdigest()


def pictures_check():
    """every still and every plate is the one that the render script made, from the present page and data"""
    say()
    say('4k. Pictures: made from the present data')
    views = jload(os.path.join(HERE, 'views.json'))
    for d, want in (('stills', {'%s-%s.webp' % (s.get('name') or v['id'], t): (v['page'], s) for v in views for s in v.get('stills', []) for t in ('light', 'dark')}),
                    ('plates', {s['name'] + e: (s['page'], s) for v in views for s in v.get('plates', []) for e in (('.pdf',) if s.get('paper') else ('.svg', '.pdf'))})):
        p = os.path.join(ATLAS, d, 'made-from.json')
        M = jload(p) if os.path.exists(p) else {}
        other = [f for f in want if not os.path.exists(os.path.join(ATLAS, d, f)) or sha256(os.path.join(ATLAS, d, f)) != M.get(f, {}).get('sha256')]
        ok('%s: each file is the one that the render script wrote' % d, not other and set(M) == set(want), ', '.join(other) or '%d files' % len(want))
        if d == 'plates':                                     # a plate must carry each claim with all of its conditions
            cut = {f: len(re.findall(r'<text[^>]*>[^<]*(?:\u2026|\.\.\.)[^<]*</text>', read(os.path.join(ATLAS, d, f)))) for f in want if f.endswith('.svg')}
            own = sum(len(re.findall('\u2026|\\.\\.\\.', t)) for _, _, t in read_js('islands.js')['typical'])              # three dots that stand in a quote itself
            cut['islands.svg'] = max(0, cut['islands.svg'] - own)
            ok('plates: no text is cut', not any(cut.values()), cut)
        old = [f for f, (page, s) in want.items() if M.get(f, {}).get('from') != made_from(page, s)]
        ok('%s: none is older than its page or its data' % d, not old, ', '.join(old) or 'all made from the present files')


def results_checks():
    """RESULTS.md, its data, its tests, its references and its Lean proofs"""
    say()
    say('4h. The results page')
    import results as rs
    import lean_check as lc
    md = read(os.path.join(ATLAS, 'RESULTS.md'))
    X, doc, R = read_js('results.js'), rs.parse(md), {k: v for k, v in jload(os.path.join(HERE, 'references.json')).items() if not k.startswith('_')}
    ok('the page holds RESULTS.md as it stands', X['doc'] == doc and X['refs'] == R)
    I = {b['id']: b for b in rs.items(doc)}
    has = lambda b: {l for l, _ in b['parts']}
    first = [b for i, b in I.items() if i in ('theorem-1', 'theorem-2', 'theorem-3', 'theorem-4', 'proposition-13')]
    need = {'Added first', 'Models', 'Observed', 'Fact', 'Statement', 'Proof', 'In the collection', 'Would be refuted by'}
    ok('each statement on the four facts names what is added, its models, what is observed, the fact, a proof, its source and what would refute it', all(need <= has(b) for b in first), '%d statements' % len(first))
    S = {i: b for i, b in I.items() if b['kind'] != 'Definition'}
    ok('every statement has a proof on the page', all('Proof' in has(b) for b in S.values()), '%d statements' % len(S))
    ok('every statement has a test, and every test has a statement', set(S) | {'definition-2'} == set(X['tested']) == {k.replace('_', '-') for k in rs.TESTS})
    if '--quick' not in sys.argv:
        from concurrent.futures import ProcessPoolExecutor
        with ProcessPoolExecutor(3) as ex:
            got = dict(zip(rs.TESTS, ex.map(run_test, rs.TESTS)))
        bad = [k for k, t in got.items() if t != X['tested'].get(k.replace('_', '-'))]
        ok('all tests pass again, and they cover what the page says', not bad, bad or '%d tests' % len(got))
        bad = rs.other_numbers()
        ok('the tests of RESULTS.md pass with two other sets of random numbers too', not bad, bad or '%d runs' % (2 * len(rs.TESTS)))
    cited = {k for g in re.findall(r'\[((?:[A-Z]{2,4}\d{2})(?:, [A-Z]{2,4}\d{2})*)\]', md) for k in g.split(', ')}
    same('works cited in the text and works in the list', sorted(cited), sorted(R))
    ok('each work has an author, a title, a year and a place, and was looked up', all(r.get('author') and r.get('title') and r.get('year') and r.get('openalex') and (r.get('journal') or r.get('booktitle') or r.get('publisher') or r.get('howpublished')) for r in R.values()), '%d works, %d with a DOI' % (len(R), sum('doi' in r for r in R.values())))
    ok('references.bib is written from the same list', read(os.path.join(ATLAS, 'references.bib')) == rs.bibtex(R))
    recs, C = {r['id'] for r in read_js('records.js')}, {n['id']: n for n in read_js('claims.js')['nodes']}
    rid = set(re.findall(r'\b(?:R\d+|M)-\d+\b', md))
    ok('every record that it cites exists', rid <= recs, ', '.join(sorted(rid - recs)) or '%d records' % len(rid))
    ok('every claim that a statement is tied to is in the graph', all(v in C for v in rs.CLAIM.values()) and X['claim'] == rs.CLAIM and all(k in S for k in rs.CLAIM), '%d ties' % len(rs.CLAIM))
    bad = []
    for _, h in re.findall(r'\[([^\]]+)\]\(([^)]+)\)', md):
        f, _, a = h.partition('#')
        p = os.path.join(ATLAS, f)
        if not os.path.exists(p) or (f == 'twins.html' and a not in ('O1', 'O2', 'O3', 'O4')) or (f == 'shares.html' and a.split('/')[0] not in read_js('shares.js')['notes']) or (f == 'algebra.html' and a[2:] not in read_js('algebra.js')['exhibits']):
            bad.append(h)
    ok('every link of the text leads to something', not bad, bad or '')
    # Lean: the log belongs to the present files, and it is clean
    log = read(os.path.join(ATLAS, 'lean', 'LEAN.log')).splitlines()
    files = sorted(f[:-5] for f in os.listdir(os.path.join(ATLAS, 'lean', 'Obelisk')) if f.endswith('.lean'))
    at = dict(re.match(r'file Obelisk/(\w+)\.lean sha256 (\w+)$', l).groups() for l in log if l.startswith('file '))
    ok('Lean: the log was written for the present files', at == {f: sha256(os.path.join(ATLAS, 'lean', 'Obelisk', f + '.lean')) for f in files} and sorted(lc.AFTER) == files and read(os.path.join(ATLAS, 'lean', 'Obelisk.lean')).split() == [w for f in lc.AFTER for w in ('import', 'Obelisk.' + f)], '%d files' % len(files))
    thm = {m[1]: {a.strip() for a in m[2].split(',')} for m in (re.match(r'  ok Obelisk\.(\w+): (.*)$', l) for l in log) if m}
    ok('Lean: the log passes, with standard axioms only', log[-1].startswith('PASS') and not any('FAIL' in l for l in log) and all(a <= lc.STANDARD | {'no axioms'} for a in thm.values()), log[0].split('. Written')[0] + ', %d theorems' % len(thm))
    ok('Lean: no gap, no axiom of its own and no native computation in any file', not any(lc.screen(read(os.path.join(ATLAS, 'lean', 'Obelisk', f + '.lean'))) for f in files))
    import gaussian as gs
    names = {n for L in (rs.LEAN, gs.LEAN) for v in L.values() for n in v[0]}
    ok('Lean: the root file, which imports all others, compiles', 'root ok Obelisk.lean imports all of them' in log)
    same('Lean: theorems named on the two pages and theorems in the log', sorted(names), sorted(thm))
    ok('Lean: each name stands in the file that the page names', all(re.search(r'theorem %s\b' % n, read(os.path.join(ATLAS, 'lean', 'Obelisk', f + '.lean'))) for v in [*X['lean'].values(), *read_js('gaussian.js')['lean'].values()] for n in v['names'] for f in [next(f for f in v['files'] if re.search(r'theorem %s\b' % n, read(os.path.join(ATLAS, 'lean', 'Obelisk', f + '.lean'))))]))
    none = [i for i in S if i not in rs.LEAN]
    tell = re.search(r'Not in Lean: ([^.]+(?:\.[^.]*centre)?)', md)[1]
    ok('the page names what is not in Lean', all(re.search(r'\b%s\b' % i.split('-')[1], tell) for i in none), ', '.join(none))
    ok('the page says that no human expert has reviewed it', '**No human expert has reviewed it yet.**' in md and '**No human expert has reviewed this page.**' in md and "'None yet.'" in read(os.path.join(ATLAS, 'assets', 'results.js')))
    pdf = subprocess.run(['pdftotext', '-layout', os.path.join(ATLAS, 'plates', 'results.pdf'), '-'], capture_output=True, text=True) if shutil.which('pdftotext') else None
    if pdf:
        t = re.sub(r'\s+', ' ', pdf.stdout)
        ok('the PDF holds every statement and says that no human expert has reviewed it', all('%s %d (' % (b['kind'], b['n']) in t for b in I.values()) and 'No human expert has reviewed it yet' in t, '%d statements and definitions' % len(I))
    else:
        skip('the text of the PDF', 'pdftotext is not installed')


def run_test(k):
    import results as rs
    return rs.TESTS[k]()


def gaussian_checks():
    """GAUSSIAN.md, its data, its exact tests and its references"""
    say()
    say('4i. The note on fermionic Gaussian states')
    import gaussian as gs
    import results as rs
    md = read(os.path.join(ATLAS, 'GAUSSIAN.md'))
    X, doc, R = read_js('gaussian.js'), rs.parse(md), {k: v for k, v in jload(os.path.join(HERE, 'references-gaussian.json')).items() if not k.startswith('_')}
    ok('the page holds GAUSSIAN.md as it stands', X['doc'] == doc and X['refs'] == R)
    S = {b['id']: b for b in rs.items(doc) if b['kind'] != 'Definition'}
    ok('every theorem has a proof on the page, and a line that says what would refute it', all({'Proof', 'Would be refuted by'} <= {l for l, _ in b['parts']} for b in S.values()), '%d theorems' % len(S))
    ok('every theorem has a test', set(S) == set(X['tested']) == {k.replace('_', '-') for k in gs.TESTS})
    if '--quick' not in sys.argv:
        bad = [k for k, t in gs.run_all().items() if t != X['tested'].get(k.replace('_', '-'))]
        ok('all tests pass again, and they cover what the page says', not bad, bad or '%d tests' % len(gs.TESTS))
        bad = gs.other_numbers()
        ok('the tests of GAUSSIAN.md pass with two other sets of random numbers too', not bad, bad or '%d runs' % (2 * len(gs.TESTS)))
    left, right = gs.six()
    high, m = gs.charts()[1], int(re.search(r'then has (\d+) monomials', md)[1])
    ok('Theorem 5: both sides of the identity are the same polynomial, and the expansion for the upper bound has as many terms as the text says, all positive', left == right and m == len(high) and min(high.values()) > 0 and X['chart'] == sorted([*k, v] for k, v in high.items()), '%d and %d terms' % (len(left), m))
    ok('the note names what is not in Lean', X['lean'] and set(X['lean']) == set(gs.LEAN) and all(v['names'] == gs.LEAN[k][0] and v['not_'] == gs.LEAN[k][1] for k, v in X['lean'].items()) and all(re.search(r'\b%s\b' % w, re.search(r'Not in Lean: ([^.]+)\.', md)[1]) for w in ('Theorem 1', 'Theorem 3', 'Proposition 4', 'Theorem 5', 'Theorem 6', 'Theorem 7', 'Theorem 8', 'Theorem 9', 'Theorem 10')) and re.findall(r'[^,]*Theorem 2\b[^,]*', re.search(r'Not in Lean: ([^.]+)\.', md)[1]) == [' Theorem 2 (c) and (d)'])
    P = gs.picture()
    values = [-math.log(v['ratio'][0] / v['ratio'][1]) / 2 for v in P]
    ok('Figure 1: the three states come out the same again in exact fractions: the first has the value 0, and the last the largest one', P == X['picture'] and values[0] == 0 < values[1] < values[2] and P[2]['ratio'] == [81, 125], ', '.join('%.4f' % v for v in values))
    cited = {k for g in re.findall(r'\[((?:[A-Z]{2,4}\d{2})(?:, [A-Z]{2,4}\d{2})*)\]', md) for k in g.split(', ')}
    same('works cited in the note and works in its list', sorted(cited), sorted(R))
    ok('each of its works was looked up', all(r.get('openalex') and r.get('doi') and r.get('author') and r.get('title') and r.get('year') for r in R.values()), '%d works' % len(R))
    ok('references-gaussian.bib is written from the same list', read(os.path.join(ATLAS, 'references-gaussian.bib')).split('\n', 1)[1] == rs.bibtex(R).split('\n', 1)[1])
    ok('the note says who wrote it, that no human expert has reviewed it, and what stays open', 'AI agents. No human expert has reviewed it.' in md and len(re.findall(r'^\*\*[^*]+\.\*\*', re.search(r'^## \d+\. What is open\n(.*?)^## ', md, re.S | re.M)[1], re.M)) >= 5)
    pdf = subprocess.run(['pdftotext', '-layout', os.path.join(ATLAS, 'plates', 'gaussian.pdf'), '-'], capture_output=True, text=True) if shutil.which('pdftotext') else None
    if pdf:
        t = re.sub(r'\s+', ' ', pdf.stdout)
        ok('the PDF of the note holds every statement and says that no human expert has reviewed it', all('%s %d (' % (b['kind'], b['n']) in t for b in rs.items(doc)) and 'No human expert has reviewed it' in t)
    else:
        skip('the text of the PDF of the note', 'pdftotext is not installed')


def words_check():
    """the special words: each one is in use, has a meaning and a source that exists"""
    W, C, R = jload(os.path.join(HERE, 'words.json')), read_js('claims.js')['nodes'], {r['id'] for r in read_js('records.js')}
    res = read(os.path.join(ATLAS, 'RESULTS.md'))
    F = [w for w in W if w.get('first')]
    ok('words: the first words of the pages have a meaning and a source that exists', len(F) >= 12 and all(w['say'] and (w['from'].startswith('RESULTS.md') or os.path.exists(os.path.join(REPO, w['from']))) for w in F), '%d words' % len(F))
    obelisk = next(w for w in F if w['word'] == 'Obelisk')
    ok('words: what Obelisk is stands in its register, word for word', 'Obelisk is ' + obelisk['say'].split(': ', 1)[1].split('. ')[0] in read(os.path.join(REPO, obelisk['from'])), obelisk['from'].split('/')[-1])
    lost_ = [w['word'] for w in F if w['from'].startswith('RESULTS.md') and not all(re.search(r'^#+ (?:%s %s )' % (k, n), res, re.M) or (k == 'Section' and re.search(r'^## %s\. ' % n, res, re.M)) for k, l in re.findall(r'(Definition|Proposition|Theorem|Section)s? ([\d, and]+)', w['from']) for n in re.findall(r'\d+', l))]
    ok('words: each statement that a first word names exists', not lost_, lost_ or 'all')
    W = [w for w in W if not w.get('first')]
    idle = [w['word'] for w in W if not any(re.search(w['find'], n['label'], 0 if re.search(r'\d|\\d', w['find']) else re.I) for n in C)]
    lost = [w['word'] for w in W if (re.match(r'[RM]\d*-\d+$', w['from']) and w['from'] not in R)
            or (w['from'].startswith('RESULTS.md') and not all(re.search(r'^#+ (?:%s %s )' % (k, n), res, re.M) or (k == 'Section' and re.search(r'^## %s\. ' % n, res, re.M))
                                                               for k, l in re.findall(r'(Definition|Proposition|Theorem|Section)s? ([\d, and]+)', w['from']) for n in re.findall(r'\d+', l)))]
    ok('words: each special word of the list stands in a claim', not idle, idle or '%d words' % len(W))
    ok('words: each meaning names a source that exists', not lost, lost or '%d sources' % len({w['from'] for w in W}))
    left = [n['id'] for n in C if re.search(r'C76|grade-only|charge-one|PairFold|512-phase|\bbank\b|\bambient\b|cross matrix|\bv6\b', n['label']) and not any(re.search(w['find'], n['label'], 0 if re.search(r'\d|\\d', w['find']) else re.I) for w in W)]
    ok('words: no claim uses one of the hard words without an explanation', not left, left or 'all explained')


def covered(W):
    """pairs of words on one sheet whose boxes, without the room above and below the letters, share more than a fifth of the smaller one"""
    W = sorted(((a, b + .2 * (d - b), c, d - .2 * (d - b), w) for a, b, c, d, w in W if c > a and d > b and w.strip()), key=lambda w: w[1])
    bad = []
    for i, u in enumerate(W):
        for v in W[i + 1:]:
            if v[1] >= u[3]:
                break
            x, y = min(u[2], v[2]) - max(u[0], v[0]), min(u[3], v[3]) - max(u[1], v[1])
            if x > 0 and y > 0 and x * y > .2 * min((u[2] - u[0]) * (u[3] - u[1]), (v[2] - v[0]) * (v[3] - v[1])):
                bad.append((u[4], v[4]))
    return bad


def print_check():
    """every PDF: fonts that journals take, and no word outside the sheet"""
    if not (shutil.which('pdffonts') and shutil.which('pdftotext')):
        return skip('the fonts and the edges of the PDFs', 'pdffonts and pdftotext are not installed')
    d, three, out, over, words = os.path.join(ATLAS, 'plates'), [], [], [], 0
    for f in sorted(x for x in os.listdir(d) if x.endswith('.pdf')):
        p = os.path.join(d, f)
        r = subprocess.run(['pdffonts', p], capture_output=True, text=True).stdout.splitlines()[2:]
        three += [f for l in r if 'Type 3' in l or ' no ' in l[:80].split('  ')[-1]][:1]
        t = subprocess.run(['pdftotext', '-bbox', p, '-'], capture_output=True, text=True).stdout
        for page in t.split('<page ')[1:]:
            w, h = (float(v) for v in re.match(r'width="([\d.]+)" height="([\d.]+)"', page).groups())
            if f not in ('gaussian.pdf', 'results.pdf'):                   # in formulas a hat stands over its letter
                over += ['%s: %s and %s' % (f, a, b) for a, b in covered([(*map(float, m.groups()[:4]), m[5]) for m in re.finditer(r'<word xMin="(-?[\d.]+)" yMin="(-?[\d.]+)" xMax="(-?[\d.]+)" yMax="(-?[\d.]+)">([^<]*)<', page)])]
            for m in re.finditer(r'<word xMin="(-?[\d.]+)" yMin="(-?[\d.]+)" xMax="(-?[\d.]+)" yMax="(-?[\d.]+)">([^<]*)<', page):
                x0, y0, x1, y1 = map(float, m.groups()[:4])
                words += 1
                side = 3 if f.startswith('figure-') else 8                 # a journal sets its own margins round a figure
                if x0 < side or y0 < 3 or x1 > w - side or y1 > h - 3:
                    out.append('%s: %s' % (f, m[5]))
    ok('print: no PDF holds a Type 3 font', not three, three or '%d files' % len([x for x in os.listdir(d) if x.endswith('.pdf')]))
    ok('print: no word leaves its sheet', not out, out[:6] or '%d words' % words)
    ok('print: no word covers another one, on any plate or figure', not over and covered([(0, 0, 9, 9, 'a'), (4, 1, 12, 10, 'b'), (20, 0, 30, 9, 'c')]) == [('a', 'b')], over[:6])


def manifest_check():
    """DATA.md describes every field, and MANIFEST.tsv has the checksum of every file as it stands"""
    say()
    say('4l. The data dictionary and the manifest')
    import manifest as mf
    rows = [l.split('\t') for l in read(os.path.join(ATLAS, 'MANIFEST.tsv')).splitlines()[1:]]
    ok('DATA.md has words for every data file and every field, and its numbers are those of the files', read(os.path.join(ATLAS, 'DATA.md')) == mf.dictionary(), '%d files' % len(os.listdir(os.path.join(ATLAS, 'data'))))
    now = [l.split('\t') for l in mf.manifest().splitlines()[1:]]
    bad = sorted({r[0] for r in rows} ^ {r[0] for r in now}) + [a[0] for a, b in zip(rows, now) if a[0] == b[0] and a != b]
    ok('MANIFEST.tsv: every file of the atlas with its size and its sha256, as it stands now', rows == now, bad[:6] or '%d files, %.1f MB' % (len(now), sum(int(r[1]) for r in now) / 1e6))


def islands_checks():
    """the landscape of all quotes: the likeness counted again by other code, the groups at every level, and the plate"""
    say()
    say('4m. The landscape of all quotes')
    import islands as il
    X, R = read_js('islands.js'), read_js('records.js')
    N, c, E = len(R), X['cells'], [(a / 1e4, i, j) for a, i, j in X['edges']]
    cells = {(c[k], c[k + 1]): (c[k + 2] / 1e4, c[k + 3]) for k in range(0, len(c), 4)}
    ok('islands: one column for each record of a reader', sorted(i for _, i in cells.values() if i >= 0) == list(range(N)), '%d columns' % sum(i >= 0 for _, i in cells.values()))
    ok('islands: record, lane and role stand beside the right column', X['ids'] == [r['id'] for r in R] and [X['lanes'][k] for k in X['lane']] == [r['lane'] for r in R]
       and all((k < 0 and len({w for w in X['roles'] if re.search(r'\b%s\b' % w, (r['role'] or '').lower())}) != 1) or (k >= 0 and X['roles'][k] in (r['role'] or '').lower()) for k, r in zip(X['role'], R)), dict(Counter(X['role'])))
    # the likeness once more, by its definition and for all pairs of a sample
    def count(t):
        t = re.sub(r'\]\([^)\s]*\)', ' ', t)
        t = re.sub(r'https?://\S+', ' ', t)
        t = re.sub(r'\\[A-Za-z]+', ' ', t)
        t = ' '.join(re.sub(r'\b[0-9a-f]{7,64}\b', lambda m: ' ' if re.search(r'\d', m[0]) and re.search('[a-f]', m[0]) else m[0], t).split())
        return Counter(w for w in (v.strip("'\u2019-_").lower() for v in re.findall(il.WORD, t)) if len(w) >= 2 and w not in il.STOP)
    B = [count(r['claim']) for r in R]
    has = Counter(w for b in B for w in b)
    weight = [{w: (1 + math.log(n)) * (math.log(N) - math.log(has[w])) for w, n in b.items() if has[w] >= 2} for b in B]
    norm = [math.sqrt(math.fsum(x * x for x in v.values())) for v in weight]
    high = {i: h for h, i in cells.values() if i >= 0}
    some = random.Random(11).sample(range(N), 240)
    worst = max(abs(max([math.fsum(x * weight[j][w] for w, x in weight[i].items() if w in weight[j]) / norm[i] / norm[j] for j in range(N) if j != i and norm[i] and norm[j]] or [0]) - high[i]) for i in some)
    ok('islands: the height of a column is the likeness to the most alike of all other quotes, counted again by other code', worst < 1e-4, '%d columns against all quotes, largest difference %.1e' % (len(some), worst))
    bad = [k for k in range(12, 101) if sorted(map(sorted, il.groups(E, N, k / 100))) != sorted(sorted(v) for v in il.lands(cells, k / 100) if len(v) > 1)]
    ok('islands: at each of 89 levels the land falls into the same groups as the quotes', not bad, bad or 'from 0.12 to 1.00')
    curve, outside = [], {'Drive notes', 'collected files', 'other'}
    for k in range(12, 101):
        g = il.groups(E, N, k / 100)
        curve.append([k, len(g), sum(map(len, g)), sum(len({R[i]['lane'] for i in v} - outside) > 1 for v in g), max(map(len, g), default=0)])
    ok('islands: the curves are the counts', curve == X['curve'])
    ok('islands: who had whom agrees with the order of reading, and no two commits stand without common earlier text', all(X['before'][a] > X['before'][b] for a, row in enumerate(X['past']) for b, v in enumerate(row) if v == '2') and not any('0' in row for row in X['past']), '%d commits' % len(X['commits']))
    ok('islands: the quotes on the plate are the words of the records', all(t == R[i]['claim'] and i in g for g, i, t in X['typical']), '%d groups' % len(X['typical']))
    # who had whom, counted again from the records themselves
    def who(g):
        at = [((R[i]['src'] or {}).get('commit') or '')[:12] for i in g]
        at = [X['commits'].index(c) if c in X['commits'] else None for c in at]
        name = [(R[i]['src'] or {}).get('path') or R[i]['source'] for i in g]
        had = pairs = unknown = 0
        for a, b in itertools.combinations(range(len(g)), 2):
            if at[a] is None or at[b] is None:
                unknown += not (at[a] is at[b] and name[a] == name[b])
            elif at[a] != at[b] and R[g[a]]['lane'] != R[g[b]]['lane']:
                pairs += 1
                had += '2' in (X['past'][at[a]][at[b]], X['past'][at[b]][at[a]])
        return '%d %d %d %d' % (len({R[i]['lane'] for i in g} - outside), had, pairs, unknown)
    t = read(os.path.join(ATLAS, 'plates', 'islands.svg'))
    same('islands.svg: lanes in each listed group, pairs in which one had the other, pairs from different lanes, pairs that the record cannot settle', re.findall(r'data-who="([^"]*)"', t), [who(g) for g, _, _ in X['typical']])
    same('islands.svg: hexagons, dots and listed groups', [sum(map(int, re.findall(r'data-tone="\d" data-n="(\d+)"', t))), len(re.findall(r'data-role="', t)), len(re.findall(r'data-group="', t))], [N, sum(k >= 0 for k in X['role']), len(X['typical'])])


def figure3_check():
    """Figure 3: every point, both straight lines and the curve, from other code and exact fractions"""
    import gaussian as gs
    from fractions import Fraction as Fr
    t = read(os.path.join(ATLAS, 'plates', 'figure-3.svg'))
    x0, y0, kx, ky = map(float, re.search(r'data-fan="([^"]+)"', t)[1].split(','))
    P = [(tuple(map(int, a.split(','))), float(x), float(y)) for a, x, y in re.findall(r'<circle data-p="([^"]+)" cx="([-\d.]+)" cy="([-\d.]+)"', t)]
    want = {q for q in itertools.product(range(37), repeat=4) if sum(q) == 36 and q[0] >= q[1] >= q[2] >= q[3]}
    far = up = 0
    for q, x, y in P:
        p = [Fr(v, 36) for v in q]
        Z, a, b, c = gs.quantities(p)
        s, g = float(gs.closed(p)), .5 * math.log(a * b * c / Z)
        far = max(far, abs(x - x0 - kx * s), abs(y - y0 + ky * g))
        up = max(up, g - .2660206862 * s, s / 16 - g)
    ok('Figure 3: every state of the grid stands at its sum and its amount, and none is outside the lines', {q for q, _, _ in P} == want and len(P) == len(want) and far < .011 and up < 1e-9, '%d states, largest distance %.3f' % (len(P), far))
    k = {n: (lambda a: (y0 - a[3]) / ky / ((a[2] - x0) / kx))(list(map(float, re.findall(r'-?[\d.]+', d)))) for n, d in re.findall(r'<path data-line="(\w+)" d="(M[^"]+)"', t[:t.index('translate(425')])}
    # the critical ring: the covariance again from a sum over its plane waves, and Z from the third formula of Theorem 1, for the small rings
    import papers as pp
    from cmath import exp as cexp
    R = [(int(m), float(x) + 2.7, float(y) + 2.7) for m, x, y in re.findall(r'<rect data-ring="(\d+)" x="([-\d.]+)" y="([-\d.]+)"', t)]
    X, near = read_js('papers.js')['ring'], 0
    for m, s, g in X[:3]:
        n = 6 * m
        W = [[sum((cexp(1j * (2 * math.pi * (q + .5) / n) * (j - k)) * (1 if q < n // 2 else -1)).imag for q in range(n)) / n if j != k else 0. for k in range(n)] for j in range(n)]
        N = 4 * m
        B = [[complex(({(0, 0): 1, (1, 1): -1}.get((u, v), 0) if i < 2 * m else float(u != v)) * (i == j) - (u == v) * W[i][j]) for v in (0, 1) for j in range(N)] for u in (0, 1) for i in range(N)]
        d = 1.
        for i in range(len(B)):                                           # elimination with the largest pivot
            p = max(range(i, len(B)), key=lambda r: abs(B[r][i]))
            if p != i:
                B[i], B[p], d = B[p], B[i], -d
            d *= B[i][i]
            for r in range(i + 1, len(B)):
                f = B[r][i] / B[i][i]
                B[r] = [u - f * v for u, v in zip(B[r], B[i])]
        pur = lambda rows: math.exp(gs.lu([[float(i == j) - W[i][j] for j in rows] for i in rows])) / 2. ** (len(rows) // 2)
        a_, b_, c_ = (pur(range(2 * m * i, 2 * m * (i + 1))) for i in range(3))
        near = max(near, abs(-.5 * math.log(d.real / 4. ** (2 * m) / (a_ * b_ * c_)) - g), abs(d.imag), abs(sum(sum(W[i][k] * W[k][j] for k in range(2 * m * q, 2 * m * (q + 1))) ** 2 for q in range(3) for i in range(n) for j in range(n) if i // (2 * m) != q != j // (2 * m) != i // (2 * m)) / 2 - s))
    ok('Figure 3: the squares stand at the critical ring, and the small rings are right by another formula', [m for m, _, _ in R] == [m for m, _, _ in X] == [1, 2, 4, 8, 16, 32, 64] and near < 1e-10 and max(max(abs(x - x0 - kx * s), abs(y - y0 + ky * g)) for (_, x, y), (_, s, g) in zip(R, X)) < .011 and abs(2 * X[-1][2] - X[-2][2] - math.log(2) / 8) < 2e-5, '%d rings; difference %.0e; (log 2)/8 = %.5f and the squares end at %.5f' % (len(R), near, math.log(2) / 8, X[-1][2]))
    ok('Figure 3: the straight lines are the two bounds of Theorem 2 and the largest quotient that was found', abs(k['low'] - 1 / 16) < 1e-4 and abs(k['high'] - .2701) < 2e-4 and abs(k['seen'] - .26602) < 3e-4, k)
    f = lambda a: .5 * math.log1p(a * a * (1 - a) ** 2 * (3 + 2 * a + a * a) / (1 + 4 * a ** 3 + 3 * a ** 4)) / (6 * a * a * (1 - a) ** 2)
    ok('the largest quotient in the family in the proof of Theorem 2 (c)', abs(max(f(i / 1e5) for i in range(10 ** 4, 3 * 10 ** 4)) - .2660206861) < 1e-9 and '0.26602' in read(os.path.join(ATLAS, 'GAUSSIAN.md')))


def figure4_check():
    """Figure 4: the three curves and the bars, from the formula of Theorem 10 (d) in Python"""
    t = read(os.path.join(ATLAS, 'plates', 'figure-4.svg'))
    share = lambda p: sum(math.log(v * v + (1 - v) ** 2) for v in p) / 2 - math.log(sum(v * v for v in p))
    bars = {int(q): float(v) for q, v in re.findall(r'data-share="(\d+)" data-v="([\d.-]+)"', t)}
    high = {int(q): float(h) for q, h in re.findall(r'<rect data-share="(\d+)"[^>]* height="([\d.]+)"', t)}
    scale = high[12] / share([1 / 12] * 12)
    ok('Figure 4: one bar for each number of parties from 2 to 12, as high as its value, and two parties have none', sorted(bars) == list(range(2, 13)) == sorted(high) and all(abs(v - share([1 / q] * q)) < 1e-8 and abs(high[q] - scale * v) < .02 for q, v in bars.items()) and high[2] == 0, '%.2f units for 1' % scale)
    lines = {int(q): float(y) for q, y in re.findall(r'data-limit="(\d+)" d="M[\d.]+ ([\d.]+)h', t)}
    base = min(float(y) + float(h) for y, h in re.findall(r'<rect data-share="\d+"[^>]* y="([\d.]+)"[^>]* height="([\d.]+)"', t))
    ok('Figure 4: the light lines stand at log q - 1', sorted(lines) == list(range(3, 13)) and all(abs(base - y - scale * (math.log(q) - 1)) < .03 for q, y in lines.items()))
    W = {k: [tuple(map(float, p.split())) for p in re.split('[ML]', d) if p.strip()] for k, d in re.findall(r'data-way="(\w+)" d="([^"]+)"', t)}
    ends, far = {'face': ((1 / 3, 1 / 3, 1 / 3, 0), 3 ** -.5), 'edge': ((.5, .5, 0, 0), 1), 'corner': ((1, 0, 0, 0), 3 ** .5)}, 0
    (x0, y0), (x1, y1) = W['corner'][0], W['corner'][-1]
    top = share([.25] * 4)
    for k, P in W.items():
        p, dist = ends[k]
        for i, (x, y) in enumerate(P):
            u = i / (len(P) - 1)
            v = share([u * a + (1 - u) / 4 for a in p])
            far = max(far, abs(x - x0 - (x1 - x0) * u * dist / 3 ** .5), abs(y - y1 - (y0 - y1) * v / top))
    ok('Figure 4: every point of the three curves is at its value, and the centre is the largest', set(W) == set(ends) and far < .003 and abs(top - math.log(4) - 2 * math.log(5 / 8)) < 1e-12, '%d points, largest distance %.4f' % (sum(map(len, W.values())), far))


def corrections_checks():
    """the corrections: every edition of every document is put together again from the lines, and compared with git. Every finding is compared with its file"""
    say()
    say('4n. What was corrected')
    X = read_js('corrections.js')
    W, docs, F = X['words'], X['docs'], X['findings']
    hide = lambda t: re.sub('|'.join('(?:%s)' % p for p in PRIVATE.values()), '[left out: private]', t)        # private paths are left out, and nothing else
    raw = []
    for base, _, names in os.walk(DEEP):
        if 'visual-atlas' not in base and re.search('audit', os.path.relpath(base, DEEP)):
            for n in names:
                if re.fullmatch(r'[A-Z]+\d*[a-z]?\.jsonl', n):
                    raw += [(n[:-6], json.loads(hide(l))) for l in read(os.path.join(base, n)).split('\n') if l.strip()]
    same('corrections: findings by audit and grade', dict(Counter((f['audit'], f['grade']) for f in F)), dict(Counter((a, r['severity']) for a, r in raw)))
    byid = {r['id']: r for _, r in raw}
    ok('corrections: every finding is its source word for word, and its line holds it', len(byid) == len(raw) == len(F) and all(f['problem'] == (byid[f['id']].get('problem') or '') and f['fix'] == (byid[f['id']].get('fix') or '') and f['claim'] == (byid[f['id']].get('claim') or byid[f['id']].get('text') or '') and json.loads(read(os.path.join(DEEP, f['at'].rpartition(':')[0])).split('\n')[int(f['at'].rpartition(':')[2]) - 1])['id'] == f['id'] for f in F), '%d findings' % len(F))
    # the text of an edition is what crosses its layer
    def cut(t):                                                           # other code than in tools/corrections.py: line by line
        out, now = [], []
        for l in t.split('\n'):
            if not l.strip() or re.match(r'\s*[-*] |\s*\d+\. |#|\|', l):
                out.append(now)
                now = []
            if l.strip():
                now.append(l)
        return [' '.join(' '.join(p).split()) for p in out + [now] if p]
    flat = lambda p: ' '.join(p.split())
    bad, n = [], 0
    for D in docs:
        last = len(D['editions']) - 1
        for e, c in enumerate(D['editions']):
            if e < last:
                r = subprocess.run(['git', '-C', REPO, 'show', '%s:%s/%s' % (X['commits'][c][0], os.path.basename(DEEP), D['name'])], capture_output=True)
                if r.returncode:
                    continue
                t = r.stdout.decode('utf8', 'replace')
            else:
                t = read(os.path.join(DEEP, D['name']))
            mine = [next(W[p] for s, p in reversed(v) if s <= e) for a, b, v in D['lines'] if a <= e <= b]
            n += 1
            t = hide(t)
            if Counter(map(flat, mine)) != Counter(cut(t)) or (e == last and list(map(flat, mine)) != cut(t)):
                bad.append('%s, edition %d' % (D['name'], e + 1))
    if n < 50:
        skip('corrections: every edition is what crosses its layer', 'no git history here')
    else:
        ok('corrections: every edition of every document is exactly what crosses its layer, and the newest one in the order of the text', not bad, bad[:4] or '%d editions of %d documents' % (n, len(docs)))
    known, tag = {f['id'] for f in F}, re.compile(r'(?<![\w-])[A-Z]{1,3}\d{0,2}[a-z]?-\d{2,3}(?![\w-])')
    named = {t for D in docs for _, _, v in D['lines'] for _, p in v for t in tag.findall(W[p])} & known
    ok('corrections: a finding counts as named exactly if a passage holds its number', named == {f['id'] for f in F if f['cites']} and all(f['id'] in ' '.join(W[p] for _, p in docs[a]['lines'][b][2]) for f in F for a, b in f['cites']), '%d of %d' % (len(named), len(F)))
    ok('corrections: what is private in an old edition is left out, and the place is marked', any('[left out: private]' in w for w in W + [f['problem'] + f['claim'] + f['fix'] for f in F]), '%d places' % sum(w.count('[left out: private]') for w in W + [f['problem'] + f['claim'] + f['fix'] for f in F]))
    low = lambda p: Counter(w.lower() for w in re.findall(r'\w+|[^\w\s]', W[p]))
    weak = [1 for D in docs for _, _, v in D['lines'] for (_, p), (_, q) in zip(v, v[1:]) if 2 * sum((low(p) & low(q)).values()) < .5 * (sum(low(p).values()) + sum(low(q).values())) or p == q]
    ok('corrections: at every change at least half of the words stay, and some word changes', not weak, '%d changes' % sum(len(v) - 1 for D in docs for _, _, v in D['lines']))
    t, S = read(os.path.join(ATLAS, 'plates', 'corrections.svg')), next(D for D in docs if D['name'] == 'STATE.md')
    same('corrections.svg: findings by grade and by being named', dict(Counter(re.findall(r'data-id="[^"]+" data-grade="(\w+)" data-named="(\d)"', t))), dict(Counter((f['grade'], str(int(bool(f['cites'])))) for f in F)))
    new = lambda p, q: bool((set(tag.findall(W[q])) - set(tag.findall(W[p]))) & known)
    plain = lambda t: re.sub(r'\d+(?:[.,]\d+)*', '#', t)
    last = len(S['editions']) - 1
    same('corrections.svg: strokes and ticks', [dict(Counter(re.findall(r'data-kind="(\w+)"', t))), dict(Counter(re.findall(r'data-joint="(\w+)"', t)))],
         [dict(Counter(['old' for _, _, v in S['lines'] for _ in v[1:]] + ['now' if b == last else 'out' for _, b, _ in S['lines']])), dict(Counter('named' if new(p, q) else 'num' if plain(W[p]) == plain(W[q]) else 'other' for _, _, v in S['lines'] for (_, p), (_, q) in zip(v, v[1:])))])
    good = sum(f['grade'] == 'confirmed' for f in F)
    ok('corrections.svg: faults are counted apart from what was found right', '%s faults and gaps in it, and %d times that something is right' % (format(len(F) - good, ','), good) in re.sub(r'<[^>]+>', ' ', t).replace('  ', ' ') or '%s faults and gaps in it' % format(len(F) - good, ',') in t, (len(F) - good, good))
    part = re.split(r'(?m)^## ', read(os.path.join(DEEP, 'STATE.md')))
    same('corrections.svg: withdrawn entries', len(re.findall('data-withdrawn="', t)), len(re.findall(r'(?m)^- ', next(p for p in part if p.startswith('Withdrawn')))))


def papers_checks():
    """the three papers: the numbers again, each verdict against the words that it rests on, and the plate"""
    say()
    say('4j. The papers')
    import papers as pp
    X, N = read_js('papers.js'), jload(os.path.join(HERE, 'papers_notes.json'))
    ok('the 24 states, the special points of the tetrahedron and the Bell tables come out the same again, in exact fractions', X['cell'] == pp.cell() and X['bell'] == pp.bell() and X['gauss'] == json.loads(json.dumps(pp.gauss())))
    bad = [q[2][:60] for c in X['claims'] + [dict(quotes=[l['quote']]) for l in X['ladder']] + [dict(quotes=[X['lower'], X['critical']])] for q in c['quotes'] if q[2] not in read(os.path.join(pp.CAND, q[0])).splitlines()[q[1] - 1]]
    ok('every verdict quotes its source word for word, from the line that it names', not bad, bad or '%d quotes' % sum(len(c['quotes']) for c in X['claims']))
    ok('the page holds the verdicts of the notes as they stand', [{k: v for k, v in c.items() if k != 'quotes'} for c in X['claims']] == [{k: v for k, v in c.items() if k != 'quotes'} for c in N['claims']] and X['holds'] == N['holds'] and X['known'] == N['known'])
    # the words of the register update decide the two columns: a claim may not look newer, or more certain, than its source says
    text = lambda c: ' '.join(q[2] for q in c['quotes'])
    says = dict(superseded=r'superseded', known=r'\bis known\b', kind=r'known kind')
    soft = [c['claim'][:50] for c in X['claims'] if c['known'] in says and c['claim'] != 'A rule with the constant 1 exists, for the state (1, 2, 2, 3i)' and not re.search(says[c['known']], text(c))]
    soft += [c['claim'][:50] for c in X['claims'] if c['known'] == 'new' and re.search(r'superseded|known kind|is known', text(c)) and not c.get('inside')]
    soft += [c['claim'][:50] for c in X['claims'] if (c['holds'] == 'numbers') != bool(re.search(r'not a proof|numerical support only', text(c)))]
    soft += [c['claim'][:50] for c in X['claims'] if (c['holds'] == 'false') != bool(re.search(r'is false for|witness fails', text(c)))]
    ok('no claim looks newer or more certain than its source says', not soft, soft or '%d claims' % len(X['claims']))
    left = [c for c in X['claims'] if c['holds'] in ('open', 'here')]
    ok('one claim is still listed as open by the deep pass, the sharp number; its role here is a proof of this atlas that the deep pass has not rechecked; and the collection had three of the new ones', [c['ours'] for c in left] == ['proposition-4'] and left[0]['by'].startswith('This atlas, 2 January, for all.') and 'still lists it as open' in left[0]['by'] and 'Open. The sharp constant' in left[0]['quotes'][0][2] and sum(bool(c.get('inside')) for c in X['claims']) == 3)
    ours = [c for c in X['claims'] if 'X6' in c['log']]
    X6 = [json.loads(l) for l in read(os.path.join(pp.CAND, 'audit-X6', 'X6.jsonl')).splitlines() if l.strip()]
    ok('three claims of this atlas stand as proved because the audit X6 confirmed them: it has no finding above low on them, and the general one was open until version 121', len(ours) == 3 and all(c['holds'] == 'proved' for c in ours) and [c.get('was') for c in ours] == [['open', '121'], None, None] and {f['severity'] for f in X6} == {'confirmed', 'low'}, dict(Counter(f['severity'] for f in X6)))
    ok('each log that a verdict names is in the deep pass', all(os.path.exists(os.path.join(pp.CAND, c['log'])) for c in X['claims']))
    t = read(os.path.join(ATLAS, 'plates', 'papers.svg'))
    same('papers.svg: figures', re.findall(r'data-figure="(\w)"', t), list('abcdefghijk'))
    same('papers.svg: claims by verdict', dict(Counter(re.findall(r'data-holds="(\w+)"', t))), dict(Counter(c['holds'] for c in X['claims'])))
    same('papers.svg: edges, hidden states and states of the 24-cell', [len(re.findall('data-%s="' % k, t)) for k in ('edge', 'hidden', 'state')], [24, 8, 24])
    same('papers.svg: outcomes that occur and outcomes that a rule excludes', [len(re.findall('data-cell="', t)), len(re.findall('data-barred="', t))], [sum(sum(l['support']) for l in X['bell']['laws'].values()), 16 - sum(X['bell']['laws']['same']['support'])])
    same('papers.svg: the rungs of the ladder', re.findall(r'data-rung="([\d/]+)"', t), ['%d/%d' % tuple(l['value']) for l in X['ladder']])


def insulator_checks():
    """the insulator cut in three. tools/insulator.py makes its numbers with numpy; here they are tested with other code, from the standard library"""
    say()
    say('4j2. The insulator cut in three')
    import cmath
    import gaussian as gs
    X, psi = read_js('insulator.js'), lambda x: x - math.log1p(x)
    U, L, c = math.log(2) / 8, X['side'], (X['side'] - 1) / 2
    n, at = L * L, [(i // L - c, i % L - c) for i in range(L * L)]
    ok('insulator: one eighth of log 2, and one half of log(125/108)', abs(X['unit'] - U) < 1e-15 and abs(X['bound'] - math.log(125 / 108) / 2) < 1e-15 and abs(psi(-.4) + 2 * psi(.2) - 2 * X['bound']) < 1e-15)
    want = {'star': ''.join(str(int(((math.degrees(math.atan2(y, x)) - 90 + 1e-9) % 360) // 120)) for x, y in at), 'T': ''.join('0' if y > 0 else '1' if x < 0 else '2' for x, y in at)}
    ok('insulator: the party of each place, for both cuts', X['cut'] == want, '%d places, %s' % (n, ', '.join('%s %s' % (k, [v.count(q) for q in '012']) for k, v in want.items())))
    low = lambda s: (lambda a: .5 * math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4)) if a > 0 else 0.)((1 - 2 * s) / 3)
    def gm(p):
        z = gs.quantities(p)
        return -.5 * math.log(z[0] / (z[1] * z[2] * z[3]))
    def least(p):
        """N = 1 - S^2/2 with the matrix S of Theorem 1 (b). True if its least eigenvalue is (1 + 2 s^2)/3, by elimination a little below and a little above it"""
        W, cyc = gs.single([float(v) for v in p[0]]), [[0, 1, -1], [-1, 0, 1], [1, -1, 0]]
        S = [[cyc[i // 2][j // 2] * W[i][j] for j in range(6)] for i in range(6)]
        def positive(t):
            A = [[(i == j) * (1 - t) - .5 * sum(S[i][k] * S[j][k] for k in range(6)) for j in range(6)] for i in range(6)]
            for k in range(6):
                if A[k][k] <= 0:
                    return False
                for i in range(k + 1, 6):
                    f = A[i][k] / A[k][k]
                    A[i] = [a - f * b for a, b in zip(A[i], A[k])]
            return True
        t = (1 + 2 * p[1] ** 2) / 3
        return positive(t - 4e-6) and not positive(t + 4e-6)
    Pr = read_js('papers.js')['price']
    st, k_ = Pr['states'], Pr['steps']
    frac = [[Fraction(v, k_) for v in r[:4]] for r in st]
    ok('the chart of prices: every state of three single modes in steps of 1/48, up to the order of its probabilities, with its GM2 and the least singular value of its twist by other formulas', len({tuple(r[:4]) for r in st}) == len(st) == sum(1 for a in range(k_ + 1) for b in range(a + 1) for c_ in range(b + 1) if 0 <= k_ - a - b - c_ <= c_) and all(r[0] >= r[1] >= r[2] >= r[3] >= 0 and sum(r[:4]) == k_ for r in st) and all(abs(gm(p) - r[5]) < 1e-6 for p, r in zip(frac, st)) and all(least((p, r[4])) for p, r in zip(frac, st)), '%d states' % len(st))
    ok('the chart of prices: no state lies below the bound, and none above the line for one particle with two equal shares', all(r[5] >= low(r[4]) - 2e-6 for r in st) and all(r[5] <= (lambda e: gm([1 - 2 * e, e, e, 0.]))((1 - r[4]) / 3) + 2e-6 for r in st), 'least distance %.1e and %.1e' % (min(r[5] - low(r[4]) for r in st), min(gm([1 - 2 * (1 - r[4]) / 3, (1 - r[4]) / 3, (1 - r[4]) / 3, 0.]) - r[5] for r in st)))
    O_ = read_js('papers.js')['solid']['groups']                          # the CAD object: each column stands at its place, as high as its share
    wrong = []
    for k, q in zip('fg', O_[1:3]):
        got, want_ = {t[1] * L + t[2]: (t[0], d[1] + d[4] / 2, d[0], d[2]) for d, t in zip(q['data'], q['tags'])}, {i: (v, v * 312e-6, 5 * at[i][0], -5 * at[i][1]) for i, v in enumerate(X['maps']['star|1'][k]) if v >= 1000}
        if set(got) != set(want_) or any(abs(a - b) > 2e-4 for i in got for a, b in zip(got[i], want_[i])):
            wrong.append(q['name'])
    ok('insulator: in the CAD object every column stands at its place and is as high as its share', not wrong and len(O_) == 4, wrong or '%d white and %d black columns' % (len(O_[1]['data']), len(O_[2]['data'])))
    near, bad, low = [x * x + y * y <= (L / 4) ** 2 for x, y in at], [], 9.
    for key, M in X['maps'].items():
        kind, m = key.split('|')
        m, Q, s, nu = float(m), M['sums'], want[kind], 0 if abs(float(m)) > 2 else (1 if float(m) > 0 else -1)
        add = lambda v, keep=None: sum(a for i, a in enumerate(v) if keep is None or keep[i]) / 1e6
        part = lambda v: [add(v, [k == q for k in s]) for q in '012']
        good = all(len(M[k]) == n for k in ('gm', 'tri', 'f', 'g')) and min(M['gm']) >= 0 and abs(add(M['gm']) - Q['gm']) < 4e-4 and abs(Q['all'] - Q['gm']) < 2e-9 and abs(add(M['gm'], near) - Q['mid']) < 2e-4 and abs(add(M['tri'])) < 4e-4 and abs(add(M['tri'], near) - Q['tri']) < 2e-4
        good = good and all(abs(add(M[k]) - 1) < 4e-4 and max(abs(a - b) for a, b in zip(part(M[k]), Q[k])) < 2e-4 for k in 'fg')
        if nu:                                                            # one small singular value, thirds, the Chern number in the middle and its opposite on the edge, and an ideal edge
            z = M['least'][0]
            a = (1 - 2 * z) / 3                                               # Theorem 13 (a): for a fixed number of particles each small singular value counts four times
            low = min(low, Q['all'] / math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4)))
            good = good and z < .02 and M['least'][1] > .5 and max(abs(v - 1 / 3) for k in 'fg' for v in Q[k]) < 2e-4 and Q['fmid'] > .98 and Q['gmid'] < .02 and abs(-1.5 * math.pi * Q['tri'] - nu) < 3e-3 and abs((Q['gm'] - Q['mid']) / U - 1) < 2e-3 and Q['mid'] > X['bound']
        else:
            good = good and M['least'][0] > .5 and Q['all'] < .004 and abs(Q['tri']) < 1e-4
        if not good:
            bad.append(key)
    same('insulator: squares whose numbers do not fit together: shares, thirds, the Chern number, the edge', [sorted(X['maps']), bad], [sorted('%s|%s' % (k, m) for k in ('star', 'T') for m in ('1', '1.65', '-1', '2.5')), []])
    ok('insulator: every open square with a Chern number obeys Theorem 13 (a) for its small singular value', low > 1, 'least quotient %.3f' % low)
    # a small square with periodic edges, from the two bands, with our own Fourier sum and our own elimination
    M, m, C = X['curve']['small']['side'], X['curve']['small']['m'], X['curve']
    F_ = {}
    for a in range(M):
        for b in range(M):
            q = (math.sin(2 * math.pi * a / M), math.sin(2 * math.pi * b / M), m + math.cos(2 * math.pi * a / M) + math.cos(2 * math.pi * b / M))
            r = math.sqrt(sum(v * v for v in q))
            F_[a, b] = [v / r for v in q]
    hop = {}
    for x in range(M):
        for y in range(M):
            d = [sum(F_[a, b][k] * cmath.exp(2j * math.pi * (a * x + b * y) / M) for a in range(M) for b in range(M)) / M ** 2 for k in range(3)]
            hop[x, y] = [[d[2], d[0] - 1j * d[1]], [d[0] + 1j * d[1], -d[2]]]                                          # 1 - 2p is h / |h|
    site = [(x, y, o) for x in range(M) for y in range(M) for o in (0, 1)]
    who = [0 if y > (M - 1) / 2 else 1 if x < (M - 1) / 2 else 2 for x, y, _ in site]
    Q = [[hop[(x - x2) % M, (y - y2) % M][o][o2] for x2, y2, o2 in site] for x, y, o in site]
    N_ = len(site)
    off = [[v if who[i] != who[j] else 0 for j, v in enumerate(r)] for i, r in enumerate(Q)]
    cols = list(zip(*off))
    S = [[sum(map(complex.__mul__, map(complex, r), map(complex, k))) / 2 for k in cols] for r in off]
    Nn = [[((i == j) - S[i][j]) if who[i] == who[j] else S[i][j] for j in range(N_)] for i in range(N_)]
    total = .5 * (sum(gs.logdet([[Nn[i][j] for j in range(N_) if who[j] == k] for i in range(N_) if who[i] == k]) for k in range(3)) - gs.logdet(Nn))
    ok('insulator: GM2 of a square with 8 places a side and periodic edges comes out the same by other code', abs(total - C['small']['all']) < 1e-9, '%.10f, difference %.1e' % (total, abs(total - C['small']['all'])))
    T_, B = dict(zip(C['m'], C['T'][1])), C['best']['all']
    below = [v for v in C['m'] if T_[v] < U]
    far = [v for v, a, b in zip(C['m'], *C['T']) if abs(b / a - 1) > .01]
    ok('insulator: up to m = 2 the curve stays above the bound that is proved, and it falls below one eighth of log 2 at four numbers m, by 0.26 percent at most', all(T_[v] > X['bound'] for v in C['m'] if v < 2) and below[:4] == [1.55, 1.6, 1.65, 1.7] and min(below[4:]) > 2 and min(T_[v] for v in C['m'] if v < 2) == T_[1.65] and abs(T_[1.65] / U - .99744) < 1e-5, '%.5f at m = 1.65' % (T_[1.65] / U))
    ok('insulator: that value does not depend on the size of the square', [a for a, _ in B] == [16, 24, 32, 40] and abs(B[3][1] - B[2][1]) < 1e-8 and abs(B[3][1] - B[1][1]) < 2e-6 and B[3][1] < 4 * U and abs(B[2][1] / 4 - T_[1.65]) < 1e-8, ' '.join('%d: %.5f' % (a, b / U) for a, b in B))
    ok('insulator: where the size matters, the point is near m = 0 or m = 2', all(v <= .15 or 1.9 <= v <= 2.25 for v in far), far)
    least = min(X['markov']['gaps']) / 2
    ok('insulator: the Markov gap of these squares stays above the number that is expected for it, by as much as the note says', 'the gap is at least %d percent larger, for seven numbers $m$' % int(100 * (least - 1)) in read(os.path.join(ATLAS, 'GAUSSIAN.md')) and len(X['markov']['m']) == 7, '%.4f times this number' % least)
    # the least value: b and c are a, turned by thirds, so the twist is a real matrix: three times the entries of a on every third diagonal
    Y, rows = X['least'], X['least']['rows']
    k_ = len(rows)
    a = [[rows[max(i, j)][min(i, j)] for j in range(k_)] for i in range(k_)]
    chain = [[1 / 3 if i == j else -9 / (8 * math.pi) * math.sin(2 * math.pi * (i - j) / 3) / ((i - j) * ((i - j) ** 2 - 2.25)) for j in range(k_)] for i in range(k_)]
    times = lambda A, B_: [[math.fsum(x * y for x, y in zip(r, col)) for col in zip(*B_)] for r in A]
    def value3(a):
        I3 = lambda M_, s, t: [[s * v + t * (i == j) for j, v in enumerate(r)] for i, r in enumerate(M_)]
        two = times(a, a)
        W = [[3 * v if (i - j) % 3 == 1 else 0. for j, v in enumerate(r)] for i, r in enumerate(a)]
        return 1.5 * gs.logdet([[2 * x - 2 * y + (i == j) for j, (x, y) in enumerate(zip(r, q))] for i, (r, q) in enumerate(zip(two, a))]) - gs.logdet(I3(times(list(zip(*W)), W), 2 / 3, 1 / 3)), W
    e = gs.eigen(a)[0]
    ok('insulator: the matrix of the least state is positive, and with its two turns it adds up to 1', min(e) > -1e-8 and max(e) < 1 + 1e-8 and all(abs(a[i][j] - (i == j) / 3) < 1e-9 for i in range(k_) for j in range(k_) if (i - j) % 3 == 0), 'least eigenvalue %.1e' % min(e))
    (v, W), (v0, _) = value3(a), value3(chain)
    ok('insulator: the least value at one meeting point comes out the same by the formula of Theorem 13 (b)', abs(v - v0 / 2 - Y['value']) < 1e-6 and abs(v0 / 2 - Y['start']) < 1e-6 and X['bound'] < Y['value'] < U, '%.7f, that is %.5f of one eighth of log 2; before the search %.5f' % (v - v0 / 2, (v - v0 / 2) / U, v0 / 2 / U))
    ends = []
    for A, Bt in ((W, list(map(list, zip(*W)))), (list(map(list, zip(*W))), W)):
        lam, vec = gs.eigen(times(Bt, A))
        q = min(range(k_), key=lambda i: lam[i])
        f = [vec[i][q] for i in range(k_)]
        ends.append((sum(i * x * x for i, x in enumerate(f)), lam[q], sum(sum(x * y for x, y in zip(r, f)) ** 2 for r in Bt)))
    ends.sort()
    ok('insulator: its twist has a kernel at the changed end, and the other twist makes the vector shorter by the square root of 1/2', ends[0][1] < 1e-9 and ends[0][0] < 6 and abs(ends[0][2] - .5) < 1e-4 and abs(Y['half'] - .5) < 1e-4, 'the square of the length is %.5f, the eigenvalue %.0e, the middle at place %.1f' % (ends[0][2], ends[0][1], ends[0][0]))
    ok('insulator: twelve random searches, all on a shorter chain, end at the same value', len(Y['tries']) == 12 and min(s for s, _ in Y['tries']) > 5 and all(abs(t - .9845) < 1e-4 for _, t in Y['tries']), 'from %.1f to %.1f at the start' % (min(Y['tries'])[0], max(Y['tries'])[0]))
    t = read(os.path.join(ATLAS, 'plates', 'papers.svg'))
    sheets = [(k, float(sc), [(float(a) + float(w) / 2, float(b) + float(w) / 2, float(w)) for a, b, w in re.findall(r'<rect x="([\d.-]+)" y="([\d.-]+)" width="([\d.]+)"', body)]) for k, sc, body in re.findall(r'<g data-share="(\w+)" data-scale="([\d.e+-]+)">(.*?)</g>', t, re.S)]
    M, u = X['maps']['star|1'], (300 - 8) / L
    far = 0.
    for k, sc, R in sheets:
        got = {(round((x - 4) / u - .5), L - 1 - round((y - 4) / u - .5)): w * w / sc for x, y, w in R}
        far = max([far] + [abs(got.get((i // L, i % L), 0) - v) for i, v in enumerate(M[k])])
    ok('papers.svg: in the squares cut in three every area is the share of its place, one scale for the orbital and its partner', [k for k, _, _ in sheets] == ['g', 'f', 'gm'] and sheets[0][1] == sheets[1][1] and far < max(M['f']) * 3e-3, 'largest difference %.0f millionths, %s squares' % (far, [len(r) for _, _, r in sheets]))
    curves = [([float(v) for v in a.split(',')], [(float(m), float(x), float(y)) for m, x, y in re.findall(r'data-m="([\d.]+)" cx="([\d.-]+)" cy="([\d.-]+)"', body)]) for a, body in re.findall(r'<g data-points="([^"]+)">(.*?)</g>', t, re.S)]
    same('papers.svg: points in the two charts of the insulator', [[m for m, _, _ in p] for _, p in curves], [[v for v in C['m'] if T_[v] <= .2], [v for v in C['m'] if 1.2 <= v <= 1.9]])
    ok('papers.svg: each of these points is at its value', all(abs(x0 + m * kx - x) < .003 and abs(y0 - T_[m] / q * ky - y) < .003 for q, ((x0, y0, kx, ky), p) in zip((1, U), curves) for m, x, y in p))


def islands_page(p):
    X, c, q = read_js('islands.js'), p['counts'], p['probe']
    N = len(X['role'])
    same('islands: columns, and quotes in the list of lanes', [c['columns'], c['lanes']], [N, len(X['lanes'])])
    tie = lambda i, j: min(X['commit'][i], X['commit'][j]) >= 0 and X['lane'][i] != X['lane'][j] and X['commit'][i] != X['commit'][j] and '2' not in (X['past'][X['commit'][i]][X['commit'][j]], X['past'][X['commit'][j]][X['commit'][i]])
    same('islands: pairs in nearly the same words without a record of reading', c['copies'], sum(a >= 8500 and tie(i, j) for a, i, j in X['edges']))
    ok('islands: every column is drawn as high as its number, each in a place of its own', q['height'] < 1e-4 and q['places'] == q['n'] == len(X['cells']) // 4, '%d cells, largest difference %.1e' % (q['n'], q['height']))
    want = Counter({str(k + 1): v for k, v in Counter(X['role']).items() if k >= 0})
    want['0'], want['10'] = sum(k == -1 for k in X['role']), sum(k == -2 for k in X['role'])
    want['ground'] = q['n'] - N
    same('islands: columns by colour', {k: v for k, v in sorted(q['tones'].items())}, dict(sorted(want.items())))
    ok('islands: the pieces of land that are drawn are the groups that the panel counts, and the sheet stands at the level', all(a == b and same_ and sheet for _, a, b, same_, sheet in q['levels']), [v[:2] for v in q['levels']])
    back = {}
    for n in read_js('claims.js')['nodes']:
        for i in n['cites']:
            back.setdefault(i, []).append(n['id'])
    known = {r['id'] for r in read_js('records.js')}
    same('islands: the claims that each quote backs', {i: sorted(x[0] for x in l) for i, l in X['claims'].items()}, {i: sorted(l) for i, l in back.items() if i in known})
    ok('islands: a quote shows the claims that it backs, and says that its colour is the label of an AI reader', len(q['backs']) >= 15 and all(sorted(l) == sorted(back[i]) and t for i, l, t in q['backs']), '%d quotes opened' % len(q['backs']))
    ok('islands: a quote that names a hypothesis in its own words says so beside its label', '\u201chypothesis\u201d' in q['put'], q['put'])
    ok('islands: no name covers another', q['names'] > 5 and q['covered'] == 0, '%d names' % q['names'])
    R = read_js('records.js')
    same('islands: columns in colour for each question', sorted(q['questions']), ['O%d:%d' % (k, sum('O%d' % k in (r['obligations'] or []) for r in R)) for k in (1, 2, 3, 4)])
    for k in p.get('keys', []):
        ok('islands, keyboard: ' + k['name'], {'the slider works from the keyboard': '14' in str(k['got']) or 'group' in str(k['got']), 'and back to the lowest level': 'group' in str(k['got']), 'Enter on a group opens one of its quotes': str(k['got']).isdigit()}[k['name']], str(k['got'])[:60])


def corrections_page(p):
    X, c, q = read_js('corrections.js'), p['counts'], p['probe']
    short = lambda n: re.sub(r'^.*/', '', n)[:-3]
    many = Counter(short(D['name']) for D in X['docs'])
    docs = {D['name'][:-3] if many[short(D['name'])] > 1 else short(D['name']): D for D in X['docs']}
    S = docs['STATE']
    same('corrections: documents, passages, editions and changes of STATE, findings, withdrawn entries', [c[k] for k in ('documents', 'passages', 'editions', 'changes', 'findings', 'withdrawn')],
         [len(X['docs']), len(S['lines']), len(S['editions']), sum(len(v) - 1 for _, _, v in S['lines']), len(X['findings']), len(re.findall(r'data-withdrawn="', read(os.path.join(ATLAS, 'plates', 'corrections.svg'))))])
    plain = lambda t: re.sub(r'\d+(?:[.,]\d+)*', '#', t)
    ids = {f['id'] for f in X['findings']}
    tags = lambda t: {i for i in re.findall(r'(?<![\w-])([A-Z]{1,3}\d{0,2}[a-z]?-\d{2,3})(?![\w-])', t) if i in ids}
    steps = [[(X['words'][a[1]], X['words'][b[1]]) for _, _, v in D['lines'] for a, b in zip(v, v[1:])] for D in X['docs']]
    only = [sum(plain(a) == plain(b) and not tags(b) - tags(a) for a, b in s) for s in steps]
    said = {i for s in steps for a, b in s for i in tags(b) - tags(a)}
    out_ = sum(l[1] < len(D['editions']) - 1 for D in X['docs'] for l in D['lines'])
    right = sum(f['grade'] == 'confirmed' for f in X['findings'])
    nn = lambda v: format(v, ',')
    ok('corrections: the numbers in the first sentence: faults apart from what was found right, and changes of numbers apart from changes of words', all(w in c['sub'] for w in ('%d audits found %s faults and gaps, and %d times that something is right' % (len(X['audits']), nn(len(X['findings']) - right), right), 'changed %s times, and only its numbers %s times' % (nn(sum(map(len, steps)) - sum(only)), nn(sum(only))), '%s passages were taken out' % nn(out_))), c['sub'][:260])
    same('corrections: changes of numbers only, in STATE', c['nums'], only[X['docs'].index(S)])
    high = [f for f in X['findings'] if f['grade'] == 'high']
    fate = Counter('changed' if f['id'] in said else 'named' if f['cites'] else 'unknown' for f in high)
    ok('corrections: what the texts say about each fault that an audit called high', 'The %d high ones' % len(high) in c['high'] and 'For %d a change of words names the finding' % fate['changed'] in c['high'] and re.search(r'\b%d more (is|are) named' % fate['named'], c['high']) and 'For %d no text says what was done' % fate['unknown'] in c['high'], dict(fate))
    bad = [k for k, r in q['docs'].items() if r['layers'] != [sum(a <= e <= b for a, b, _ in docs[k]['lines']) for e in range(len(docs[k]['editions']))]]
    ok('corrections: in every document each layer is crossed by as many bricks as its edition has passages', len(q['docs']) == len(docs) and not bad, bad or '%d layers' % sum(len(r['layers']) for r in q['docs'].values()))
    ok('corrections: every brick is as wide as it has words and as high as it lived', all(r['wide'] < 1e-2 and r['tall'] < 1e-4 and r['out'] == 0 and r['same'] == 0 for r in q['docs'].values()), '%d bricks and plates' % sum(sum(r['kinds'].values()) for r in q['docs'].values()))
    ok('corrections: solid are exactly the plates and the passages that were taken out', all(r['solid'] == sum(r['kinds'].get(k, 0) for k in ('named', 'other', 'num', 'out')) for r in q['docs'].values()))
    ok('corrections: every difference, put together again, is the old and the new text', q['bad'] == 0 and q['diffs'] == sum(len(v) - 1 for D in X['docs'] for _, _, v in D['lines']), '%d differences' % q['diffs'])
    got = [str(k['got']) for k in p.get('keys', [])]
    ok('corrections, keyboard: the slider reaches both ends, and Enter opens a passage', got[0].startswith('edition 1 of') and got[1].startswith('edition %d of' % len(S['editions'])) and int(got[2].split()[0]) > 1, '; '.join(got))


def papers_page(p):
    X, c, q = read_js('papers.js'), p['counts'], p['probe']
    ins_ = q['chern']
    ok('papers, insulator: every column is as high as its share, in one scale for the three pictures, both cuts and all four insulators', ins_['n'] == 24 and ins_['off'] < 1e-4 and ins_['places'] < 1e-3, 'largest difference %.1e, %d pictures' % (ins_['off'], ins_['n']))
    ok('papers, insulator: no column of an orbital where the Chern number is 0', ins_['none'] == 0 and ins_['words'])
    ok('papers, insulator: the cuts run where the parties change', ins_['cuts'], ins_['cuts'])
    pr, st = ins_['price'], X['price']['states']
    x0, y0, dx, dy = pr['frame']
    ok('papers, insulator: every dot in the chart of prices stands at its state, and none lies below the drawn bound', len(pr['dots']) == len(st) and all(abs(a - x0 - r[4] * dx) < 2e-3 and abs(y0 - b - r[5] * dy) < 2e-3 for (a, b), r in zip(pr['dots'], st)) and pr['below'] == 0, '%d dots' % len(st))
    low, IN = lambda s: (lambda a: .5 * math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4)) if a > 0 else 0.)((1 - 2 * s) / 3), read_js('insulator.js')['maps']
    bad = [k for k, t in ins_['say'].items() if (['%.3f' % (2 * low(IN[k]['least'][0])), '%.3f' % IN[k]['sums']['gm']] != re.findall(r'(\d\.\d{3})(?=\.|\. |$)', t)[-2:] if IN[k]['least'][0] < .5 else 'nothing must be paid. It has %.4f.' % IN[k]['sums']['gm'] not in t)]
    ok('papers, insulator: for each square the page says what its least singular value costs, and what it has', len(ins_['say']) == 8 and not bad, bad or '; '.join(sorted({t.split('GM2 of ')[-1] for t in ins_['say'].values()})))
    same('papers: claims, quotes and cards on the page', [c['claims'], c['quotes'], c['cards']], [len(X['claims']), sum(len(v['quotes']) for v in X['claims']), 3])
    ok('papers: the formula in the local parities and the formula in the four probabilities agree', q['same'] < 1e-12, q['same'])
    w, b = q['cloud'], q['box']
    ok('papers, ball in a box: with s = 1 the two volumes give GM2, and with s = 3/2 the third moment and the three traces, at random states', w['n'] == 3000 and w['gm'] < 1e-10 and w['three'] < 1e-10, 'largest differences %.1e and %.1e, %d states' % (w['gm'], w['three'], w['n']))
    ok('papers, ball in a box: no ellipsoid is larger than the ball; while s grows the value divided by s^2 never falls, and it stays above one sixteenth of the sum', w['fall'] < 1e-12 and w['low'] > -1e-12 and w['thin'] > 0 and w['off'] < 1e-10, 'largest fall %.1e, least distance to the bound %.1e' % (w['fall'], w['low']))
    ok('papers, ball in a box: the solid is the ellipsoid of the correlations, each dot lies where it touches its side, and the two steps are as long as the correlations', b['n'] == 15 and b['shape'] < 1e-3 and b['dots'] < 1e-5 and b['steps'] < 1e-3, b)
    same('papers: names without a word, in any exhibit', q['empty'], 0)
    f4 = q['four']
    import math as m4
    def share(w):
        t = sum(w)
        return sum(m4.log((v / t) ** 2 + (1 - v / t) ** 2) for v in w) / 2 - m4.log(sum((v / t) ** 2 for v in w))
    ok('papers, four parties: every point of the drawn surface has the chosen value, in one piece at each level, and the slope used for the light is its slope', f4['off'] < 2e-3 and f4['slope'] < 1e-6 and f4['pieces'] == [1, 1, 1, 1] and f4['made'] > 4000, 'largest difference %.1e, %d points' % (f4['off'], f4['made']))
    ok('papers, four parties: no state is below zero, the states of two parties are at zero, and none is above the even one', f4['low'] > 0 and f4['edge'] < 1e-12 and f4['high'] <= f4['top'] + 1e-12 and abs(f4['top'] - m4.log(4) - 2 * m4.log(5 / 8)) < 1e-12, 'from %.1e to %.4f' % (f4['low'], f4['high']))
    ok('papers, four parties: the value at five states, from the formula in Python', all(abs(v - share(w)) < 1e-12 for w, v in f4['some']))
    ok('papers: every point of the drawn surface has the chosen amount', q['off'] < 2e-3, q['off'])
    ok('papers: the slope used for the light is the slope of the amount', q['slope'] < 1e-6, q['slope'])
    same('papers: pieces of the solid below, between and above the passes', q['pieces'], [2, 2, 1, 1, 1])
    same('papers: its Euler number, by counting corners, edges, sides and cells: 1 + (4 - 6), then four bridges, then six walls', q['euler'], [-1, -1, -5, 1, 1])
    ok('papers: each of the 24 states lies in the middle of its line, for every turn in the fourth dimension', q['middle'] < 1e-9, q['middle'])
    ok('papers: the weights of the hidden states add up to 1, and one is below zero exactly above visibility 1/2', q['weights'])
    ok('papers: the cut shows the square of the chosen party, with its contour lines', q['cut'] == [[0, 1], [1, 1], [2, 1]] and q['lines'] > 800, '%s, %d pieces of line' % (q['cut'], q['lines']))
    ok('papers: the page says that the verdicts are agent-written and that no human expert has reviewed them', q['honest'])
    for k in p['keys']:
        ok('papers, keyboard: ' + k['name'], {'Enter on a tab opens the exhibit': k['got'] == 'gauss', 'the slider works from the keyboard': str(k['got']).startswith('The whole tetrahedron')}[k['name']], str(k['got'])[:60])


def results_page(p, name='results'):
    """one of the two papers as a page; they share the code and the contract"""
    X, c, q = read_js(name + '.js'), p['counts'], p['probe']
    ids = [b['id'] for s in X['doc'] for b in s['blocks'] if 'kind' in b]
    same(name + ': statements and definitions on the page, in order', c['statements'], ids)
    ok(name + ': every formula is set, and no raw markup is left', c['bad'] == 0 and c['raw'] == 0 and c['math'] > 200, '%d formulas' % c['math'])
    ok(name + ': no formula is wider than its column', not c['wide'], ', '.join(c['wide']) or '')
    ok(name + ': no dead link, and every record opens', not q['dead'] and not q['records'])
    n = len([i for i in ids if not i.startswith('definition')])
    same(name + ': statements that say "Review by a human expert: None yet"', q['none'], n)
    same(name + ': Lean theorems named in the margins', c['lean'], sum(len(v['names']) for v in X['lean'].values()))
    same(name + ': works in the list', c['refs'], len(X['refs']))
    same(name + ': figures drawn', c['figures'], len([1 for s in X['doc'] for b in s['blocks'] for l, _ in b.get('parts', []) if re.match(r'Figure \d$', l)]))
    if name == 'gaussian':
        import gaussian as gs
        from fractions import Fraction as F
        worst, yaw, pitch = 0., -.52, .34
        c, s, e, g = math.cos(yaw), math.sin(yaw), math.cos(pitch), math.sin(pitch)
        right, up, near = (c, -s, 0), (-s * g, -c * g, e), (-1, 1, 1)
        dot = lambda u, v: sum(x * y for x, y in zip(u, v))
        for S, B in zip(X['picture'], q['boxes']):
            v = [math.sqrt(a / b) for a, b in S['p']]
            E, two = gs.ellipsoid([F(x).limit_denominator(10 ** 9) for x in v])
            uv = [[v[j] * v[k] + sg * v[0] * v[i] for i, j, k in ((1, 2, 3), (2, 1, 3), (3, 1, 2))] for sg in (-1, 1)]
            C = [[float(i == j) for j in range(3)] for i in range(3)]
            for i, j in ((0, 1), (1, 2), (2, 0)):
                C[i][j] = C[j][i] = 2 * uv[0][i] * uv[1][j] / math.sqrt(E[i] * E[j])
            on = lambda u: [dot(r, u) for r in C]
            for w in range(24):                                            # the half width of the drawn outline in 24 directions, against that of the projected ellipsoid
                d = [math.cos(w * math.pi / 24), math.sin(w * math.pi / 24)]
                u, t = [d[0] * a + d[1] * b for a, b in zip(right, up)], w * math.pi / 24 - math.radians(B['turn'])
                worst = max(worst, abs(math.sqrt(dot(u, on(u))) - math.hypot(B['rx'] * math.cos(t), B['ry'] * math.sin(t))))
            for i, z in enumerate(B['dots']):
                place = [near[i] * C[i][j] for j in range(3)]
                worst = max(worst, abs(dot(right, place) - z[0]), abs(dot(up, place) - z[1]))
            worst = max(worst, *(abs(a - b) for a, b in zip(B['c'], (C[0][1], C[1][2], C[2][0]))), abs(1 + 2 * C[0][1] * C[1][2] * C[2][0] - C[0][1] ** 2 - C[1][2] ** 2 - C[2][0] ** 2 - S['ratio'][0] / S['ratio'][1]))
        ok('gaussian, Figure 1: in each box the outline is that of the ellipsoid, from 24 directions, each dot is where it touches its side, and the square of the quotient of the volumes is Z over the three purities', len(q['boxes']) == len(X['picture']) == 3 and worst < 2e-3, 'largest difference %.1e' % worst)
    for k in p.get('keys', []):
        ok(name + ', keyboard: ' + k['name'], {'Enter on a record id opens the record': len(str(k['got'])) > 20, 'Escape closes it': k['got'] == 'false'}[k['name']], str(k['got'])[:60])


def tour_check(G):
    """the reading path: every link opens what the step speaks of, every number is counted, and nothing is cut on a phone"""
    steps = jload(os.path.join(HERE, 'tour.json'))['steps']
    same('reading path: the steps of tools/tour.json are on the pages', [(s['page'], s['at'], s['title'], s['text']) for s in steps], [(s['page'], s['at'], s['title'], s['text']) for s in read_js('meta.js')['tour']])
    href = lambda k: '%s?tour=%d%s' % (steps[k]['page'], k + 1, '#' + steps[k]['at'] if steps[k]['at'] else '')
    C, n = read_js('corrections.js'), lambda v: format(v, ',')
    num = dict(claims=n(len(read_js('claims.js')['nodes'])), trials=n(len(read_js('join.js')['cases'])), inside=n(sum(len(x['cases']) for x in read_js('join.js')['sets'] if len(x['of']) == 1)), across=n(sum(len(x['cases']) for x in read_js('join.js')['sets'] if len(x['of']) > 1)), results=n(len(read_js('ledger.js')['results'])), alone=n(sum(not r['needs'] for r in read_js('ledger.js')['results'])), lanes=n(len(read_js('lanes.js')['lanes'])), audits=n(len(C['audits'])), findings=n(len(C['findings'])), faults=n(sum(f['grade'] != 'confirmed' for f in C['findings'])))
    for i, (s, g) in enumerate(zip(steps, G)):
        want = s['title'] + (' ' if s['title'][-1] in '?!' else '. ') + re.sub(r'\{(\w+)\}', lambda m: num[m[1]], s['text'])
        ok('reading path, step %d: %s' % (i + 1, s['title']), not g['log'] and s['want'] in g['shows'] and g['text'] == want and g['next'] == (href(i + 1) if i + 1 < len(steps) else 'index.html') and g['wide'] <= 0 and all(h >= 320 for h in g['stage']), {k: g[k] for k in ('shows', 'next', 'wide', 'high', 'stage', 'log')} if s['want'] in g['shows'] and g['text'] == want else g)
    ok('reading path: no step is longer than 330 letters', all(len(s['text']) <= 330 for s in steps), max(len(s['text']) for s in steps))


def home_page(p):
    c, cl, X = p['counts'], read_js('claims.js'), read_js('results.js')
    t = re.sub(r'\s+', ' ', c['said'])
    ok('home: says at the top that agents wrote it, that no human expert has reviewed it, and that it makes no claim about physics', 'Agent-written research notes. No human expert has reviewed them. They make no claim about physics.' in t)
    ok('home: quotes F1, F2 and the verdict', all(q['text'].replace('`', '') in t for q in read_js('meta.js')['primitives']) and 'under the existing primitives, none of the four is forced.' in t)
    same('home: the same number of claims in both places', c['claims'], [str(len(cl['nodes']))] * 2)
    eye, NB, role = read_js('meta.js')['eye'], {n['id']: n for n in cl['nodes']}, dict(countermodel='Countermodel', derived='Derived under its premises', supplied='Supplied')
    place = lambda i: ['%.2f%%' % (100 * v) for v in eye[i]]
    spot = {i: [l, x, y] for i, l, x, y in c['spots']}
    ok('home: every ball and every cage of the picture of the verdict is a link that says its claim and its role, at the place where the camera saw it', sorted(spot) == sorted(i for i in eye if i in NB and i != 'Q-join') and all(l.startswith('%s. %s.' % (NB[i]['short'], role[NB[i]['status']])) and [round(float(v[:-1]), 1) for v in (x, y)] == [round(float(v[:-1]), 1) for v in place(i)] for i, (l, x, y) in spot.items()), '%d links' % len(spot))
    same('home: the names on the parts of the slab, and on the open question', [t for t, _, _ in c['parts']], ['%s %snot fixed' % (o, re.search(r"%s: \{ name: '([^']+)'" % o, read(os.path.join(ATLAS, 'assets', 'atlas.js'))).group(1)) for o in ('O1', 'O2', 'O3', 'O4')] + ['Open: do the least supplies join into one contract?'])
    up, B = {e['source'] for e in cl['edges'] if e['target'] == 'Q' and e['kind'] == 'rests'}, {n['id']: n for n in cl['nodes']}
    want = []
    for o in ('O1', 'O2', 'O3', 'O4'):
        L = [B[i] for i in up if B[i]['obligation'] == o]
        k = sum(n['recheck'] != 'none' for n in L)
        want.append('%d countermodels. ' % len(L) + ('%d of them rechecked by the deep pass, an AI agent: ' % k if k else 'Written proofs, reported. None rechecked.'))
    ok('home: each badge in words, with no more checking than the countermodels that carry the answer have', len(c['badges']) == 4 and all(b.startswith(w) for b, w in zip(c['badges'], want)), '; '.join(c['badges']))
    V_ = {v: re.search(r"\{ id: '%s', .*?count: ['`](.*?)['`]" % v, read(os.path.join(ATLAS, 'assets', 'atlas.js'))).group(1) for v in ('papers', 'worlds', 'join', 'ledger')}
    P_, number = read_js('papers.js'), dict(Forty=40, Eighteen=18, five=5)
    ok('home: the numbers under the cards are those of the pages', V_['papers'] == '%d claims with their sources, six exhibits in numbers' % len(P_['claims']) and len(re.findall(r'<button data-id="(?!all)', read(os.path.join(ATLAS, 'papers.html')))) in (0, 6) and number[V_['join'].split()[0]] == len(read_js('join.js')['cases']) and number[V_['ledger'].split()[0]] == len(read_js('ledger.js')['results']) and 'All %d worlds' % len(read_js('worlds.js')['worlds']) in V_['worlds'], V_)
    same('home: every view has its marks in the key', sorted(c['contracts']), sorted(read_js('encodings.js')['views']))
    R_ = read_js('problems.js')
    flat = lambda t: re.sub(r'\s+', ' ', t)
    ok('home: every open problem with its question, what is known, and its links', [q[0] for q in c['problems']] == [p['id'] for p in R_] and all(flat(p['ask']) in flat(q[1]) and flat(p['known']) in flat(q[1]) and p['settle'][1:] in flat(q[1]) and q[2] == [l[0] for l in (p['link'], p.get('more')) if l] and q[3] == ('%s/%s' % (p['range']['low'], p['range']['high']) if 'range' in p else '') for p, q in zip(R_, c['problems'])), len(R_))
    S = [b for s in X['doc'] for b in s['blocks'] if 'kind' in b]
    Y = read_js('gaussian.js')
    whole = lambda X: sum(not re.search(r'\b(not|hypothesis)\b', l['not_'], re.I) for l in X['lean'].values())
    numbers = lambda X: (lambda B: [len(B), sum(b['kind'] != 'Definition' for b in B), whole(X), len(X['lean']) - whole(X), len(X['tested']), len(X['refs']), 0])([b for s in X['doc'] for b in s['blocks'] if 'kind' in b])
    same('home: the numbers of the cards for the two papers', c['paper'], numbers(X) + numbers(Y))


def tone_checks():
    """in dark mode the tones turn round: what is black on paper is white on a dark ground. So a word for a tone must turn too, or it names the wrong marks"""
    say()
    say('4d6. Words for tones')
    E = read_js('encodings.js')
    fixed = ('algebra', 'twins', 'worlds')                                       # these pages keep the same lamps and tones in both modes
    bare = re.compile(r'(?<![{\w-])(black|dark|darker|darkest|pale|paler|palest)(?![}\w-])', re.I)
    ok('key: a word for a tone that turns round in dark mode stands in braces, so that each mode shows its own word', not (b := ['%s: %s' % (v, r['look']) for v, rows in E['views'].items() if v not in fixed for r in rows if bare.search(r['look'] + ' ' + r['fact'] + ' ' + r['map'])]), b or '%d rows' % sum(len(r) for v, r in E['views'].items() if v not in fixed))
    left = []
    for f in ('corrections', 'papers', 'islands', 'lanes', 'shares', 'ledger', 'join', 'claims', 'results', 'home'):
        t = re.sub(r'/\*.*?\*/|(?m:^\s*//.*$)', '', read(os.path.join(ATLAS, 'assets', f + '.js')), flags=re.S)
        left += ['%s: %s' % (f, m.group(0)) for m in re.finditer(r"[A-Za-z]+[,.:]? (?:black|dark|pale|Black|Dark|Pale)[ :]+[a-z]+[^'`]{0,20}|(?<=[ '`>])(?:Black|Dark|Pale)[ :][a-z]+ ?[a-z]*", t) if 'pale rim of the strands' not in m.group(0)]
    ok('pages: the same for every sentence in the scripts of the pages whose tones turn', not left, left[:6] or '10 scripts')
    L = {t: {r: palette_contrast(E['hex'][t][r], E['hex'][t]['surface']) for r in E['colour']['roles']} for t in ('light', 'dark')}
    at = {r: sum(x['at']) for r, x in E['colour']['roles'].items()}
    ok('colours: in light mode and in dark mode a mark that stands out more has more shown', all(L[t][a] > L[t][b] for t in L for a in at for b in at if at[a] > at[b]), {t: {r: round(v, 1) for r, v in x.items()} for t, x in L.items()})


def palette_contrast(a, b):
    import palette
    return palette.contrast(a, b)


def verdict_checks():
    """the first picture of the home page: what stands under the slab, its signs, rings and break lines against the claim graph, and one camera behind the names and the links"""
    say()
    say('4d8. The verdict as one object')
    V, C = read_js('verdict.js'), read_js('claims.js')
    N, at, G = {n['id']: n for n in C['nodes']}, V['at'], V['solid']['groups']
    under = lambda i: [e['source'] for e in C['edges'] if e['kind'] == 'rests' and e['target'] == i]
    todo, got = under('Q'), []
    while todo:
        got.append(todo.pop())
        todo += under(got[-1])
    same('verdict: below the slab stand exactly the claims that carry it, and what they rest on', sorted(i for i in at if i in N and i != 'Q-join'), sorted(got))
    tags = lambda f: Counter(t for g in G if f(g) for t in g['tags'])
    is_ = lambda r: {i for i in got if N[i]['status'] == r}
    same('verdict: one half ball for each countermodel, one ball for each derived claim, eight corners for each premise', [tags(lambda g: g['kind'] == 'half'), tags(lambda g: g['kind'] == 'ball' and g['mat'] == 'derived'), tags(lambda g: g['kind'] == 'ball' and g['mat'] == 'supplied')], [Counter(is_('countermodel')), Counter(is_('derived')), Counter({i: 8 for i in is_('supplied')})])
    bare = {i for i in got if N[i]['status'] != 'supplied' and not under(i)}
    same('verdict: a break line under exactly the claims for which the graph draws no support', sorted(set(tags(lambda g: g['name'] == 'no support is drawn'))), sorted(bare))
    ring = lambda w: set(tags(lambda g: g['name'] == 'rechecked by the deep pass: ' + w))
    same('verdict: a whole ring and half a ring', [ring('all of it'), ring('a part')], [{i for i in got if N[i]['recheck'] == k} for k in ('full', 'part')])
    slabs = [(d[0], d[3]) for g in G if g['kind'] == 'slab' for d in g['data']]
    ok('verdict: four equal parts, and each countermodel hangs from the part of its own question', len(slabs) == 4 and len({w for _, w in slabs}) == 1 and all(abs(at[i][0] - slabs[int(N[i]['obligation'][1]) - 1][0]) < slabs[0][1] / 2 for i in under('Q')), slabs)
    rods = tags(lambda g: g['mat'] == 'open' and g['kind'] == 'rod')
    same('verdict: the frame of the open question has its two long upper edges broken', rods, Counter({'Q-join': 12 + 2}))
    # one camera: the claims stand in one plane, so four of them fix the map from that plane to the picture, and all the others must obey it
    eye, L = read_js('meta.js')['eye'], sorted(got)
    far = sorted(L, key=lambda i: (at[i][0], at[i][1]))
    four = ['O1-happen', 'R6-hist', 'S-lift', 'S-acc']
    M = []
    for i in four:
        (x, y, _), (u, v) = at[i], eye[i]
        M += [[x, y, 1, 0, 0, 0, -u * x, -u * y, u], [0, 0, 0, x, y, 1, -v * x, -v * y, v]]
    for c in range(8):
        p = max(range(c, 8), key=lambda r: abs(M[r][c]))
        M[c], M[p] = M[p], M[c]
        M[c] = [a / M[c][c] for a in M[c]]
        for r in range(8):
            if r != c:
                M[r] = [a - M[r][c] * b for a, b in zip(M[r], M[c])]
    h = [m[8] for m in M] + [1]
    see = lambda x, y: [(h[k] * x + h[k + 1] * y + h[k + 2]) / (h[6] * x + h[7] * y + 1) for k in (0, 3)]
    off = max(abs(a - b) for i in far for a, b in zip(see(*at[i][:2]), eye[i]))
    ok('verdict: one camera saw all the claims where the names and the links stand', off < 2e-3 and len(far) == len(got), 'at most %.2f%% of the picture off, %d claims, 4 of them used to find the camera' % (100 * off, len(far)))
    O = [eye[o] for o in ('O1', 'O2', 'O3', 'O4')]
    ok('verdict: the four parts stand in one line at equal distances in the picture too, and the open question above them', max(abs(p[1] - O[0][1]) for p in O) < 1e-3 and max(abs((b[0] - a[0]) - (O[1][0] - O[0][0])) for a, b in zip(O, O[1:])) < 1e-3 and eye['Q-join'][1] < O[0][1], O)


def problems_checks():
    """the open problems: every sentence that calls something open, the counted trials, the bounds, and where the links lead"""
    say()
    say('4d5. The open problems on the home page')
    X, J, g = read_js('problems.js'), read_js('join.js')['cases'], read(os.path.join(ATLAS, 'GAUSSIAN.md'))
    lines = {f: read(os.path.join(ATLAS if f.endswith(('RESULTS.md', 'GAUSSIAN.md')) else REPO, f.replace('visual-atlas/', ''))).splitlines() for f in {q['at'].rsplit(':', 1)[0] for p in X for q in p['quotes']}}
    same('open problems: sentences that do not stand where the page says', [q['words'][:80] for p in X for q in p['quotes'] if q['words'] not in lines[q['at'].rsplit(':', 1)[0]][int(q['at'].rsplit(':', 1)[1]) - 1]], [])
    k = next(p for p in X if p['id'] == 'join')['known']
    ok('open problems: the numbers of the trials', 'There are %d trials on record. In %d the supplies fit, in %d they do not' % (len(J), sum(c['out'] == 'fits' for c in J), sum(c['out'] in ('clash', 'record') for c in J)) in k and not any(len(c['sets']) == 4 for c in J), k[:90])
    r = {p['id']: p['range'] for p in X if 'range' in p}
    f = lambda a: .5 * math.log1p(a * a * (1 - a) ** 2 * (3 + 2 * a + a * a) / (1 + 4 * a ** 3 + 3 * a ** 4)) / (6 * a * a * (1 - a) ** 2)
    climbs = sum(int(re.search(w, g).group(1).replace(',', '')) for w in (r'made ([\d,]+) climbs', r'ninth one made ([\d,]+) more', r'the tenth one ([\d,]+), with'))
    ok('open problems: the bounds are those of the note', r['upper']['high'] == .2701 and 0 < max(f(i / 1e4) for i in range(1000, 3000)) - r['upper']['low'] < 1e-7 and '(d) $GM_2\\le0.2701' in g and abs(r['near']['low'] - 2 ** 1.25) < 1e-4 and r['near']['high'] == 22 and '\\le22\\,GM_2^{1/4}' in g and '$3.30\\,GM_2^{1/4}$' in g and r['near']['mark'] == 3.3, r)
    ok('open problems: the number of climbs', round(climbs, -3) == 28000 and 'about 28,000 climbs' in next(p for p in X if p['id'] == 'upper')['known'], climbs)
    import results as rs
    ids = {'results.html': {b['id'] for b in rs.items(rs.parse(read(os.path.join(ATLAS, 'RESULTS.md'))))}, 'gaussian.html': {b['id'] for b in rs.items(rs.parse(g))}, 'claims.html': {'n=' + n['id'] for n in read_js('claims.js')['nodes']}, 'shares.html': {'lot'}, 'papers.html': set(re.findall(r"'(\w+)'", re.search(r'PAPER_PARTS = \[(.*?)\]', read(os.path.join(ATLAS, 'assets', 'papers2d.js'))).group(1)))}
    to = [l[0] for p in X for l in (p['link'], p.get('more')) if l]
    ok('open problems: every link leads to a page and a place that exist', all(os.path.exists(os.path.join(ATLAS, u.split('#')[0])) and ('#' not in u or u.split('#')[1] in ids[u.split('#')[0]]) for u in to), '%d links' % len(to))
    still = {n['id'] for n in read_js('claims.js')['nodes'] if n['status'] == 'open'}
    same('open problems: every claim of the audit that is open is among them', still, {'Q-join', 'D-exp', 'L-nooccur'})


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
    ids = re.findall(r"\{ id: '(\w+)', href: '[\w.]+', (?:big: true, )?title: '[^']*', text:", read(os.path.join(ATLAS, 'assets', 'atlas.js')))
    got = {'%s-%s' % (i, t): size(os.path.join(ATLAS, 'stills', '%s-%s.webp' % (i, t))) for i in ids for t in ('light', 'dark')}
    ok('home page: every card has a picture in light and in dark, each 1680 by 720, cut from the stage itself', len(ids) == read(os.path.join(ATLAS, 'assets', 'atlas.js')).split('A.VIEWS = ')[1].split('];')[0].count("{ id: '") >= 9 and all(v == [1680, 720] for v in got.values()), ', '.join(ids))


def shares_page(p):
    import shares as sh
    X, q = read_js('shares.js'), p['probe']
    want = {k: dict(runs=len(v), points=sum(len(r['path']) for r in v)) for k, v in [('rounds', X['rounds'] + [X['swing']]), ('single', X['single']), ('rule', X['rule'] + [X['otherwise']]), ('lot', X['lot'])] + [('levels/' + s, v) for s, v in X['levels'].items()]}
    same('shares: runs and states in 3D', {k: dict(runs=v['runs'], points=v['points']) for k, v in q['cases'].items()}, want)
    same('shares: the role of each order on the page', {k: v['role'] for k, v in q['cases'].items()}, {k: {'rounds': 'derived', 'single': 'countermodel', 'rule': 'price', 'lot': 'simulated'}.get(k, 'countermodel') for k in want})
    ok('shares: a line between two complete rounds has no role, for nothing is fixed there; and on a walk a ball with the role of the result for complete rounds stands where each round ends', q['joins'] == [5] and all(a == b == len(X['levels'][s]) and near_ and t == '1' for s, a, b, near_, t in q['ends']) and len(q['ends']) == 4, [q['joins'], q['ends']])
    ok('shares: the levels of the bands are the levels of the 1,000 runs', q['bands'] < 1e-9, 'largest difference %.0e' % q['bands'])
    same('shares: balls of the cloud, and how many sit at the counted shares', q['cloud'], [1000, 1000])
    ok('shares, same shape: the place of a mix is the mix of the places', q['linear'] < 1e-9, 'largest difference %.0e' % q['linear'])
    ok('shares, nothing invented: another order of the runs in the file draws the same lines', q['same'])
    ok('shares: the recipe in the page and the recipe in the tool give the same run for all fifteen targets', q['ask'] < 2e-6, 'largest difference %.0e' % q['ask'])
    off = [s for s in q['solid'] if s[2] != s[3]]
    ok('shares, nothing hidden: at each place of the slider exactly the acts up to it are solid', not off and len(q['solid']) == 24, off[:3] or '24 places')
    R_, worst, n = {**{k: X[k] for k in ('single', 'lot')}, 'rule': X['rule'] + [X['otherwise']], 'rounds': X['rounds'] + [X['swing']], **{'levels/' + s: v for s, v in X['levels'].items()}}, 0, 0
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
        ok('shares, keyboard: ' + k['name'], {'Enter on a tab opens the order': 'After complete rounds', 'F shows the front': 'Front', 'A number key opens an order': 'Inside a round', 'An arrow key moves the slider': 'round 10'}[k['name']] in str(k['got']), k['got'])


def twins_page(p):
    X, q = read_js('twins.js'), p['probe']
    same('twins: parts inside each box in 3D', {o: v['parts'] for o, v in q.items()}, {o: [sum(len(g['data']) for g in w['groups']) for w in t['worlds']] for o, t in X['pairs'].items()})
    ok('twins: face on, the two boxes of each pair are equal in every pixel of the face', all(v['face'] == 0 for v in q.values()), ', '.join('%s %d of %s differ' % (o, v['face'], format(v['total'], ',')) for o, v in q.items()))
    ok('twins: turned, and from behind, they are not', all(min(v['turned'], v['behind']) > 5000 for v in q.values()), ', '.join('%s %s' % (o, format(v['turned'], ',')) for o, v in q.items()))
    bad = [(o, i) for o, v in q.items() for i, (a, b) in enumerate(zip(v['adds'], X['notes'][o]['adds'])) if not (a['kind'] == b['kind'] and (a['face'] > 500 and a['gone'] == [False, False] if b['kind'] == 'reading' else a['gone'] == [k in b['out'] for k in (0, 1)]))]
    ok('twins: a reading makes the faces differ, and a rule rules out the worlds that the text names', not bad and sum(len(v['adds']) for v in q.values()) == sum(len(n['adds']) for n in X['notes'].values()), bad or '%d additions' % sum(len(v['adds']) for v in q.values()))
    c = p['counts']['stats']
    ok('twins: drawing budget', c['calls'] <= 90 and c['triangles'] <= 900000, '%d draw calls, %d triangles' % (c['calls'], c['triangles']))
    for k in p['keys']:
        ok('twins, keyboard: ' + k['name'], {'Enter on a tab opens the pair': '12 first, then 34', 'F shows the boxes face on': 'Face on', 'A number key opens a pair': 'The shares even out'}[k['name']] in str(k['got']), k['got'])


def join_page(p):
    X, q, c = read_js('join.js'), p['probe'], p['counts']
    n = Counter(k['out'] for k in X['cases'])
    same('join: on the page, trials, kept records, places without a trial, corners, short strands, columns', [c[k] for k in ('trials', 'beads', 'empty', 'corners', 'tokens', 'columns')], [len(X['cases']), n['record'], sum(len(s['of']) > 2 and not s['cases'] for s in X['sets']), 4, len(X['cases']), 15])
    same('join: strands that do not run between the corners of the obligations they join', q['lost'], [])
    ok('join: a strand is broken exactly if the supplies do not fit, and a bead lies in the gap exactly for a kept record', q['form'] == [[k['out'], {'fits': 0, 'ask': 0}.get(k['out'], 1), int(k['out'] == 'record')] for k in X['cases']])
    ok('join: no two strands touch', q['near'] > 2.44, 'least distance %.2f, a strand is 2.44 thick: %s' % (q['near'], q['pair']))
    same('join: short strands with another form or colour than their trial', q['tokens'], [])
    same('join: each trial opens its own panel, with its records and the sentence of the deep pass', q['panels'], [[k['name'], k['records'], True] for k in X['cases']])
    same('join: shown alone, how many strands stay', q['only'], [n[o] for o in ('fits', 'clash', 'record', 'ask')])
    same('join: a column lists its trials, and an empty one says so', q['sets'], [[len(s['cases']), not s['cases'], str(f"{s['named']:,}")] for s in X['sets']])
    pair = [s for s in X['sets'] if len(s['of']) == 2]
    say_ = '%d trials stay inside one obligation, and %d join two. %d of these put the sign beside the source, and only %d have the measure in them.' % (sum(len(s['cases']) for s in X['sets'][:4]), sum(len(s['cases']) for s in pair), len(next(s for s in pair if s['of'] == ['O2', 'O3'])['cases']), sum(len(s['cases']) for s in pair if 'O4' in s['of']))
    ok('join: the sentences beside the grid and under the title have the right numbers', say_ in q['said'] and 'Here are the %d trials of the lanes: %d stay inside one obligation, and %d join two or three. Of these %d, %d fit and %d do not as they stand. None joins all four.' % ((len(X['cases']),) + (lambda one, more: (len(one), len(more), len(more), sum(X['cases'][i]['out'] == 'fits' for i in more), sum(X['cases'][i]['out'] in ('clash', 'record') for i in more)))([i for s in X['sets'] if len(s['of']) == 1 for i in s['cases']], [i for s in X['sets'] if len(s['of']) > 1 for i in s['cases']])) in q['sub'] and n['ask'] == 1, q['sub'])
    same('join: rows of the table', q['rows'], len(X['cases']) + len(X['likes']) + len(X['facts']))
    for k, w in zip(p['keys'], ('No trial on record', X['cases'][0]['name'], 'false', X['outs']['record']['name'])):
        ok('join, keyboard: ' + k['name'], w in str(k['got']), k['got'])


def worlds_page(p):
    import worlds as wo
    X, q, c = read_js('worlds.js'), p['probe'], p['counts']
    W, ends = X['worlds'], X['ends']
    ids = ['%d-%d' % (w[0], w[1]) for w in W]
    same('worlds: on the page, small pictures and groups', [c['worlds'], c['groups']], [len(W), len(ends)])
    meanings = [set(w[3]) - {0} for w in W]
    links = [sum(wo.OTHER[a][b] for a, b in itertools.combinations(sorted(m), 2)) for m in meanings]
    same('worlds: each world at its start: balls, dots for what it can still reach, sticks, bars', q['starts'], [[i, len(set(w[3])), len(ends[w[2]]['places']) - len(m), n, len(m)] for i, w, m, n in zip(ids, W, meanings, links)])
    want = {}
    for i, law, r, _ in q['runs']:
        want[i + ' ' + law] = ' '.join('%d:%d' % kv for kv in sorted(wo.rounds(W[ids.index(i)][3], r, law)[-1].items()))
    same('worlds: the exact numbers after some rounds, as the page counts them, for each of the four laws', {i + ' ' + law: t for i, law, _, t in q['runs']}, want)
    ok('worlds: all four laws run on the page, each in at least twenty worlds', all(sum(x[1] == l['id'] for x in q['runs']) >= 20 for l in X['laws']) and len(X['laws']) == 4, len(q['runs']))
    ok('worlds: the volumes of the balls add up to the same total at every step, and each is the share', q['volume'] < 1e-5, 'largest difference %.0e' % q['volume'])
    ok('worlds: each ball stands at its own place, and two are other exactly if an odd number of axes has two that are awake and differ', q['places'] == [64, 0], q['places'])
    same('worlds: by hand: two that are other make a third, two that are silent do nothing, and a pair acts once', q['hand'], [3, 3, 3, 2])
    same('worlds: the worlds that a question lights up', q['asks'], {a['id']: a['worlds'] for a in X['asks']})
    even = sum(w[7] in ('all/equal', 'tie/equal') for w in W)
    same('worlds: under the other laws the two questions on the long run change, or are not there', q['others'], {'again': [5, 66, even, sum(w[7].endswith('swing') for w in W), 17], 'meanings': [5, 66, 17], 'first': [5, 66, 17]})
    L = q['long']
    ok('worlds: the long run is said for complete rounds only. Whoever picks an act reads that the order can lead the shares anywhere', 'After complete rounds the shares tend to equal. Inside a round they can go anywhere.' in L[0][0] and not L[0][1] and all(x[1] and 'You chose acts one by one' in x[0] and x[2] == 'results.html#theorem-4' and 'tend to equal' not in x[0] and 'for ever' not in x[0] for x in L[1:]), [x[1] for x in L])
    same('worlds: a law that ends says so, and its buttons rest', q['ended'], [True, True, 'The law owes nothing any more, so here it ends.'])
    ok('worlds: nothing moves before someone acts', q['still'] == [True, 'Nothing has happened. '], q['still'])
    loose = sum(not w[4].startswith('all') for w in W)
    ok('worlds: the sentences of the page have the right numbers', 'there are %d.' % len(W) in q['sub'] and 'one of five families' in q['sub'] and '%d of them reach one of five families, of 3, 10, 15, 21 or 36 meanings. The other %d fall into parts' % (len(W) - loose, loose) in q['panel'] and sum(len(e['parts']) == 1 for e in ends) == 5, q['sub'][:200])
    same('worlds: rows of the table', q['rows'], len(W))
    s = c['stats']
    ok('worlds: drawing budget', s['calls'] <= 90 and s['triangles'] <= 900000, '%d draw calls, %d triangles' % (s['calls'], s['triangles']))
    first = ids.index('6-4153')
    for k, w in zip(p['keys'], ('World %d of %d' % (first + 2, len(W)), 'Round 1. ', 'Nothing has happened.', '5 of %d.' % len(W), 'Front')):
        ok('worlds, keyboard: ' + k['name'], w in str(k['got']), k['got'])


def ledger_page(p):
    X, q, c = read_js('ledger.js'), p['probe'], p['counts']
    R, need = X['results'], [(r['id'], i) for r in X['results'] for i in r['needs']]
    used = [x['id'] for x in X['premises'] if x['state'] == 'used']
    same('ledger: on the page, cages, results with a glyph and a plate, stones, cells of the grid, boxes', [c[k] for k in ('cages', 'glyphs', 'plinths', 'stones', 'cells', 'boxes')], [len(need), len(R), len(R), len(X['stones']), len(need), len(used)])
    same('ledger: the cages of each tower, from the ground up, and their signs', q['towers'], [r['needs'] for r in R])
    kind = {x['id']: x['kind'] for x in X['premises']}
    ok('ledger: each cage has the same height, and the only gap lies between the readings and the rest', all(abs(b - a - (19 + (7 if kind[i] == 'reading' and kind[j] != 'reading' else 0))) < 1e-3 for r, y in zip(R, q['heights']) for a, b, i, j in zip(y, y[1:], r['needs'], r['needs'][1:])) and all(not y or abs(y[0] - 9.5) < 1e-3 for y in q['heights']))
    same('ledger: for each premise, refused alone, the results that fall', q['falls'], {i: [r['id'] for r in R if i in r['needs']] for i in used})
    same('ledger: crosses for each premise refused alone: thick ones and thin ones', q['crosses'], {i: [sum(i in r['needs'] for r in R)] * 2 for i in used})
    read_ = {x['id'] for x in X['premises'] if x['kind'] == 'reading'}
    same('ledger: how many results stand with everything, with the three readings, with nothing', q['grants'], [len(R), sum(set(r['needs']) <= read_ for r in R), sum(not r['needs'] for r in R)])
    same('ledger: every premise opens its words, its status or its sentence, and its place', q['premises'], [[x['id'], True] for x in X['premises']])
    same('ledger: every result opens its sentences with their places, its premises and its logs', q['results'], [[r['id'], True, len(r['needs'])] for r in R])
    zero = sum(not r['needs'] for r in R)
    costs = [len(r['needs']) for r in R if r['needs']]
    ok('ledger: the numbers in the first sentence', '%d of its %d main results stand on the register alone. The others stand on %d to %d premises' % (zero, len(R), min(costs), max(costs)) in q['sub'], q['sub'][:160])
    part = [r['id'] for r in R if r['range'][0] == 'list']
    same('ledger: a cut through the ball of each result that was computed for a list of cases, in 3D', c['cuts'], len(part))
    same('ledger: dashes under a ball are grey exactly for what stands on the register alone', q['grey'], [r['id'] for r in R if r['role'] == 'derived' and not r['needs']])
    ok('ledger: no name of a result is cut by the edge, from either direction, also in a low and in a narrow picture', len(q['ends']) == 6 and all(v >= 4 for v in q['ends']), ', '.join('%.0f' % v for v in q['ends']) + ' pixels to the edge')
    same('ledger: the number at the end of each row and under each column', q['sums'], [[sum(i in r['needs'] for r in R) for i in used], [len(r['needs']) for r in R]])
    same('ledger: rows of the two tables', q['rows'], [len(R), len(X['premises'])])
    bad = [h for h in p['hover'] if h['want'] != h['got']]
    ok('ledger: pointing at a glyph, a cage or a stone finds it', len(p['hover']) >= 30 and not bad, bad or '%d of %d' % (len(p['hover']), len(p['hover'])))
    s = c['stats']
    ok('ledger: drawing budget', s['calls'] <= 90 and s['triangles'] <= 900000, '%d draw calls, %d triangles' % (s['calls'], s['triangles']))
    for k, w in zip(p['keys'], ('%d of %d' % (sum('S4' not in r['needs'] for r in R), len(R)), '%d of %d' % (len(R), len(R)), '%d of %d' % (zero, len(R)), R[0]['name'], 'false', 'Front')):
        ok('ledger, keyboard: ' + k['name'], w in str(k['got']), k['got'])


def lanes_page(p):
    X = read_js('lanes.js')
    L, c, q = X['lanes'], p['probe']['counts'], p['probe']
    same('lanes: lanes in the table, in the list and as threads', [c['lanes'], c['rows'], c['three']['threads']], [len(L)] * 3)
    same('lanes: filled cells and bare lists in the table', [c['cells'], c['lists']], [sum(k > 0 and i != j for i, l in enumerate(L) for j, k in enumerate(l['pins'][-1]['known'])), sum(v == 2 for l in L for v in l['pins'][-1]['tight'])])
    same('lanes: one post for each lane that lies in the past of the chosen commit', c['three']['skin'], q['one']['want']['past'])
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
    same('algebra: the strips in 3D', d['band'], dict(strips=3, beads=sum(b['literal'] for b in X['band']['bands']), bars=sum(b['signed'] for b in X['band']['bands']), coins=3))
    same('algebra: the ring in 3D', d['ring'], dict(residents=5, rods=5))
    c, v = X['charts'], q['charts']
    size = {chr(97 + i): s for i, s in enumerate(c['sizes'])}
    hides = [size[x][0] > size[x][1] for x in c['cells']]
    same('algebra: the sign charts in 3D, blocks, marks, places for a contact and axes', [d['charts'][k] for k in ('blocks', 'marks', 'places')], [5 ** 6, 4, 6 + 3])
    same('algebra: blocks shown after each step, and those with a black half', v['steps'], [[n, n - sum(not h for h in hides)] for n in c['steps']])
    order = [(12, 0), (13, 1), (14, 2), (23, 2), (24, 1), (34, 0)]
    mark = lambda s: {None: '0', (1, 1): '1', (1, -1): '2', (-1, 1): '3', (-1, -1): '4'}[s]
    same('algebra: every block stands for the chart that its place says', v['read'], ''.join(mark(sign_chart(i).get(e)) for i in range(5 ** 6) for e, _ in order))
    ok('algebra: every block is drawn at its place and no two at the same one', v['off'] < 1e-4 and v['places'] == 5 ** 6, '%.1e' % v['off'])
    same('algebra: blocks whose tone or whose sentence disagrees with the exact groups', [v['tone'], v['say']], [0, 0])
    same('algebra: a chosen chart is drawn on the marks with its contacts and signs', v['drawn'], 0)
    same('algebra: the parts of 153 that one can pick out', v['only'], [1, 24, 96, 32])
    L, v = X['lap'], q['lap']
    ones = [sum(h['cross']) for h in L['held']]
    same('algebra: the real lap in 3D, beads, acts and arrows; and the free chart', [[d['lap'][k] for k in ('beads', 'arcs', 'heads', 'free', 'links')], v['chart']], [[15, 4, 4, 0, 0], [4, 4, 4, 4, 6, 4]])
    want = [[h, sq, re_, (L['held'][h]['sign'] if h < 5 else 1 if sq else -1) * (1 if re_ else -1), ones[h] if h < 5 else 0, 4 if h < 5 else 0] for h in range(6) for sq in ([True, False] if h == 5 else [True]) for re_ in (True, False)]
    same('algebra: the real lap, in each case the coin, the black rods and the bars to the parents', [c[:6] for c in v['cases']], want)
    ok('algebra: the real lap, the sentence says the sign of the coin, or the word', all((('leaves \u22121' in c[6]) == (c[3] == -1)) and (('leaves +1' in c[6]) == (c[3] == 1)) and (c[3] or 'the word %d' % L['held'][c[0]]['word'] in c[6].replace('The word', 'the word')) for c in v['cases']), len(v['cases']))
    ok('algebra: the real lap, in the pane each meaning is seen where its act puts it, and the cone stands above the mark', v['pane'] < 1e-3 and v['cone'] < 1e-3 and v['tried'] == 60, '%.1e, %.1e' % (v['pane'], v['cone']))
    same('algebra: the real lap, each bead shows its eight rods', v['rods'], [8] * 15)
    same('algebra: the real lap, the grid of operators', v['grid'], [[p['v'], p['op']] for a in 'IXYZ' for b in 'IXYZ' for p in L['points'] if p['op'] == a + b])
    A, v = X['apart'], q['apart']
    turned = lambda w: sum(a > b for a, b in itertools.combinations(w, 2))
    same('algebra: no shared mark, for every order of up to four contacts the sign, the squares between, and where both lines end', v['orders'], [[k, list(w), -1 if turned(w) % 2 else 1, turned(w) % 2, [(1 << k) - 1, 1], [(1 << k) - 1, -1 if turned(w) % 2 else 1]] for k in range(1, 5) for w in itertools.permutations(range(k))])
    same('algebra: no shared mark, parts in 3D for 1 to 4 contacts: corners, steps, squares', v['parts'], [[2 ** k - 1, k * 2 ** (k - 1), k * (k - 1) * 2 ** k // 8] for k in range(1, 5)])
    same('algebra: no shared mark, both copies: bars, beads, tracks, fewest crossings, squares with an odd number of them', v['copies'], [[2 ** k, 2 ** (k + 1), k * 2 ** k, A['least'][k - 1], k * (k - 1) * 2 ** k // 8] for k in range(1, 5)])
    ok('algebra: no shared mark, bars turned at random never leave a square with an even number of crossings, and never fewer crossings than the least', v['gauge'][0] and v['gauge'][1] >= 8, v['gauge'])
    v = q['cover']
    ok('algebra: every word of up to five contacts against the shortest word to the same act: sign, number of faces between, and the sentence all agree', v['pairs'] == 364 and v['opposite'] > 50 and not (v['faces'] or v['paint'] or v['bad']), '%d pairs, %d with opposite signs' % (v['pairs'], v['opposite']))
    ok('algebra: bars turned at random never leave a face with an even number of crossings, and never fewer than seven crossings', v['gauge']['odd'] == [14] and v['gauge']['least'] >= 7 and v['after'] == 7, v['gauge'])
    same('algebra: on all six contacts, 12 and 34 swapped, and 12 13 12 against 13 12 13', v['six'], [-1, -1])
    same('algebra: the ring on the page, starts, starts that fit, faults, even rings', [q['ring'][k] for k in ('starts', 'suits', 'bad', 'even', 'shown')], [680, 336, 0, 0, -1])
    same('algebra: steps to come home on the page', q['turns'], [[4 if s < 0 else 2 for s in r['squares']] for r in X['turns']['rules']])
    for z in v['signs']:
        d_ = next(s for s in X['cover']['signs'] if s['lifts'] == z['lifts'])
        six = sum(len(X['cover']['faces'][f]['ring']) == 6 for f in d_['minus'])
        ok('algebra: lifts %s: the coins, the words and the fewest crossings on the page' % ''.join('+' if s > 0 else '\u2212' for s in z['lifts']), z['tones'] == [-1 if f in d_['minus'] else 1 for f in range(14)] and z['crossed'] == d_['least'] and z['odd'] == len(d_['minus']) and z['bad'] == 0 and z['tried'] == 121 and z['said'].startswith('%s cost \u22121: %s with six sides, and all six with four sides.' % ('All 14 faces' if six == 8 else '%d of the 14 faces' % len(d_['minus']), 'all eight' if six == 8 else '%s of the eight' % (six or 'none'))) and '%s is the least possible' % {6: 'six', 7: 'seven'}[d_['least']] in z['gauge'], '%d black, %d crossings, %d words' % (len(d_['minus']), z['crossed'], z['tried']))
    same('algebra: signs of the strips at start, one lap, two laps', q['band'], [[1, b['lap'], 1] for b in X['band']['bands']])
    ok('algebra: the sentence for each meeting says what was computed', all((('costs nothing' in a) == (r['two'] == 1)) and (('exactly' in a) == (r['two'] == -1)) and (('from %d contacts' % r['first'][0] in b) if r['first'] else 'No hidden sign' in b) for (a, b), r in zip(q['cross'], X['cross']['rows'])))
    w = max(q['stats'].values(), key=lambda s: s['triangles'])
    ok('algebra: drawing budget', all(s['calls'] <= 90 and s['triangles'] <= 900000 for s in q['stats'].values()), 'at most %d triangles and %d draw calls' % (w['triangles'], max(s['calls'] for s in q['stats'].values())))
    bad = [h for h in p['hover'] if h['want'] != h['got']]
    ok('algebra: pointing at a bead finds that act', p['hover'] and not bad, bad or '%d of %d' % (len(p['hover']), len(p['hover'])))
    for k in p['keys']:
        ok('algebra, keyboard: ' + k['name'], {'Enter on a tab opens the exhibit': 'Same hits', 'A number key opens an exhibit': 'quarter turn'}[k['name']] in str(k['got']), k['got'])
    # the flat map of the sixteen meetings. test.set left case 15 chosen, so a first click on 15 lets it go
    R, side = read_js('algebra.js')['exhibits']['cross']['rows'], [(0, 0), (1, 0), (1, 1), (0, 1)]
    want = [(x[0] | x[1] << 1 | y[0] << 2 | y[1] << 3, i, k) for i, x in enumerate(side) for k, y in enumerate(side)]
    same('algebra, the flat map: every case once, in the order of its two comparisons, each with its number', [m[:2] for m in p['probe']['map']], [[m, str(R[m]['first'][0]) if R[m]['first'] else ''] for m, _, _ in want])
    ok('algebra, the flat map: a hidden sign stands exactly in the first row, in the first column and on the diagonal, from 6, 4 and 2 contacts on with 1, 2 and 4 crossings', all(bool(R[m]['first']) == (m > 0 and (i == 0 or k == 0 or i == k)) and (not R[m]['first'] or R[m]['first'][0] == {1: 6, 2: 4, 4: 2}[R[m]['ones']]) for m, i, k in want))
    ok('algebra, the flat map: a click chooses the case', all(m[2] == str(m[0]) or m[0] == 15 for m in p['probe']['map']))


def privacy():
    say()
    say('6. Privacy and scope')
    pats = PRIVATE
    allow = re.compile(r'@(?:types|import|media|font-face|page|keyframes|example\.com)')
    seen, n = [], 0
    for d, _, fs in os.walk(ATLAS):
        for f in fs:
            p = os.path.join(d, f)
            if f.endswith(('.webp', '.png', '.pdf', '.glb', '.stl', '.step', '.usdz', '.pyc', '.bin')) or os.sep + 'licences' in d or f == 'CHECKS.log':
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
    if os.environ.get('ATLAS_READS'):
        sys.addaudithook(watch)
    together(('data_checks', 'headline_checks', 'encoding_checks', 'algebra_checks', 'twins_checks', 'shares_checks', 'join_checks', 'ledger_checks', 'worlds_checks', 'verdict_checks', 'problems_checks', 'tone_checks',
              'places_checks', 'lanes_checks', 'results_checks', 'gaussian_checks', 'figure3_check', 'figure4_check', 'papers_checks', 'insulator_checks', 'islands_checks', 'corrections_checks', 'pictures_check', 'print_check', 'words_check'))
    if '--quick' not in sys.argv:
        manifest_check()
    if full:
        page_checks(jload(os.path.join(AUDIT, 'dag.json')))
    part(privacy)
    if os.environ.get('ATLAS_READS'):
        with open(os.environ['ATLAS_READS'], 'w', encoding='utf8') as f:
            json.dump(READS, f)
    if st:
        out = st.communicate()[0].rstrip().splitlines()
        say()
        say('7. Would these checks notice damage? One fault planted at a time in a copy of the data (tools/selftest.py)')
        for l in out[:-1]:
            say(l)
        ok('every planted fault is caught', st.returncode == 0, out[-1] if out else 'no output')
    say()
    say('%s %d checks, %d failed%s%s' % ('FAIL' if FAILS else 'PASS', N[0], len(FAILS), (': ' + '; '.join(FAILS)) if FAILS else '', '; %d could not run here: %s' % (len(LEFT), '; '.join(LEFT)) if LEFT else ''))
    if not full:
        sys.exit(1 if FAILS else 0)  # a partial run does not replace the log
    open(os.path.join(ATLAS, 'CHECKS.log'), 'w', encoding='utf8').write('\n'.join(LINES) + '\n')
    write_js('checks.js', 'checks', dict(passed=N[0] - len(FAILS), failed=len(FAILS), summary='%d checks ran on the last build; %s%s.' % (N[0], 'all passed' if not FAILS else '%d failed' % len(FAILS), '; %d could not run' % len(LEFT) if LEFT else '')), 'Result of tools/check.py.')
    sys.exit(1 if FAILS else 0)


if __name__ == '__main__':
    main()
