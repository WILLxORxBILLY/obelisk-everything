"""Compare terminal panels by actual exposure, correction, diagnostic rate and live marker cost."""
from gate import *
def incidence(tag,pairs):
    v=O[tag][:]
    cols=[int(g in H)for g in v]
    for j,(x,y)in enumerate(pairs):
        assert B(v[x],v[y])==1
        v.append(v[x]^v[y])
        w=2<<j;cols[x]^=w;cols[y]^=w;cols.append(w)
    return v,cols

def lower(cols):
    # Grant free choice of temporal slots, even on children, for this first bound.
    x=cols[7]
    bins=Counter(min(v,v^x) for v in [0]+cols[:7]+cols[8:])
    f=max(bins.values())*(1+(x==0))
    keys=[0]+cols[:7]+cols[8:]
    return min(len(cols)-len(bins)+int(not x),1+len(cols)-len(set(keys))),f
def minima(A):
    return sorted(p for p in A if not any(q!=p and all(x<=y for x,y in zip(q,p))for q in A))
def census():
    # No hit restrictions. Quotient by permutations of H and of the three outside non-targets.
    V={((1,)*5,(0,)*3,0,())}
    audit=[]
    for k in range(5):
        hist=Counter();U=set()
        for h,a,t,c in V:
            v=list(h+a+(t,)+c)
            # move t to index 7 before calling lower
            hist[lower(v[:7]+[v[8],v[7]]+v[9:])]+=1
            if k==4:continue
            for x,y in it.combinations(range(len(v)),2):
                z=v.copy()
                z[x]^=2<<k;z[y]^=2<<k
                U.add((tuple(sorted(z[:5])),tuple(sorted(z[5:8])),z[8],tuple(z[9:])+(2<<k,)))
        audit.append(dict(k=k,layouts=len(V),bounds=minima(hist),hist=[[s,f,n]for (s,f),n in sorted(hist.items())]))
        print('abstract',k,len(V),minima(hist))
        V=U
    return audit

def k2(tag):
    # All positive ordered stages, including chained births; pair order within a stage is immaterial.
    c=Counter()
    for i,j in it.combinations(range(9),2):
        if not B(O[tag][i],O[tag][j]):continue
        v,_=incidence(tag,[(i,j)])
        for l,m in it.combinations(range(10),2):
            if not B(v[l],v[m]):continue
            _,cols=incidence(tag,[(i,j),(l,m)])
            s,f=lower(cols)
            if f<=4:
                assert cols[7]!=0
                assert s>=6
            c[s,f]+=1
    print('two-child',tag,sum(c.values()),sum(n for (s,f),n in c.items() if f<=4))
    return [[s,f,n] for (s,f),n in sorted(c.items())]
def section(kernels,k):
    Y=[]
    for a in range(1,2<<k):
        if any((a&b).bit_count()%2 for b in kernels):continue
        if rank(Y+[a])>len(Y):Y.append(a)
    return [sum(((y>>j)&1)<<i for i,y in enumerate(Y))for j in range(k+1)]
def combine(cols,weights):
    return [reduce(xor,(y for j,y in enumerate(weights) if (x>>j)&1),0) for x in cols]
def faults(k):
    return [(b,j)for b in range(2)for j in [-1]+[i for i in range(9+k)if i!=7]]
def err(label,b,j):
    return (label[7]*b)^(0 if j==-1 else label[j])
def mark(col,d,s):
    # Search for a temporal row map with at most s individual original samples.
    orbits=defaultdict(list)
    for j in [-1]+[i for i in range(len(col))if i!=7]:
        z=0 if j==-1 else col[j]
        orbits[min(z,z^col[7])].append((j,int(z>(z^col[7]))))
    for mt in range(0 if col[7] else 1,1<<d):
        lab=[0]*len(col);lab[7]=mt
        for group in orbits.values():
            seen=set()
            for j,b in sorted(group,key=lambda q:0<=q[0]<9):
                for m in range(1<<d if 0<=j<9 else 1):
                    a=m^(mt*b)
                    if a in seen:continue
                    seen|={a}if col[7]else{a,a^mt}
                    if j>=0:lab[j]=m
                    break
                else:break
            else:continue
            break
        else:
            if sum(map(bool,lab))<=s:return lab
    raise ValueError(col)
def solutions(tag):
    plan=[
       ('bare',4,8,'','',[],[]),
       ('one',3,7,'02','03',[],[]),
       ('two',3,5,'02 05','03 05',[],[]),
       ('two compact',2,6,'02 67','03 07',[],[]),
       ('three',2,4,'02 05 36','03 05 12',[],[]),
       ('four',2,2,'02 05 36 38','03 05 12 26',[31],[31]),
       ('four compact',1,4,'02 35 37 46','03 07 12 45',[22],[26]),
       ('five',1,1,'02 04 35 38 46','02 03 12 45 46',[29,42],[28,47]),
       ('seven',0,0,'02 04 35 37 37 46 78','03 07 12 24 27 45 67',[],[])]
    R=[]
    for name,d,s,x,y,g,f in plan:
        pairs=[list(map(int,a))for a in (y if tag else x).split()]
        k=len(pairs);grades,c=incidence(tag,pairs)
        w=section(f if tag else g,k)
        if k==7:
            w=[1,2,4,8,7,10,12,14]if tag else[1,2,4,8,7,10,15,13]
            w[2 if tag else 4]^=16
        col=combine(c,w);r=rank(w)
        assert max(col)<1<<r
        m=mark(col,d,s)
        assert sum(map(bool,m))==s and rank(m)==d
        slots=[i for i,x in enumerate(m)if x]
        assert rank([grades[i]for i in slots])==s
        checks=[[i for i,x in enumerate(col) if x>>b&1] for b in range(r)]
        for a in checks:assert reduce(xor,(grades[i]for i in a),0)==0
        code=[(err(col,b,j),err(m,b,j),b,j)for b,j in faults(k)]
        assert len({(a,b)for a,b,*_ in code})==len(code)
        R.append(dict(name=name,k=k,d=d,s=s,h=1<<d,r=r,reads=r+2*s,pairs=pairs,grades=grades,
                      closed=col,mark=m,weights=w,rows=checks,locator=code,slots=slots))
        print(tag,name,1<<d,2*s+r,slots,m)
    return R

if __name__=='__main__':
    A=census()
    K=list(map(k2,[0,1]))
    R=list(map(solutions,[0,1]))
    save('front',dict(census=A,k2=K,plans=R))
