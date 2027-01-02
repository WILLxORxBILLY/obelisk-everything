"""Six heavy coordinates. Code and matching controls, normalized subgraph census."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from mixing import *
from collections import Counter
def main():
    w=json.loads(Path('fraction/witness.json').read_text())
    U,F=w['labels'],w['F']
    phi=[lin(w['basis'],x)for x in range(64)]
    def pf(v):
        x=phi.index(v)
        return dot(x,int(format(x,'06b')[::-1],2)&7)
    def get(h):
        if h==0:return (0,0,0)
        A=[i for i in range(1024)if lin(U,i)==h]
        return next((m for m in combinations(A,3)if sum(m)==reduce(int.__or__,m)),None)
    S={h:get(h)for h in range(64)}
    assert all(bool(S[h])==(not pf(h))for h in range(64))
    assert lin(U,638)==0 and rank(U[j]for j in bits(638))==6
    marked=1
    for k in range(4):
        V=U+[64<<i for i in range(k)]
        V[marked]^=sum(V[10:])
        for h in range(64<<k):
            a=next(p for p in range(1024)if p&638==p and lin(U,p)==h%64)
            m=[v|((h//64^((1<<k)-1)*(v>>marked&1))<<10)for v in [a,a^638]]
            assert not m[0]&m[1]and all(lin(V,p)==h for p in m)
    for g in [4,5]:
        remove=[2,4][:6-g]
        def project(x):return x&(63^(6-g==2)*2^1)
        def term(x):return pf(x)^pf(x^1)
        assert all(term(U[j])==0 for j in remove)
        H={project(h)for h in range(64)if term(h)}
        assert len(H)==1<<(g-1)and rank(H)==g
        for h in H:
            y=next(v for v in range(64)if project(v)==h and S[v])
            assert all(project(lin(U,p&~pack(remove)))==h for p in S[y])
    # Pair the incidence coordinates 12,34,5-terminal, with the last coordinate adjusted.
    def lift(y,z=0):
        vals=[(y>>i)&1 for i in range(6)]
        if z:vals[5]^=vals[4]
        return phi[pack(p for p,b in zip([0,5,1,4,2,3],vals)if b)]
    assert all(len({lift(y,z)for y in range(64)})==64 for z in [0,1])
    E=list(combinations(range(6),2))
    e=[0,1,2,4,8,16]
    ok=[(i,j)for i,j in E if S[lift(32^e[i]^e[j],1)]]
    assert S[lift(32,1)] and len(ok)==13 and sorted(set(E)-set(ok))==[(1,2),(3,4)]
    e7=e+[32]
    full=[(1,2),(3,4),(5,6)]
    assert all(bool(S[lift(e7[i]^e7[j])])==((i,j)not in full)for i,j in combinations(range(7),2))
    G=[32^e[i]^e[j]for i,j in E]
    # Categorical fragments of the control graph. Literal 15-bit edge mask and loop bit 15.
    table=['mask,rank,heavy,missing_pair,stage,diagonal']
    count=Counter();small=[]
    disjoint=[(a,b) for a,b in combinations(range(15),2) if len(set(E[a]+E[b]))==4]
    for mask in range(65536):
        H=[(G+[32])[i]for i in bits(mask)]
        g=rank(H);k=len(H)
        match=next((pair for pair in disjoint if all(not mask>>j&1 for j in pair)),None)
        bad=g==6 and mask>=32768 and match is None
        stage=[0,2,3,3,4,4,4][g]
        diag=stage+int(bad)
        table.append(f'{mask},{g},{k},'+('' if match is None else '/'.join(map(str,match)))+f',{stage},{diag}')
        count[k,stage,diag]+=1
        if bad:small.append((k,mask))
    counts=[[k,sum(n for (l,x,y),n in count.items()if l==k and x==y),sum(n for (l,x,y),n in count.items()if l==k and x!=y)]for k in range(17)]
    k,mask=min(small)
    sub=[i for i in bits(mask)if i!=15]
    path=lib.route([E[j]for j in sub for _ in range(3)],3)
    C=lib.columns(path)
    assert rank(C)==6 and len(set(C))==k==12
    # The original solver's slot assignments restrict to this source.
    claim=census(G+[32],[3*(mask>>j&1)for j in range(16)])
    assert all(((v>>1)&31)|((v>>7)<<5)==h for v,h in zip(C,[h for j in bits(mask)for h in [(G+[32])[j]]*3],strict=True))
    save('threshold.json',dict(counts=counts,strict=len(small),mask=mask,path=path,bill=claim))
    s='\n'.join(table)+'\n'
    if '--write'in sys.argv:Path('subgraphs.csv').write_text(s)
    assert Path('subgraphs.csv').read_text()==s
    print('PASS every projected target in dimensions 4,5, both hyperbolic controls, pair complements up to rank 9')
    print('subgraphs (including formal empty subset)',len(table)-1,'strict',len(small),'by heavy size',[(k,b)for k,_,b in counts if b])
    print('first minimum',mask,k,len(C),len(path),'bits','L',claim['L'])
if __name__=='__main__':main()
