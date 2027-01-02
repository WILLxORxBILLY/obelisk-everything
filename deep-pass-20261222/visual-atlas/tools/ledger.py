"""The ledger: what each result of the deep pass costs, and who supplied it. Own code, standard library only.
Reads the tables of PREMISE-LEDGER.md (every premise, with its words and its status), tools/ledger_notes.json (the results, and the sentences that name what each needs),
and the logs of the deep pass's own checks. Writes data/ledger.js. It stops if a sentence is not where the notes say, or if a sentence names other premises than the notes."""
import re
from common import *

LEDGER = 'PREMISE-LEDGER.md'
plain_ = lambda t: re.sub(r'\s*\((?:\w+ ){0,6}corrected [^()]*(?:\([^()]*\)[^()]*)*\)|\s*\((?:added|moved from)[^()]*\)', '', t).strip()


def rows(lines, head):
    """the rows of the table under a heading, as [line number, cells]"""
    i = next(k for k, l in enumerate(lines) if l.startswith(head))
    out = []
    for k in range(i + 1, len(lines)):
        l = lines[k]
        if l.startswith('## '):
            break
        if l.startswith('| ') and not re.match(r'\|[\s\-|]+\|$', l):
            out.append([k + 1, [c.strip() for c in l.strip().strip('|').split(' | ')]])
    return out


def named(t):
    """the premises that a sentence names by their sign: W, I, P1, P2, S0 to S18, also as 'S0 to S5'"""
    got = set()
    for a, b in re.findall(r'\bS(\d+) to S(\d+)\b', t):
        got |= {'S%d' % k for k in range(int(a), int(b) + 1)}
    got |= set(re.findall(r'\b(S\d+|P[12])\b', t))
    t = re.sub(r'\bReport \d+|\bF\d+|\bA[12]\b', '', t)
    if re.search(r'\bW\b', t): got.add('W')
    if re.search(r'(?:reading|readings|of|W and|W,) I\b', t): got.add('I')
    return got


def main():
    N = jload(os.path.join(HERE, 'ledger_notes.json'))
    text = {}

    def place(f, words):
        t = text.setdefault(f, read(os.path.join(DEEP, f)))
        hit = [i for i, l in enumerate(t.splitlines(), 1) if words in l]
        if not hit:
            raise SystemExit('not in %s: %s' % (f, words[:140]))
        return '%s:%d' % (rel(os.path.join(DEEP, f)), hit[0])
    lines = read(os.path.join(DEEP, LEDGER)).splitlines()
    at = lambda k: '%s:%d' % (rel(os.path.join(DEEP, LEDGER)), k)
    # what the register gives
    stones = []
    for k, c in rows(lines, '## From the register (R)')[1:]:
        i = re.match(r'F\d+(?= and F4)|F\d+|D2, D3', c[1]).group(0)
        i = 'F4' if 'propose' in c[1] else i
        stones.append(dict(id=i, name=N['stones'][i], text=c[0], where=c[1], at=at(k), state=N['stone_state'].get(i, 'given')))
    if [s['id'] for s in stones] != sorted(N['stones'], key=[s['id'] for s in stones].index):
        raise SystemExit('the register table has other rows than the notes')
    # readings, then what sessions supplied
    prem = []
    for k, c in rows(lines, '## Readings (W, I, P1)')[1:]:
        m = re.match(r'(W|I|P1)\b', c[0])
        if m and len(c) == 4:
            prem.append(dict(id=m.group(1), kind='reading', text=c[1], status=c[2], history=c[3], at=at(k)))
    for k, c in rows(lines, '## Supplied by sessions (S)')[1:]:
        if re.match(r'(P2|S\d+)$', c[0]):
            prem.append(dict(id=c[0], kind='session', text=c[1], used=c[2], status=c[3], at=at(k)))
    if [p['id'] for p in prem] != ['W', 'I', 'P1', 'P2'] + ['S%d' % k for k in range(19)]:
        raise SystemExit('the ledger lists other premises: %s' % [p['id'] for p in prem])
    for u in N['unnumbered']:
        prem.append(dict(id=u['id'], kind='unnumbered', text=u['say'], words=u['words'], at=place(u['in'], u['words'])))
    names = dict(N['names'], **{u['id']: u['name'] for u in N['unnumbered']})
    order = [p['id'] for p in prem]
    res = []
    for r in N['results']:
        quotes = [dict(words=q['words'], at=place(q['in'], q['words'])) for q in r['quotes']]
        every = ' '.join(q['words'] for q in r['quotes'])
        for i, w in r.get('means', {}).items():
            if w not in every:
                raise SystemExit('%s: %s is not in its sentences' % (r['id'], w))
        says = (named(every) | set(r.get('means', {}))) - set(r.get('not', []))
        if says != set(r['needs']):
            raise SystemExit('%s: the sentences name %s, and the notes %s' % (r['id'], sorted(says), sorted(r['needs'])))
        logs = []
        for c in r['check']:
            last = read(os.path.join(DEEP, 'tools', c + '.log')).rstrip().splitlines()[-1]
            if 'PASS' not in last or 'FAIL' in last:
                raise SystemExit('%s.log does not end with PASS' % c)
            logs.append([c, last[:400]])
        res.append(dict(id=r['id'], role=r['role'], name=r['name'], say=r['say'], needs=sorted(r['needs'], key=order.index), half=r.get('half', {}), quotes=quotes, check=logs, world=r.get('world', []), second=r.get('second', ''), range=r['range']))
    res.sort(key=lambda r: len(r['needs']))                                 # fewest first; equal ones stay in the order of the notes
    used = {i for r in res for i in r['needs']}
    # every row of the chain in STATE.md is drawn: as a result, or as the premise that it names
    state = read(os.path.join(DEEP, 'STATE.md')).splitlines()
    chain = rows(state, '## The current chain')[1:]
    here = {r['id'] for r in res} | set(order)
    if len(chain) != len(N['chain']) or any(not c[0].startswith(w) or not set(l) <= here for (_, c), (w, l) in zip(chain, N['chain'])):
        raise SystemExit('the chain in STATE.md has other rows than the notes: %s' % [c[0][:60] for _, c in chain])
    for p in prem:
        p['name'] = names[p['id']]
        p['state'] = 'withdrawn' if p.get('status', '').startswith('Withdrawn') else 'used' if p['id'] in used else 'idle'
    sayings = {k: dict(words=s['words'], at=place(s['in'], s['words'])) for k, s in N['sayings'].items()}
    left = [dict(say=x['say'], words=x['words'], at=place(x['in'], x['words'])) for x in N['left']]
    write_js('ledger.js', 'ledger', dict(stones=stones, premises=prem, results=res, left=left, sayings=sayings, limits=N['limits']), 'What each result of the deep pass costs, and who supplied it: PREMISE-LEDGER.md and STATE.md, read by tools/ledger.py.')
    print('ledger: %d stones, %d premises (%d used by %d results, %d not, %d withdrawn); supplied for each result: %s' % (len(stones), len(prem), sum(p['state'] == 'used' for p in prem), len(res), sum(p['state'] == 'idle' for p in prem), sum(p['state'] == 'withdrawn' for p in prem), ' '.join('%s %d' % (r['id'], len(r['needs'])) for r in res)))


if __name__ == '__main__':
    main()
