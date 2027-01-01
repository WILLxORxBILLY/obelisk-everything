"""Derive a silent-safe sign update from only the tree, history codes and root."""
from pathlib import Path
import sys,json,itertools
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'force-discovery'))
from discover import read,pack,dump,native,column,Core,classes,bits
H='model Origin {\n port [p,q]\n compare = [2,1]\n}\n'
def dot(x,y):return (x&y).bit_count()%2
def select(rows):
    # Incoming letter is recovered from the parent edge. No signs or terminal table.
    S={a:set() for a in range(5)}
    for r in rows:
        for a,j in enumerate(r['next']):
            if j>=0:S[a].add(rows[j]['c'])
    R={i for i,j in enumerate(rows[0]['next']) if j>=0}
    edge={rows[j]['g']^r['g']:i for r in rows for i,j in enumerate(r['next']) if j>=0}
    e=edge[0]; U=set(S)-{e}
    def lo(t):
        z=[i for i in t if len(S[i])==min(len(S[j]) for j in t)]
        a,=z
        return a
    X={lo(R),lo(U-R)}
    return e,R,X,[len(v) for v in S.values()]
def mask(T):return sum(1<<j for j in T)
def main():
    rows=json.loads(read('evidence/atlas.json'))['rows']
    e,R,X,sizes=select(rows)
    assert e==4 and len(R)==len(X)==2
    live=set(range(5))-{e}
    pushes=[];tests=0
    for p in itertools.permutations(range(5)):
        Q=[dict(r,next=[r['next'][p.index(i)] for i in range(5)]) for r in rows]
        a,b,c,_=select(Q)
        assert (a,b,c)==(p[e],{p[i] for i in R},{p[i] for i in X})
        tests+=1
    M=mask(R);N=mask(X)
    xs=[M];s=[1];edges=[]
    for j,r in enumerate(rows):
        if not j:continue
        k=r['parent'];a=rows[k]['next'].index(j)
        u=mask({a}&live);x=xs[k];y=x^u
        xs.append(y)
        s.append(s[k]^(dot(N,x)&dot(M,u)))
        for src,dst,undo in [(k,j,0),(j,k,1)]:
            edges.append([dot(N,xs[src]),dot(M,u),int(undo and a in X&R),s[src],s[dst]])
    assert all((z^(a&b)^c)==t for a,b,c,z,t in edges)
    assert all(s[j]==r['p'] for j,r in enumerate(rows) if r['p']!=None)
    assert classes(xs)==classes([r['g'] for r in rows])
    # Affine impossibility with a unit, all four grade bits and all five command indicators.
    cols=[];target=[]
    for j,r in enumerate(rows):
        if r['p'] is None:continue
        z=0
        while j:
            q=rows[j];i=q['parent'];z^=xs[i]|(16<<q['last']);j=i
        cols.append(z);target.append(r['p'])
    assert len(cols)==44
    witness=next([i,j] for i,j in itertools.combinations(range(len(cols)),2)
                 if cols[i]==cols[j] and target[i]!=target[j])
    terminals=[r['h'] for r in rows if r['p']!=None]
    names=['left','right','back','old','goal']
    src=H+''.join(f'read {k} = {column(pack(v),len(edges))}\n' for k,v in zip(names,zip(*edges)))
    native('Carry',src+'''read zero = other(old,old)
read step = other(other(old,back),change(left,right))
prove force(zero,0,other(step,goal),0)
prove covers([left,right,back,old],goal)
prove derive([left,right,back,old],goal)
''')
    A=[[j if j>=0 else len(rows) for r in rows for j in [r['next'][i]]]+[len(rows)] for i in range(5)]
    core=Core()
    g=core('legal',records=[0]*len(rows)+[1],targets=list(range(len(rows)+1)),actions=A)['memory']['ids'][:-1]
    signed=[z['q'] for z in rows]
    def refines(a,b):return len(set(zip(a,b)))==len(set(a))
    t=classes(zip(g,s))
    info=dict(legal=len(set(g)),signed=len(set(signed)),joint=len(set(t)),sufficient=refines(t,signed))
    rep=core('update',records=[0]*len(edges),targets=[v[-1] for v in edges],probes=list(map(list,zip(*edges)))[:-1])['repair']
    core.close()
    d=dict(marker=e,root=M,cut=N,sizes=sizes,transports=tests,states=s,profiles=xs,edges=len(edges),
           silent=sum(r['last']==e for r in rows),witness=[terminals[i] for i in witness],memory=info,repair=rep['minimum'])
    print({k:v for k,v in d.items() if k not in ('profiles','states')})
    dump('history.json',d)
if __name__=='__main__':main()
