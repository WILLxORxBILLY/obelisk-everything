from seek import *
import itertools
import sympy as sp
C=sp.Matrix([[0,0,-1,-1],[0,0,-1,1],[1,1,0,0],[1,-1,0,0]])
# H maps e1=(0,1) to (1,2), e2 to -e0, e3 to -e1.
H=sp.Matrix.hstack(*[sp.eye(4)[:,j]*s for j,s in [(2,1),(3,1),(0,-1),(1,-1)]])
Z=sp.Matrix.hstack(*[sp.eye(4)[:,j]*s for j,s in [(0,1),(1,-1),(3,1),(2,1)]])
assert (H*Z)+(H*Z)**3==C
I=sp.eye(4)
U=-C*(I+H)/2
assert U**2==-H
mat=dict(h=H,z=Z,u=U)
program=dict(h='XBAXADXAYABYBAYA',z='ADYCXBYCXABXAYBXCYD',u='YBYBAYXDAXABXAYAY')
def move(k,w):
 for a in w:k=k.translate(tbl[a])
 return k
def cut(k):
 x,y=k[0]>>4,k[0]&15
 a,b=x>>2,y>>2
 return (x%4-1,y%4-1,(a,b,a^b).index(2))
def explore(p=program):
 d={bytes([pair(1,0)]):('',I)}; keys=list(d)
 for s in keys:
    w,M=d[s]
    for a,G in mat.items():
        k=move(s,p[a])
        if k in d:assert d[k][1]==G*M
        else: keys.append(k);d[k]=(w+a,G*M)
 return d
def quot(d):
 o={}
 for s,(w,M)in d.items():
    c=cut(s);v=tuple(M[:,0]*2)
    if c in o:assert o[c]==v
    else:o[c]=v
 return o
E=[1<<i for i in range(8)]
banks={'E':E,'U':[14,13,11,7]+E[4:]}
def lin(x,A):
 z=0
 for i,a in enumerate(A):
    if x>>i&1:z^=a
 return z
def B(x,y):
 return (lin(x,[22,41,73,134,97,146,148,104])&y).bit_count()%2
def decode(s,bank):
 a=bank[:]
 def slot(m):return lin(m,[a[0],a[1],bank[1]^bank[2],bank[0]^bank[3]])
 a[2]=slot(s[0]>>4);a[3]=slot(s[0]&15)
 return a
if __name__=='__main__':
 d=explore()
 print(len(d),len(quot(d)),max(len(w)for w,m in d.values()))
 for key,p in sorted(quot(d).items()):print(''.join(map(str,key)),''.join('012xz'[v] for v in p),p[0],p[2]+p[3],(p[0]*p[0]*2+(p[2]+p[3])**2)/8)
 for n,b in banks.items():
    print(n,[[B(b[k],b[j])for j in range(4)]for k in range(4,8)])
 print('U',U)
