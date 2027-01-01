"""Check witnesses directly on current occupied labels for all 270 fixed layouts."""
from collections import Counter
from pathlib import Path
import json

assert __debug__
BASE = Path(__file__).resolve().parent
raw = json.loads((BASE.parent / 'routes.json').read_text())
panels = json.loads((BASE / 'panels.json').read_text())
rows = (22, 41, 73, 134, 97, 146, 148, 104)
dual = [sum(((x & r).bit_count() % 2) << i for i, r in enumerate(rows)) for x in range(256)]


def B(x, y):
    return (dual[x] & y).bit_count() % 2


def canonical(m):
    return min(m, m ^ 15)


def compile_panel(P, t, slots, outside, masks):
    reads = []
    for i, cuts in zip(outside, P["groups"], strict=True):
        for k in cuts:
            assert k in (0, 1, 3, 5, 7)
            reads.append((k, i, slots[0] if k == 0 else t))
    for k, m in P['pure']:
        assert k in range(1, 8) and m in range(1, 8)
        i = next(i for i in slots + outside if canonical(masks[i]) == m)
        assert i in slots or k % 2 == 0
        reads.append((k, i, t))
    assert len(reads) == len(set(reads)) == P["cost"]
    return sorted(reads)


def verify(layout):
    t, slots = layout['target'], layout['slots']
    bank = layout['bank'][:]
    if layout['prep']:
        assert B(bank[t], layout['prep'])
        bank[t] ^= layout['prep']
    assert bank[t] == layout['x']
    H = [bank[i] for i in slots]
    x = bank[t]
    masks = [sum(B(g, a) << j for j, a in enumerate(H[:4])) if i != t else -1
             for i, g in enumerate(bank)]
    assert masks == layout['masks']
    outside = [i for i in range(9) if i != t and i not in slots]
    outside.sort(key=lambda i: canonical(masks[i]))
    sig = ''.join(str(canonical(masks[i])) for i in outside)
    P = panels[sig]
    probes = {task: compile_panel(P[task], t, slots, outside, masks) for task in ('sign', 'word')}
    records = {task: {} for task in probes}
    decoded = {task: {} for task in probes}
    shifts = [z for z in range(256) if not any(B(z, a) for a in H)]
    assert len(shifts) == 16
    allowed = set()
    for z in shifts:
        g = bank.copy()
        for i in slots:
            g[i] ^= z
        if B(x, z):
            # The mandatory refused fifth call would hit, for every prefix.
            assert B(x, g[slots[-1]]) and all(B(g[slots[-1]], g[j]) for j in slots[:-1])
            continue
        allowed.add(tuple(B(g[i], z) for i in outside))
        for w in raw['words']:
            trace = [g[:]]
            for k, actor in enumerate(w['w']):
                if k == 4:
                    assert B(g[slots[-1]], g[t]) == 0
                a = g[slots[ord(actor)-65]]
                assert B(g[t], a)
                g[t] ^= a
                trace.append(g[:])
            assert trace[-1] == trace[0] and g[t] == x
            for task, panel in probes.items():
                answer = sum(B(trace[k][i], trace[k][j]) << b
                             for b, (k, i, j) in enumerate(panel))
                full = (z, w['z'] if task == 'sign' else w['w'])
                assert decoded[task].setdefault(answer, full) == full
                need = ('true', w['z'] if task == 'sign' else w['w']) if not z else ('false',)
                assert records[task].setdefault(answer, need) == need
    assert len(allowed) == 8
    # Every word panel in fact distinguishes all 352 worlds.
    assert len(records['word']) == 352
    # Every single-read deletion conflates a mandatory distinction.
    for task, code in records.items():
        for b in range(len(probes[task])):
            assert any((v ^ (1<<b)) in code and code[v ^ (1<<b)] != need
                       for v, need in code.items())
    return sig


counts = Counter(verify(d) for d in raw['layouts'][:270])
assert counts == Counter({k: p['layouts'] for k, p in panels.items()})
bills = Counter()
for sig, n in sorted(counts.items()):
    P = panels[sig]
    bills[P['sign']['cost'], P['word']['cost']] += n
assert bills == {(7, 10): 3, (9, 10): 241, (9, 11): 26}
print('Fixed layouts', sum(counts.values()), 'outer triples', len(counts))
print('Actual B replay', 270*8*44, 'worlds, 8 hits + fifth refusal each')
print('Every panel decodes shift + answer, every single deletion fails required task')
for (a, b), n in sorted(bills.items()):
    print('Membership with sign', a, 'with word', b, 'layouts', n)
