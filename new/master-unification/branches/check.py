"""Read local Git objects and check three finite claims directly. Python >=3.10."""
import csv
import json
import subprocess
from pathlib import Path
from collections import Counter

HERE = Path(__file__).resolve().parent


def git(*argv):
    return subprocess.check_output(['git', *argv])


def verify_pins():
    with (HERE/'sources.tsv').open() as src:
        records = list(csv.DictReader(src, delimiter='\t'))
    for row in records:
        address = row['commit']+':'+row['path']
        assert git('rev-parse', address).decode().strip() == row['blob']
        data = git('show', address)
        assert len(data.splitlines()) == int(row['file_lines'])
        for span in row['read_lines'].split(','):
            limits = list(map(int, span.split('-')))
            assert 1 <= limits[0] <= limits[-1] <= int(row['file_lines'])
    with (HERE/'tips.tsv').open() as tipfile:
        tips = list(csv.DictReader(tipfile, delimiter='\t'))
    assert len({r['branch'] for r in tips}) == len(tips) == 51
    for row in tips:
        assert git('show','-s','--format=%s',row['commit']).decode().rstrip() == row['subject']
    graph = json.loads((HERE/'graph.json').read_text())
    ids = {n['id'] for n in graph['nodes']}
    assert len(ids) == len(graph['nodes'])
    assert all(e['from'] in ids and e['to'] in ids for e in graph['edges'])
    assert all(n['source'] in {r['source'] for r in records} for n in graph['nodes'])
    print(f"verified {len(tips)} tip commits, {len(records)} source rows, {len(ids)} nodes, {len(graph['edges'])} edges")


def pairing(rows, x, y):
    return sum((y & row).bit_count() for i, row in enumerate(rows) if x >> i & 1) % 2


def signs():
    # br-33, br-08 and br-10. Lower-triangular section of the alternating law.
    J = [22,41,73,134,97,146,148,104]
    odd = []
    endpoints = set()
    for diag in range(256):
        L = [(row & ((1<<i)-1)) | (diag & (1<<i)) for i,row in enumerate(J)]
        q = lambda a: pairing(L,a,a)
        if all(q(a) for a in (32,64,35)):
            assert q(3) and len({q(x) for x in (7,39,103,71)}) == 1
            odd.append(diag)
        pair = []
        for order in ((14,11,32), (32,11,14)):
            x, sign = 39, 0
            for a in order:
                assert pairing(J,x,a)
                sign ^= pairing(L,x,a)
                x ^= a
            pair.append((x,sign))
        assert pair[0][0] == pair[1][0] and pair[0][1] != pair[1][1]
        endpoints.add(x)
    assert len(odd) == 32 and endpoints == {2}
    print(f'J8: odd refinements {len(odd)}/256, reversed triple always reaches 2 with opposite sign')


def rank_four():
    # br-referee. Roles are separately addressed; a grade may occur twice.
    J = [2,1,8,4]
    table = [1,4,8,12]
    L = [(row & ((1<<i)-1)) | (1<<i) for i,row in enumerate(J)]
    assert all(pairing(L,a,a) for a in table)
    for state in range(8):
        u,v,w = (state>>2),(state>>1)&1,state&1
        a,x = table[u],table[2*v+w]
        y = x ^ (a*pairing(J,a,x))
        assert y == table[2*v+(w^(u&v))]
        assert x == y ^ (a*pairing(J,a,y))
    print('rank four: 8/8 distributed Toffoli rows and reverse, 4 grades across 6 slots')


def feedback():
    # br-44, two-role local word. Test every input of the five leaf coordinates.
    # Place leaves in positions 0..4 and their adjacent spines in positions 5..9.
    J = [1<<(5+i) for i in range(5)] + [
        (1<<i) | sum(1<<(5+j) for j in range(5) if abs(i-j)==1)
        for i in range(5)]
    local = [1<<j for j in (2,3,4,7,8,9)]
    U = [('X',1)] + [(local[j],1) for j in (3,5,2,4,1,3,4,5,2,4,1,3,4,5)] + [('X',1)]
    program = U + [('Y',0),(32,0)] + U[::-1]
    assert len(program) == 34
    def run(start, ops):
        state = list(start)
        hits = []
        for actor,i in ops:
            a = state[{'X':0,'Y':1}[actor]] if isinstance(actor,str) else actor
            h = pairing(J,a,state[i])
            state[i] ^= h*a
            hits.append(h)
        return tuple(state), tuple(hits)
    counts = Counter()
    for x in range(32):
        end, hist = run((x,32), program)
        counts[hist] += 1
        u,f,v,c,d = [(x>>j)&1 for j in range(5)]
        assert (hist[0],hist[1],hist[2],hist[4]^hist[1]^hist[2])==(u,u*v,u*d,u*c)
        # Coherent uncomputation on basis labels. No measurement is performed.
        panel = [u,u*v,u*d,u*c]
        panel[2] ^= panel[1]
        panel[3] ^= panel[1]
        out = end[0]
        for j,k in enumerate([2,4,3],1):
            panel[j] ^= (out&1)*((out>>k)&1)
        panel[0] ^= out&1
        assert panel==[0,0,0,0]
        assert end == (x^(24 if (x&5)==5 else 0),32)
        assert run(end,program[::-1]) == ((x,32),hist[::-1])
    fail = [sum(run((x,32),program[:j]+program[j+1:])[0] != run((x,32),program)[0]
                for x in range(32)) for j in range(34)]
    assert min(fail) >= 8
    P = {r[0]+2*r[1]+4*r[2]+8*(r[4]^r[1]^r[2]) for r in counts}
    assert P == {0,*range(1,16,2)}
    assert {a^b for a in P for b in P if a!=b} == set(range(1,16))
    # Class enumeration under the actual permutation, including nonfree inputs.
    action={j:j^(12 if j&2 else 0) for j in P}
    orbits={frozenset((j,action[j])) for j in P}
    assert sorted(map(len,orbits))==[1]*5+[2]*2
    assert sum(len(g)**2 for g in orbits)==13
    print('panel and permutation spectrum: 5 scalar, 2 M2, algebra 13, carrier 9')
    print(f'feedback: 32/32 exact and inverse, deletion minimum {min(fail)} wrong rows, '
          f'full hit records {len(counts)}, fibre sizes {sorted(counts.values())}')


if __name__ == '__main__':
    import sys
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    if sys.argv[1:] == ['--pins']:
        verify_pins()
    elif sys.argv[1:]:
        raise SystemExit('usage: python3 check.py [--pins]')
    signs()
    rank_four()
    feedback()
