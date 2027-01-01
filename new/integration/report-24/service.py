"""Symbolic signs, both protocols. Low bit is an offset; higher bits denote original signs."""
from gate import *
pairs=[(6,33),(9,18),(105,106),(151,255)]
@lru_cache(None)
def C(x,y):return sum(B(x,a)*B(y,b)for a,b in pairs)%2
def q(x):return C(x,x)
def mul(v,w):return (v[0]^w[0],v[1]^w[1]^C(v[0],w[0]))
def inv(v):return (v[0],v[1]^q(v[0]))
def neg(v):return (v[0],v[1]^1)
def grades(V):return [x for x,s in V]
ops=[[(8,5),(0,1),(5,1),(1,2),(2,6)],[(8,5),(5,3),(3,6),(0,1),(5,1)]]
def play(tag,z,h,witness,tau,mode):
 raw=begin(dict(tag='EU'[tag],h=67))[:8]
 V=[(x,2<<i)for i,x in enumerate(raw)]
 init=V.copy();frames=[]
 def record(label):
    assert rank(grades(V))==8
    frames.append([label,grades(V),[s&1 for x,s in V]])
 def shear(i,j,back=False,silent=False):
    a=V[i]
    if silent:a=mul(a,(z,0))
    assert B(a[0],V[j][0])==1-int(silent)
    V[j]=mul(V[j],inv(a)if back else a)
    record(('inverse 'if back else '')+('silent 'if silent else '')+str(i)+' → '+str(j))
 record('start')
 assert B(V[0][0],V[1][0])
 V.append(mul(V[0],V[1]));record('birth 8')
 assert V[8][0]==3
 shear(6,8,silent=True)
 for i,j in ops[tag]:shear(i,j)
 assert grades(V)==roster(O[tag],z)
 bank=V.copy()
 slots=[grades(V).index(a^z)for a in H]
 X=V[7];A=V[slots[0]];ok=B(X[0],A[0])
 receipt=None
 if ok:
    if witness:
        V.append(mul(X,A));record('birth 9')
    else:sample=X[1]
    def hit(c):
        a=V[slots[ord(c)-65]]
        assert B(a[0],V[7][0])
        V[7]=mul(V[7],a);record(c)
    for k,c in enumerate(h['w']):
        if k==4:
            assert not B(V[slots[4]][0],V[7][0]);record('E refused')
        hit(c)
        assert V[7][0]==h['g'][k+1]^((1-k%2)*z)
    assert V[7][1]^X[1]==h['p']
    if tau:
        V[7]=neg(V[7]);frames[-1][2][7]^=1
    if witness:
        out=mul(inv(V[9]),mul(V[7],A))
        assert out[0]==0
        receipt=out[1]
    else:receipt=sample^V[7][1]
    assert receipt==h['p']^tau
    correction=''
    if receipt:
        if mode=='local':
            V[7]=neg(V[7]);record('central change');correction='Z'
        else:
            correction=('AA'if q(z)else'ABCABC')if mode=='calibrated'else'ABCDDABC'
            for c in correction:hit(c)
    assert V[7]==X
    if witness:
        assert V[-1]==mul(V[7],A)
        V.pop();record('close 9')
    assert V==bank
 else:
    assert not B(X[0],V[slots[numbers(h['w'])[0]]][0])
    record('birth refused'if witness else'first refused')
 for i,j in reversed(ops[tag]):shear(i,j,True)
 shear(6,8,True,True)
 assert V[8]==mul(V[0],V[1])
 V.pop();record('close 8')
 assert V==init and len(frames)-1==(23+2*witness+len(correction)if ok else 15)
 return frames,receipt
def short():
 # All legal H-hit words up to length eight, stable orientations, both squares.
 counters=Counter();witness={}
 def visit(g,counts,w):
    if g==128 and w and all(not c%2 for c in counts):
        t=(inversion(w),inversion(w)^(len(w)//2%2))
        counters[(len(w),*t)]+=1
        witness.setdefault((len(w),*t),w)
    if len(w)<8:
        for i,a in enumerate(H):
            if B(a,g):
                c=counts.copy();c[i]+=1
                visit(g^a,c,w+'ABCDE'[i])
 visit(128,[0]*5,'')
 for i,k in enumerate([6,2,8]):
    assert min(m for m,u,v in counters if [u,v,u*v][i])==k
 return [[*k,counters[k],v]for k,v in sorted(witness.items())]
def run():
 assert all(q(a)==0 for a in H)
 assert all(B(x,y)==C(x,y)^C(y,x)for x,y in it.product(range(256),repeat=2))
 out=Counter()
 for tag,z,h,wit,tau,mode in it.product(range(2),Z,W,[0,1],[0,1],['local','calibrated','uniform']):
    if B(z,128)and(tau or mode!='local'):continue
    v,a=play(tag,z,h,wit,tau,mode)
    out['early'if a==None else mode]+=1
 assert out=={'early':1408,'local':2816,'calibrated':2816,'uniform':2816}
 print('both paths, independent symbolic signs',out)
 ref=[]
 for z in Z:
    masks=[]
    for y,R in enumerate(O):
        r=roster(R,z)
        masks.append([B(36^z,r[0]),B(36^z,16),B(96^z,r[3]),B(99^z,r[2])])
        u,t,b,c=masks[-1]
        assert (not B(z,128) and t and not(b if u else c))==(z==0)
        if z in Z0:
            assert (rank(r[:7]+r[8:])==8)==bool(B(8,z))
            assert (z==231)==bool(u and not t and b and c)
    ref.append(dict(z=z,early=B(z,128),square=q(z),mask=masks))
 print('correction census',short())
 save('service',dict(paths=ops,installed=O,worlds=ref,histories=W,crossings=short(),runs=out))
if __name__=='__main__':run()
