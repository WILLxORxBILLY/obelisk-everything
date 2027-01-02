"""The menu, block by block.  O=(t3+t4)/2, V=(t3-t4)/2, S=t2/2 in each group (S stands for either spinor).  Multiplicities must be whole numbers,
>= 0 for bosons (O8,V8) and for fermions (S8, counted with the forced minus sign); one graviton: V8 O16 O16 once; no negative-norm vacuum O8 O16 O16."""
from menu import *
from fractions import Fraction as Fr
names=['q=a=b','a=b','q=a','q=b','all differ']; key=[(3,3,3),(3,4,4),(3,3,4),(3,4,3),(3,2,4)]; idx=[seen[k][0] for k in key]
# theta_k in terms of (O,V,S): t3=O+V, t4=O-V, t2=2S
exp={3:{'O':1,'V':1},4:{'O':1,'V':-1},2:{'S':2}}
def table(co):
    M={}
    for t in trip:
        o,s=seen[t]; j=idx.index(o); c=co[j]*s*seen[key[j]][1]
        if not c: continue
        for x,cx in exp[t[0]].items():
            for y,cy in exp[t[1]].items():
                for z,cz in exp[t[2]].items(): M[x,y,z]=M.get((x,y,z),0)+c*cx*cy*cz
    return {k:v for k,v in M.items() if v}
def allowed():
    out={}
    for co in itertools.product((-1,0,1),repeat=5):
        M=table(co); g=M.get(('V','O','O'),0)
        if g<=0: continue
        M={k:Fr(v,g) for k,v in M.items()}
        # S stands for S+C with equal characters: a block with k spinor labels may be split over 2^k choices, so whole numbers are enough
        if any(v.denominator!=1 for v in M.values()) or any((v<0)!=(k[0]=='S') for k,v in M.items()) or M.get(('O','O','O'),0): continue
        M={k:int(v) for k,v in M.items()}; sw={(k[0],k[2],k[1]):v for k,v in M.items()}; f=lambda m:tuple(sorted(m.items())); out.setdefault(min(f(M),f(sw)),(co,Fr(1,g)))
    return out
h={'O8':(1,0),'V8':(8,.5),'S8':(8,.5),'O':(1,0),'V':(16,.5),'S':(128,1.)}
def massless(M):
    b=f=ta=0
    for (x,y,z),m in M.items():
        hL=h[y][1]+h[z][1]; d=h[y][0]*h[z][0]
        if x=='O':
            if hL==.5: ta+=m*d
            continue
        n=abs(m)*8*d if hL==1 else 0
        if (y,z)==('O','O'): n=abs(m)*8*(8+240)
        if x=='V': b+=n
        else: f+=n
    return ta,b,f
if __name__=='__main__':
    print('signs under the turn tau->tau+1: 8 fermions (theta^4/eta^12): swap 3<->4 with a minus, 2 keeps its sign ; 16 fermions (theta^8/eta^24): no minus')
    for mt,(co,g) in allowed().items(): M=dict(mt); print('world',co,' tachyons %d, massless bosons %d, fermions %d, balance %+d'%(massless(M)+(massless(M)[1]-massless(M)[2],)),'\n     ',' '.join('%+d %s8.%s.%s'%(v,*k) for k,v in M.items()))
