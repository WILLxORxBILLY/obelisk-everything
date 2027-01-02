"""Who read whom, from the lanes' own git history. Own code, Python 3 standard library.
usage: python3 tools/scan_lanes.py GIT_DIR     (or set ATLAS_LANES_GIT). GIT_DIR is any clone that holds the lanes' branches, for example:
       git clone --bare --filter=blob:limit=1m URL lanes.git

What counts as evidence, and nothing else does:
  starts   the lane's branch starts from a commit of the other lane, so it holds all of that lane's files up to there
  merges   the lane merged a commit of the other lane, with the same effect
  names    a file of the lane names a commit of the other lane, in a sentence or beside a file name
  file     a file of the lane names a file or a folder of the other lane, but no commit. It shows at least the commit that made that file. A file
           name is no fingerprint, so this is used only where the lane has named no commit of the other lane yet, and only if the file was there
           already by the recorded times. It is the one place where a recorded time is used. Each such row is read by hand, and the finding is kept in
           tools/lanes_notes.json: a lane can also name a file to say that it could not read it
  lists    a file of the lane holds only a bare row with that commit: a list of branch heads. The commit was at hand. That is all it shows
A commit's hash cannot be known before the commit exists. So each of these, apart from 'file', proves an order between two commits with no clock.
Each name is dated to the commit that first put it into that file.

Writes data/lanes-commits.tsv (every commit of every lane, parents first) and data/lanes-reading.tsv (every starts, merges and names; of the
lists, the first for each pair of lanes). tools/build_lanes.py computes everything else from these two tables."""
import functools, json, os, re, subprocess, sys, threading
from collections import defaultdict, Counter
from multiprocessing import Pool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

GIT = os.path.abspath((sys.argv[1:] or [os.environ.get('ATLAS_LANES_GIT') or REPO])[0])
ENV = {**os.environ, 'GIT_NO_LAZY_FETCH': '1'}
TEXT = ('.md', '.txt', '.tsv', '.csv', '.json', '.jsonl', '.html', '.lean', '.py', '.obl', '.log', '.tex', '.yaml', '.toml')
COLLECTED = re.compile(r'20261222-|[0-9]-')                                  # the read-only collected folders: nobody's own writing
HASH = re.compile(rb'(?<![0-9a-zA-Z_=-])[0-9a-f]{7,40}(?![0-9a-zA-Z_=])')
NOT_WORDS = re.compile(r'[0-9a-f]{7,40}|refs/(?:heads|remotes)/\S*|origin/\S*|(?:research|codex|claude)/[a-z0-9-]+|https?://\S+')
FILE = re.compile(r'\.(?:md|lean|py|obl|txt|tsv|json|jsonl|html|log)\b')
HOW = {4: 'starts', 3: 'merges', 2: 'names', 1: 'lists', 0: 'file'}


def g(*a):
    r = subprocess.run(['git', '-C', GIT, *a], capture_output=True, env=ENV)
    return r.stdout.decode('utf8', 'replace')


def scan(places, oids):
    """every hash in each file version: {version: {hash: (line, 2 if in a sentence or beside a file name, otherwise 1)}}, and every path into a lane's folder with how = 0"""
    p = subprocess.Popen(['git', '-C', GIT, 'cat-file', '--batch', '--buffer'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, env=ENV)
    threading.Thread(target=lambda: (p.stdin.write(('\n'.join(oids) + '\n').encode()), p.stdin.close()), daemon=True).start()
    out = {}
    for o in oids:
        h = p.stdout.readline().split()
        if len(h) < 3:
            continue
        d = p.stdout.read(int(h[2]))
        p.stdout.read(1)
        rows, line, at = {}, 1, 0
        for m in HASH.finditer(d):
            t = m.group(0)
            if not (re.search(rb'[a-f]', t) and re.search(rb'[0-9]', t)):
                continue
            line += d.count(b'\n', at, m.start())
            at = m.start()
            a, z = d.rfind(b'\n', 0, at) + 1, d.find(b'\n', at)
            s = NOT_WORDS.sub(' ', d[max(a, at - 700):min(z if z >= 0 else len(d), at + 740)].decode('utf8', 'replace'))
            how = 2 if len(re.findall(r'[A-Za-z]{3,}', s)) >= 4 or '/' in s or FILE.search(s) else 1
            k = t.decode()
            if k not in rows or how > rows[k][1]:
                rows[k] = (line, how)
        line, at = 1, 0
        for m in places.finditer(d):
            if m.start() and (d[m.start() - 1:m.start()].isalnum() or d[m.start() - 1:m.start()] in b'/-_.'):
                continue                                          # the end of a longer path, such as a link
            k = m.group(0).rstrip(b'./').decode('utf8', 'replace')
            line += d.count(b'\n', at, m.start())
            at = m.start()
            rows.setdefault(k, (line, 0))
        if rows:
            out[o] = rows
    return out


def lanes_of(C, heads, notes):
    """the lane that wrote each commit"""
    def chain(c):
        out = []
        while c in C:
            out.append(c)
            c = C[c]['p'][0] if C[c]['p'] else None
        return out
    full = lambda s: next((h for h in C if h.startswith(s)), None)
    lane, base = {}, set(chain(heads[notes['base']]))
    for h in chain(heads[notes['deep']]):
        lane[h] = notes['deep']
    for b, c in heads.items():                               # a Codex branch: from its head down to the base that its name states, or to the common base
        if b.startswith('claude/'):
            continue
        ch = chain(c)
        named = next((h for t in re.findall(r'(?<![0-9a-z])[0-9a-f]{7,10}(?![0-9a-z])', b) + [notes['starts'].get(b, '-')] for h in [full(t)] if h in ch), None)
        stop = set(chain(named)) if named else set() if b == notes['base'] else base
        for h in ch:
            if h not in stop:
                lane[h] = b
    who = {C[full(c)]['session']: b for b, l in notes['writers'].items() for c in l}
    for h in C:                                              # C is in the order parents first
        if h not in lane:
            lane[h] = who[C[h]['session']] if C[h]['session'] else lane[C[h]['p'][0]]
    return lane


def quote(rows, which, files, token):
    """the words in which a lane names another: for the first and the latest name of each pair of lanes, the line itself, cut to about 200 letters.
    A line with a private path, an address or a key is not quoted"""
    blob = {i: next(b for p, _, b in files[rows[i][0]] if p == rows[i][3]) for i in which}
    p = subprocess.Popen(['git', '-C', GIT, 'cat-file', '--batch', '--buffer'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, env=ENV)
    threading.Thread(target=lambda: (p.stdin.write(('\n'.join(blob[i] for i in which) + '\n').encode()), p.stdin.close()), daemon=True).start()
    for i in which:
        n = int(p.stdout.readline().split()[2])
        s = p.stdout.read(n).decode('utf8', 'replace').split('\n')[int(rows[i][4]) - 1]
        p.stdout.read(1)
        k = max(s.find(token.get((rows[i][0], rows[i][1]), rows[i][1][:7])), 0)
        a, z = max(0, k - 110), min(len(s), k + 110)
        t = re.sub(r'\s+', ' ', ('\u2026' if a else '') + s[a:z] + ('\u2026' if z < len(s) else '')).strip()
        rows[i][5] = '' if any(re.search(q, s) for q in PRIVATE.values()) else t


def main():
    notes = jload(os.path.join(HERE, 'lanes_notes.json'))
    heads = {}
    for _, b, c, _ in pins():
        heads[b] = c
    heads[notes['deep']] = read_js('meta.js')['deep_pass_commit']
    gone = [b for b, c in heads.items() if g('cat-file', '-t', c).strip() != 'commit']
    if gone:
        sys.exit('this clone does not hold the pinned commits of: %s' % ', '.join(gone))
    main_ = [g('rev-parse', r).strip() for r in ('origin/main', 'main') if g('rev-parse', '--verify', '-q', r).strip()][0]
    tips = sorted({c for _, _, c, _ in pins()} | set(heads.values()))
    C = {}
    for r in g('log', '--reverse', '--topo-order', '--format=%x01%H%x02%P%x02%ct%x02%(trailers:key=Claude-Session,valueonly,separator=%x2C)', *tips, '^' + main_).split('\x01')[1:]:
        h, p, t, s = r.strip().split('\x02')
        C[h] = dict(p=p.split(), t=int(t), session=s.strip())
    lane = lanes_of(C, heads, notes)
    files = {}
    for r in g('log', '--raw', '--no-abbrev', '--no-renames', '--format=%x01%H', *tips, '^' + main_).split('\x01')[1:]:
        h, _, rest = r.partition('\n')
        files[h] = [(m.group(4), m.group(1), m.group(2)) for m in re.finditer(r'(?m)^:\d+ \d+ ([0-9a-f]{40}) ([0-9a-f]{40}) ([AMT])\t(.+)$', rest) if m.group(4).endswith(TEXT) and not COLLECTED.match(m.group(4))]
    made, folder = {}, {}                                      # the commit that first added each file, and the first file of each folder
    for h in C:
        for path, a, _ in files.get(h, []):
            if not int(a, 16) and path not in made:
                made[path] = h
                q = path.split('/')
                for k in range(2 if q[0] == 'new' else 1, len(q)):
                    folder.setdefault('/'.join(q[:k]), h)
    roots = sorted({p for p in folder if '/' not in p or re.fullmatch(r'new/[^/]+', p)} - {'new'}, key=len, reverse=True)
    top = [r for r in roots if '/' not in r and re.search(r'\d{6}', r)]         # a folder name with a date in it is never an ordinary word
    places = re.compile((r'(?:new/[a-z0-9]|%s)[A-Za-z0-9_./-]*' % '|'.join(map(re.escape, top))).encode())
    here = {l[1:] for l in g('rev-list', '--objects', '--missing=print', *tips, '^' + main_).splitlines() if l.startswith('?')}   # versions over 1 MB, not in a clone made with the filter
    want = sorted({o for l in files.values() for _, a, b in l for o in (a, b) if int(o, 16)} - here)
    with Pool(min(4, os.cpu_count() or 1)) as pool:
        hit = {}
        for part in pool.imap_unordered(functools.partial(scan, places), [want[i::32] for i in range(32)]):
            hit.update(part)
    pre = defaultdict(list)
    for h in C:
        pre[h[:7]].append(h)
    E, path_ties = {}, defaultdict(list)

    def tie(x, y, how, path='', line=0):
        if how > E.get((x, y), (0,))[0]:
            E[x, y] = (how, path, line)
    for x in C:
        for i, y in enumerate(C[x]['p']):
            if y in C and lane[y] != lane[x]:
                tie(x, y, 3 if i else 4)
        for path, a, b in files.get(x, []):
            old = hit.get(a, {})
            for t, (line, how) in hit.get(b, {}).items():
                if how == 0 and t not in old:
                    y = made.get(t) or folder.get(t) or folder.get(t.rsplit('/', 1)[0])
                    if y and lane[y] != lane[x] and C[y]['t'] <= C[x]['t']:
                        path_ties[x].append((y, path, line, t))
            for t, (line, how) in hit.get(b, {}).items():
                y = [h for h in pre.get(t[:7], []) if h.startswith(t)] if how else []
                if t not in old and len(y) == 1 and lane[y[0]] != lane[x]:
                    tie(x, y[0], 2 if path.endswith('PINNED-COMMITS.tsv') else how, path, line)       # that list says of itself: "the fold-in read these"
    by = defaultdict(list)
    for (x, y), v in E.items():
        by[x].append((v, y))
    exact, front, token, place = set(), {}, {}, {h: i for i, h in enumerate(C)}
    for x in C:                                              # named files: only before the lane names, starts from or merges a commit of that lane
        exact |= {(lane[x], lane[y]) for (how, *_), y in by[x] if how > 1}
        new = {}
        for y, path, line, t in path_ties[x]:
            pair = lane[x], lane[y]
            if notes['files'].get('%s %s' % (x[:12], y[:12]), 'yes') != 'yes':
                continue                                          # read by hand, and it does not show a reading
            if pair not in exact and place[y] > max(front.get(pair, -1), place[new[pair][1]] if pair in new else -1):
                new[pair] = ((0, path, line), y)
                token[x, y] = t
        for pair, (ev, y) in new.items():
            front[pair] = place[y]
            by[x].append((ev, y))
    seen, rows, ends = set(), [], {}
    for x in C:
        for (how, path, line), y in sorted(by[x], key=lambda t: (-t[0][0], t[0][1], t[0][2], t[1])):
            pair = lane[x], lane[y]
            if how == 1:
                if pair in seen:
                    continue
                seen.add(pair)
            if how in (0, 2):
                ends.setdefault(pair, [len(rows), 0])[1] = len(rows)
            rows.append([x, y, HOW[how], path, str(line) if line else '', ''])
    quote(rows, sorted({i for l in ends.values() for i in l}), files, token)
    with open(os.path.join(ATLAS, 'data', 'lanes-commits.tsv'), 'w', encoding='utf8') as f:
        f.write('# Every commit of every lane that the deep pass pinned, parents first. Written by tools/scan_lanes.py.\n# commit\tlane\tparents\n')
        f.writelines('%s\t%s\t%s\n' % (h[:12], lane[h], ' '.join(p[:12] for p in c['p'] if p in C)) for h, c in C.items())
    with open(os.path.join(ATLAS, 'data', 'lanes-reading.tsv'), 'w', encoding='utf8') as f:
        f.write('# One row for each place where a commit of one lane starts from, merges or names a commit of another lane. Written by tools/scan_lanes.py.\n# reader\tread\thow\tfile of the reader\tline\tthe line (only for the first and the latest name of each pair of lanes)\n')
        f.writelines('\t'.join([x[:12], y[:12], *r]).rstrip('\t') + '\n' for x, y, *r in rows)
    need = {c['file'] for c in notes['claims'].values()}
    with open(os.path.join(ATLAS, 'data', 'lanes-files.tsv'), 'w', encoding='utf8') as f:
        f.write('# The commit that first added a file which a claim of the graph stands on. Written by tools/scan_lanes.py.\n# commit\tlane\tfile\n')
        done = set()
        for h in C:
            for path, a, _ in files.get(h, []):
                if path.split('/')[-1] in need and not int(a, 16) and path not in done:
                    done.add(path)
                    f.write('%s\t%s\t%s\n' % (h[:12], lane[h], path))
    print('lanes: %d commits of %d lanes, %d file versions read (%d over 1 MB not read), %s' % (len(C), len(set(lane.values())), len(want), len(here), dict(Counter(r[2] for r in rows))))


if __name__ == '__main__':
    main()
