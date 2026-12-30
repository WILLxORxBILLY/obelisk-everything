"""Standalone exact verification for Report 09. Uses only the Python standard library."""
from fractions import Fraction as Q
from itertools import product
import csv
import json

if not __debug__:
    raise SystemExit('Assertions required')

def write(name,rows):
    assert not any(isinstance(x,float) for row in rows for x in row)
    with open(name+'.csv','w',newline='') as f:
        csv.writer(f,lineterminator='\n').writerows(rows)

def dot(a,b):
    return sum(x*y for x,y in zip(a,b,strict=True))

def independent(rows):
    # Rational Gaussian elimination. Rows must form a square matrix.
    A=[r[:] for r in rows]
    for i,p in enumerate(A):
        assert len(p)==len(A)
        j=next(j for j in range(i,len(A)) if A[j][i])
        A[i],A[j]=A[j],A[i]
        for t in range(i+1,len(A)):
            if A[t][i]:
                s=Q(A[t][i],A[i][i])
                A[t]=[x-s*y for x,y in zip(A[t],A[i],strict=True)]

def jtable(m):
    # Entire rows of the starting law via literal actor multiplicities.
    total=4**m
    v=[0]*m+[1]
    rows=[]
    for t in range(2*m+1):
        rows.append([Q(x,total**t) for x in v])
        assert sum(rows[-1])==1
        out=[0]*(m+1)
        for j,x in enumerate(v):
            down=total-total//(2**j)
            up=(total-down-2**m)//2
            if up:out[j+1]+=up*x
            if down:out[j-1]+=down*x
            out[j]+=(total-down-up)*x
        v=out
    target=[Q(1)]
    for j in range(1,m+1): target.append(target[-1]/(2**j-1))
    return rows,[x/sum(target) for x in target]

def verify_endpoints():
    data=json.load(open('endpoints.json'))
    assert len(data)==15
    output=[['m','criterion','support','Fplus','Fminus','EN','min_dual_gap','proj_S','proj_T','word_S','word_T']]
    for m,pack in enumerate(data,2):
        rows,tau=jtable(m)
        D=2**m
        z=Q(D+1,2*D)
        t=range(2*m+1)
        c=[z**j for j in t]
        d=[(1-z)**j for j in t]
        assert set(pack)=={'turns_min','turns_max','bias_min','bias_max'}
        sol={}
        for name,item in pack.items():
            x=list(map(Q,item['p']))
            y=list(map(Q,item['dual']))
            assert sum(x)==1 and min(x)>=0 and len(x)==len(rows) and len(y)==len(tau)
            assert [dot(x,col) for col in zip(*rows)]==tau
            obj=t if name.startswith('turns') else c
            sign=1 if name.endswith('max') else -1
            assert dot(x,obj)==dot(y,tau)
            gaps=[sign*(dot(row,y)-val) for row,val in zip(rows,obj,strict=True)]
            assert all(g>=0 and ((g==0)==(p>0)) for g,p in zip(gaps,x,strict=True))
            support=[j for j in t if x[j]]
            assert len(support)==m+1
            independent([rows[j] for j in support])
            plus=dot(x,c)
            minus=dot(x,d)
            assert minus==Q(2-(D+1)*tau[-1],D*(D-1))
            assert minus<plus<minus*(z/(1-z))**(2*m)
            costs=[v for a in [1,2] for v in physical(m,a,plus**2,minus**2)]
            output.append([m,name,' '.join(map(str,support)),plus,minus,dot(x,t),min(g for g in gaps if g)]+costs)
            sol[name]=x
        assert sol['bias_max']==sol['turns_min']
        assert (sol['bias_min']==sol['turns_max'])==(m<=7)
        assert dot(sol['bias_min'],c)<dot(sol['bias_max'],c)
        if m==8:
            print('m=8 separation')
            print('strict turn loss',dot(sol['turns_max'],t)-dot(sol['bias_min'],t))
            print('strict bias loss',dot(sol['turns_max'],c)-dot(sol['bias_min'],c))
    write('selectors',output)
    print('60 exact unique LP optima, m = 2..16. All have m+1 positive masses.')

def physical(m,a,plus,minus):
    D=2**m
    n=D**2-1
    k=2*m+1
    delta=Q(D,2)
    pos=Q((D-2)*(D+k-1),2*D*k*(D-1))
    neg=Q((D+2)*(D-k+1),2*D*k*(D+1))
    E=Q(1,n)+pos*plus+neg*minus
    A=Q(D**2,2*n)+delta*(pos*plus-neg*minus)
    u=2*a-max(0,1-(a-1)**2)
    M=a*a-max(1,(a-1)**2)
    return ((1+2*a-E-(1+u)*A)/D**3,(a*a+E-M*A)/D**2)

def binary(m):
    D=2**m
    n=D**2-1
    k=2*m+1
    axis=range(1,n+1)
    def B(x,y):
        mask=(D**2-1)//3
        return ((((x&mask)<<1)^((x>>1)&mask))&y).bit_count()%2
    F=[(1<<(2*i))-1+(1<<(2*i+j)) for i in range(m) for j in (0,1)]+[(4**m-1)//3*3]
    assert len(set(F))==k and all(B(x,y)==(x!=y) for x in F for y in F)
    adj=[0]+[sum(B(x,y)<<y for y in axis) for x in axis]
    assert all((adj[x]&adj[y]).bit_count()==D**2//4*(1+(x==y)) for x in axis for y in axis)
    for x in axis:
        assert (x in F)==(sum(B(x,y) for y in F)==k-1)
    start=[int(x in F) for x in range(n+1)]
    vector=start
    for L in range(2*m+1):
        base=k*sum(vector)
        E=Q(sum(vector[x] for x in F),base)
        A=Q(sum(vector[y]*B(x,y) for x in F for y in axis),base)
        C=1-E-A
        for a in (1,Q(6,5),2,Q(7,3)):
            b=max(0,1-(a-1)**2)
            v=max(1,(a-1)**2)
            target=((2*a*E+b*A+(1+2*a)*C)/D**3,((a*a+1)*E+v*A+a*a*C)/D**2)
            assert target==physical(m,a,Q(D+1,2*D)**L,Q(D-1,2*D)**L)
        out=[0]*(n+1)
        for x in axis:
            for t in range(n+1):
                out[x^t if B(x,t) else x]+=vector[x]
        assert sum(out)==D**2*sum(vector)
        vector=out
    def test(G):
        r=k-len(set(F)&set(G))
        c=sum(x!=y and not B(x,y) for x in F for y in G)
        assert 3*r<=c<=(k-2)*r
        return r,c
    for actor in range(n+1):
        l=sum(B(x,actor) for x in F)
        G=[x^actor if B(x,actor) else x for x in F]
        r,c=test(G)
        assert (r,c)==((l,l*(l-1)) if l>2 else (0,0))
    print('m',m,'finite incidence, actors, two-mode transition and both sharp ratios PASS')
    if m<=3:
        def search(left,opts):
            if left==0:
                yield ()
                return
            for x in opts:
                for rest in search(left-1,[y for y in opts if y>x and B(x,y)]):
                    yield (x,)+rest
        G=list(search(k,axis))
        assert len(G)=={2:6,3:288}[m]
        ratios=set()
        for g in G:
            r,c=test(g)
            if r:ratios.add(Q(c,r))
        assert min(ratios)==3 and max(ratios)==k-2
        print(' full frame list against standard frame',len(G),'ratios',*sorted(ratios))

def couplings():
    output=[['counts','coupling','mismatch','proj_S','proj_T','word_S','word_T']]
    clock=[['counts','lag','lambda','mismatch','no_hit','proj_S','proj_T','word_S','word_T','proj_hold_S','proj_hold_T','word_hold_S','word_hold_T']]
    dsets={'013':[3,3,0,64,0],'014':[30,67,0,0,512],'023':[3,0,24,64,0],'024':[15,0,268,0,256]}
    rows,tau=jtable(2)
    for key,dist in dsets.items():
        p=[Q(i,sum(dist)) for i in dist]
        assert [dot(p,col) for col in zip(*rows)]==tau
        z=Q(5,8)
        bias=sum(q*z**i for i,q in enumerate(p))
        a=(1+5*bias)/6
        b=(1-bias)/6
        d=[a]+[b]*5
        assert sum(d)==1
        P=[[int(i==j)*(1-x)+x*y for j,y in enumerate(d)] for i,x in enumerate(d)]
        L=[[Q(i==j) for j in range(6)] for i in range(6)]
        def costs(h,hold=Q(0)):
            return [Q(3,160)+h/80+hold/160,Q(3,40)-h/100+hold/40,
                    Q(1,80)+11*h/400+hold/80,Q(9,80)+h/20+hold/20]
        for k in range(25):
            h=1-sum(L[i][i] for i in range(6))/6
            survive=sum((1-x)**k for x in d)/6
            assert h==(5-4*(1-b)**k-(1-6*a*b)**k)/6
            assert survive==((1-a)**k+5*(1-b)**k)/6
            clock.append([key,k,bias,h,survive]+costs(h)+costs(h,survive))
            L=[[dot(x,y) for y in zip(*P)] for x in L]
        assert 1-dot(d,d)==Q(5,6)*(1-bias**2)
        I=list(range(5))
        v=[sum(p[:j]) for j in range(6)]
        reverse={(i,j):max(Q(0),min(v[i+1],1-v[j])-max(v[i],1-v[j+1])) for i,j in product(I,I)}
        iid={(i,j):p[i]*p[j] for i,j in product(I,I)}
        same={(i,j):int(i==j)*p[i] for i,j in product(I,I)}
        for label,law,prefix in [('common',same,True),('same_count',same,False),('same_stream',iid,True),('independent',iid,False),('antitone',reverse,False)]:
            assert [sum(law[i,j] for j in I) for i in I]==[sum(law[j,i] for j in I) for i in I]==p
            moment=sum(law[i,j]*z**(abs(i-j) if prefix else i+j) for i,j in product(I,I))
            h=Q(5,6)*(1-moment)
            if label=='independent':assert h==1-dot(d,d)
            output.append([key,label,h]+costs(h))
    write('clock',clock)
    write('correlations',output)
    print('100 exact stationary lags and 20 coupled-count comparisons PASS')

def thresholds():
    out=[['m','D','k','projection_common_max','projection_selector_switch','projection_all_nonpositive_min','word_dS_dT']]
    for m in range(2,17):
        D=2**m
        k=2*m+1
        out.append([m,D,k,Q(5,D),1+Q(1,D),Q(2*k-5,D),Q(2+5*D,D*(3*D-2))])
    write('phases',out)

if __name__=='__main__':
    for m in (2,3,4):binary(m)
    couplings()
    thresholds()
    verify_endpoints()
