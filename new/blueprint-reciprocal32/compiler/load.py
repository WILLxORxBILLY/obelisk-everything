"""Generate the 64-bit reply and the 13-bit inverse-labelled packet from the raw relation."""
import os,sys,json
from span import *
here=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(here.parent/'blueprint-derive/compiler'))
os.environ.setdefault('DEST',str(here))
import tools25 as a
from circuits import Net
def project(base,n):return [sum((c>>i&1)<<j for j,c in enumerate(base)) for i in range(n)]
def netstats(net):
    m=sum(g[0]=='change' for g in net.nodes)
    return [m,len(net.nodes)-m]
def lin(net,terms):
    seen=set()
    for x in terms:seen.symmetric_difference_update({x})
    r=0
    for x in sorted(seen):r=net.gate('other',x,r)
    return r
def mux(n,z,x,y):return lin(n,[x,n.gate('change',z,lin(n,[x,y]))])
def linear(net,inputs,mask):
    return lin(net,[lin(net,[inputs[j+i] for j in selected(mask>>i&15)]) for i in range(0,len(inputs),4)])
def evalnet(n,net,ins,tgt):
    v=[0,(1<<len(ins))-1]+cols(ins,n)
    for op,i,j in net.nodes:v.append(v[i]^v[j] if op=='other' else v[i]&v[j])
    return [v[i] for i in tgt]
def material(name,n,net,targets):
    a.save('generated/'+name+'.json',dict(n=n,gates=net.nodes,outputs=targets))
    print(name,'change, other',netstats(net),'outputs',len(targets))
def basis_keys(net,keys,variables):
    def rec(I,J,u):
        if not J:return {I[0]:u}
        i,*J=J
        A=[x for x in I if x>>i&1];B=[x for x in I if not x>>i&1]
        x=net.gate('change',u,variables[i])
        return (rec(A,J,x) if A else {})|(rec(B,J,lin(net,[u,x])) if B else {})
    return rec(keys,list(range(len(variables)-1,-1,-1)),1)
def full(Y,live,R):
    U,P,idles=matrix(Y,list(range(1024)))
    V=Space(P+U);assert len(V)==64
    active=[s for s in range(1024) if any((v>>s)&1 for v in U)]
    assert live==active
    net=Net(13);cmd=[2,3,4];key=list(range(5,15))
    # Two independent 5-bit indicator trees, pair only active addresses.
    lo=basis_keys(net,range(32),key[:5]);hi=basis_keys(net,range(32),key[5:])
    rows={s:net.gate('change',lo[s%32],hi[s//32]) for s in active}
    def feature(z):
        assert all(not (z>>s&1) for s in set(range(1024))-set(rows))
        return linear(net,[rows[i] for i in active],sum(((z>>s)&1)<<i for i,s in enumerate(active)))
    base=[1]+key+[feature(v) for v in V.accepted[11:]]
    print('Full-domain key loader',netstats(net))
    ans=[]
    for j in range(64):
        options=[linear(net,base,V.coef(U[64*q+j])) for q in range(8)]
        for v in cmd:options=[mux(net,v,x,y) for x,y in zip(options[::2],options[1::2])]
        ans.append(lin(net,[options[0],key[j-48] if 48<=j<58 else 0]))
    pop,=[q for q in range(8) if any(y>>63 for y in Y[q::8])]
    inv=[]
    for j in range(3):
        onpop=lin(net,[ans[58+h] for h in range(5) if h>>j&1])
        inv.append(mux(net,ans[47],cmd[j],mux(net,ans[63],pop>>j&1,onpop)))
    pins=ans+inv+ans[48:58]
    assert evalnet(13,net,list(range(8192)),pins)==cols(Y,64)+cols(R,13)
    material('Controller',13,net,pins)
    return net,pins
def onecycle(Y,live,ids,R):
    from contour import contour
    o,_=contour(ids,R);p={q:j%8 for j,q in enumerate(o)}
    slopes=[p[k*8] for k in live]
    for x in ids:assert p[x]==(slopes[live.index(x//8)]+x%8)%8
    i,j=next((i,j) for i,j in combinations(range(len(live)),2) if slopes[i]==slopes[j])
    V=Space([(1<<231)-1]+cols(live,10))
    net=Net(13);nodes=[1]+list(range(5,15))
    for k,x in enumerate(V.accepted):
        for h,z in enumerate(V.accepted[1:11]):
            if V.take(x&z):nodes.append(net.gate('change',nodes[k],5+h))
    assert len(V)==231 and netstats(net)[0]==220
    ind=[linear(net,nodes,V.coef(1<<q)) for q in range(231)]
    out=[];outputs={}
    for b in [j]+[t for t in range(231) if t not in (i,j)]:
        d=[lin(net,[ind[i],ind[b]])]
        for m in range(1,8):
            lo=m&-m;h=lo.bit_length()-1
            corr=0
            if b!=j:
                vals=[(((r+slopes[i]-slopes[b])%8)^r)>>h&1 for r in range(8)]
                for u in (1,2,4):
                    for v in range(8):
                        if u&v:vals[v]^=vals[v^u]
                corr=lin(net,[outputs[j][t] for t,v in enumerate(vals) if v])
            d.append(net.gate('change',d[m-lo],lin(net,[2+h,corr])))
        outputs[b]=d;out+=d
    w=evalnet(13,net,ids,out)
    assert len(Space(w))==1840 and netstats(net)[0]==1830
    masks=[sum(1<<k for k,x in enumerate(ids) if p[x]==h) for h in range(8)]
    assert all(not parity(mask&v) for mask in masks for v in w)
    W=Space(w)
    for sensor in [col([Y[q] for q in ids],47)]+[1<<i|1<<j for mask in masks for i,j in [list(selected(mask))[:2]]]:
        assert add(w[h] for h in selected(W.coef(sensor)))==sensor
    material('AllFuture',13,net,out)
def load47(Y,L):
    U,P,idles=matrix(Y,L)
    idle=U[idles[0]*64:idles[0]*64+64]
    V=Space(P+idle);S=Space(P+U)
    extra=[j for j,v in enumerate(U) if V.reduce(v)[0]]
    assert len(S)-len(Space(P))==47 and len(V)==57
    print('Independent selection gap',list(map(lambda i:divmod(i,64),extra)))
    A=project(P+idle,len(L));Z=project(U,len(L));seen={}
    for i,j in combinations(range(len(L)),2):
        x=A[i]^A[j];y=Z[i]^Z[j]
        if x in seen and seen[x][0]!=y:
            h,k=seen[x][1:];J=sorted((h,k,i,j));break
        seen[x]=(y,i,j)
    assert len(set(J))==4
    K=[L[j] for j in J];target=[Z[j]>>extra[0]&1 for j in J]
    print('First pair collision',K)
    assert sum(target)%2
    q=a.core('distinguish',records=[0]*4,targets=target,probes=[a.bits(c,4) for c in cols(K,10)])
    h=q['repair'];assert h['minimum']==2
    T=[sum(((k>>p)&1)<<i for i,p in enumerate(h['probes'])) for k in K]
    assert sorted(T)==[0,1,2,3]
    X=[K[T.index(i)] for i in range(4)]
    truth=[target[T.index(i)] for i in range(4)]
    print('Core repair',h['probes'],X,truth)
    net=Net(10)
    V=Space(P);nodes=[1]+list(range(2,12))
    for k,x in enumerate(V.accepted):
        for h,z in enumerate(P[1:]):
            if V.take(x&z):nodes.append(net.gate('change',nodes[k],2+h))
    out=[linear(net,nodes,V.coef(x)) for x in S.accepted[11:]]
    assert netstats(net)[0]==220
    assert evalnet(10,net,L,out)==S.accepted[11:]
    coeff=[S.coef(v) for v in U]
    assert all(add(S.accepted[i] for i in selected(c))==v for c,v in zip(coeff,U))
    a.save('generated/decoder.json',coeff)
    material('Live47',10,net,out)
    return X,truth,extra[0]
def closure(Y,L):
    rows=[[Y[k*8+j] for j in range(8)] for k in L]
    act=[[L.index(row[t]>>48&1023) for row in rows] for t in range(8)]
    obs=[sum((y>>47&1)<<t for t,y in enumerate(row)) for row in rows]
    seq=a.lifted(obs,act)
    m=a.core('keys',records=obs,targets=L,actions=act)['memory']
    assert m['ids']==seq[-1] and m['states']==len(L)
    vals=m['ids']
    for j,s in enumerate(m['actions']):
        y=a.runprog('context'+str(j),s,vals)
        assert y==[vals[i] for i in act[j]]
    print('Success closure',[len(set(x)) for x in seq],'Core replay',8*len(L))
def main():
    Y,L,ids,R=data((here/'raw.bin').read_bytes())
    assert axis(Y)==(8,48,[6,7])
    closure(Y,L)
    X,truth,c=load47(Y,L)
    a.save('generated/test.json',dict(keys=X,truth=truth,column=c))
    full(Y,L,R);onecycle(Y,L,ids,R)
    a.save('evidence/core.json',a.corelog)
if __name__=='__main__':main()
