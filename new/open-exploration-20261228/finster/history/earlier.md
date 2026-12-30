# Earlier certificates and positional checks

This supplement covers the [earlier directory][dir] at the pinned revision. It uses the trace-four units of those reports. Exact arithmetic, replay of an archived checker and numerical searches have distinct roles.

### Independent exact reproduction

The code below reads the six archived JSON files directly from Git, without running any archived code. It uses the angular expansion in [our kernel checker](../kernel/check.py), independently justified by [polarization](../geometry/README.md). Run from this directory with Python 3.12, python-flint 0.9.0 and assertions enabled. The script is entirely contained in the fenced block.

~~~sh
sed -n '/^~~~python$/,/^~~~$/p' earlier.md | sed '1d;$d' | python3 -
~~~

~~~python
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb,lcm
import json,sys,subprocess
sys.path.insert(0,'../kernel')
from check import maps
from flint import fmpz_mat
assert __debug__
pin='af428fa80610b086ee44f6834c107fb2fcb6ddfc'
def data(name):
    return json.loads(subprocess.check_output(['git','show',pin+':finster-20261230/earlier/'+name+'.json']),parse_float=Q)

def rank(M):
    assert M == list(map(list,zip(*M)))
    d=lcm(*(x.denominator for r in M for x in r))
    a=fmpz_mat([[-int(x*d) for x in r] for r in M])
    c=a.charpoly().coeffs()
    assert min(c)>=0
    return len(M)-next(i for i,v in enumerate(c) if v)

def bern(p,n):
    assert all(0<=i<=n and 0<=j<=n for i,j in p)
    a=[[Q(comb(k,i),comb(n,i)) for i in range(n+1)] for k in range(n+1)]
    return [[sum(v*a[k][i]*a[l][j] for (i,j),v in p.items()) for l in range(n+1)] for k in range(n+1)]

def positive(p):
    n=max(max(k) for k in p)
    M=bern(p,n)
    d=lcm(*(x.denominator for r in M for x in r))
    todo=[([[int(x*d) for x in r] for r in M],0)]
    count=0
    while todo:
        A,h=todo.pop()
        if min(map(min,A))>0:
            count+=1
            continue
        assert h<30
        L=[]; R=[]
        for row in zip(*A):
            # Scale both halves by 2^n. Alternate axes via transposition.
            L.append([sum(comb(i,j)*row[j] for j in range(i+1))<<(n-i) for i in range(n+1)])
            R.append([sum(comb(n-i,j)*row[i+j] for j in range(n-i+1))<<i for i in range(n+1)])
        todo.extend([(L,h+1),(R,h+1)])
    return count

# SIX. Represent each bivariate monomial by its two exponents.
def poly(*pairs):
    out=defaultdict(int)
    for c,p in pairs:
        for k,v in p.items():
            out[k]+=c*v
    return {k:v for k,v in out.items() if v}
def mul(f,g):
    out=defaultdict(int)
    for (i,j),v in f.items():
        for (a,b),u in g.items():
            out[i+a,j+b]+=v*u
    return out

def six():
    c=data('certificate_3_25')
    k=Q(c['kappa']); a=(1+4*k)/6
    p=defaultdict(dict)
    for (tag,(i,j)),v in zip(c['names'],c['x'],strict=True):
        assert (i,j) not in p[tag]
        p[tag][i,j]=p[tag][j,i]=Q(v)
    one={(0,0):Q(1)}; u={(1,1):Q(1)}
    u2=mul(u,u); ss={(2,0):1,(0,2):1}
    r=poly((1,one),(-4,u),(4,u2)); d=poly((1,ss),(-2,u))
    def pospair(A,B):
        return poly((1,mul(r,p[A])),(1,mul(d,p[B])))
    aa=[{},mul(u,p['a1t']),pospair('A2','B2')]
    bb=[{},mul(u,p['b1t']),p['b2']]
    for w,tail in [(aa,pospair('SA','SB')),(bb,pospair('TA','TB'))]:
        w[0]=poly((1,one),(-1,w[1]),(-1,w[2]),(-1,tail))
    print('SIX positive leaves',sum(positive(P) for P in [*p.values(),aa[0],bb[0]]))
    # Coordinates in the basis 1,c,H,Z,I,J for 1,c,c²,y,c³,cy.
    cc=[Q(1,15),0,Q(1,16),Q(1,16),0,0]
    y=[-Q(1,15),0,Q(1,4),-Q(1,4),0,0]
    bases=[([1,0,0,0,0,0],[0,1,0,0,0,0]),([0,1,0,0,0,0],cc),
           (cc,[0,Q(1,15)+Q(36,35*16)+Q(1,12),0,0,Q(1,16),Q(1,8)]),
           (y,[0,-Q(1,7),0,0,Q(1,4),0])]
    G=poly((1,one),(-1,ss),(1,u2))
    B=[{} for _ in range(6)]
    B[0]=poly((-(16+144*k)/5,u2))
    forms=[(a,a,-4*(1-a)),(0,3*a,-4*(1-3*a)),(0,0,16*k)]
    for A,D,(s,t,g) in zip(aa,bb,forms):
        E=[poly((16*s+4*t,u2),(4*t,ss),(g,G)),poly((32*s+16*t,u)),poly((16*s,one)),poly((4*t,one))]
        for P,(e,o) in zip(E,bases):
            for i in range(6):
                B[i]=poly((1,B[i]),(Q(e[i]+o[i],2),mul(P,A)),(Q(e[i]-o[i],2),mul(P,D)))
    sizes=[max(map(max,b))+1 for b in B]
    print('SIX ranks',[(rank([[b.get((i,j),0) for j in range(n)] for i in range(n)]),n) for b,n in zip(B,sizes)])
six()

# SEVEN and EIGHT. Expand into a common list of scalar and vector features.
TAB=defaultdict(list)
for key,b,v,f,g in maps():
    TAB[key].append((b,Q(v),f,g))
def checkblocks(B):
    for k,M in sorted(B.items()):
        rows=sorted({a for (a,b),v in M.items() if v}|{b for (a,b),v in M.items() if v})
        r=rank([[M.get((a,b),0) for b in rows] for a in rows])
        assert r==len(rows)
        print(k,r,end='  ')
    print()
labels='THO'
pairs=['TT','TH','HH','TO','HO','OO']
def f(tag,power=0,k=1,lab=''):
    return [(tag,k,power,lab)]
def lift(A,lab,i,degree):
    out=defaultdict(int)
    for tag,v,p,*extra in A:
        letters=lab+''.join(extra)
        for suffix in product(labels,repeat=degree-len(letters) if tag=='I' and degree else 0):
            out[tag,''.join(sorted(letters+''.join(suffix))),p+i]+=v
    return list(out.items())
def put(B,b,t,x,y):
    for r,u in x:
        for s,v in y:
            B[b][r,s]+=t*u*v
def seven(file):
    data7=data('certificate_all_'+file)
    k=Q(data7['kappa']); V=Q(data7['V']); den=data7['den']
    a=(1+4*k)/6
    # coefficients of t², q, M, sqrt(det)
    lines=[(a,a,2*a-2,0),(0,3*a,6*a-2,0),(0,0,0,16*k),(k,0,0,0),
           (0,4*k,0,0),(Q(1,4)+k,0,-2,0),(Q(1,12)+k,0,0,-Q(4,3)),(0,Q(1,4)+3*k,0,4*k-1)]
    def P(tag,labs=''):
        return sum((f(tag,0,Q(1,2),l)+f(tag,2,-Q(1,2),l) for l in labs or ['']),[])
    def make(part,nm):
        if part=='R':
            z,g,w={'X3A':('X',-1,False),'E0A':('E',-Q(1,2),True),'E31A':('J',-Q(3,8),True),
                   'tau2A':('T',-Q(1,2),True)}[nm]
            bound=[('I',1,i,l) for i in range(2 if w else 1) for l in ('HO' if w else labels)]
            return [(0 if z=='T' else 15,1,f(z),f(z)),(0,g,bound,bound)]
        sig=1 if part=='s' else -1
        t,q,m,r=map(Q,lines[int(nm[1])])
        out=[]
        for key,u in [('D',t+q),('E',t-q),('A',sig*(t+q)),('B',2*sig*t),('C',sig*(t-q))]:
            if not u:continue
            for l,c,x,y in TAB[key]:
                out.append((l,u*c/2,x,y))
                if key in 'DE':
                    X=[(j,v,i+1) for j,v,i in x]; Y=[(j,v,i+1) for j,v,i in y]
                    out.append((l,-sig*u*c/2,X,Y))
        def sq(l,c,x):
            if c:out.append((l,c,x,x))
        def angle(c):
            sq(0,c*Q(1,2),P('I'));sq(15,sig*c*Q(1,2),P('X'))
        if m and nm.endswith('A'):
            angle(m/2);sq(0,m/2,P('I','H'))
        elif m:
            assert nm.endswith('D')
            angle(m)
        if r>0:
            assert sig==-1
            sq(0,r/4,P('I','T'))
            sq(0,-r/8,P('I'));sq(15,-r/8,P('X'))
        elif r and nm.endswith('A'):
            angle(r/4)
        elif r:
            assert nm.endswith('B4')
            sq(0,r,[(j,v*(Q(17,16) if l=='T' else Q(1,8)),i,l) for j,v,i,l in P('I','TH')])
        return out
    B=defaultdict(lambda:defaultdict(int))
    weights=defaultdict(lambda:defaultdict(int)); terms={}
    for uv,part,nm,i,j,n in data7['weights']:
        assert uv in pairs
        u,v=uv
        if (part,nm) not in terms:terms[part,nm]=make(part,nm)
        for (l,a),(h,b) in {((u,i),(v,j)),((v,j),(u,i))}:
            weights[l+h,part,nm][a,b]+=n
            for lev,c,x,y in terms[part,nm]:
                put(B,lev,Q(n,den)*c,lift(x,l,a,2),lift(y,h,b,2))
    left=defaultdict(lambda:defaultdict(int))
    for (pair,part,name),pol in weights.items():
        assert min(map(min,bern(pol,10)))>=0
        if part!='R':
            for key,v in pol.items():left[pair,part][key]+=v
    assert all(max(map(max,bern(pol,10)))<=den for pol in left.values())
    unit=lift(f('I',2),'',0,2)
    put(B,0,-V/16,unit,unit)
    Bs=[lift([('I',comb(4,j)*comb(4-j,i-j)*(-1)**(i-j),i,l) for i in range(j,5)],'',0,2)
        for l in pairs for j in range(5)]
    for i,j,n in data7['nn']:
        assert n>=0
        put(B,0,-Q(n,2*den),Bs[i],Bs[j]);put(B,0,-Q(n,2*den),Bs[j],Bs[i])
    print('SEVEN',k,V,end='  ')
    checkblocks(B)
for file in ['1_6','1_8','3_25']:seven(file)

def eight():
    d=data('kernel_87')
    B=defaultdict(lambda:defaultdict(int))
    assert d['kappa']=='1/8' and d['V']=='1479/250'
    for key,(basis,M) in d['K'].items():
        assert M==list(map(list,zip(*M))) and len(M)==len(basis)
        if key=='R':
            assert all(0<=w<=1 and h+o<=1 for h,o,w in basis)
            pts=[(h,o,w) for h,o in [(0,0),(1,0),(0,1)] for w in (0,1)]
            V=[[h**a*o**b*w**i for a,b,i in basis] for h,o,w in pts]
            assert all(sum(r[i]*M[i][j]*s[j] for i,j in product(range(len(basis)),repeat=2))>=0 for r,s in product(V,repeat=2))
        items=TAB[key][:]
        if key in 'AB':
            items.extend((b,c*(-1 if key=='A' else 1),x,y) for b,c,x,y in TAB['C'])
        for i,(a,b,p) in enumerate(basis):
            for j,(u,v,r) in enumerate(basis):
                if not M[i][j]:continue
                for lev,c,x,y in items:
                    put(B,lev,c*Q(M[i][j],d['den']),
                        lift(x,'H'*a+'O'*b,p,0),lift(y,'H'*u+'O'*v,r,0))
    unit=lift(f('I',2),'',0,0)
    put(B,0,-Q(d['V'])/16,unit,unit)
    print('EIGHT',end='  ')
    checkblocks(B)
eight()

d=data('kernel90')
print('FIVE decimal parameter',d['V'],'matrix sizes and exact asymmetries')
for k,t in d['kernels'].items():
    M=t['matrix']
    n=len(t['monomials'])
    assert len(M)==n and all(len(row)==n for row in M)
    print(k,n,max(abs(M[i][j]-M[j][i]) for i,j in product(range(n),repeat=2)))
# x=(3,1,-1,-1), y=(2,2,-2,0) in kernelcheck.py normalization.
# Same E norm sqrt(19), u=11/14, t=1/2. Only v varies.
def asym(e):
    p,q,g=[sum(j**r for j in (6,2,2,0)) for r in (1,2,3)]
    chars=dict(c0=1,l1=p,l2=Q(p*p+q,2),l11=Q(p*p-q,2),l3=Q(p**3+3*p*q+2*g,6),
               l21=Q(p**3-g,3),l111=Q(p**3-3*p*q+2*g,6))
    from math import prod
    a=0
    for k,w in chars.items():
        t=d['kernels'][k]; M=t['matrix']
        def vec(v):
            F=dict(E=e,t=Q(1,2),u=Q(11,14),v=v)
            return [prod(F[j]**r for j,r in m.items()) for m in t['monomials']]
        X,Y=vec(Q(2,3)),vec(Q(4,3))
        assert all(m.get('E',0)<=1 for m in t['monomials'])
        a+=w*sum(x*y*(M[i][j]-M[j][i]) for i,x in enumerate(X) for j,y in enumerate(Y))
    return a
print('FIVE antisymmetric difference A + B sqrt(19)',asym(0),asym(1)-asym(0))
~~~

### Results and qualifications

I read the ten Python files and the C source. The independent script above checks every entry in the six JSON files that contributes to the corresponding tests. It converts rational symmetric matrices to integer matrices by common scaling and checks coefficients of $\det(tI+M)$. With all roots real, nonnegative coefficients exclude negative eigenvalues. The order at zero gives the nullity. As a second check I ran the archived Fraction checkers on their own inputs. Their output agreed.

| Source and input | Result of exact checks | Scope |
|---|---|---|
| [FIVE][5], kernel90.json | Decimal coefficients are asymmetric | Numerical candidate only |
| [SIX][6], certificate_3_25.json | 607 positive leaves, ranks 11/13, 13/13, 12/12, 9/12, 11/11, 11/11 | $832/125$ at $\kappa=3/25$ on two-valued spectra |
| [SEVEN][7], certificate_all_1_6.json | All weights and six positive definite matrices passed | $11/2$ at $1/6$ |
| certificate_all_1_8.json | Same | $17/4$ at $1/8$ |
| certificate_all_3_25.json | Same | $12688/3125$ at $3/25$ |
| [EIGHT][8], kernel_87.json | Positive definite matrices of sizes 27, 36, 12, 21, 9, 9 and nonnegative R at all 36 corner combinations | Kernel half of $1479/250$ only |

**An exact failure of symmetry in FIVE.** Interpreting the deposited decimals as exact, choose trace-four diagonal points with diagonals twice $(3,1,-1,-1)$ and twice $(2,2,-2,0)$. These have the required inertia, and normalization to squared norm 12 removes the factor two. In [kernelcheck.py][kc] both have $t=1/2,u=11/14,E=\sqrt{19}$ and their $v$ values are $2/3,4/3$. The pair product has diagonal $(6,2,2,0)$. Thus
$$
K(x,y)-K(y,x)=-\frac{2356500215399}{25525631250000000000000000}
+\frac{36355363}{2646000000000000000000}\sqrt{19}\ne0.
$$
At least two points are needed to witness asymmetry. This is a small numerical defect in an exploratory table. Symmetrizing preserves its integrated quadratic form and any valid universal comparison with symmetric cost. FIVE never proves such a comparison. The defect has no bearing on ELEVEN's different exact table.

**SIX.** The archived [exactcheck.py][ec] reports 1,203 tree nodes over eleven polynomials. These give the same 607 terminal boxes as the independent Bernstein subdivision. The strict tests are for the nine factors and the two residual weights. The assembled weights can vanish at contact. In particular the two squared factors vanish at $w=w'=1/\sqrt2$, forcing $a_2=0$. The phrase “positive” in the report should mean nonnegative there. The two-valued product pairs each have the same determinant, so [FOUR's three bounds][4] apply. After multiplication by $(ww')^2$ the three ingredients $t^2,q,\sqrt{\det(xy)}$ are
$$
16(ww'+c)^2,\qquad 4((ww')^2+w^2+(w')^2+4ww'c+y),\qquad (1-w^2)(1-(w')^2)
$$
where $c=\operatorname{tr}(UV)/4,\ y=\operatorname{tr}((UV)^2)/4$. The script expands the resulting lower kernel in the archived order $1,c,H,Z,I,J$. To justify this angular basis directly, specialize the [independent Gram identities](../geometry/README.md) at zero scalar shift, $X=U/2,\ X'=V/2$. Now $E=J_{\rm matrix}=0$, and $e_3(XX')=c/16$ by inversion of $UV$. The archived functions
$$
H=8c^2+2y-2/5,\quad Z=8c^2-2y-2/3,\quad
I=4cy+4c/7,\quad J=8c^3-2cy-2c
$$
are exactly 16 times the residual kernels at levels 84, 20, 300 and 265, respectively, by substitution. Positive definiteness of the abstract angular kernels suffices. No claim of full rank after specialization is necessary. This supplies the angular step missing from the archived fraction check.

**SEVEN.** The three [wholecheck.py][wc] tests use the same six block sizes 39, 36, 12, 21, 9 and 9. The independent reconstruction expands each ordered weight, tests both orientations by degree-ten Bernstein coefficients, and subtracts the entrywise nonnegative remainder in the specified triangle basis. The normalized $P=(1-w^2)/2$ is multiplied into each side of the triangle product terms. At $P=0$ the historical coordinates are undefined, but one may take a limit of admissible spectra with $P>0$ for a finite set. This avoids any division by zero. For the extra helper subtractions in [the checker][wc], write $B=(1+w)(H+O)$ using the **triangle** labels. [Whole.lean][wh] gives $\|E\|\le B/\sqrt2$ and each entry of normalized diagonal $X$ has square at most $3/4$. Consequently $|\tau|=|\langle X,E\rangle|\le B/\sqrt2$ and $\|(XE)_0\|\le\sqrt{3/8}B$. These are exactly the two $1/2$ penalties for $E,\tau$ and the $3/8$ penalty for the traceless cubic. The fourth subtraction uses $\|X\|=1$.

For completeness, writing $R=\sum r_i^2,\ S=\sum r_i,\ D=\sqrt{\prod r_i}$, the extra lines E4 and E5 follow from $S^2\le4R$ and the FOUR pair bound. E6 and E7 follow from $S^2\le3R+4D$. To see this last inequality, minimize $3R+4D$ on the simplex $S=1$. Boundary points satisfy it by Cauchy-Schwarz. At an interior minimum $6r_i+2D/r_i$ is constant so at most two values occur. For multiplicities 2+2 the excess is $2(a-b)^2$. For 1+3 with singleton $a$, repeated $b$ and $u=\sqrt{a/b}$ it is $2b^2u(u-1)^2(u+2)$. This completes the scalar bounds behind the exact block assembly.

**EIGHT.** [allcheck.py][ac] converts powers to Bernstein coefficients before [cells.c][cc] interpolates cell polynomials. The C routine bounds a square root by a chord and tangent, uses a chosen mixture of supporting lines, then subdivides the two intervals, two triangles and the angle interval as needed. The launch uses fast math, heuristic line selection and explicit tolerance allowances. This replay did not validate a machine-level error budget for those cells. The exact part checks the radial and angular PSD certificate and the sign of R, leaving the pair comparison separate.

The remaining files are numerical diagnostics. check_forced.py compares principal cosines, words and tilted configurations. numcheck.py tests the free-radius formula and optimizes samples. fourcheck.py searches for bad pair products and first variations. kernelcheck.py samples FIVE's candidate. blockcheck.py checks sampled angular ranks. wholefloat.py compares the assembled weighted bounds at random pairs. cellfloat.py samples the EIGHT cost and Gram matrix. I did not use these floating diagnostics as proof or rerun their optimizations.

### Archived commands independently replayed

From the pinned earlier directory, with the scripts as supplied and no optional floating postprocessors, I ran

~~~sh
python3 exactcheck.py certificate_3_25.json
for f in certificate_all_*.json; do python3 wholecheck.py "$f"; done
python3 allcheck.py kernel_87.json exact
~~~

[dir]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier
[4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FOUR.md#L53-L66
[5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FIVE.md
[6]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/SIX.md#L43-L54
[7]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/SEVEN.md
[8]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/EIGHT.md
[kc]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/kernelcheck.py
[ec]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/exactcheck.py
[wc]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/wholecheck.py
[wh]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/Whole.lean
[ac]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/allcheck.py
[cc]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/earlier/cells.c
