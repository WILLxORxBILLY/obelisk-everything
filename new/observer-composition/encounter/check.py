"""Exhaust a finite presentation and verify every outgoing edge, including all inverse choices."""
from walk import *

def at(a,w):
    v,t=a,0
    for i,j in w:v,t=audit(v,t,i,j)
    return v,t

def graph():
    classes={};yes=set();no=set();local=[defaultdict(set)for _ in range(6)]
    pairs=defaultdict(set);test=[];labs={};reversal=[]
    for n,w in W.items():
        g=opening(n);m=gram(g);h=0
        for d in range(12):
            r=shape(m)
            if d or n!='V':assert r not in classes
            classes.setdefault(r,(n,d,h,m))
            if d<11:
                i,j=w[d];h+=int((i,j)in (w[0],w[0][::-1]))
                m=act(m,i,j)
    assert len(classes)==35 and len(S)==65
    for n,a in BANKS.items():
        D=reach(n)
        L=Counter();K=Counter();branches=Counter();sign=[];unsafe=[]
        for M,(g,t,w,p) in D.items():
            phase,d,h,rep=classes[shape(M)]
            assert d==len(w)
            links=legal(M)
            L[d]+=1;branches[len(links)]+=1
            marked=record(a,g,t)
            axes=walks(M)
            for i in R:
                for b,row in enumerate(axes):
                    local[b][row[i]].add(i in marked)
            assert (len(marked)==2)==(d>=10)
            if p:
                x,y=p
                assert all(q in p for q in marked)
                # The two primary grades give the unlabelled distance away from the base.
                u,v=a[x],a[y];z=u^v
                q=[(u,v),(u,z),(v,z),(v,u),(z,u),(z,v)].index((g[x],g[y]))
                assert q in (h%6,(-h)%6)
                if h==0:assert not marked
                if h==6:assert set(marked)==set(p)
                if len(marked)==2:assert h==6
            if d==10:
                assert all(g[i]==a[i] for i in p)
                assert sum(x!=y for x,y in zip(g,a))==2
                used=[(i,j)for i,j in links if not B(a[i],a[j])]
                assert used
            for i,j in OFFERS:
                if not M[i]>>j&1:continue
                ok=(i,j)in links
                b=tuple(axes[k][i] for k in range(4))+tuple(axes[k][j]for k in range(4))+((M[i]&M[j]).bit_count()%2,)
                (yes if ok else no).add(b)
                pairs[color(M,i,j)[:2]].add(ok)
                f,u=audit(g,t,i,j);N=gram(f)
                mode='outside'
                if N in D:
                    r,s,v,p2=D[N]
                    mode='grade' if f!=r else 'sign' if u!=s else 'admitted' if ok else 'additional'
                    if mode=='sign':sign.append((w+((i,j),),v,t,u,s))
                    if mode=='grade':unsafe.append((w+((i,j),),v))
                K[mode]+=1
                if not ok:continue
                ph,l,k,_=classes[shape(N)]
                assert mode=='admitted' and abs(d-l)==1
                if d and l:assert ph==phase and p==p2
                principal=tuple(sorted((i,j)))==(p or p2)
                assert abs(h-k)==int(principal)
                if d==10:assert (l==11)==(not B(a[i],a[j]))
                if d==11:assert l==10 and not B(a[i],a[j])
            if d<11:assert any(len(D[act(M,i,j)][2])==d+1 for i,j in links)
            if d:assert any(len(D[act(M,i,j)][2])==d-1 for i,j in links)
        print(n,len(D),'states',sum(len(legal(m))for m in D),'admitted hits, levels',sorted(L.items()))
        print('  outgoing counts',sorted(branches.items()),'saturation',sorted(K.items()))
        assert len(D)=={'E':481,'U':1577}[n]
        assert tuple(K[k]for k in ('outside','grade','sign','admitted','additional'))==(
            (12792,288,0,1008,0) if n=='E'else (42768,2120,512,3408,64))
        if sign:
            wx,wy,_,ux,uy=min(sign,key=lambda x:len(x[0])+len(x[1]))
            print('  one bad chord',fmt(wx),'vs',fmt(wy),'equal roster, root difference',ux^uy)
            assert at(a,wx)[0]==at(a,wy)[0] and ux!=uy
            assert all(at(a,wy+wx[::-1])[0][i]==a[i] for i in R)
            reversal=[fmt(wx),fmt(wy),ux^uy]
        for sh,(k,d,h,m) in classes.items():
            B0=opening(k)
            if B0!=a:continue
            z,t,w,p=D[m]
            # All reachable ordered cuts of this shape are relabelings by opening symmetries.
            orbit=set()
            for r in maps(gram(a),gram(a)):
                q=tuple(sum((m[x]>>y&1)<<r[y]for y in R)for x in sorted(R,key=r.__getitem__))
                orbit.add(q)
            assert orbit=={M for M in D if shape(M)==sh}
            for r in maps(m,m):
                assert all(((gram(a)[i]>>j)^(gram(a)[r[i]]>>r[j]))&1==0 for i,j in OFFERS)
                if p:assert {r[i]for i in p}==set(p)
                assert {r[i]for i in record(a,z,t)}==set(record(a,z,t))
            # This representative checks arbitrary unknown assignment of opening slots.
            test.append(dict(lane=k,level=d,principal=h,roster=z,mark=record(a,z,t),
                             left=legal(m),path=fmt(w),gram=m))
            if d==10:
                # Remove a proper subset of letters. No need for detached data.
                pref=W[k][:-1];assert apply(a,pref)==z
                alt=next(v for l in range(10)for I in combinations(range(10),l)
                         for v in [tuple(pref[j]for j in I)]if at(a,v)[0]==z and at(a,v)[1]!=t)
                print('  bypass',k,fmt(alt),'same grades, root correction',at(a,alt)[1]^t)
                labs[k]=fmt(alt)
    counts=[sum(len(v)>1 for v in b.values())for b in local]
    assert counts[-1]==0 and all(counts[:-1])
    print('single-root walk conflicts lengths 1 through 6',counts)
    marked=sorted(k for k,v in local[5].items()if True in v)
    print('sixth walk decoding',marked)
    print('collisions without common-neighbor parity',sum(len(v)>1 for v in pairs.values()))
    assert not yes&no
    fits=[]
    for size in range(1,4):
        for I in combinations(range(9),size):
            A={tuple(s[i]for i in I)for s in yes}
            if not any(tuple(s[i]for i in I)in A for s in no):fits.append(I)
    assert fits==[(3,7,8)]
    print('only sufficient subset of size at most 3 in the nine-feature family',fits)
    save('atlas',dict(states=test,guard=sorted(S),marks=marked,bypass=labs,bad=reversal,words={k:fmt(w)for k,w in W.items()}))
if __name__=='__main__':graph()
