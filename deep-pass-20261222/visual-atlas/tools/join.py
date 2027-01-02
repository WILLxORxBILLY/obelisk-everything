"""The join: the trials in which supplies for two or more obligations were put into one model. Own code, standard library only.
Reads tools/join_notes.json (which trials there are, in the order of the deep pass's own list), data/records.js, and the two texts that hold the list.
Writes data/join.js. It stops if a sentence of the deep pass is not where the notes say, or if a record is missing."""
import itertools, re
from collections import Counter
from common import *
from islands import ROLES

OBL = ('O1', 'O2', 'O3', 'O4')
SETS = [s for n in (1, 2, 3, 4) for s in itertools.combinations(OBL, n)]         # the fifteen ways to take some of four
OUTS = ('fits', 'clash', 'record', 'ask')


def role_of(text):
    """the one evidence role that a record names, or '' if it names none or more than one. The same rule as in the view of the quotes"""
    k = [w for w in ROLES if re.search(r'\b%s\b' % w, (text or '').lower())]
    return k[0] if len(k) == 1 else ''


def number(i):
    a, b = re.match(r'([A-Z]+\d*)-(\d+)', i).groups()
    return int(a[1:] or 0), int(b)


def main():
    N = jload(os.path.join(HERE, 'join_notes.json'))
    R = {r['id']: r for r in read_js('records.js')}
    text = {}

    def place(c):
        """the line in which the deep pass says it, word for word"""
        f = c['in']
        t = text.setdefault(f, read(os.path.join(DEEP, f)))
        hit = [i for i, l in enumerate(t.splitlines(), 1) if c['words'] in l]
        if not hit:
            raise SystemExit('not in %s: %s' % (f, c['words'][:120]))
        return '%s:%d' % (rel(os.path.join(DEEP, f)), hit[0])

    def tell(c):
        m = R[c['records'][0]]
        return dict(c, at=place(c), role=role_of(m['role']), said=m['role'] or '', tags=sorted(m['obligations'] or []), lane=m['lane'])
    cases = sorted((tell(c) for c in N['cases']), key=lambda c: (SETS.index(tuple(c['sets'])), OUTS.index(c['out']), number(c['records'][0])))
    for c in cases:
        if (set(c['sets']) != set(c['tags'])) != bool(c.get('why')):
            raise SystemExit('%s stands at %s and its record names %s: that needs a reason, or the reason is not needed' % (c['id'], c['sets'], c['tags']))
    named = Counter(tuple(sorted(r['obligations'] or [])) for r in R.values())
    sets = [dict(of=list(s), cases=[i for i, c in enumerate(cases) if tuple(c['sets']) == s], named=named[s]) for s in SETS]
    assert sum(len(s['cases']) for s in sets) == len(cases) and len({c['id'] for c in cases}) == len(cases)
    out = dict(N, cases=cases, sets=sets, likes=[tell(c) for c in N['likes']], facts=[tell(c) for c in N['facts']], lanes=sorted({c['lane'] for c in cases}))
    out.pop('_note')
    write_js('join.js', 'join', out, 'The trials in which supplies were put together, from tools/join_notes.json and the records. tools/join.py says how.')
    print('join: %d trials from %d lanes, %s; %s; %d by analogy only, %d general' % (len(cases), len(out['lanes']), dict(Counter(c['out'] for c in cases)), {'+'.join(s['of']): len(s['cases']) for s in sets}, len(out['likes']), len(out['facts'])))


if __name__ == '__main__':
    main()
