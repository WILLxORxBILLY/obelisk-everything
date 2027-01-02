"""Three entropies on the nine spaces.  A word is sent, each of 24 bits is flipped with chance p.  How mixed is the output?"""
import numpy as np, json
from codes24 import span,wt
D=json.load(open('codes.json')); order=list(D); lo=np.arange(4096); ps=[.001,.01,.03,.05,.08,.11,.15,.2,.25,.3,.4,.45,.49]
R={}; w_all=(np.add.outer(wt(np.arange(4096)),wt(np.arange(4096)))).ravel().astype(np.int64)
for a in order:
    B=D[a]['B']; H=[sum(((bin(b&(1<<i)).count('1'))<<j) for j,b in enumerate(B)) for i in range(24)]   # the space is its own check
    s1=np.zeros(4096,np.int64); s2=np.zeros(4096,np.int64)
    for i in range(12): s1^=np.where(lo>>i&1,H[i],0); s2^=np.where(lo>>i&1,H[12+i],0)
    syn=np.bitwise_xor.outer(s2,s1).ravel(); T=np.bincount(syn*25+w_all,minlength=4096*25).reshape(4096,25); W=np.bincount(wt(span(B)),minlength=25)
    out=[]
    for p in ps:
        k=np.arange(25); Q=T@(p**k*(1-p)**(24-k)); assert abs(Q.sum()-1)<1e-9     # chance of each coset; each has 4096 equal words
        r=2*p*(1-p); c1=(Q**2).sum()/4096; c2=(W@(r**k*(1-r)**(24-k)))/4096; assert abs(c1/c2-1)<1e-9
        e=Q*4096-1; sh=(((1+e)*np.log1p(e)-e).sum()/4096)/np.log(2); co=np.log1p((e**2).sum()/4096)/np.log(2); mi=np.log1p(e.max())/np.log(2); g=np.expm1(.5*np.log1p(e)); ha=-2*np.log1p((g-e/2).sum()/4096)/np.log(2)
        out.append((sh,co,mi,ha))   # missing bits: 24 minus the entropy, written so that nothing cancels
    R[a]=(np.array(out),W)
print('collision read two ways agrees: sum of squares of the output = the count of words at r = 2p(1-p) = delta/2')
for q,nm in ((0,'Shannon'),(1,'collision (order two)'),(2,'min-entropy'),(3,'order one half')):
    print(nm,'most mixed at each p:',[order[int(np.argmin([R[a][0][i,q] for a in order]))] for i in range(len(ps))])
i=ps.index(.05); print('p=0.05, bits:'); [print('   %-18s Shannon %.4f  collision %.4f  min %.4f'%((a,)+tuple(24-R[a][0][i][:3]))) for a in order]
for q,nm in ((0,'Shannon'),(1,'collision'),(2,'min-entropy'),(3,'order one half')):
    print('missing bits, best other space over golay, minus 1:',nm,['%.0e'%(min(R[a][0][i,q] for a in order if a!='golay')/R['golay'][0][i,q]-1) for i in range(len(ps))])
mono=[all(np.diff([R[a][0][i,1] for a in order if a!='d16 e8'])<0) for i in range(len(ps))]; print('collision entropy falls strictly as short words increase, at every p:',all(mono))
print('largest count (free energy) at every y in (0,1):',{order[int(np.argmax([R[a][1]@(y**np.arange(25)) for a in order]))] for y in np.linspace(.02,.98,49)})
print('most copies:',max(order,key=lambda a:D[a]['copies']))
P=np.array([D[a]['copies'] for a in order],float);P/=P.sum(); print('choice made by copies alone: %.3f bits of the %.3f possible'%(-(P*np.log2(P)).sum(),np.log2(9)))
