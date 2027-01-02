"""Exact fixed-grid centers with a certified error envelope. See DESIGN.md."""
import json
from fractions import Fraction as F
from pathlib import Path
def get(z):return [F(int(z[q+'_numerator']),10**z['denominator_power']) for q in ('lo','hi')]
box=next(x for x in json.load(open('source/bm7.json'))['cases']if x['name']=='stationary_design')
a,b,r,h=([*get(box[q+'_interval'])]for q in 'abrh')
assert get(box['feasibility_slacks']['strict_readout_slack_lower_bound'])[0]>F(7,100)
S=10**19
def grid(f):return int(f*S)
A,B,R,H=map(lambda z:grid(z[0]),[a,b,r,h])
for z,v in zip([a,b,r,h],[A,B,R,H]):assert F(v,S)<=z[0]<=z[1]<F(v+1,S)
assert F(76,100)<a[0]<a[1]<F(761,1000) and F(759,1000)<b[0]<b[1]<F(76,100)
lo,hi=F(207,1000),F(209,1000)
def poly(x,j):return (1+a[j])*x*x-2*b[1-j]*x+1-a[1-j]
assert poly(lo,0)>0 and poly(hi,1)<0
for u in (lo,hi):
 for x in a:
    assert F(53,100)<(1+x)*(1+u)/4<F(54,100)
    assert F(34,100)<(1-x)*(1+u)/(4*u)<F(36,100)
def mul(x,y,d=S):
    i,j,k,l=x;w,t,u,v=y
    return [(i*w+j*u)//d,(i*t+j*v)//d,(k*w+l*u)//d,(k*t+l*v)//d]
def norm(x):return max(abs(x[0])+abs(x[1]),abs(x[2])+abs(x[3]))
C=[S+R,H,-R,S+R]
det=(S+R)**2+H*R
gates=[[A,0,0,-A],[0,B,B,0]]
model=[mul([S*(S+R),-S*H,S*R,S*(S+R)],q,det)for q in [[A-R,-R,-R,R-A],[-R,B-R,B-R,R]]]
assert norm(C)<105*S//100 and max(map(norm,model))<759*S//100
# A maximum is indexed by word, row and column. Ties allowed.
def levels(n):
    out=[]
    cur=[('',[S,0,0,S],C)]
    for i in range(n+1):
        mx=[]
        for shift in (0,1):
            winners=sorted(((abs(t[j]*1000-o[j]*(1000+(j%2)*shift)),w,j)for w,t,o in cur for j in range(4)),reverse=True)
            mx.append(winners[0])
            if i==4 and not shift:assert winners[0][0]-winners[1][0]>10**15
        out.append(mx)
        if i<n:cur=[(w+g,mul(t,x),mul(o,y))for w,t,o in cur for g,x,y in zip('AB',gates,model)]
    return out
z=levels(13)
def M(u):return F(u[0],4000*S)
eps=F(1,10**14)
assert z[4][0][1:]==('ABAB',3) and F('0.0129003633303')<M(z[4][0])-eps<M(z[4][0])+eps<F('0.0129003633305')
assert M(z[2][0])-eps>F('.01016')
assert max(M(u[1]) for u in z)+eps<F('.012885')
assert max(M(u[0])for j,u in enumerate(z) if j!=4)+eps<F('.01284')
tail=(F(761,1000)**14+F(105,100)*F(76,100)**14*F(1001,1000))/4
assert tail<F('.01284')
# Every nonzero Fourier transfer must fail at one of the two first modes.
for k in range(3,250):
 for j in range(1,k):
    assert not ({k-1,(j+1)%k}&{1,(j-1)%k})
obj=dict(scale=str(S),point=list(map(str,[A,B,R,H])),transitions=[list(map(str,x))for x in model],levels=[[[str(n),w,j]for n,w,j in q]for q in z],tail=str(tail))
Path('data/design.json').write_text(json.dumps(obj,indent=1)+'\n')
print('16383 words, ABAB at Z,Z. Strict all-word improvement. Fourier exclusions for k=3..249.')
