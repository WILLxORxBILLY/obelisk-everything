"""Reconstruct the state space from the pinned language of accepted words."""
import json,sys,subprocess,itertools,time,collections
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'force-discovery'))
from discover import Core,native,dump,OUT,read,digest,classes
if not __debug__:raise RuntimeError('assertions required')
def load():
    raw=read('contract.json');atlas=read('evidence/atlas.json')
    words=json.loads(raw)['cases']
    names=list(dict.fromkeys(w[:j] for w in words for j in range(len(w)+1)))
    pos={w:i for i,w in enumerate(names)}
    A=[[pos.get(w+a,-1) for w in names] for a in 'ABCDE']
    A+=[[pos[w[:-1]] if w else -1 for w in names]]
    assert len(words)==44 and len(names)==231
    rows=json.loads(atlas)['rows']
    assert names==[z['h'] for z in rows]
    assert list(zip(*A))==[tuple(z['next']+[z['parent']]) for z in rows]
    return names,A,dict(contract=digest(raw),atlas=digest(atlas))
def complete(A,mode):
    n=len(A[0])
    return [[v if v>=0 else (n if mode=='sink' else i) for i,v in enumerate(col)]+([n] if mode=='sink' else []) for col in A]
def compute(A,binary):
    n=len(A[0])
    s=str(n)+'\n'+'\n'.join(' '.join(map(str,col)) for col in A)+'\n'
    text=subprocess.check_output([binary],input=s,text=True)
    pairs=[];masks=[]
    for line in text.splitlines():
        tag,*vals=line.split()
        (pairs if tag=='P' else masks).append(list(map(int,vals)))
    assert [(x,y) for x,y,c,h in pairs]==list(itertools.combinations(range(n),2))
    return pairs,masks
def summary(pairs,masks):
    return (len(pairs),collections.Counter(p[2] for p in pairs),collections.Counter(p[-1] for p in pairs),[m[0] for m in masks if m[3]<0])
if __name__=='__main__':
    names,raw,_=load()
    for mode in ('sink','stay'):
        p,m=compute(complete(raw,mode),sys.argv[1])
        print(mode,summary(p,m),m[-1],max(p,key=lambda x:x[-1]),flush=True)
