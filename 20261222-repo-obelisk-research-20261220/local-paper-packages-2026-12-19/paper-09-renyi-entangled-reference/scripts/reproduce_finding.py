"""Exact rational controls for optimized sandwiched Rényi divergence. Python 3.12 stdlib.
With optional CORE LOCAL OUT, evaluate the physical records, replay both engines and decoders.
"""
from fractions import Fraction as F
from itertools import product, combinations
from collections import Counter
from math import isqrt, comb, log, sqrt
from decimal import Decimal as D, localcontext
from pathlib import Path
import hashlib, json, subprocess, sys


def cb(n):
    lo,hi=0,1
    while hi**3<n:hi*=2
    while lo<=hi:
        m=(lo+hi)//2
        if m**3==n:return m
        if m**3<n:lo=m+1
        else:hi=m-1
    raise ValueError('not a cube')

def cube(x):return F(cb(x.numerator),cb(x.denominator))
def rt(x):
    a,b=isqrt(x.numerator),isqrt(x.denominator);assert a*a==x.numerator and b*b==x.denominator
    return F(a,b)

def grouped3(rows,tau):
    """Original alpha=1/3 contraction on the column-aligned state, not just its profile.
    Factor the common scale out to keep square roots rational on these panels.
    """
    rows=[sorted(map(F,row),reverse=True) for row in rows]; assert sum(map(sum,rows))==sum(tau)==1
    ref=rows[0][0]; widths=max(map(len,rows)); h=[]; scaled=[]
    for i in range(widths):
        c=[t*rt(row[i]/ref) if i<len(row) else F(0) for row,t in zip(rows,tau)]
        scaled.append(c); h.append(sum(c))
    z=sum(x*x for x in h); target=ref*z; ev=[x*x/z for x in h];assert sum(ev)==1
    # Each state eigenvector has one basis element per eligible block. Its squared
    # amplitude is c_yi/h_i. Different columns have disjoint supports within each block.
    scaled_sum=F(0)
    for i,c in enumerate(scaled):
        prob=[v/h[i] for v in c];assert sum(prob)==1
        for y,row in enumerate(rows):
            if i<len(row):
                s2diag=ev[i]**2*prob[y]
                scaled_sum+=cube((row[i]/ref)*tau[y]**2*s2diag*z*z)
    actual=ref*scaled_sum**3/z**2
    assert actual==target
    return actual

def tensor_rows(rows): return [sorted((a*b for a in l for b in r),reverse=True) for l in rows for r in rows]
def cubes(rows):
    m=len(rows);t=[F(1,m)]*m;return grouped3(rows,t),grouped3(tensor_rows(rows),[v*w for v in t for w in t])

def ranks_tests():
    for ranks,z1,z2 in [((2,1),5,27),((1,4,4),21,465),((2,2,5),21,489),((4,4),16,256)]:
        n=sum(ranks);m=len(ranks);rows=[[F(1,n)]*j for j in ranks]
        q1,q2=cubes(rows); assert (q1,q2)==(F(z1,n*m*m),F(z2,(n*m*m)**2))
        print('ranks',ranks,'Q1^3, Q2^3:',q1,q2,'gain:',q2/q1**2)
    # Same ranks in BOTH branches, different normalized conditional spectra.
    r=[[F(x*x,1250) for x in xs] for xs in ((24,7),(20,15))]; a,b=cubes(r);assert b>a*a
    print('Two rank-two unequal conditional spectra, gain:',b/a**2)
    with localcontext() as ctx:
        ctx.prec=65
        reg=-( (D(2)/3).sqrt()/2+(D(1)/3).sqrt()/2 ).ln()
        for n in (1,2,4,16,64,160):
            C=[comb(n,j) for j in range(n+1)]
            Z=sum(x*y*2**min(i,j) for i,x in enumerate(C) for j,y in enumerate(C))
            per=-(D(Z)/D(12)**n).ln()/(2*n)
            assert reg-D('1e-62') <= per <= reg+D(n+1).ln()/n+D('1e-62')
        print('ranks (2,1), rate at n=160:',format(per,'.12f'),'limit:',format(reg,'.12f'))
        for n in (16,64,256,1024,4096):
            tail=2**n; zz=tail*tail; binom=1
            for j in range(1,n+1):
                tail-=binom; zz+=2**(j-1)*tail**2;binom=binom*(n-j+1)//j
            residual=(n*D(12).ln()-D(zz).ln())/2-n*reg-D(n).ln()/4
            assert abs(residual)<1  # finite controls, not the proof of the O(1) statement
        print('n=4096 exact rank counts, D_n - n D_infinity - log(n)/4:',format(residual,'.9f'))


def matrix_diag(v):return [[str(x) if i==j else 0 for j in range(len(v))] for i,x in enumerate(v)]
def op(diag,cols):
    d=1<<(len(diag)-1).bit_length();pad=lambda x:list(x)+[0]*(d-len(x))
    return {'op':'quantum','input':{'state':matrix_diag(pad(diag)),'effects':[matrix_diag(pad(col)) for col in cols]}}
def shots(p,cols):return [sum(x*y for x,y in zip(p,col,strict=True)) for col in cols]

def common_state(p,f,space,sensors):
    # One fixed isometry on the union of BOTH physical joint supports; one
    # fixed list of restricted physical effects, never a different sensor per row.
    diag=[p[x] if f[x]==y else F(0) for y,x in space]
    cols=[[int(sensor(y,x)) for y,x in space] for sensor in sensors]
    assert sum(diag)==1
    return op(diag,cols),shots(diag,cols)

def profile_panel():
    rows=[];expected=[];records=[];targets=[];probe=[];d=9
    profiles=[(1,4,4),(2,2,5)];fs=[[y for y,n in enumerate(ranks) for _ in range(n)] for ranks in profiles]
    space=sorted({(y,x) for f in fs for x,y in enumerate(f)}); sensors=[lambda y,x,j=j:x==j for j in range(d)]+[lambda y,x:y==0]
    for ranks,f in zip(profiles,fs):
        p=[F(1,d)]*d; step,vals=common_state(p,f,space,sensors);q1,q2=cubes([[F(1,d)]*n for n in ranks]);assert q1==F(7,27)
        rows.append(step); expected.append(list(map(str,vals))); records.append(list(map(str,vals[:-1]))+[str(q1)]); targets.append(str(q2));probe.append(int(vals[-1]>F(1,6)))
    assert records[0]==records[1] and targets[0]!=targets[1];return rows,expected,dict(records=records,targets=targets,probes=[probe])

def spectra_panel():
    rows=[];expected=[];records=[];targets=[];probe=[];p=[F(1,4)]*2+[F(1,16)]*8
    fs=[[int(i not in zero) for i in range(10)] for zero in [{0,1},{0,2,3,4,5}]];space=sorted({(y,x) for f in fs for x,y in enumerate(f)})
    sensors=[lambda y,x,j=j:x==j for j in range(10)]+[lambda y,x:y==0,lambda y,x:x==1 and y==0]
    for f in fs:
        step,vals=common_state(p,f,space,sensors);q1,q2=cubes([[p[i] for i in range(10) if f[i]==y] for y in (0,1)])
        print('Identical A and B marginals; exact gain',q2/q1**2)
        rows.append(step);expected.append(list(map(str,vals)));records.append(list(map(str,vals[:-1])));targets.append(str(q2/q1**2));probe.append(int(vals[-1]>0))
    assert records[0]==records[1] and targets==['7/6','1'];return rows,expected,dict(records=records,targets=targets,probes=[probe])

def face_panel():
    words=list(product((0,1),repeat=4));d=len(words);p=[F(1,d)]*d;rows=[];expected=[];records=[];targets=[];probe=[]
    fs=[[(sum(x)%2,int(sum(x[:3])>=2) if maj else x[0]) for x in words] for maj in [False,True]]
    space=sorted({(y,i) for labels in fs for i,y in enumerate(labels)})
    sensors=[lambda y,i,b=b:y==b for b in sorted(set(fs[0]))]+[lambda y,i,j=j:words[i][j]==0 for j in range(4)]
    sensors+=[lambda y,i:words[i]==(1,0,0,0) and y[1]==1]
    for majority in [False,True]:
        f={x: (sum(x)%2,int(sum(x[:3])>=2) if majority else x[0]) for x in words}
        counts=Counter(f.values()); assert set(counts.values())=={4}
        h=[F(sum(f[x]!=f[x[:j]+(1-x[j],)+x[j+1:]] for x in words),d) for j in range(4)]
        assert h==[1]*4
        goods=[]
        with localcontext() as ctx:
            ctx.prec=70; a=D(1)/3; U=D(4)**(a-1); G=D(4)**(-a); observed=[]
            for js in combinations(range(4),2):
                maps={}
                for x in words: maps.setdefault(tuple(x[j] for j in range(4) if j not in js),Counter())[f[x]]+=1
                # True affinity at two coherent bits, rest maximally mixed, from eigenvalues of each compressed face projector.
                q=U*D(4)**(-a)*sum(sum((D(v)/4)**a for v in c.values()) for c in maps.values())/4
                observed.append(q);bij=all(len(c)==4 for c in maps.values());assert (abs(q-G)<D('1e-65'))==bij
                if bij:goods.append(js)
            print('Face table',int(majority),'attaining coordinate sets',goods,'best two-coherent-bit Q',format(max(observed),'.12f'))
        assert bool(goods)!=majority
        step,vals=common_state(p,fs[int(majority)],space,sensors);rows.append(step);expected.append(list(map(str,vals))); records.append(list(map(str,vals[:-1]+h)));targets.append(int(bool(goods)));probe.append(int(vals[-1]>0))
    assert records[0]==records[1] and targets==probe==[1,0];return rows,expected,dict(records=records,targets=targets,probes=[probe])


def canonical(x): return json.dumps(x,sort_keys=True,ensure_ascii=False,separators=(',',':'))

def entanglement_panel():
    # Two qutrits with branch sizes 2,1, using a common product basis 00,01,...,22.
    groups=[[0,1,3,4],[2,5],[6,7],[8]]; z=27; n=9
    S=[[F(0) for j in range(n)] for i in range(n)]
    for i in range(4):
        ids=[g[i] for g in groups if len(g)>i];coeff=F(len(ids),z)
        for b in ids:
            for c in ids:S[b][c]+=coeff
    trace=lambda a:sum(a[i][i] for i in range(len(a)))
    reduced=lambda a,left:[[sum(a[3*i+t][3*j+t] if left else a[3*t+i][3*t+j] for t in range(3)) for j in range(3)] for i in range(3)]
    kron=lambda a,b:[[x*y for x in ar for y in br] for ar in a for br in b]
    marg=[reduced(S,side) for side in (True,False)];T=kron(*marg);assert trace(S)==trace(T)==1
    assert all(reduced(S,side)==reduced(T,side) for side in (True,False))
    pt=lambda a:[[a[(i//3)*3+(j%3)][(j//3)*3+(i%3)] for j in range(n)] for i in range(n)]
    w=[16,0,0,0,12,0,0,0,-25];den=sum(x*x for x in w);proj=[[F(x*y,den) for y in w] for x in w];wit=pt(proj)
    effect=[[F(int(i==j)-wit[i][j],2) for j in range(n)] for i in range(n)]
    qeff=[]
    eye=[[F(i==j) for j in range(3)] for i in range(3)]
    for i in range(3):
        for j in range(i,3):
            v=[int(k in {i,j}) for k in range(3)];d1=sum(v);a=[[F(x*y,d1) for y in v] for x in v];qeff.extend([kron(a,eye),kron(eye,a)])
    def enc(a):return [[str(a[i][j]) if i<n and j<n else 0 for j in range(16)] for i in range(16)]
    rec=[];tar=[];pr=[];ex=[];out=[]
    for a in [S,T]:
        q=lambda op:sum(op[i][j]*a[j][i] for i in range(n) for j in range(n))
        vals=[q(op) for op in qeff]+[q(effect)];raw=sum(w[i]*w[j]*pt(a)[i][j] for i in range(n) for j in range(n))/den
        assert vals[-1]==(1-raw)/2
        if a==S:assert raw==F(-1332,27*1025) and raw<-F(16,1107)
        else:assert raw>0
        rec.append(list(map(str,vals[:-1])));ex.append(list(map(str,vals)));tar.append(int(raw<0));pr.append(int(vals[-1]>F(1,2)))
        out.append({'op':'quantum','input':{'state':enc(a),'effects':[enc(e) for e in qeff+[effect]]}})
        print('Same reference marginals, partial transpose test:',raw,'binary effect:',vals[-1])
    assert rec[0]==rec[1] and tar==pr==[1,0];return out,ex,dict(records=rec,targets=tar,probes=[pr])

def replay(name,case,core,local,folder):
    steps,reads,p=case; root=Path(folder); root.mkdir(parents=True,exist_ok=True)
    def run(tag,exe,obj):
        raw=canonical(obj).encode(); ans=subprocess.check_output([exe,'run'],input=raw);j=json.loads(ans);assert 'error' not in j
        (root/(name+'-'+tag+'.request.json')).write_bytes(raw+b'\n');(root/(name+'-'+tag+'.result.json')).write_bytes(ans);return j
    n=len(steps);steps+= [{'op':'finite','input':p},{'op':'apply','input':{'program':{'ref':n,'path':['repair','decoder']},'ids':{'ref':n,'path':['repair','record_ids']}}}]
    req=dict(steps=steps,outputs=list(range(len(steps))));j=run('base',core,req);v=[x['value'] for x in j['results']];assert [x['records'] for x in v[:n]]==reads
    digest=hashlib.sha256(canonical([j['release'],steps,req['outputs'],j['results']]).encode()).hexdigest()
    assert j['sha256']==digest and run('checked',core,dict(req,expected=digest))==j
    a=run('recovery',local,dict(tool='recovery',input=p));assert a['probe_search']['minimum']==v[n]['repair']['minimum']==1 and a['collision']==v[n]['current']['collision']
    labels=dict(zip(v[n]['target_ids'],p['targets'])); assert [labels[i] for i in v[n+1]['outputs']]==p['targets']
    print(name,'checked receipt',digest,'all decoded labels correct; one extra bit on this pair')


if __name__=='__main__':
    ranks_tests()
    for name,case in [('profiles',profile_panel()),('spectra',spectra_panel()),('faces',face_panel()),('entanglement',entanglement_panel())]:
        if len(sys.argv)>1:replay(name,case,*sys.argv[1:])
