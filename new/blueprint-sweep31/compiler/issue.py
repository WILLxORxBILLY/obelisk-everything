"""Discover unique completions. Deploy an issuer and a separate literal tape checker in the unchanged language."""
from pathlib import Path
import sys,os,json
from sweep import Line,walk,mask,compile_circuit
from strict import compile4
from itertools import product
from collections import Counter
here=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(here.parent/'blueprint-reuse29/compiler'))
from native import Circuit,columns,a

def learn():
    # Recover the action group by actual conditioned application on the two sites.
    images=[]
    for op in ('right','left','swap'):
        c=Line(2);c.adjacent(0,op);t=[]
        for i in range(4):
            p,_=walk(c.ops,(i&1)*4+(i>>1)*32)
            assert list(p.values())==[1]
            y=next(iter(p))^c.offset
            t.append((y>>2&1)+2*(y>>5&1))
        images.append(tuple(t))
    acts=[tuple(range(4))]
    def mul(x,y):return tuple(y[i] for i in x)
    for x in acts:
        for y in images:
            q=mul(x,y)
            if q not in acts:acts.append(q)
    assert len(acts)==6
    table=[[acts.index(mul(x,y)) for y in acts] for x in acts]
    # Need the image of input 01 under an arbitrary subsequent experiment.
    target=[x[1] for x in acts]
    r=a.core('context',records=list(range(6)),targets=target,table=table)
    h=r['memory'];ids=list(product(range(6),repeat=2))
    assert h['states']==6
    assert a.core('use','applyDecision',program=h['compose'],ids=[i for i,j in ids],right=[j for i,j in ids])['outputs']==sum(table,[])
    v=a.core('fix',records=target,targets=list(range(6)),probes=[[x[k] for x in acts] for k in range(4)])
    assert len(v['repair']['probes'])==1
    print('Attained transfer actions',acts,'point collision',v['current'],'least repair probes',v['repair']['probes'],'joint',h['states'],'compositions',len(ids))
    # Calibrate each prefix bit from the literal stop. Also detect padding.
    rows=[a.bits(j,3) for j in range(8)]
    targets=[a.bits(mask(0,j),4)+[1] if j<=4 else [0]*5 for j in range(8)]
    return columns('Stop',rows,targets)

def graph(t):
    layers=[];states={0};n=0;peak=0
    for l,w,m,b in t.ops:
        nxt=set();edges=[]
        for s in sorted(states):
            for j in range(w+1):
                z=s^mask(l,j);n+=1
                if z&m==b:
                    nxt.add(z);edges.append((s,j,z))
        states=nxt;layers.append(edges);peak=max(peak,len(states))
    # Count actual legal suffixes (arbitrary precision). No oracle or desired output supplied.
    cnt={z:1 for z in states};live=[]
    for edges in reversed(layers):
        arcs=[];p=Counter()
        for s,j,z in edges:
            if cnt.get(z,0):p[s]+=cnt[z];arcs.append((s,j,z))
        live.append(arcs);cnt=p
    print('DAG trials',n,'peak',peak,'arcs',sum(map(len,layers)),'live',sum(map(len,live)),'histories',cnt.get(0,0))
    return live[::-1],cnt.get(0,0)

def merge(c,qs):
    y=0
    for x in qs:y=c.xor(y,x,c.mul(y,x))
    return y

def issue(t,n):
    live,num=graph(t)
    assert num==1<<n
    c=Circuit(n)
    p={0:1};out=[]
    for i,arcs in enumerate(live):
        ns={};jbits=[[] for _ in range(3)]
        for s,j,z in arcs:
            yes=p[s]
            if i<n:
                assert j in (0,1)
                yes=c.mul(yes,c.xor(i+2,1^j))
            ns.setdefault(z,[]).append(yes)
            for k in range(3):
                if j>>k&1:jbits[k].append(yes)
        p={z:merge(c,col) for z,col in ns.items()}
        out.extend(merge(c,col) for col in jbits)
    ok=merge(c,p.values())
    # The third choice in this unpinned one-gate test is the free candidate.
    y=out[6]
    w=c.out('Issue',[a.bits(i,n) for i in range(1<<n)],dict(stops=out,live=[ok],candidate=[y]),
          [f'prove force(r0,0,r{ok},1)',f'prove derive([r2,r3],r{y})',f'refute covers(r2,r{y})',f'refute covers(r3,r{y})'])
    assert w['candidate']==[0,0,0,1] and w['live']==[1]*4
    paths=[[(k>>(3*i))&7 for i in range(len(live))] for k in w['stops']]
    assert [r[0]+2*r[1] for r in paths]==[0,1,2,3]
    print('Native issued fresh tuples of length',len(live),'output',w['candidate'])
    return paths

def literal(t,paths,kernel):
    bad=[]
    for p in paths:
        for j in [2,len(p)//2,len(p)-1]:
            q=p.copy();q[j]=(q[j]+1)%5;bad.append(q)
        q=p.copy();q[0]=7;bad.append(q)
    rows=[sum((a.bits(x,3) for x in row),[]) for row in paths+bad]
    c=Circuit(3*len(t.ops));state=[0]*t.cells
    errors=[]
    for i,(l,w,m,b) in enumerate(t.ops):
        assert w==4
        v=[0,1,3*i+2,3*i+3,3*i+4]
        for op,j,k in kernel['nodes']:v.append(c.gate(op,v[j],v[k]))
        val=[v[j] for j in kernel['roots']]
        errors.append(c.xor(1,val[-1]))
        for k in range(4):state[l+k]=c.xor(state[l+k],val[k])
        while m:
            k=(m&-m).bit_length()-1;m^=1<<k
            errors.append(c.xor(state[k],b>>k&1))
    alarm=merge(c,errors);dirty=merge(c,state)
    result=c.out('Execute',rows,dict(alarm=[alarm],dirty=[dirty],terminal=state),
             [f'prove force(r{alarm},0,r{dirty},0)',f'refute covers(r0,r{alarm})'])
    assert result['alarm']==[0]*len(paths)+[1]*len(bad)
    assert result['terminal'][:4]==[0]*4
    print('Literal tape',len(errors),'tests',len(bad),'substitutions and invalid codes detected')
def main():
    k=learn()
    t=compile4(2,[[0,1]],None)
    paths=issue(t,2)
    literal(t,paths,k)
    a.save('evidence/core.json',a.corelog);a.save('evidence/paths.json',paths)
    a.save('evidence/native.json',a.native)
    a.save('generated/and.tape',t.encode())
    print(len(a.native),'programs',sum(len(x['flips']) for x in a.native.values()),'individual judgment flips')
if __name__=='__main__':main()
