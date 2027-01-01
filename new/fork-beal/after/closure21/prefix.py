"""Synthesize a minimum-width exact signed derivative on all Blueprint prefixes."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from itertools import combinations
from search import closure,basis,codes,label,conflict,span,save
from native import run,array,plus
from autonomy import solve,bit,parity
W={j['word']:j['sign']for j in json.loads(Path('transfer/data.json').read_text())['rows']}
P=list(dict.fromkeys(w[:i]for w in W for i in range(10)))
abc='ABCDE'
n=len(P)
V=range(n)
D=[[P.index(h+c)if h+c in P else None for h in P]for c in abc]
T=[W.get(h,-1)for h in P]
def grade(h):
    g=128
    for a in h:
        if a!='E':g^=[36,96,67,99][abc.index(a)]
    return g
G=list(map(grade,P))
raw=[sum((h[k:k+1]==c)<<i for i,h in enumerate(P))for k in range(9)for c in abc]
X=list(basis(raw))
def get(v,cols):
    out=0
    for j,x in enumerate(cols):
        if bit(v,j):out^=x
    return out
def represent(z):
    return solve([(1<<i,bit(z,i))for i in V],raw)[0]
def joins(S):
    return [[-1 if j is None else S[j] for j in d] for d in D]
def probe(F):
    good=[]
    for m in range(512):
        S=label((g,tuple(h[i:i+1]for i in range(9)if bit(m,i)))for h,g in zip(P,G))
        if conflict(S,F):continue
        assert all(not conflict(S,z)for z in joins(S))
        good.append((m,len(set(S))))
    k=min(m.bit_count()for m,_ in good)
    best=[(m,v)for m,v in good if m.bit_count()==k]
    print('probes',len(good),'minimum',k,best)
    return good
def design(C,k,d):
    # Label a basis of the forbidden differences, extending linearly.
    L={0:0}
    steps=[]
    for i in range(len(basis(C))):
        a=max(sorted(C-set(L)),key=lambda x:sum((x^j)in C for j in L))
        bad=[y for x,y in L.items()if x^a in C]
        steps.append((a,bad))
        L.update({x^a:y^(1<<i)for x,y in list(L.items())})
    def dfs(s,A):
        i=len(s)
        if i==len(steps):return s
        banned={A[t]for t in steps[i][1]}
        for c in range(1,1<<k):
            if c not in banned:
                p=dfs(s+[c],A+[z^c for z in A])
                if p:return p
    images=dfs([],[0])
    assert images
    return [solve([(a,bit(v,j))for (a,_),v in zip(steps,images)],[1<<i for i in range(d)])[0] for j in range(k)]
def emit(F,free,S,a,b,outputs):
    out=['# Grade is retained. The 45 source bits mark slot and letter. Absent slots are all zero.',
         'model Prefix { case 231 }']
    def read(k,v):
        out.append('read '+k+' = '+(v if isinstance(v,str)else array(v)))
        return k
    def term(u,names):
        return plus(s for j,s in enumerate(names)if bit(u,j))
    read('grade',G)
    names=[read('x'+str(j),codes([x],n))for j,x in enumerate(raw)]
    g=read('paid','change('+term(a,names)+','+term(b,names)+')')
    fields=['grade']+[read('y'+str(j),term(v,names+[g]))for j,v in enumerate(outputs)]
    rec=array(fields)
    read('goal',F)
    read('linear',free)
    read('sign',[int(t==1)for t in T])
    read('class4',[int(t==F[4])for t in F])
    read('at4',[int(t==free[4])for t in free])
    read('suffix',[W.get(h+'EBDDC',0)for h in P])
    assert all(h+'EBDDC' in W for i,h in enumerate(P) if free[i]==free[4])
    read('legalA',[int(j is not None)for j in D[0]])
    out+=['refute covers(grade,goal)','prove force(grade,128,legalA,"free")',
          'refute covers(linear,goal)','prove force(at4,1,class4,"free")',
          'prove force(at4,1,suffix,"free")','prove force('+rec+',4,suffix,0)',
          'prove force('+rec+',29,suffix,1)','prove covers(goal,'+rec+')','prove covers('+rec+',goal)']
    # Verification columns include refusal as zero, and live successors as class + 1.
    nxt=[read('act'+str(j),[i+1 for i in z])for j,z in enumerate(joins(S))]
    out+=['prove covers('+rec+','+array(['goal','sign']+nxt)+')']
    for i in range(4):
        out.append('refute covers('+array([f for j,f in enumerate(fields)if j!=i+1])+',goal)')
    for j in range(85):
        test=read('event'+str(j),[int(t==j)for t in F])
        out+=['prove force('+rec+','+str(j)+','+test+',1)']
    return '\n'.join(out)+'\n'
def main():
    A,B=[closure([0]*n,r,D) for r in ([0]*n,T)]
    F0,F=A[-1],B[-1]
    assert n==231 and len(X)==29
    assert [len(set(r))for r in A]==[1,16,51,55,57,59,60]
    assert [len(set(r))for r in B]==[3,21,58,68,75,82,85]
    assert not conflict(F,G) and conflict(G,F)==[0,2]
    assert len(set(F[i]for i in V if G[i]==128))==15
    assert max(len(set(F[i]for i in V if G[i]==g))for g in set(G))==15
    ready=probe(F)
    assert len(ready)==17 and all(t==231 for m,t in ready)
    rows=[((1<<i)^(1<<j),0)for i,j in combinations(V,2) if F[i]==F[j]]
    L=[get(z,X)for z in solve(rows,X)[1]]
    free=label(zip(G,codes(L,n)))
    print('free rank',len(L),'classes',len(set(free)),'least',conflict(free,F),P[4],P[38])
    assert free==F0 and conflict(free,F)==[4,38]
    # General one-product test. On one free-name fibre all surviving classes need distinct bits.
    R=[((1<<i)^(1<<j),int(F[i]!=F[j]))for i,j in combinations(V,2)if free[i]==free[j]]
    eq=basis((m<<1)^v for m,v in R)
    trials=[]
    for j,x in enumerate(raw):
        sol=solve([(a>>1,a&1)for a in eq],X+[x&b for b in X])
        if sol:trials.append((j,sol[0]))
    print('single-slot first factors',[i for i,z in trials])
    j,z=trials[0]
    a,b=1<<j,represent(get(z>>len(X),X))
    f=get(z,X)^(raw[j]&get(b,raw))
    M=L+[f]
    N=codes(M,n)
    C={N[i]^N[j]for i,k in enumerate(G)for j in range(i)if G[j]==k and F[j]!=F[i]}
    assert 0 not in C and not conflict(F,N)
    vectors=design(C,4,len(M))
    outputs=[represent(get(u,L)^(get(z,X)if bit(u,len(L))else 0))+(bit(u,len(L))<<45) for u in vectors]
    Y=[get(v,raw+[get(a,raw)&get(b,raw)])for v in outputs]
    S=label(zip(G,codes(Y,n)))
    assert S==F and all(not conflict(S,w) for w in joins(S))
    print('forbidden differences',len(C),'rank',len(basis(C)),'product',a,b,'outputs',outputs)
    val,receipt=run(Path(sys.argv[1]).resolve(),'Prefix',emit(F,free,S,a,b,outputs))
    assert receipt['cost']['checker']==1
    for j,y in enumerate(Y):assert val['y'+str(j)]==list(codes([y],n))
    save('prefix.json',dict(words=P,grade=G,actions=D,legal=A,signed=B,probes=ready,packed=codes(Y,n),
        mask=[a,b],outputs=outputs,linear=[represent(v)for v in L],native=receipt))
if __name__=='__main__':main()
