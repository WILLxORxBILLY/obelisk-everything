"""Lower two quota partitions directly. Imported build performs Core and native synthesis first.
A custom bank is given as a comma-separated list following --bank=. The signs partition
actors between the A and B probe wires. Their actual enabled bits are native values.
"""
from pathlib import Path
import argparse,sys
from math import factorial
from collections import Counter
arg=argparse.ArgumentParser(add_help=False)
arg.add_argument('--bank',default=None)
args,rest=arg.parse_known_args()
sys.argv[1:]=rest
import build as law

class Buckets(law.Arithmetic):
    def __init__(self):
        super().__init__()
        # v2,v3: initial comparison by type. The other two wires are unused.
        self.cache={():([1],[0])}
        self.terms=0
    def count(self,x):
        if x in self.cache:return self.cache[x]
        k=sum(q for c,q in x)
        m=factorial(k)
        for _,q in x:m//=factorial(q)
        w=m.bit_length()
        self.width[x]=w
        v=[[],[]]
        hi=0
        for (c,q),r in sorted(Counter(x).items(),reverse=True):
            u=list(x);u.remove((c,q))
            if q>1:u.append((c,q-1))
            sub=self.count(tuple(sorted(u)))
            # The two copy parities have separate signs precisely for an odd bucket.
            for flip,num in [(hi,r if q%2==0 else (r+1)//2),(hi^1,0 if q%2==0 else r//2)]:
                if not num:continue
                yes,neg=self.use(law.branch,2+c,(k-1)&1,(q-1)&1,flip,1)
                pos=self.gate('other',yes,neg)
                self.terms+=1
                for lane in range(2):
                    add=[self.gate('other',self.gate('change',pos,a),self.gate('change',neg,b))
                          for a,b in zip(sub[lane],sub[1-lane])]
                    for shift in range(num.bit_length()):
                        if num>>shift&1:
                            # r times the child multinomial never exceeds the parent multinomial.
                            assert shift+len(add)<=w
                            v[lane]=self.plus(v[lane],[0]*shift+add,w)
            self.edges+=1
            hi^=(q*r)&1
        self.cache[x]=v
        return v
    def solve(self,v):
        items=[(int(a<0),abs(a)) for a in v if a]
        parity=sum(x>y and x[1]%2 and y[1]%2 for j,y in enumerate(items) for x in items[:j])%2
        pair=self.count(tuple(sorted(items)))
        return [pair[parity],pair[parity^1],self.plus(*pair,len(pair[0]))]
def program(tag,g,answers,flag):
    lines,H=law.inst(tag)
    # Order of the masks is fixed by the installed chart. No answer enters the wires.
    xs=[law.add(['p7']+[v for i,v in enumerate(H[:2]) if m>>i&1]) for m in range(4)]
    lines+=['case trials = '+law.arr(xs),'read z = [0,0,0,0]','read u = [1,1,1,1]']
    for i,h in enumerate(H[:2]):
        lines.append(f'read v{i+2} = read([compare({h},trials)],0)')
    for k,(op,a,b) in enumerate(g.nodes,6):
        lines.append(f'read v{k} = {op}({law.sym(a)},{law.sym(b)})')
    for j,row in enumerate(answers):
        for lane,bits in enumerate(row):
            lines.append(f'row{j}x{lane} = '+law.arr(map(law.sym,bits)))
    lines+=[f'prove force(z,0,{law.sym(flag)},0)','prove perp([v2,v3])']
    return '\n'.join(lines)
banks=([tuple(map(int,args.bank.split(',')))] if args.bank else [
  (2,-2,2,-2),(3,-3,2,-2),(-3,3,2,-2),(1,-1,2,-2,3,-3),(1,-1,1,-1,1,-1,1,-1),
  (2,-1,2,-1,2,-1,2,-1),(1,1,-3,-1)])
g=Buckets()
answers=[g.solve(x) for x in banks]
flag=g.any(g.overflows)
rec={}
for t in 'EU':
    v=law.lang('Grouped'+t,program(t,g,answers,flag))
    def extract(bits,i):
        return sum(v[law.sym(k)][i]<<j for j,k in enumerate(bits))
    rec[t]=[]
    for i in range(4):
        mask=extract([2,3],i)
        rec[t].append([mask,[[extract(bits,i) for bits in row] for row in answers]])
    assert sorted(x[0] for x in rec[t])==list(range(4))
    assert rec[t][0][0]==1
assert rec['E']==rec['U']
print('Grouped DAG',len(g.cache),'partition keys',g.edges,'bucket edges',g.terms,'terms',dict(Counter(o for o,_,_ in g.nodes)))
print('Grouped E/U four masks',rec['E'])
law.save('evidence/grouped.json',dict(banks=banks,outputs=rec['E'],receipt={k:v for k,v in law.native.items() if k.startswith('Grouped')}))
print(len(law.native),'programs incl. grouped, individually inverted judgments',sum(len(q['flips']) for q in law.native.values()))
