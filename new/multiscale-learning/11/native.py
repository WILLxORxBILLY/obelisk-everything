"""Native grade, Graph and parity replay. No learned tables."""
import itertools as it
import json
import subprocess
from functools import reduce
from operator import xor
from pathlib import Path

E = [22, 41, 73, 134, 97, 146, 148, 104]
edges = [(0,1),(0,2),(1,2)]
actions = {'A':(2,1),'B':(1,2),'D':(0,1)}
parity = lambda seq: reduce(xor, seq, 0)


def bil(x,y):
    return parity((row & y).bit_count() & 1 for i,row in enumerate(E) if x>>i & 1)


def grade(g, a):
    u,v = actions[a] if isinstance(a,str) else a
    g = list(g)
    if bil(g[u],g[v]):
        g[v] ^= g[u]
    return tuple(g)


def inc(g):
    return tuple(bil(g[i],g[j]) for i,j in edges)


from spectrum import bits, apply

def native():
    # Multiple prehistories of the same E ports in one SSA program.
    lines = ['model Banks {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',
             ' compare = '+json.dumps([[r>>j&1 for j in range(8)] for r in E],separators=(',',':')),'}']
    expected = {}
    claims = []
    counts = {}
    def emit(op,args,val):
        name = 'v'+str(len(expected))
        lines.append(f'{name} = {op}({args})')
        expected[name] = val
        counts[op] = counts.get(op,0)+1
        return name
    stats={}
    exported={}
    turns={}
    bank={}
    for point in it.permutations(range(8),3):
        bank.setdefault(inc([1<<i for i in point]),(list(point),''))
    bank[(1,1,1)]=([0,1,2],'D')
    assert len(bank)==8
    for word in ('DD','ADBDADBD','BDADBDAD','DADBDADB','DBDADBDA','DADBDDBDAD'):
        changed=[]
        for xyz,(idx,initial) in sorted(bank.items()):
            order=idx+[i for i in range(8) if i not in idx]
            g,names,graph=tuple(1<<i for i in order),[f'p{i}' for i in order],'compare'
            code=bits(*xyz)
            def turn(a):
                nonlocal g,graph
                i,j=actions[a]
                g=grade(g,a)
                names[j]=emit('turn',f'{names[i]},{names[j]}',g[j])
                raw=[g[order.index(t)] for t in range(8)]
                adj=[sum(bil(x,y)<<l for l,y in enumerate(raw)) for x in raw]
                graph=emit('turn',f'p{order[i]},p{order[j]},{graph}',adj)
            for a in initial:turn(a)
            old=g
            assert inc(g)==xyz
            exports=[]
            if word=='DD':
                entry=[emit('compare',f'[{names[i]}],[{names[j]}]',xyz[q]) for q,(i,j) in enumerate(edges)]
                turns[''.join(map(str,xyz))]=entry
            if len(word)==10:
                t=emit('compare',f'[{names[1]}],[{names[2]}]',xyz[2])
                exports.append(emit('other','1,'+t,1-xyz[2]))
                exported[''.join(map(str,xyz))]=exports
            for a in word:
                turn(a)
                code=apply(code,'ABD'.index(a))
                assert bits(*inc(g))==code
                t=emit('compare',f'[{names[1]}],[{names[2]}]',inc(g)[2])
                reply=emit('other','1,'+t,code>>3)
                if word=='DD':entry.append(t)
                if a=='D':
                    claims.append((reply,code>>3))
                    if len(exports)<4:exports.append(reply)
            assert inc(g)==xyz
            if g!=old:changed.append([''.join(map(str,xyz)),old[:3],g[:3]])
        assert bool(changed)==(len(word)==8)
        stats[word]=changed
    lines.append('read unit = [1]')
    for i,(name,val) in enumerate(claims):
        lines += [f'read r{i} = [{name}]',f'prove force(unit,1,r{i},{val})']
    lines.append(f'refute force(unit,1,r0,{1-claims[0][1]})')
    path = Path('Lift.obl')
    src = '\n'.join(lines)+'\n'
    path.write_text(src)
    def run():
        return subprocess.run(['obelisk-lang','run',str(path)],capture_output=True,text=True)
    res = run()
    assert res.returncode==0, res.stderr
    payload = json.loads(res.stdout)['payload']
    r = payload['result']
    assert r['all_satisfied'] and len(r['judgments'])==len(claims)+1
    for k,val in expected.items():
        got = r['values'][k]
        if isinstance(got,dict):
            got = got.get('coord',got.get('adjacency'))
        assert got==val,(k,got,val)
    try:
        path.write_text(src.replace('refute force','prove force'))
        bad = run()
        assert bad.returncode!=0 and not json.loads(bad.stdout)['payload']['result']['all_satisfied']
    finally:
        path.write_text(src)
    return dict(**payload['input'],operations=counts,values=len(expected),judgments=len(claims)+1,
                false_proof_rejected=True,changed=stats,
                turns={key:[r['values'][t] for t in ts] for key,ts in turns.items()},
                panels={key:[r['values'][t] for t in ts] for key,ts in exported.items()})
if __name__=='__main__':print(json.dumps(native(),indent=2))
