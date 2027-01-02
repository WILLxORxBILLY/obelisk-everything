#!/usr/bin/env python3
"""Finite bounded setpoint interface, signed words, and evidence lookup. Stdlib only."""
from __future__ import annotations
import itertools as it
import json
from pathlib import Path
import sys

DATA = Path(__file__).resolve().parent / 'data'


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def cells_to_pick(labels, c):
    """Recover.lean, Local and Read. The label list is exhaustive."""
    indices = range(len(labels))
    diag = [c[i][i] for i in indices]
    missing = [i for i in indices if not diag[i]]
    require(missing, 'Missing: no apex label')
    require(len(missing) == 1, 'Sole: multiple missing diagonals')
    for x,y in it.product(indices, repeat=2):
        if c[x][y]:
            require(diag[x], f'Source: {(x,y)}')
            require(diag[y], f'Target: {(x,y)}')
            require(x==y or not c[y][x], f'Separates: {(x,y)}')
            for z in indices:
                if c[y][z] and not c[x][z]:
                    raise ValueError(f'Chains: {(x,y,z)}')
        elif diag[x] and diag[y] and not c[y][x]:
            raise ValueError(f'Compares: {(x,y)}')
    return [[labels[x] if not diag[x] or c[x][y] else labels[y] for y in indices] for x in indices]


def validate_pick(labels, p):
    """Selector.exact_basis. A failed clause reports witness indices."""
    idx = {x:i for i,x in enumerate(labels)}
    for i,x in enumerate(labels):
        for j,y in enumerate(labels):
            require(p[i][j] in (x,y), f'Selects: {(i,j)}')
            require(p[i][j] == p[j][i], f'Symmetric: {(i,j)}')
    for i,j,k in it.product(range(len(labels)),repeat=3):
        if p[idx[p[i][j]]][k] != p[i][idx[p[j][k]]]:
            raise ValueError(f'Associates: {(i,j,k)}')
    return sorted(labels, key=lambda x: -p[idx[x]].count(x))


def solve(obj):
    """Accept cells or choices, or check they agree. Preserve input label indexing."""
    require(isinstance(obj,dict) and set(obj) <= {'labels','cells','pick'}, 'Unexpected keys')
    labels = obj.get('labels')
    require(isinstance(labels,list) and labels and all(type(x) is str and x for x in labels)
            and len(set(labels))==len(labels), 'Use a nonempty list of distinct label names')
    n=len(labels)
    def matrix(key, kind):
        m = obj[key]
        require(isinstance(m,list) and len(m)==n and all(isinstance(r,list) and len(r)==n
                and all(type(t) is kind for t in r) for r in m), f'Malformed {key} matrix')
        return m
    require('cells' in obj or 'pick' in obj, 'Supply cells or pick')
    p = cells_to_pick(labels,matrix('cells',bool)) if 'cells' in obj else None
    if 'pick' in obj:
        q = matrix('pick',str)
        require(p is None or p==q, 'Cell and choice tables disagree')
        p = q
    order = validate_pick(labels,p)
    first = order[0]
    cells = [[x!=first and p[i][j]==x for j in range(n)] for i,x in enumerate(labels)]
    require(cells==obj.get('cells',cells) and cells_to_pick(labels,cells)==p,'Round trip failed')
    def at(i,j):
        if i==j:
            return 'apex' if labels[i]==first else 'lateral'
        if cells[i][j]:
            return 'strict exterior cell'
        return 'interior' if cells[i][i] else 'outside field domain'
    return dict(labels=labels, order=order, first=first, last=order[-1], pick=p, cells=cells,
                fields=[[at(i,j) for j in range(n)] for i in range(n)],
                hasEdge=n>=2, hasStrictCell=n>=3)


def mul(u,v):
    s,i,j=u
    t,k,l=v
    return (s^t^(j and k),i^k,j^l)


def act(w,flag):
    s,i,j=w
    e,m=flag
    return (i^e,s^m^(j and not e))


def words():
    flags = list(it.product([False,True],repeat=2))
    ws = list(it.product([False,True],repeat=3))
    return dict(flags=flags,words=ws,action=[[flags.index(act(w,p)) for p in flags] for w in ws],
                product=[[ws.index(mul(u,v)) for v in ws] for u in ws])


def exchanges():
    """Alternatives.classify and exchanges. Rows are the answers on false and true."""
    table = {'is': (False, True), 'isNot': (True, False),
             'neither': (False, False), 'both': (True, True)}
    by_row = {row: name for name, row in table.items()}
    # Reverse the input, both input and output, or just the output.
    first = {n: by_row[b, a] for n, (a, b) in table.items()}
    second = {n: by_row[not b, not a] for n, (a, b) in table.items()}
    mate = {n: by_row[not a, not b] for n, (a, b) in table.items()}
    return dict(names=list(table), table={n:list(row) for n,row in table.items()},
                onIs=first, onBoth=second, mate=mate)


def polarity():
    """The extra record and signed actions are specific to this experiment."""
    result=exchanges()
    names, mate = result['names'], result['mate']
    first, second = result['onIs'], result['onBoth']
    def reflect(x,y):
        return y if y in (x,mate[x]) else mate[y]
    def apply_word(w,n,r):
        # Lifts.fx changes the record on neither. Lifts.fz does so on is.
        s,i,j=w
        changed = n!=r
        if j:
            changed ^= n=='is'
            n=second[n]
        if i:
            changed ^= n=='neither'
            n=first[n]
        changed ^= s
        return [n,mate[n] if changed else n]
    records=[[n,r] for n in names for r in [n,mate[n]]]
    ws=words()
    return dict(names=names, mate=mate, onIs=first, onBoth=second,
        reflection=[[reflect(x,y) for y in names] for x in names],
        words=ws['words'], product=ws['product'],
        matchingSymmetries=[[names[j] for j in perm] for perm in ws['action']],
        records=records, liftedAction=[[apply_word(w,*r) for r in records] for w in ws['words']],
        wordBits=['reverseRecord','X','Z'],
        certificates=['Matching.lean','Paired.lean','Lifts.lean'])


def load(name):
    return json.loads((DATA/name).read_text())


def axioms():
    """Separate the unresolved historical question from the published proof routes."""
    entries = load('axioms.json')
    summary = load('summary.json')
    require(all(r['revision'] == summary['revision'] for r in entries),
            'Source revision does not match the proof inventory')
    return dict(schema=2, revision=summary['revision'],
                universalBasis=None, status='unverified',
                history='EVIDENCE.md',
                conditionalProofs='Alternatives.lean',
                systems={key:[r for r in entries if r['id'].startswith(key)]
                         for key in ('P', 'O', 'Q')},
                additionalInputs=[r for r in entries if r['id'] in ('E','S','R')],
                lockedInvariants=[r for r in entries if r['id'].startswith('invariant.')])


def records(name):
    with (DATA / f'{name}.jsonl').open() as f:
        for line in f:
            yield json.loads(line)


def lookup(key):
    for name in ('axioms.json', 'theory.json'):
        for g in load(name):
            if g['id']==key:
                return g
    for ledger in ('live','archive'):
        for row in records(ledger):
            if row['id']==key:
                return dict(corpus=ledger, **row)
    raise ValueError(f'Unknown source, declaration or group {key}')


def uses(key):
    """Reverse reachability of an exact symbol. No propagation of hypotheses."""
    graph = {}
    theorems = set()
    for row in records('live'):
        n=row['id']
        if row['kind']=='theorem':
            theorems.add(n)
        graph.setdefault(n,set())
        for dep in row['typeDeps']+row['bodyDeps']:
            graph.setdefault(dep,set()).add(n)
    require(key in graph, f'Unknown live declaration {key}')
    seen, todo = {key}, [key]
    while todo:
        for user in graph[todo.pop()]-seen:
            seen.add(user)
            todo.append(user)
    return sorted((seen & theorems)-{key})


if __name__=='__main__':
    try:
        args=sys.argv[1:]
        if args==['table']:
            answer=solve(json.load(sys.stdin))
        elif args==['polarity']:
            answer=polarity()
        elif args==['words']:
            answer=words()
        elif args==['summary']:
            answer=load('summary.json')
        elif args==['axioms']:
            answer=axioms()
        elif args==['sources']:
            answer=load('axioms.json')
        elif args==['exchanges']:
            answer=exchanges()
        elif len(args)==2 and args[0] in ('show','uses'):
            answer=(lookup if args[0]=='show' else uses)(args[1])
        else:
            raise ValueError('backend.py axioms | sources | exchanges | polarity | table | words | summary | show ID | uses ID')
        print(json.dumps(answer,ensure_ascii=False,indent=2))
    except ValueError as e:
        print(e,file=sys.stderr)
        sys.exit(2)
