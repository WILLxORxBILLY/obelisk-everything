# fewest acts from the full start. every act (any actors) adds one thing of some non-nothing meaning, so a trace = counts x_s >= 0.
import itertools, time
import numpy as np
from base import *
N,b=tab(1); want={}
for t in range(0,10):
    for x in itertools.product(range(t+1),repeat=3):
        if sum(x)==t: want.setdefault(yes([1]+[1+i for i in x],b),(t,x))
print('one pair: fewest acts, note cost 2 per yes'); 
for Y,(t,x) in sorted(want.items(),key=lambda k:(len(k[0]),sorted(k[0]))): print('  yes at',''.join('0abc'[y] for y in sorted(Y)) or '-','needs',t,'(note:',2*len(Y),') counts',x)
N,b=tab(2); ch=np.array([[1-2*b[s][y] for y in range(16)] for s in range(16)],dtype=np.int16)
rd=lambda i,y:b[1<<i][y]
qs={'a':lambda a,b,c,d:a,'a&b':lambda a,b,c,d:a&b,'a&c':lambda a,b,c,d:a&c,'a&b&c':lambda a,b,c,d:a&b&c,'a&b&c&d':lambda a,b,c,d:a&b&c&d,'a or c':lambda a,b,c,d:a|c,'a^(b&(c^(a&d)))':lambda a,b,c,d:a^(b&(c^(a&d)))}
mask={k:sum(1<<y for y in range(16) if f(*(rd(i,y) for i in range(4)))) for k,f in qs.items()}
pw=(1<<np.arange(16)).astype(np.int64); found={}; seen=set(); t0=time.time()
layer=np.zeros((1,16),dtype=np.int16); last=np.array([1])
for t in range(0,9):
    m=((layer<0)*pw).sum(1); u=np.unique(m); new=set(u.tolist())-seen; seen|=new
    for k,v in mask.items():
        if v in new: found[k]=t
    print('two pairs, up to',t,'acts:',len(seen),'of 32768 yes-sets', round(time.time()-t0,1),'s',flush=True)
    if t==8: break
    L=[];A=[]
    for s in range(1,16):
        k=last<=s; L.append(layer[k]+ch[s]); A.append(np.full(k.sum(),s))
    layer=np.concatenate(L); last=np.concatenate(A)
for k in qs: print('  ',k,'fewest acts',found.get(k,'>8'),'| note:',8*bin(mask[k]).count('1'))
