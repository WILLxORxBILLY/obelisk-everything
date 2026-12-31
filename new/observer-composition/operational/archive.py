"""Rank-four closure without a phase or action wire. All legal ordered joins, exact restoration."""
import sys,json
from pathlib import Path
from bisect import bisect_right
sys.path.insert(0,'../history/fibre')
from audit import Recorder,refusals
M=Recorder(4,8)
class Register:
    def __init__(self,schedule):
        self.k=schedule['k']
        self.t=schedule['T'].copy()
        self.t[0]=1
        self.tags=schedule['patterns']
        self.shifts=schedule['offset']
        self.blocks=[]
        self.begin={}
        bound=0
        for n,row in enumerate(M.count):
            for g,size in sorted(row.items()):
                self.blocks.append((bound,n,g))
                self.begin[n,g]=bound
                bound+=size*self.t[n]
        self.count=bound
        self.base=[a for a,n,g in self.blocks]
    def unpack(self,r):
        if not 0<=r<self.count:raise ValueError('padding')
        start,n,g=self.blocks[bisect_right(self.base,r)-1]
        i,j=divmod(r-start,self.t[n])
        return (n,g,i),j
    def encode(self,v,j):
        n,g,i=v
        if not M.valid(v) or not 0<=j<self.t[n]:raise ValueError('out of range')
        return self.begin[n,g]+i*self.t[n]+j
    def atom(self,a):
        return self.encode(M.encode([a]),0)
    def join(self,x,y):
        l,p=self.unpack(x);r,q=self.unpack(y)
        i,d=l[0],r[0]
        if not i or not d:raise ValueError('not a proper join')
        result=M.join(l,r)
        return self.encode(result,self.shifts[i+d][i-1]+p*self.t[d]+q),self.tags[i+d][i-1]
    def undo(self,z,u=0):
        v,j=self.unpack(z);n=v[0]
        for i,(tag,low) in enumerate(zip(self.tags[n],self.shifts[n]),1):
            if tag==u and low<=j<low+self.t[i]*self.t[n-i]:
                p,q=divmod(j-low,self.t[n-i])
                a,b=M.split(v,i)
                return self.encode(a,p),self.encode(b,q)
        raise ValueError('no interval')

def test(s):
    R=Register(s)
    refs=json.loads(Path('../history/fibre/census.json').read_text())['4']['levels']
    assert [sum(row.values()) for row in M.count]==[r['words'] for r in refs]
    checked=0
    for start,n,g in R.blocks:
        for i in {0,M.count[n][g]-1}:
            for j in {0,R.t[n]-1}:
                v=(n,g,i)
                z=R.encode(v,j)
                assert R.unpack(z)==(v,j)
                if n>=2:
                    ok=False
                    for u in range(R.k):
                        try: ab=R.undo(z,u)
                        except ValueError:continue
                        ok=True
                        assert R.join(*ab)==(z,u)
                        checked+=1
                    assert ok
    refusals(R.unpack,R.count)
    refusals(R.join,R.atom(1),0)
    refusals(R.undo,R.atom(3))
    a=R.atom(1);b=R.join(a,a)[0]
    p,u=R.join(a,b);q,v=R.join(b,a)
    assert p!=q or u!=v
    assert R.undo(p,u)==(a,b) and R.undo(q,v)==(b,a)
    return dict(symbols=R.k,states=R.count,bits=(R.count-1).bit_length(),
                checked=checked,aaa=[[p,u],[q,v]],t=R.t[8])
stats=[test(r) for r in json.loads(Path('../history/split.json').read_text())]
assert stats[0]['states']==109127971201 and stats[-1]['states']==278592631
Path('archive.json').write_text(json.dumps(stats,indent=2)+'\n')
print('Packed variable-length archives',[(s['symbols'],s['bits']) for s in stats],sum(s['checked'] for s in stats),'restore and rejoin checks.')
