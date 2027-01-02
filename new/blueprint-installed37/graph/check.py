"""Native adjacency, activation and deliberate missed contacts. Only the standard library."""
from pathlib import Path
import os, sys, subprocess as sp, tempfile, re, json, hashlib
from itertools import permutations
here=Path(__file__).resolve().parent
spec=json.loads((here.parents[1]/'blueprint-derive/contract.json').read_text())
form=spec['form']
def eta(x,y):
    return sum(((1<<i | r & ((1<<i)-1)) & y).bit_count() for i,r in enumerate(form) if x>>i&1)%2
def b(x,y):return eta(x,y)^eta(y,x)
def row(x,V):return sum(b(x,v)<<i for i,v in enumerate(V))
def gram(V):return [row(x,V) for x in V]
def edge(g,i,j):return g[i]>>j&1
def path(g,i,j):
    queue=[[i]];seen={i}
    for xs in queue:
        if xs[-1]==j:return xs
        for k in range(len(g)):
            if k not in seen and edge(g,xs[-1],k):
                seen.add(k);queue.append(xs+[k])
    raise ValueError((i,j))
def closure(G):
    V={1<<i for i in range(len(G))}
    while True:
        W={x^y for x in V for y in V if sum((r&x).bit_count() for j,r in enumerate(G) if y>>j&1)%2}
        if W<=V:return len(V)
        V|=W
def native(stem,src):
    file=here/(stem+'.obl')
    if '--write' in sys.argv:file.write_text(src)
    assert file.read_text()==src
    with tempfile.TemporaryDirectory() as d:
        q=Path(d)/file.name
        def execute(s,fail):
            q.write_text(s)
            p=sp.run([os.environ['OBL'],'run',str(q)],capture_output=True)
            if isinstance(fail,str):
                assert p.returncode and fail in p.stderr.decode(),p.stderr[:300]
                return
            if p.returncode!=(2 if fail else 0):raise ValueError((p.returncode,fail,p.stderr[:340],p.stdout[-220:]))
            w=json.loads(p.stdout)['payload']
            assert w['input']['source_sha256']==hashlib.sha256(s.encode()).hexdigest()
            js=w['result']['judgments']
            assert [j['index'] for j in js if not j['satisfied']]==fail
            return w['result']
        base=execute(src,[])
        muts=list(re.finditer(r'^(prove|refute)\b',src,re.M))
        assert len(muts)==len(base['judgments'])>0
        for i,m in enumerate(muts):
            r=execute(src[:m.start()]+('prove' if m[0]=='refute' else 'refute')+src[m.end():],[i])
            assert r['values']==base['values']
        print(stem,'judgments individually inverted',len(muts))
        if stem.startswith('Path'):
            execute(src+'bad = compare(g1,p0)\n','got Graph(')
            execute(src+'bad = turn(v1,p0,g1)\n','graph turn requires original boundary Port')
            print('Rejected Graph probe and generated actor')
        return base['values']
def array(xs):return '['+','.join(map(str,xs))+']'
def ports(V):
    return ['model Visit {',' port '+array('p'+str(i) for i in range(len(V))),' compare = '+array(gram(V)),'}']
class Machine:
    def __init__(self,init,prefix,lines):
        self.S=lines; self.pre=prefix; self.g='compare';self.init=init;self.V=init.copy()
        self.sign=[0]*len(init);self.P=['p'+str(i) for i in range(len(init))]
        self.cuts=[]; self.profiles={}
    def op(self,i,j):
        n=len(self.cuts)+1; a,x=self.V[i],self.V[j];s,t=self.sign[i],self.sign[j]
        hit=b(a,x)
        g=self.pre+'g'+str(n);v=self.pre+'v'+str(n)
        self.S.extend([f'{g} = turn(p{i},p{j},{self.g})',f'{v} = turn({self.P[i]},{self.P[j]})'])
        if hit:
            self.V[j]^=a
            self.sign[j]^=s^eta(a,x)
        self.cuts.append((g,gram(self.V)))
        self.profiles[v]=row(self.V[j],self.init)
        self.P[j]=v; self.g=g
        return (a,s,x,t,hit,self.V[j],self.sign[j])
    def compare(self,i,j):
        return f'compare({self.P[i]},{self.P[j]})'
    def check(self,res):
        for g,cut in self.cuts:
            assert res[g]['adjacency']==cut and res[g]['distinct_roles']==len(set(cut))
        for v,z in self.profiles.items():
            assert res[v]['answers']==[(z>>j)&1 for j in range(len(self.init))]
def blind(bank,roots):
    # One ninth actual named slot, initialized as a duplicate. In common mode it is parked.
    G=gram(roots); V=roots+roots[:1];S=ports(V)
    pairs={(i,j) for i,j in permutations(range(9),2) if {i,j}!={0,8}}
    def excursion(i,j):
        route=path(G,i%8,j%8)
        assert (0,8) != (i,j) and (8,0)!=(i,j)
        # A path with one mobile role uses the same name throughout.
        route=[8 if t==0 and 8 in (i,j) else t for t in route]
        return [(k,i) for k in route[1:-1]]+[(i,j)]
    W=[]
    while pairs:
        warm=max((excursion(i,j) for i,j in sorted(pairs)),key=lambda e: (len(set(e)&pairs),-len(e)))
        pairs.difference_update(warm)
        W+=warm+[x for x in warm[::-1] for _ in range(3)]
    assert all({i,j}!={0,8} for i,j in W)
    W+=[(0,8),(8,0)]
    F=Machine(V,'f',S);Q=Machine(V,'q',S)
    raw=0;gaps=[];delta=0;M=[];sig=[]
    for n,(i,j) in enumerate(W):
        m=F.op(i%8,j%8);p=Q.op(i,j)
        assert m==p and p[4]==(n<len(W)-2)
        sig.append(p)
        raw+=int(F.cuts[-1][1]!=Q.cuts[-1][1])
        delta+=int(not edge(gram(V),i,j) and p[4])
        if b(Q.V[0],Q.V[8]):
            gaps.append(n+1)
            if not M:M=[F.compare(0,0),Q.compare(0,8)]
    for m in (Q,F):
        assert m.V==V and not any(m.sign)
    S+=['read actualCross = '+array(M),'read staleCross = [compare(p0,p0),compare(p0,p8)]',
        'read lateCross = '+array([F.compare(0,0),Q.compare(0,8)]),'read split = [0,1]',
        'refute covers([staleCross,lateCross],split)','prove force(lateCross,0,split,"free")',
        'prove covers(actualCross,split)','prove force(actualCross,1,split,1)',
        'prove force(actualCross,0,split,0)','d = derive([actualCross],split)','prove derive([actualCross],split)']
    r=native('Blind'+bank,'\n'.join(S)+'\n')
    for m in (Q,F):m.check(r)
    assert r['actualCross']==[0,1] and r['lateCross']==r['staleCross']==[0,0] and r['d']['expr']=='read(0)'
    assert len(set(W))==72 and gaps and delta and raw
    print(bank,'closed period',len(W),'positive',len(W)-2,'hot split cuts',len(gaps),'raw Graph differences',raw,'stale false negatives',delta)
    return dict(requests=W,hotSplitCuts=gaps,rawDivergences=raw,touchedSigns=sig)
# Short explicit access witnesses, with no claim of shortest commissioning.
PREP={'E':[(0,1),(1,2),(4,1),(6,4),(7,4),(3,7),(1,7),(4,0),(0,3),(2,5),(5,6)],
      'U':[(0,7),(3,4),(1,0),(3,0),(6,3),(2,3),(4,0),(0,3),(7,0)]}
def far(bank,roots):
    S=ports(roots);M=Machine(roots,'',S);G=gram(roots)
    path8=[(1<<i)>>1 | ((1<<i)<<1)&255 for i in range(8)]
    assert closure(path8)==36 and closure(G)==120
    assert len({row(t,roots) for t in range(256)})==256
    stages=[]
    for i,j in PREP[bank]:
        assert M.op(i,j)[4]
        stages.append(M.cuts[-1][1])
    g=stages[-1]
    route=max((path(g,i,j) for i,j in permutations(range(8),2)),key=len)
    assert len(route)==7 and closure(g)==120
    i,j=route[0],route[-1]
    probes=[M.compare(i,j)];dist=[6];arc=[]
    for k in route[1:-1]:
        assert M.op(k,i)[4]
        arc.append((k,i))
        probes.append(M.compare(i,j))
        dist.append(len(path(M.cuts[-1][1],i,j))-1)
    assert dist==[6,5,4,3,2,1]
    assert M.op(i,j)[4]
    W=PREP[bank]+arc+[(i,j)]
    for a,t in W[::-1]:
        for _ in range(3):assert M.op(a,t)[4]
    assert M.V==roots and not any(M.sign)
    S+=['read current = '+array(probes),'read stale = '+array([f'compare(p{i},p{j})']*len(probes)),
        'read final = [0,0,0,0,0,1]','prove covers(current,final)','refute covers(stale,final)',
        f'prove force(stale,{edge(G,i,j)},final,"free")','prove force(current,1,final,1)',
        'prove derive([current],final)']
    r=native('Path'+bank,'\n'.join(S)+'\n')
    M.check(r)
    assert r['current']==[0]*5+[1] and len(set(r['stale']))==1
    print(bank,'six-edge path',route,'setup',len(PREP[bank]),'turn count including signed reset',len(M.cuts))
    return dict(preparation=PREP[bank],prepared=g,route=route,remaining=dist,forward=W)
def silent_census(n):
    # Fix labels 0 and 1. All silent-pair choices are equivalent by relabelling.
    edges=[(i,j) for i in range(n) for j in range(i) if (i,j)!=(1,0)]
    req={(a,b) for a,b in permutations(range(n),2) if {a,b}!={0,1}}
    pool=set()
    for m in range(1<<len(edges)):
        g=[0]*n
        for s,(i,j) in enumerate(edges):
            if m>>s&1:
                g[i]|=1<<j;g[j]|=1<<i
        try:
            for j in range(1,n):path(g,0,j)
        except ValueError:continue
        pool.add(tuple(g))
    total=len(pool);ok=classes=0
    while pool:
        X=[pool.pop()];seen=set(X);cmd=set()
        for g in X:
            for a,b in req:
                if not edge(g,a,b):continue
                h=list(g)
                for k in range(n):
                    if k!=b and edge(g,a,k):
                        h[k]^=1<<b;h[b]^=1<<k
                if edge(h,0,1):continue
                cmd.add((a,b));v=tuple(h)
                if v in pool:seen.add(v);pool.remove(v);X.append(v)
                assert v in seen
        assert all((g[0]!=g[1])==(cmd==req) for g in X)
        classes+=1
        if cmd==req:ok+=len(X)
    print('silent edge n',n,'connected graphs',total,'all other labels possible',ok,'orbits',classes)
def main():
    assert __debug__; report={}
    for n in (3,4,5):silent_census(n)
    for bank in ('E','U'):
        V=spec['roots'][bank]
        report[bank]=dict(path=far(bank,V),cycle=blind(bank,V))
    data=json.dumps(report,separators=(',',':'),sort_keys=True)+'\n'
    if '--write' in sys.argv:(here/'cuts.json').write_text(data)
    assert (here/'cuts.json').read_text()==data
if __name__=='__main__':main()
