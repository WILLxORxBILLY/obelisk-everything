"""Re-run Blueprint 27 synthesis. Use the actual branch and contracted adder.
The new native circuits are finite cross-checks, not a polynomial oracle.
"""
from pathlib import Path
import sys
from math import factorial,prod
from collections import Counter
from itertools import product,combinations
from functools import lru_cache

base=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(base.parent/'blueprint-count/native'))
import build as law  # invokes historical E/U + finite + applyDecision + derive

class Panel(law.Arithmetic):
    def __init__(self):
        super().__init__()
        self.cache={():[1]}
    def total(self,x):
        if x in self.cache:return self.cache[x]
        k=sum(q for c,q in x)
        w=(factorial(k)//prod(factorial(q) for c,q in x)).bit_length()
        v=[]
        for (c,q),copies in sorted(Counter(x).items()):
            y=list(x);y.remove((c,q))
            if q>1:y.append((c,q-1))
            child=self.total(tuple(sorted(y)))
            yes,_=self.use(law.branch,2+c,(k-1)&1,(q-1)&1,0,1)
            term=[self.gate('change',yes,b) for b in child]
            for i in range(copies.bit_length()):
                if copies>>i&1:
                    assert i+len(term)<=w
                    v=self.plus(v,[0]*i+term,w)
            self.edges+=1
        self.cache[x]=v
        return v
    def divide(self,num,d):
        # Restoring division. Carry indicates no borrow.
        w=d.bit_length()+1
        rem=[0]*w;quo=[]
        for bit in reversed(num):
            orig=[bit]+rem[:-1];cand=[];ok=1
            for i,x in enumerate(orig):
                z,ok=self.use(law.adder,x,1^((d>>i)&1),ok)
                cand.append(z)
            quo.append(ok)
            rem=[self.gate('other',x,self.gate('change',ok,self.gate('other',x,y))) for x,y in zip(orig,cand)]
        return quo[::-1],rem
    def compute(self,bank):
        key=tuple(sorted((int(a<0),abs(a)) for a in bank))
        d=prod(factorial(bank.count(j)) for j in (1,-1))
        t=self.total(key);c,err=self.divide(t,d)
        self.overflows+=err
        return [t,c,self.divide(c,7)[1],self.divide(t,7)[1]]

def emit(g,tag,results):
    lines,h=law.inst(tag)
    starts=[law.add(['p7']+[x for j,x in enumerate(h[:2]) if m>>j&1]) for m in range(4)]
    lines+=['case starts = '+law.arr(starts),'read z = [0,0,0,0]','read u = [1,1,1,1]']
    for j,a in enumerate(h[:2]):lines.append(f'read v{j+2} = read([compare({a},starts)],0)')
    alarm=g.any(g.overflows)
    for i,(op,a,b) in enumerate(g.nodes,6):
        lines.append(f'read v{i} = {op}({law.sym(a)},{law.sym(b)})')
    for j,row in enumerate(results):
        for key,col in zip(['total','normalized','residue','naive'],row):
            lines.append(key+str(j)+' = '+law.arr(map(law.sym,col)))
    lines+=['prove perp([v2,v3])',f'prove force(z,0,{law.sym(alarm)},0)']
    return '\n'.join(lines)

def run():
    banks=[[3,3,3]+[-1]*3,[3,3,3,1]+[-1]*4,[3,3,-3,1,1]+[-1]*3]
    g=Panel();results=[g.compute(x) for x in banks]
    rows={}
    flag=g.any(g.overflows)
    for tag in 'EU':
        src=emit(g,tag,results)
        print('Program',tag,len(g.cache),'states',g.edges,'branches',dict(Counter(x for x,a,b in g.nodes)),len(src)+1,'bytes')
        v=law.lang('Padding'+tag,src)
        def value(col,m):return sum(v[law.sym(w)][m]<<i for i,w in enumerate(col))
        rows[tag]=[(value([2,3],m),[[value(col,m) for col in row] for row in results]) for m in range(4)]
        assert rows[tag][0][0]==1
        x=rows[tag][0][1]
        print('Native T,C,C mod 7,T mod 7',x)
        assert x[0][:2]==[3312,552] and x[1][:3]==[154368,6432,6] and x[2][2]==5
        for mask,matrix in rows[tag]:
            for bank,(t,c,r,bad) in zip(banks,matrix):
                active=tuple(sorted((abs(q),(mask>>int(q<0))&1) for q in bank))
                assert literal(active)==t and c%7==r and t%7==bad
                assert t==c*prod(factorial(bank.count(j)) for j in (1,-1))
    assert rows['E']==rows['U']
    law.save('evidence/padding.json',dict(banks=banks,masks=rows['E']))
@lru_cache(None)
def literal(x):
    if not x:return 1
    z=0
    for j,(v,on) in enumerate(x):
        if not on:continue
        nxt=[(q,1-b) for i,(q,b) in enumerate(x) if i!=j]
        if v>1:nxt.append((v-1,1))
        z+=literal(tuple(sorted(nxt)))
    return z
if __name__=='__main__':run()

def digit():
    import json
    with open(law.dir27/'evidence/oracle.json') as f:totals=[int(v['total']) for v in json.load(f)['outputs'][:2]]
    # First two lanes actual, 19 remaining lanes formal quotient tests.
    f=factorial(14)*factorial(20)
    inputs=totals+[f*x for x in range(19)]
    targets=[u//f%19 for u in inputs]
    r=law.core('projection',records=[n%19 for n in inputs],targets=targets,
          probes=[[n//19%19 for n in inputs],[int(n%19==0) for n in inputs]])
    assert r['current']=={'collision':[0,1]} and r['repair']['probes']==[0]
    plan=r['repair']
    assert law.runprog('projectApply',plan['decoder'],plan['record_ids'])==law.classes(targets)
    table=[[(i+j)%19 for j in range(19)] for i in range(19)]
    q=law.core('sum',records=list(range(19)),targets=list(range(19)),table=table)['memory']
    assert q['states']==19
    ij=list(product(range(19),repeat=2))
    actual=law.core('sum2','applyDecision',program=q['compose'],ids=[i for i,j in ij],right=[j for j in range(19)]*19)['outputs']
    assert actual==[table[i][j] for i,j in ij]
    print('Core raw collision',r['current'],'repair',plan['probes'],'normalized sum composition',len(actual))
    width=max(inputs).bit_length()
    net=Panel();law.Net.__init__(net,width)
    div,raw=net.divide(list(range(2,width+2)),19)
    _,digit=net.divide(div,19)
    def mult(x,c):
        ret=[0]*12
        for i in range(c.bit_length()):
            if c>>i&1:ret=net.plus(ret,[0]*i+x,12)
        return net.divide(ret,19)[1]
    norm=mult(digit,pow(f//19,-1,19))
    label=mult(norm,pow(2*pow(3*pow(4,-1,19),2,19),-1,19))
    lines,H=law.inst('E')
    for i,col in enumerate([[0]*len(inputs),[1]*len(inputs),*zip(*([(t>>k)&1 for k in range(width)] for t in inputs))]):
        lines.append(f'read {law.sym(i)} = '+law.arr(col))
    for k,(op,i,j) in enumerate(net.nodes,width+2):
        lines.append(f'read v{k} = {op}({law.sym(i)},{law.sym(j)})')
    wires=lambda x:law.arr(map(law.sym,x))
    lines+=['first = '+wires(raw),'nextdigit = '+wires(digit),'normalized = '+wires(norm),'matching = '+wires(label),
        f'refute covers({wires(raw)},{law.sym(norm[1])})',f'prove covers({wires(digit)},{law.sym(norm[1])})']
    v=law.lang('Repair19','\n'.join(lines))
    vals={k:[sum(b<<j for j,b in enumerate(col)) for col in zip(*v[k])] for k in ['first','nextdigit','normalized','matching']}
    assert vals['normalized']==targets and vals['matching'][:2]==[4,0]
    assert all(u%19==a and u//19%19==b for a,b,u in zip(vals['first'],vals['nextdigit'],inputs))
    assert vals['matching']==[x*pow(2*pow(3*pow(4,-1,19),2,19),-1,19)%19 for x in targets]
    print('Native raw, next, C, partitions',list(zip(*vals.values()))[:2],width,'bits',dict(Counter(x for x,a,b in net.nodes)))
    law.save('evidence/digit.json',vals)
    law.save('evidence/complete-core.json',law.corelog)
    law.save('evidence/complete-native.json',law.native)
    print(len(law.native),'programs,',sum(len(x['flips']) for x in law.native.values()),'judgments inverted separately')
if __name__=='__main__':digit()
