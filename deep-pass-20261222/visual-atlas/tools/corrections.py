"""What was corrected: every document of the deep pass through all its editions, passage by passage, and every finding of every audit.
Own code, Python 3 standard library. Reads the git history of the deep pass, and the findings of its audits. Writes data/corrections.js.

Edition    a commit of the deep pass that changed the document. Their order is a fact of git. It is no clock, and no part of the theory.
Passage    a paragraph, a list item, a heading or a table row.
Line       one passage through the editions. It goes on with new words if the next edition has, in the same place, a passage with at least half of
           the words in common (twice the common words, divided by all words of both). Otherwise it ends there, and a new line begins.
Joint      the place on a line where its words change. It names a finding if the new words hold the id of a finding that the old words do not hold.

Private paths and the like, which a later edition took out again, are not shown here either: each is replaced by [left out: private]."""
import hashlib, json, os, re, subprocess, sys
from collections import Counter, defaultdict
from difflib import SequenceMatcher
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

NAME = os.path.basename(DEEP)
SPLIT = re.compile(r'\n\s*\n|\n(?=\s*[-*] |\s*\d+\. |#|\|)')
WORD = re.compile(r'\w+|[^\w\s]')
TAG = re.compile(r'(?<![\w-])([A-Z]{1,3}\d{0,2}[a-z]?-\d{2,3})(?![\w-])')
SKIP = re.compile(r'visual-atlas/|audit[^/]*/|readers/|prior-tests/|missing-passes/')
STORE = os.path.join(ATLAS, 'data', 'corrections.js')


def g(*a, **k):
    return subprocess.run(['git', '-C', REPO, *a], capture_output=True, **k).stdout


def passages(t):
    return [p.strip('\n') for p in SPLIT.split(t) if p.strip()]


def public(t):
    """without private paths, addresses and names of machines"""
    for p in PRIVATE.values():
        t = re.sub(p, '[left out: private]', t)
    return t


def like(a, b):
    """twice the words in common, divided by all words of both"""
    n = sum(a.values()) + sum(b.values())
    return 2 * sum((a & b).values()) / n if n else 0


def history(head):
    """every commit of the deep pass that changed a document: (commit, title, {path: blob or None})"""
    out = []
    for l in g('log', '--first-parent', '--reverse', '--raw', '--no-abbrev', '--no-renames', '--format=@%H%x09%s', head, '--', NAME).decode('utf8', 'replace').split('\n'):
        if l.startswith('@'):
            h, s = l[1:].split('\t', 1)
            out.append((h, s, {}))
        elif l.startswith(':'):
            meta, p = l.split('\t', 1)
            q = p[len(NAME) + 1:]
            if q.endswith('.md') and not SKIP.search(q):
                out[-1][2][q] = None if meta.split()[4] == 'D' else meta.split()[3]
    return out


def texts(blobs):
    raw, out, i = g('cat-file', '--batch', input='\n'.join(blobs).encode()), {}, 0
    while i < len(raw):
        j = raw.index(b'\n', i)
        h, _, n = raw[i:j].split()
        out[h.decode()] = public(raw[j + 1:j + 1 + int(n)].decode('utf8', 'replace'))
        i = j + 2 + int(n)
    return out


def match(a, b, bag):
    """which new passage goes on with which old one: {new index: old index}"""
    to, free_a, free_b = {}, [], []
    for op, i, i2, j, j2 in SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
        if op == 'equal':
            to.update({j + k: i + k for k in range(i2 - i)})
            continue
        A, B = range(i, i2), range(j, j2)
        # the best order-preserving pairing in this block
        S = [[0.] * (len(B) + 1) for _ in range(len(A) + 1)]
        L = {}
        for x in range(len(A) - 1, -1, -1):
            for y in range(len(B) - 1, -1, -1):
                v = like(bag(a[A[x]]), bag(b[B[y]]))
                L[x, y] = v if v >= .5 else -1
                S[x][y] = max(S[x + 1][y], S[x][y + 1], (v + S[x + 1][y + 1]) if v >= .5 else 0)
        x = y = 0
        while x < len(A) and y < len(B):
            if L[x, y] >= 0 and S[x][y] == L[x, y] + S[x + 1][y + 1]:
                to[B[y]] = A[x]
                x, y = x + 1, y + 1
            elif S[x][y] == S[x + 1][y]:
                x += 1
            else:
                y += 1
    free_a = [i for i in range(len(a)) if i not in set(to.values())]
    for j in range(len(b)):                                               # the same words in another place
        if j not in to:
            i = next((i for i in free_a if a[i] == b[j]), None)
            if i is not None:
                to[j] = i
                free_a.remove(i)
    return to


def follow(editions, text, memo={}):
    """the lines of a document: [first edition, last edition, [[edition, words], ...]], in the order of the text"""
    bag = lambda p: memo.setdefault(p, Counter(w.lower() for w in WORD.findall(p)))
    lines, order, now, old = [], [], [], []
    for e, blob in enumerate(editions):
        new = passages(text[blob]) if blob else []
        to, ids = match(old, new, bag), []
        for j, p in enumerate(new):
            if j in to:
                k = now[to[j]]
                if p != old[to[j]]:
                    lines[k][2].append([e, p])
            else:
                k = len(lines)
                lines.append([e, e, [[e, p]]])
            lines[k][1] = e
            ids.append(k)
        # the order of the text of this edition. A line that has ended stays behind the one that it stood behind
        behind, here, last = {None: []}, set(ids), None
        for k in order:
            if k in here:
                last = k
            else:
                behind.setdefault(last, []).append(k)
        order = behind[None] + [x for k in ids for x in (k, *behind.get(k, []))]
        old, now = new, ids
    return [lines[k] for k in order]


def findings():
    """every finding of every audit, and the line of the file that holds it"""
    out, files = [], []
    for base, _, names in os.walk(DEEP):
        if 'visual-atlas' in base or not re.search(r'audit', os.path.relpath(base, DEEP)):
            continue
        files += [os.path.join(base, n) for n in names if re.fullmatch(r'[A-Z]+\d*[a-z]?\.jsonl', n)]
    for f in files:
        for i, l in enumerate(read(f).split('\n'), 1):
            if l.strip():
                r = json.loads(public(l))
                out.append(dict(id=r['id'], audit=os.path.basename(f)[:-6], grade=r['severity'], file=r.get('file') or r.get('where') or r.get('location') or '', section=r.get('section') or '', claim=r.get('claim') or r.get('text') or '', problem=r.get('problem') or '', fix=r.get('fix') or '', at='%s:%d' % (os.path.relpath(f, DEEP), i)))
    return out


def main():
    head = jload(os.path.join(ATLAS, 'data', 'editions.json'))['head']['commit']
    H = history(head)
    if not H:
        print('no git history here: data/corrections.js stays as it is')
        return
    F = findings()
    known = {f['id'] for f in F}
    first = {}                                                            # an audit stands where its file was first committed
    for k, l in enumerate(g('log', '--first-parent', '--reverse', '--name-only', '--format=@', head, '--', NAME).decode('utf8', 'replace').split('\n@')):
        for p in l.split('\n'):
            first.setdefault(os.path.basename(p), k) if p.endswith('.jsonl') else None
    num = lambda a: (first.get(a + '.jsonl', 999), re.match(r'[A-Z]+', a)[0], int(re.search(r'\d+', a)[0]) if re.search(r'\d', a) else 0, a)
    audits = sorted({f['audit'] for f in F}, key=num)
    F.sort(key=lambda f: (audits.index(f['audit']), ['high', 'medium', 'low', 'confirmed'].index(f['grade']), f['id']))
    T = texts(sorted({b for _, _, m in H for b in m.values() if b}))
    commits, docs, words, ix = [], [], [], {}
    used = {}
    def put(p):
        if p not in ix:
            ix[p] = len(words)
            words.append(p)
        return ix[p]
    for path in sorted({p for _, _, m in H for p in m}):
        E = [(h, s, m[path]) for h, s, m in H if path in m]
        L = follow([b for _, _, b in E], T)
        if sum(len(l[2]) > 1 or l[1] < len(E) - 1 for l in L) < 1:
            continue
        for h, s, _ in E:
            if h not in used:
                used[h] = len(commits)
                commits.append([h[:12], re.sub(r'\s*\[skip ci\]\s*', ' ', s).strip()])
        docs.append(dict(name=path, editions=[used[h] for h, _, _ in E], lines=[[a, b, [[e, put(p)] for e, p in v]] for a, b, v in L]))
    docs.sort(key=lambda d: (-sum(len(l[2]) - 1 for l in d['lines']), d['name']))
    cites = defaultdict(list)                                             # finding -> [document, line] where a passage names it, in any edition
    for d, D in enumerate(docs):
        for k, (a, b, v) in enumerate(D['lines']):
            for i in sorted({t for e, p in v for t in TAG.findall(words[p]) if t in known}):
                cites[i].append([d, k])
    for f in F:
        f['cites'] = cites.get(f['id'], [])
    data = dict(head=head[:12], commits=commits, docs=docs, words=words, audits=audits, findings=F)
    write_js('corrections.js', 'corrections', data, 'Every document of the deep pass through its editions, passage by passage, and every finding of its audits. Written by tools/corrections.py from git.')
    joints = sum(len(l[2]) - 1 for D in docs for l in D['lines'])
    print('corrections: %d documents, %d commits, %d lines with %d passages, %d joints, %d lines taken out; %d findings of %d audits, %d named in a text' % (
        len(docs), len(commits), sum(len(D['lines']) for D in docs), len(words), joints, sum(l[1] < len(D['editions']) - 1 for D in docs for l in D['lines']), len(F), len(audits), sum(bool(f['cites']) for f in F)))


if __name__ == '__main__':
    main()
