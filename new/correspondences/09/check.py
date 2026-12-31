"""Independent finite controls. Phases are exponents modulo 8."""
from itertools import product,permutations
from collections import Counter
from pathlib import Path
import sys,subprocess,json,tempfile,hashlib
G=range(16);N=range(1,16);Q=range(8)
def mul(a,b):
    u,v=a%4,b%4
    neg=u and v and (u,v) not in [(1,2),(2,3),(3,1)]
    return a^b^(4*int(bool(neg)))
M=[[mul(a,b) for b in G] for a in G]
X=lambda a:a&1
Y=lambda a:(a>>1)&1
A=lambda a:a>>3
def bits(n):return n&1,(n>>1)&1,n>>2
def lift(n,g,h,k,l):
    b,u,v=bits(n)
    return 4*((b*X(g)*X(h)*Y(k)^u*X(g)*A(h)*A(k)^v*Y(g)*A(h)*A(k))*A(l))
def wall(n,g,h,k):
    return (lift(n,8,g,h,k)-lift(n,g,8,h,k)+lift(n,g,h,8,k)-lift(n,g,h,k,8))%8
def triple(n):
    return {(a,b,c):wall(n,a,b,c) for a,b,c in product(G,repeat=3)}
def change(f,u):
    return {(a,b,c):(p+u[b,c]-u[M[a][b],c]+u[a,M[b][c]]-u[a,b])%8 for (a,b,c),p in f.items()}
def five(f,a,b,c,d):
    return (f[b,c,d]+f[a,M[b][c],d]+f[a,b,c]-f[M[a][b],c,d]-f[a,b,M[c][d]])%8
def coherent(f):
    return all(five(f,*z)==0 for z in product(N,repeat=4))
Z=((1,1,1,2),(1,1,2,3),(-1,2,2,2),(1,2,3,3))
def graph(p,q):
    h=lambda g:g+8*(p*X(g)^q*Y(g))
    return [(k,h(a),h(b),h(c)) for k,a,b,c in Z]
cycles=[graph(p,q) for p,q in product(range(2),repeat=2)]
def closed(z):
    s=Counter()
    for k,a,b,c in z:
        s[b,c]+=k;s[M[a][b],c]-=k;s[a,M[b][c]]+=k;s[a,b]-=k
    return not any(s.values())
def evalz(f,z):return sum(k*f[a,b,c] for k,a,b,c in z)%8
def receive(f,verify=True):
    if verify and not coherent(f):return None
    x,y,z=(evalz(f,Z) for Z in cycles[:3])
    if f[8,8,8] or (x|y|z)%4:return None
    return x//4+2*((x^y)//4)+4*((x^z)//4)
def act(f,a,b,c,d):
    # log of conjugator on 234 and log of the resulting 34 action potential
    D=f[a,b,c]+f[a,M[b][c],d]
    return D%8,(D+f[b,c,d])%8
def embeddings(f):
    # All matrix-unit ratios via one reference vertex per fibre.
    for a,b,c,d in product(G,repeat=4):
        D,T=act(f,a,b,c,d)
        R,_=act(f,a,0,M[b][c],d)
        assert (D-R-f[a,b,c])%8==0
        _,U=act(f,a,b,0,M[c][d])
        _,V=act(f,0,M[a][b],c,d)
        _,W=act(f,0,M[a][b],0,M[c][d])
        assert (T-U-V+W)%8==0
def constraints():
    assert all(M[M[a][b]][c]==M[a][M[b][c]] for a,b,c in product(G,repeat=3))
    assert all(closed(z) for z in cycles)
    assert len({(a,b,c) for z in cycles[:3] for _,a,b,c in z})==11
    # The three independent pentagonator equations evaluated together.
    L={(a,b,c,d):sum((lift(1<<i,a,b,c,d)//4)<<i for i in range(3)) for a,b,c,d in product(G,repeat=4)}
    for a,b,c,d,e in product(G,repeat=5):
        assert not (L[b,c,d,e]^L[M[a][b],c,d,e]^L[a,M[b][c],d,e]^L[a,b,M[c][d],e]^L[a,b,c,M[d][e]]^L[a,b,c,d])
    print('bulk coherence 3 bases x',16**5,'quadruple wall probes',len(cycles))
    # Exhaustive orbit count under all axis permutations and graph shears.
    families=set()
    for n in range(8):
        f=triple(n)
        assert coherent(f) and receive(f,False)==n
        word=tuple(evalz(f,z)//4 for z in cycles)
        assert sum(word)%2==0
        for axis in (1,2,3):
            subgroup=[(j+8*a,idx) for idx,j in enumerate([0,axis,4,axis+4]) for a in (0,1)]
            g=dict(subgroup)
            b,u,v=bits(n)
            B=lambda h,k:4*b*(g[h]//2)*X(k)*Y(axis)*X(axis)+2*(u*X(axis)+v*Y(axis))*g[h]*A(k)
            for h,k,l in product(g,repeat=3):
                assert (B(k,l)-B(M[h][k],l)+B(h,M[k][l])-B(h,k)-f[h,k,l])%8==0
        orbit=set()
        for perm in permutations([1,2,3]):
            for p,q in product(range(2),repeat=2):
                def phi(g):return ((0,)+perm)[g%4]|(8*(A(g)^p*X(g)^q*Y(g)))
                # Representatives ignore the central quaternion sign.
                orbit.add(tuple(evalz({(a,b,c):f[phi(a),phi(b),phi(c)] for _,a,b,c in z},z)//4 for z in cycles))
        assert len(orbit)==(6 if sum(word)==2 else 1)
        assert all(sum(w)==sum(word) for w in orbit)
        families.update(orbit)
        for seed in (1,2,3):
            U={(a,b):((a*61+b*79+a*b*seed)^((a+b)**2))%8 if a*b else 0 for a,b in product(G,repeat=2)}
            h=change(f,U)
            assert receive(h)==n
            if seed==1:embeddings(h)
        print('bulk',bits(n),'four graph signs',''.join(map(str,word)))
    assert Counter(map(sum,families))=={0:1,2:6,4:1}
    # Normalize general pair choices, including asymmetric unit rows and columns.
    for seed in range(8):
        U={(a,b):(a*a*b+5*a*b*b+3+seed*(a+b))%8 for a,b in product(G,repeat=2)}
        for a in G:U[0,a]=(U[a,0]+4*((seed&1)*X(a)^(seed>>1&1)*Y(a)^(seed>>2)*A(a)))%8
        V={(a,b):(U[a,b]+U[0,0]-U[a,0]-U[0,b])%8 for a,b in U}
        assert all(V[a,0]==V[0,a]==0 for a in G)
        for (a,b,c),x in change(triple(0),V).items():
            i,j=M[a][b],M[b][c]
            p=M[i][c]
            assert x==(U[b,c]-U[a,b]-U[i,c]+U[0,i]-U[j,0]+U[a,j]+U[p,0]-U[0,p])%8
    print('eight unit-row gauges, eight orbit sizes verified')
    print('weights',sorted(Counter(map(sum,families)).items()))
    f={(a,b,c):4*A(a)*A(b)*A(c) for a,b,c in product(G,repeat=3)}
    assert coherent(f) and receive(f,False)==None
    assert [evalz(f,z) for z in cycles]==[0]*4
    f=triple(0)
    for a,b,c in product(N,repeat=3):
        f[a,b,c]=4
        d=1 if c!=1 else 2
        assert five(f,a,b,c,d)==4
        f[a,b,c]=0
    f[1,1,2]=4
    assert five(f,1,1,2,2)==4 and receive(f)==None
    print('rejected coherent a^3 outside image, tested 3375 single-entry mutations')
    print('marked three independent reads, coherent four, unrestricted characters',15**3-15**2+15)
def make(n,kind):
    # Native reads one-bit sign instances in a noncanonical splitting gauge.
    f=triple(n)
    U={(a,b):4*((a*b+n*a+b*b)%7%2) if a*b else 0 for a,b in product(G,repeat=2)}
    f=change(f,U)
    if kind=='outside':
        for a,b,c in f:f[a,b,c]^=4*A(a)*A(b)*A(c)
    if kind=='damage':f[1,1,2]^=4
    taps=list(dict.fromkeys([(a,b,c) for Z in cycles for _,a,b,c in Z]+[(8,8,8)]))
    pins=['ref']+['p'+str(i) for i in range(len(taps))]
    m=len(pins);tab=[[0]*m for _ in pins]
    lines=[]
    for i,x in enumerate(taps,1):
        tab[i][0]=tab[0][i]=f[x]//4
        lines.append(f's{i} = compare([ref],[p{i-1}])')
    def add(a,b):
        k='s'+str(1+len(lines));lines.append(k+' = other('+a+','+b+')');return k
    def fold(V):
        a,*more=V
        for b in more:a=add(a,b)
        return a
    at=lambda x:'s'+str(taps.index(x)+1)
    g=[fold([at((a,b,c)) for _,a,b,c in z]) for z in cycles]
    out=g+[g[0],add(g[0],g[1]),add(g[0],g[2]),at((8,8,8)),fold(g)]
    return '\n'.join(['model Wall { port ['+','.join(pins)+'] compare = '+str(tab)+' }']+lines+['read observed = ['+','.join(out)+']'])+'\n'
def native():
    d=hashlib.sha256()
    for n,kind in [(n,'ok') for n in range(8)]+[(0,'outside'),(1,'damage')]:
        s=make(n,kind);d.update(s.encode())
        if n==1 and kind=='ok':
            if '--write' in sys.argv:Path('Cone.obl').write_text(s)
            assert Path('Cone.obl').read_text()==s
        if len(sys.argv)==1:continue
        with tempfile.TemporaryDirectory() as t:
            p=Path(t)/'Wall.obl';p.write_text(s)
            v=json.loads(subprocess.check_output([sys.argv[1],'run',p],text=True))['payload']
            z=list(map(int,v['result']['values']['observed']))
            assert v['input']['source_sha256']==hashlib.sha256(s.encode()).hexdigest()
            assert z[7:]==[int(kind=='outside'),int(kind=='damage')]
            if kind=='ok':assert tuple(z[4:7])==bits(n)
            print('native',kind,n,''.join(map(str,z)))
    print('10 native source digest',d.hexdigest())
if __name__=='__main__':
    if len(sys.argv)==1:constraints()
    native()
