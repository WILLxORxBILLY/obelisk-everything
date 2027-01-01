"""Generate the native kernels from the admitted operations, with the real finite Core and derive."""
from fixtures import *
from shared import Shared
from pathlib import Path
import sys,os
sys.path.insert(0,str(here.parent/'blueprint-derive/compiler'))
import tools25 as a
from circuits import Net,columns
from collections import Counter
from functools import reduce

def discover():
    rows=list(product([0,1],repeat=3))
    # One addition column, exact comparison for a tap, and XOR with an optional extension.
    targets=[[sum(x)%2,sum(x)//2,int(x[0]==x[1]),x[0]^x[1]*x[2]] for x in rows]
    m=a.core('sum',records=[x[0] for x in rows],targets=[y[0]+2*y[1] for y in targets],
             probes=list(map(list,zip(*rows)))).get('repair')
    assert sorted(m['probes'])==[1,2]
    assert a.runprog('sumApply',m['decoder'],m['record_ids'])==a.classes([sum(x) for x in rows])
    p=a.core('slot',records=[0]*3,targets=[0,1,2],probes=[[0,1,1],[0,0,1]])['repair']
    assert sorted(p['probes'])==[0,1]
    h=a.core('translate',records=[0,1],targets=[0,1],table=[[0,1],[1,0]])['memory']
    assert a.core('join','applyDecision',program=h['compose'],ids=[0,0,1,1],right=[0,1,0,1])['outputs']==[0,1,1,0]
    print('Core addition repairs',m['probes'],'threshold repairs',p['probes'],'translation memory',h['states'])
    return columns('Kernel',rows,targets)

class Circuit(Net):
    def __init__(self,k):
        super().__init__(k);self.types=0
    def xor(self,*xs):return reduce(lambda y,x:self.gate('other',y,x),xs,0)
    def mul(self,x,y):return self.gate('change',x,y)
    def apply(self,*args):
        v=[0,1,*args]
        for op,i,j in kernel['nodes']:v.append(self.gate(op,v[i],v[j]))
        return [v[j] for j in kernel['roots']]
    def addvec(self,x,y):
        if not x:return y
        if not y:return x
        r=[];c=0
        for i in range(max(len(x),len(y))):
            a,b=x[i] if i<len(x) else 0,y[i] if i<len(y) else 0
            s,c,_,_=self.apply(a,b,c)
            r.append(s)
        if c:r.append(c)
        return r
    def times(self,x,c):
        r=[]
        for i in range(c.bit_length()):
            if c>>i&1:r=self.addvec(r,[0]*i+x)
        return r
    def out(self,name,rows,outputs,proofs=(),extra=()):
        roots=set(i for l in outputs.values() for i in l)
        for i in reversed(range(len(self.nodes))):
            if i+self.k+2 in roots:roots.update(self.nodes[i][1:])
        lines=a.model('E')
        for i,col in enumerate([[0]*len(rows),[1]*len(rows),*zip(*rows)]):
            lines.append('read r%d = '%i+a.arr(col))
        cost=Counter()
        for k,(op,x,y) in enumerate(self.nodes,self.k+2):
            if k in roots:lines.append(f'read r{k} = {op}(r{x},r{y})');cost[op]+=1
        for label,ws in outputs.items():
            lines.append(label+' = '+a.arr(f'r{i}' for i in ws))
        lines+=list(extra)+list(proofs)
        src='\n'.join(lines)
        print(name,'lanes',len(rows),'reads',self.k,'cost',dict(cost),'bytes',len(src)+1)
        res=a.lang(name,src)
        return {s:[sum(b<<i for i,b in enumerate(v)) for v in zip(*res[s])] for s in outputs}

def compile_tape(t,name,targets,weighted):
    p=Shared(t)
    c=Circuit(t.d)
    def form(which,j):
        return c.xor((p.bias[which]>>j)&1,*[i+2 for i,y in enumerate(p.images) if y[which]>>j&1])
    coords=[form(1,k) for k in range(len(p.H))]
    ok=1
    for k in range(t.d):ok=c.mul(ok,c.xor(1,form(0,k)))
    start=ok;out={}
    for channel in ['amount','mass'][:1+int(weighted)]:
        curr={(0,0):[start]}
        for arcs,mask in zip(p.arcs,p.slots):
            dst={}
            for v,u,j,z,w in arcs:
                valid=1
                for h,bit in enumerate(coords):
                    if mask>>h&1:valid=c.mul(valid,c.apply(bit,(z>>h)&1,0)[2])
                add=c.times([c.mul(x,valid) for x in curr[v]],w if channel=='mass' else 1)
                dst[u]=c.addvec(dst.get(u,[]),add)
            curr=dst
        out[channel]=c.times(curr.get((0,0),[]),p.orbit.scale) or [0]
    anybit=0
    for b in out['amount']:anybit=c.xor(anybit,b,c.mul(anybit,b))
    out.update(lowbit=[out['amount'][0]],supported=[anybit])
    proof=[f'prove force(r{anybit},0,r{out["amount"][0]},0)' if any(p.eval(x)[0]==0 for x in targets) else f'prove force(r0,0,r{anybit},1)']
    # This is an invariant, no answer columns are input to the circuit.
    r=c.out(name,[a.bits(x,t.d) for x in targets],out,proof)
    for k,x in enumerate(targets):
        n,m=p.eval(x)
        assert r['amount'][k]==n and r['lowbit'][k]==n%2 and r['supported'][k]==int(n>0)
        if weighted:assert r['mass'][k]==m
    print(name,'initial',targets[0],{k:v[0] for k,v in r.items()})
    return r
def cover():
    rows=[];want=[]
    for (x,y),e in sorted(links.items()):
        if len(e['raw'])!=1:continue
        for z in (0,1):
            rows.append([b for i in g['vertices'][x]+g['vertices'][y] for b in a.bits(int(i),2)]+[z])
            want.append((e['raw'][0],z^(e['norm'][0]&1),z))
    c=Circuit(17)
    words=[list(range(k,k+8)) for k in (2,10)]
    def diff(x,y):
        u,v=[c.xor(i,j) for i,j in zip(x,y)]
        return c.xor(u,v,c.mul(u,v))
    d=[diff(words[0][i:i+2],words[1][i:i+2]) for i in range(0,8,2)]
    def accum(d):
        r=[];s=0
        for v in d:
            s=c.xor(s,v,c.mul(s,v));r.append(s)
        return r
    m=[c.mul(i,j) for i,j in zip(accum(d),accum(d[::-1])[::-1])]
    def frame(x):
        ret=[0]
        for i in (2,4,6):ret.append(c.xor(ret[-1],1,diff(x[i-2:i],x[i:i+2])))
        return ret
    norm=[c.xor(x,y,s) for x,y,s in zip(*map(frame,words),m)]
    err=0
    for x in norm:
        b=c.xor(x,norm[0]);err=c.xor(err,b,c.mul(err,b))
    z=c.xor(18,norm[0]);back=c.xor(z,norm[0])
    read={'rawmask':[x for x in m for _ in range(2)],'nextsheet':[z],'restored':[back],'bad':[err]}
    r=c.out('Cover',rows,read,[f'prove force(r0,0,r{err},0)',f'refute covers({a.arr("r"+str(i) for i in range(2,18))},r{z})',f'prove covers(r18,r{back})'])
    assert list(zip(r['rawmask'],r['nextsheet'],r['restored']))==want
    src=a.model('E')+['case sheets = [p0,other(p0,p1)]','read view = compare(p0,sheets)',
       'stable = compile(sheets,view,[turn(p1)])','prove reuse(sheets,view,[turn(p1)])',
       'prove compile(sheets,view,[turn(p1)],2)','prove perp([view])']
    v=a.lang('Sheets','\n'.join(src))
    assert v['view']==[0,1]
    bad=(here.parent/'blueprint-derive/native/RejectRaw.obl').read_text()
    expected=json.loads((here.parent/'blueprint-derive/evidence/native.json').read_text())['RejectRaw']['reject']
    a.lang('RejectRaw',bad,expected)
    print('Cover verified 1608 lifts, F18 exchange of the sheets, refused raw action')
def excursion():
    rows=[];want=[]
    for w in product(range(3),repeat=3):
        rows.append(sum([a.bits(j,2) for j in w],[]))
        val=sum(links[1,7]['raw'][j]<<(8*s) for s,j in enumerate(w))
        want.append(val^((192^240^192)*0x010101))
    c=Circuit(6)
    out=[];back=[];accept=1
    for s in range(3):
        x,y=2*s+2,2*s+3
        u,v=c.xor(x,y),y
        if s:accept=c.mul(c.mul(accept,c.xor(1,u)),c.xor(1,v))
        for h,m in enumerate([0]*4+[1,1,u,v]):
            z=c.apply(0,m,1)[3]
            for a1,b1 in ((7,8),(8,0),(0,1)):z=c.xor(z,links[a1,b1]['raw'][0]>>h&1)
            out.append(z)
            for a1,b1 in ((1,0),(0,8),(8,7)):z=c.xor(z,links[a1,b1]['raw'][0]>>h&1)
            back.append(c.apply(z,m,1)[3])
    r=c.out('Excursion',rows,dict(path=out,undo=back,sector=[accept]),
            [f'refute covers(r{out[6]},r{out[7]})',f'prove force(r{out[6]},1,r{out[7]},1)',f'prove force(r0,0,r{back[6]},0)'])
    assert r['path']==want and not any(r['undo']) and len(set(want))==27 and sum(r['sector'])==3
    print('Reversal and two-threshold outputs all 27, restricted sector choices',sum(r['sector']))
if __name__=='__main__':
    kernel=discover()
    cover();excursion()
    for w in (0,1):
        t=hard(2,2,list(product([0,1],repeat=2)),w)
        targets=[t.target]+[t.target^(1<<i) for i in range(t.d)]+[0,(1<<t.d)-1]
        assert compile_tape(t,['Interval','Returns'][w],targets,False)['amount'][0]==7
    t=scale(8)
    compile_tape(t,'Control',list(range(128)),True)
    a.save('evidence/native.json',a.native);a.save('evidence/core.json',a.corelog)
    print('Individual flips',sum(len(x['flips']) for x in a.native.values()))
