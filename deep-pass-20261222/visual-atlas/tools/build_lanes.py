"""Who read whom: data/lanes.js, from data/lanes-commits.tsv and data/lanes-reading.tsv (tools/scan_lanes.py), the pin list and the claim graph.
Own code, Python 3 standard library.

The order is the order of reading. No clock is used anywhere:
  past     a commit's past is everything it can reach: the earlier commits of its own lane, and each commit that it starts from, merges or names,
           with the past of that commit. Bare lists of heads do not count as reading. Each past is kept as an exact set
  rank     the number of hand-overs from lane to lane in the longest chain that ends at a commit. So whatever a commit had read has a lower rank
  known    for a pinned commit and another lane: how many of that lane's commits lie in its past
  cut      the highest rank among them
  tight    how direct the record is: 4 starts from it or merged it, 3 names a commit, a file or a folder of it in its own text, 2 holds only a bare
           list with it, 1 only through other lanes, 0 nothing on record
Two commits are independent, as far as this record shows, when neither is in the past of the other and the two pasts share nothing. This is the test
of concurrency for systems without a common clock (Lamport 1978; Fidge 1988; Mattern 1989)."""
import base64, os, sys
from collections import defaultdict, deque
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
from build_data import lane_of

TIGHT = {'starts': 4, 'merges': 4, 'names': 3, 'file': 3, 'lists': 2}


def table(name):
    return [l.split('\t') for l in read(os.path.join(ATLAS, 'data', name)).splitlines() if not l.startswith('#')]


class Order:
    """the order of reading over all commits. Nothing in it depends on the order of the rows in the tables"""
    def __init__(self):
        self.lane, self.par = {}, {}
        for h, b, *p in table('lanes-commits.tsv'):
            self.lane[h], self.par[h] = b, sorted(p[0].split()) if p else []
        self.out = defaultdict(list)
        for x, y, how, *r in sorted(table('lanes-reading.tsv')):
            self.out[x].append((y, how, *(r + [''] * 3)[:3]))
        # one line of all commits in which everything that a commit reaches stands before it. It exists only if there is no circle
        line, state = [], {}
        for h in sorted(self.lane):
            path = [] if h in state else [(h, iter(self.par[h] + [t[0] for t in self.out[h]]))]
            state.setdefault(h, 1)
            while path:
                u, rest = path[-1]
                v = next((v for v in rest if state.get(v) != 2), None)
                if v is None:
                    state[u] = 2
                    line.append(u)
                    path.pop()
                elif state.get(v) == 1:
                    sys.exit('a circle in the order of reading: %s and %s' % (u, v))
                else:
                    state[v] = 1
                    path.append((v, iter(self.par[v] + [t[0] for t in self.out[v]])))
        self.past, self.rank = {}, {}                         # a past is a whole number: bit i is set when commit i of the final list lies in it
        for u in line:
            self.rank[u] = max([self.rank[v] + (self.lane[v] != self.lane[u]) for v in self.par[u]] + [self.rank[t[0]] + 1 for t in self.out[u] if t[1] != 'lists'] + [0])
        self.seq = sorted(line, key=lambda h: (self.rank[h], h))
        self.bit = {h: i for i, h in enumerate(self.seq)}
        for u in line:
            m = 1 << self.bit[u]
            for v in self.par[u] + [t[0] for t in self.out[u] if t[1] != 'lists']:
                m |= self.past[v]
            self.past[u] = m
        self.mask = defaultdict(int)
        for h, b in self.lane.items():
            self.mask[b] |= 1 << self.bit[h]

    def has(self, x, y):
        return self.past[x] >> self.bit[y] & 1

    def known(self, x, b):
        return (self.past[x] & self.mask[b]).bit_count()

    def top(self, x, b):
        """the highest commit of lane b in the past of x"""
        m = self.past[x] & self.mask[b]
        return self.seq[m.bit_length() - 1] if m else None

    def tight(self, c):
        """for a commit: how directly its lane had each other lane, by its own lane's record up to there"""
        best, tie = {}, {}
        m = self.past[c] & self.mask[self.lane[c]]
        for x in (self.seq[i] for i in range(m.bit_length()) if m >> i & 1):
            for y, how, *ev in self.out[x]:
                o, t = self.lane[y], TIGHT[how]
                best[o] = max(best.get(o, 0), t)
                if t > 2:
                    tie[o] = max(tie.get(o, (-1,)), (self.bit[y], self.bit[x], t))
        for o in self.mask:
            if o != self.lane[c] and self.past[c] & self.mask[o]:
                best[o] = max(best.get(o, 0), 1)
        return best, tie

    def chain(self, c, goal):
        """the shortest chain of hand-overs by which commit c had another commit"""
        seen, q = {c: None}, deque([c])
        while q:
            u = q.popleft()
            if u == goal:
                out = []
                while seen[u]:
                    v, ev = seen[u]
                    if ev:
                        out.append((v, u, *ev))
                    u = v
                return out[::-1]
            for v, how, *ev in sorted(self.out[u], key=lambda t: (-TIGHT[t[1]], -self.bit[t[0]])):
                if v not in seen and how != 'lists' and self.has(v, goal):
                    seen[v] = (u, (how, *ev))
                    q.append(v)
            for v in self.par[u]:                              # one's own earlier work, and the work of the goal's own lane, costs nothing
                if v not in seen and self.lane[v] == self.lane[u] and self.has(v, goal):
                    seen[v] = (u, None)
                    q.appendleft(v)
        return None


def agreements(O, cl, notes):
    """every 'agrees' relation of the claim graph, and what the record says about the lanes on its two sides"""
    by = {n['id']: n for n in cl['nodes']}
    rel = {r['id']: r for r in cl['releases']}
    full = lambda s: next((h for h in O.seq if s and (h.startswith(s[:12]) or s.startswith(h))), None)
    rests = defaultdict(list)
    for e in cl['edges']:
        if e['kind'] == 'rests':
            rests[e['target']].append(e['source'])

    def places(i, ob='all'):
        n, out = by[i], []
        for r in n['cites']:
            s = cl['records'].get(r, {}).get('src', {})
            if s.get('commit') and full(s['commit']):
                out.append((r, full(s['commit'])))
        out += [(r, full(rel[r]['commit'])) for r in n['releases'] if full(rel[r]['commit'])]
        if i in notes['claims'] and not out:
            f = notes['claims'][i]
            h = next((t[0] for t in table('lanes-files.tsv') if t[1] == f['lane'] and t[2].endswith('/' + f['file'])), None)
            out.append((f['file'], h))
        if i == 'Q':                                            # the verdict stands on its countermodels: those for the same obligation
            out = [(c, p[1]) for c in rests['Q'] if ob in ('all', by[c]['obligation']) for p in places(c)]
        return list(dict.fromkeys(out))

    out = []
    for k, e in enumerate(cl['edges']):
        if e['kind'] != 'agrees':
            continue
        A, B = places(e['source']), places(e['target'], by[e['source']]['obligation'])
        tests = []
        for a, ca in A:
            for b, cb in B:
                la, lb = O.lane[ca], O.lane[cb]
                t = dict(a=a, b=b, ca=ca[:9], cb=cb[:9], la=la, lb=lb)
                if la == lb:
                    t['say'] = 'same'
                else:
                    for x, y, side in ((ca, cb, 'a'), (cb, ca, 'b')):
                        n = O.known(x, O.lane[y])
                        if O.has(x, y):
                            t.update(say='had', who=side, chain=O.chain(x, y))
                        elif n and 'say' not in t:
                            t.update(say='earlier', who=side, n=n, chain=O.chain(x, O.top(x, O.lane[y])))
                    if 'say' not in t:
                        share = [l for l in O.mask if O.past[ca] & O.past[cb] & O.mask[l]]
                        t.update(say='shared' if share else 'none', share=len(share))
                tests.append(t)
        rank = ['none', 'shared', 'earlier', 'same', 'had']
        out.append(dict(edge=k, source=e['source'], target=e['target'], verdict=max((t['say'] for t in tests), key=rank.index) if tests else 'unknown', tests=tests))
    return out


def main():
    notes, cl = jload(os.path.join(HERE, 'lanes_notes.json')), read_js('claims.js')
    O = Order()
    full = {h[:9]: h for h in O.seq}
    P = [(r, b, full[c[:9]]) for r, b, c, _ in pins()] + [('audit', notes['deep'], full[read_js('meta.js')['deep_pass_commit'][:9]])]
    last = {}
    for r, b, c in P:
        last[b] = c
    order = sorted(last, key=lambda b: (O.rank[last[b]], lane_of(b).lower()))
    ix = {b: i for i, b in enumerate(order)}
    P = [(r, b, c) for b in order for r, x, c in P if x == b]  # lane by lane, and in the order of the pin list
    L = [dict(id=lane_of(b), branch=b, by='Claude' if b.startswith('claude/') else 'Codex' if re.match('(codex|research)/', b) else 'not stated', n=O.mask[b].bit_count(), foot=min(O.rank[h] for h in O.lane if O.lane[h] == b), head=max(O.rank[h] for h in O.lane if O.lane[h] == b), pins=[]) for b in order]
    size = (len(O.seq) + 7) // 8
    for k, (r, b, c) in enumerate(P):
        best, tie = O.tight(c)
        tops = [O.top(c, x) for x in order]
        L[ix[b]]['pins'].append(dict(round=r, commit=c[:9], bit=O.bit[c], rank=O.rank[c], known=[O.known(c, x) for x in order], cut=[O.rank[t] if t else -1 for t in tops], tight=[4 if x == b else best.get(x, 0) for x in order],
                                     past=base64.b64encode(O.past[c].to_bytes(size, 'little')).decode(), ties=[[ix[o], O.rank[O.seq[y]], O.rank[O.seq[x]], t] for o, (y, x, t) in sorted(tie.items(), key=lambda t: ix[t[0]])]))
    pairs = defaultdict(lambda: dict(names=0, holds=0, rows=[]))
    for x in sorted(O.lane, key=lambda h: (O.known(h, O.lane[h]), h)):     # first and latest: by how much of its own lane lies before it
        for y, how, path, line, quote in O.out[x]:
            p = pairs[ix[O.lane[x]], ix[O.lane[y]]]
            k = {'names': 'names', 'file': 'names', 'starts': 'holds', 'merges': 'holds'}.get(how, 'lists')
            p[k] = p.get(k, 0) + 1
            row = [x[:9], y[:9], how, path, line, quote]
            keep = p['rows']
            if how not in ('names', 'file') or quote:
                keep.append(row)
    out = []
    for (a, b), p in sorted(pairs.items()):
        R = p['rows']
        hold, name, lst = ([r for r in R if r[2] in k] for k in (('starts', 'merges'), ('names', 'file'), ('lists',)))
        out.append([a, b, p['holds'], p['names'], (hold[:1] + name[:1] + name[-1:] if len(name) > 1 else hold[:1] + name) or lst[:1]])
    via = []
    for b in order:                                            # what a lane had only through others: by which chain
        pin = L[ix[b]]['pins'][-1]
        for j, t in enumerate(pin['tight']):
            if t == 1:
                ch = O.chain(last[b], O.top(last[b], order[j]))
                via.append([ix[b], j, [[x[:9], y[:9], how, path, line, ix[O.lane[x]], ix[O.lane[y]]] for x, y, how, path, line, *_ in ch]])
    agree = agreements(O, cl, notes)
    for a in agree:
        for t in a['tests']:
            t['la'], t['lb'] = ix[t['la']], ix[t['lb']]
            if t.get('chain'):
                t['chain'] = [[x[:9], y[:9], how, path, line, ix[O.lane[x]], ix[O.lane[y]]] for x, y, how, path, line, *_ in t['chain']]
    top = max(O.rank[c] for c in last.values())
    write_js('lanes.js', 'lanes', dict(lanes=L, of=[ix[O.lane[h]] for h in O.seq], ranks=[O.rank[h] for h in O.seq], pairs=out, via=via, agree=agree, commits=len(O.seq), readings=sum(len(v) for v in O.out.values()), top=top), 'Who read whom before writing, from the lanes\' own git history.')
    far = [(a, b) for i, a in enumerate(order) for b in order[:i] if not O.past[last[a]] & O.past[last[b]]]
    print('lanes %d, pinned commits %d, commits %d, highest rank %d; lanes with no other lane in their past: %s' % (len(L), len(P), len(O.seq), top, ', '.join(l['id'] for l in L if sum(map(bool, l['pins'][-1]['known'])) == 1) or 'none'))
    print('pairs of lanes that share no past: %d of %d; agreements %s' % (len(far), len(L) * (len(L) - 1) // 2, {v: sum(a['verdict'] == v for a in agree) for v in dict.fromkeys(a['verdict'] for a in agree)}))


if __name__ == '__main__':
    main()
