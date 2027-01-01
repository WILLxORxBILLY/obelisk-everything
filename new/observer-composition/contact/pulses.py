"""Native gate certificate. Audit paired cancellation of every term on both arms."""
from coherent import *
import sys
sys.path.insert(0,'native')
import emit
from functools import reduce
from collections import defaultdict
opening={'E':('01 13 43 36 62 21 15',[3,2,5,1,6]),'U':('10 42 26 63 30 35',[2,0,5,3,6])}
def execute(bank,mode):
 app=emit.App(bank,255,'pulse')
 ops,idx=opening[bank]
 f=list(app.root)
 ops=[tuple(map(int,pair))for pair in ops.split()]
 for i,j in ops:
    assert B(app.g[f[i][0]],app.g[f[j][0]])
    f[j]=app.step(f[j],f[i])
 R=[f[i]for i in idx]
 assert [app.g[t] for t,_ in R]==[h^z for h in H]
 X=f[7];J=reduce(app.add,R);P=reduce(app.add,R[:4])
 assert app.g[J[0]]==63 and app.g[P[0]]==100
 # These canonical representatives can differ by fixed signs. Each occurs evenly.
 assert app.w[app.mul(J[1],J[1])]==(0,1)
 def make(d):
    if not d:return app.zero,app.un
    i=next(u for u in g.all if add(app.g[t]for k,(t,_)in enumerate(f)if u>>k&1)==d)
    return reduce(app.add,[a for j,a in enumerate(f)if i>>j&1])
 piv=[]
 delta=[87,143,0,0]if mode in ['Tilt','Both']else [0]*4
 for i,v in enumerate(delta):
    a=make(v^B(v,128)*K[i])
    s=app.add(a,P)
    assert B(app.g[s[0]],K[i])==1 and q(app.g[s[0]])==0
    piv.append(s)
 assert B(87,143)
 old=list(R)
 # A genuine grade-preserving replacement using no duplicate slot or free operand.
 def switch(back):
    if not back:
        R[0]=app.step(R[0],R[1])
        R[1]=app.step(R[1],R[0])
        app.close(R[1],old[0])
    else:
        R[1]=app.step(R[1],R[0],True)
        R[0]=app.step(R[0],R[1],True)
        for a,b in zip(R,old):app.close(a,b)
 def via(Y,r,a):
    y=app.step(Y,r)
    return y[0],app.mul(y[1],app.choose(app.cmp(piv[a][0],Y[0]),app.un,app.neg))
 def arm(script,name,detour=False):
    y=X;keys=[];terms=[app.un];calls=[]
    for j,c in enumerate(script):
        a='ABCDE'.index(c)
        if j==0 and detour:
            assert a==0
            switch(False)
        actor=R[1 if j==0 and detour else a]
        k=app.cmp(actor[0],y[0]);keys.append(k)
        assert app.bits[k]==(a!=4)
        if a!=4:
            # Conditional relative fork on an encoded target, not an issue controller.
            y=via(y,actor,a);calls.append(a)
            terms=[app.mul(r,t) for r in (piv[a][1],app.mul(piv[a][1],actor[1])) for t in terms]
        else:
            # Refusal. The comparison was requested. No nontrivial lift is inserted.
            y=app.step(y,actor)
        if j==0 and detour:switch(True)
    chi=app.mul(app.inv(X[1]),y[1])
    assert app.w[chi]==(0,1)
    app.show(name,keys+[app.sign(chi)])
    for a in reversed(calls):y=via(y,R[a],a)
    app.close(y,X)
    assert len(terms)==256
    return terms
 left=arm('ABCDEBCDA','left',mode=='Moved')
 right=arm('ADCBEDCBA' if mode in ['Fixed','Both'] else 'CBADEBADC','right')
 # The emitted pairing is untrusted. Verify each signed cancellation and every grade.
 opposite=mode not in ['Tilt']
 buckets=defaultdict(list)
 for t in left+([app.mul(app.neg,t)for t in right]if not opposite else right):
    grade,sign=app.w[t];buckets[grade,sign].append(t)
 pairs=[];tests=[]
 for grade in sorted(set(x[0]for x in buckets)):
    a,b=buckets[grade,0],buckets[grade,1];assert len(a)==len(b)
    for r,s in zip(a,b):
        ratio=app.mul(r,app.inv(s));assert app.w[ratio]==(0,1)
        tests.append(app.sign(ratio));pairs.append((r,s))
 assert len(pairs)==256
 app.show('cancelled',[app.conj(*tests)])
 for i,j in reversed(ops):f[j]=app.step(f[j],f[i],True)
 for a,b in zip(f,app.root):app.close(a,b)
 app.lines+=['read yes = [1]','prove force(yes,1,cancelled,1)']
 raw='\n'.join(app.lines)+'\n'
 name='pulses/'+bank+mode
 c=emit.execute(name,raw,app.ex)
 c.update(operations=dict(app.count),delta=delta,ratio=-1 if opposite else 1,
          words=len(app.w),pairs=pairs,trace=app.results)
 return c
if __name__=='__main__':
 out={b+mode:execute(b,mode) for b in 'EU'for mode in ['Base','Tilt','Fixed','Both','Moved']}
 print('Native cancellation',len(out),'models, opposite judgments, 256 tested ratios each')
 Path('pulses.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
