"""Three mobile grades. Audit every intermediate turn and read with obelisk-lang."""
from native import bil,grade,inc
from pathlib import Path
import json,itertools,subprocess,collections
seed=(1,2,8)
lap=((0,1),(1,2),(2,0))
def step(g):
    a,b,c=g
    return (b^(a*bil(a,b)),c,a)
def walk(g,w):
    for e in w:g=grade(g,e)
    return g
def orbit(g,w):
    init=g;res=[]
    while not res or g!=init:
        res.append(g)
        assert len(res)<=16
        g=walk(g,w)
    return res
def audit():
    o=orbit(seed,lap)
    rows=[]
    for j,g in enumerate(o):
        assert step(g)==o[(j+11)%16]
        rows.append(dict(index=j,grade=g,internal=inc(g),probe=[bil(16,t) for t in g]))
    assert len({tuple(r['probe'])+r['internal'] for r in rows})==16
    def fibers(s):
        return [max(collections.Counter(tuple((s+s)[j:j+k]) for j in range(16)).values()) for k in range(1,17)]
    counts=collections.Counter()
    for mask in range(8):
        for i in range(3):
            seq=[sum(((t[i]>>j)&1)*(mask>>l&1) for l,j in enumerate([0,1,3]))%2 for t in o]
            a=fibers(seq)
            assert (1 in a)==(mask%2!=mask>>2)
            counts[1+a.index(1) if 1 in a else 'blind']+=1
    dirs=list(itertools.permutations(range(3),2))
    dist={}
    for n in range(4):
        c=collections.Counter(len(orbit(seed,w)) for w in itertools.product(dirs,repeat=n))
        dist[n]=dict(sorted(c.items()))
    assert len(orbit((1,2,1),lap))==8
    assert len(o)==16
    return dict(rows=rows,delay=fibers([r['probe'][0] for r in rows]),probes=dict(counts),
                lengths=dist,ablate=[len(orbit(seed,lap[:i]+lap[i+1:])) for i in range(3)])
def run():
    prog=Path('Lift.obl').read_text().splitlines()[:4]
    expected={};claims=['read unit = [1]']
    def emit(line,v):
        k='r'+str(len(expected))
        expected[k]=v
        prog.append(k+' = '+line)
        return k
    for init in (seed,(1,2,1)):
        names=['p0','p1','p3' if init==seed else 'p0']
        g=init
        for w in (lap,lap[::-1]):
            for _ in range(16):
                for i,j in w:
                    g=grade(g,(i,j))
                    names[j]=emit('turn('+names[i]+','+names[j]+')',g[j])
                    for u,v in [(0,1),(0,2),(1,2),(3,0),(3,1),(3,2)]:
                        h=names+['p4'];t=g+(16,)
                        z=bil(t[u],t[v])
                        key=emit(f'compare([{h[u]}],[{h[v]}])',z)
                        q='q'+str(len(claims))
                        claims.extend([f'read {q} = [{key}]',f'prove force(unit,1,{q},{z})'])
            assert g==init
    claims.append('refute force(unit,1,q1,0)')
    f=Path('Ring.obl');f.write_text('\n'.join(prog+claims)+'\n')
    p=subprocess.run(['obelisk-lang','run',f],capture_output=True,text=True)
    assert p.returncode==0,p.stderr
    r=json.loads(p.stdout)['payload']['result']
    assert r['all_satisfied'] and len(r['judgments'])==1153
    for k,v in expected.items():
        y=r['values'][k]
        assert (y['coord'] if type(y)==dict else y)==v
    return dict(judgments=len(r['judgments']),values=len(expected))
if __name__=='__main__':print(json.dumps(dict(**audit(),**run()),indent=1))
