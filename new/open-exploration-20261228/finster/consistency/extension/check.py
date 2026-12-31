"""Full six-site discriminant, uniform gap and exchangeable attainments."""
import sympy as s, csv,itertools as it, math
if not __debug__:raise RuntimeError("enable assertions")
Q=s.Rational
l=s.symbols('l')
x=(1-5*l*l)/(10*(1-l)*(1+3*l))
y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
n=-(1+l)/(1+5*l)
pairs=list(it.combinations(range(6),2))
def encode(edges):
    return sum(1<<pairs.index(tuple(sorted((i,j)))) for i,j in edges)
def values(mask):
    return [p for i,p in enumerate(pairs) if mask>>i&1]
def orbit(edges):
    return {encode([(p[i],p[j]) for i,j in edges]) for p in it.permutations(range(6))}
def char(m,edges,step=0):
    def a(i,j):return (1+5*l)*(1+step) if i==j else -(1+l) if (min(i,j),max(i,j)) in edges else l*(1+5*l)
    return [s.Poly(z,l) for z in (-s.Matrix(m,m,a)).charpoly().all_coeffs()]
def signs(p,a,b):
    # homogeneous substitution in ascending powers
    d=p.degree()
    return [sum(c*Q(math.comb(k,i))*a**(k-i)*b**i*math.comb(d-k,j-i)
            for (k,),c in p.terms() for i in range(min(k,j)+1) if j-i<=d-k) for j in range(d+1)]
def pos(p,a,b):
    p=s.Poly(p,l)
    return min(signs(p,a,b))>0
def positive(f,a,b):
    u,v=s.cancel(f).as_numer_denom()
    if v.subs(l,a)<0:u,v=-u,-v
    assert pos(u,a,b) and pos(v,a,b),(s.factor(f),a,b)
def G(batch):return [tuple(map(int,p)) for p in batch.split()]
# Six representative graphs and their labels in the phase table.
graphs=['01 05 12 23 34 45','02 12 13 35','01 12 13 24 35','01 02 03 34 35','01 04 12 15 23 34','12 13']
masks=[min(orbit(G(g))) for g in graphs]
cuts={};class_rows=[];root_rows=[];seen=set();good=0
for mask in range(1<<15):
    if mask in seen:continue
    E=values(mask)
    if any(all(p in E for p in it.combinations(S,2)) for S in it.combinations(range(6),3)):continue
    O=orbit(E); assert mask==min(O);seen.update(O)
    P=char(6,E)
    det=P[-1]
    roots=0
    for (a,b),m in det.intervals(eps=Q(1,10**13)):
        if a>=Q(1,5) or b<=0:continue
        assert 0<a<b<Q(1,5)
        roots+=1
        sg=''.join('+' if pos(f,a,b) else '-' if pos(-f,a,b) else '?' for f in P[1:-1])
        assert '?' not in sg
        root_rows.append([mask,a,b,m,sg])
        if '-' not in sg:
            key=masks.index(mask)
            assert key not in cuts
            cuts[key]=(a,b)
            assert len(E)!=5 or max(sum(i in e for e in E) for i in range(6))>=3
    matching=len(set(sum(E,())))==2*len(E)
    if matching:
        good+=1; k=0
        positive(1+n-2*l-Q('.035'),Q('.08'),Q('.112'))
    else:
        poly=char(6,E,Q('.035'))
        k=next(i for i,p in enumerate(poly) if pos(-p,Q('.08'),Q('.112')))
    class_rows.append([mask,len(O),len(E),roots,k,*reversed(det.all_coeffs())])
assert len(class_rows)==38 and len(cuts)==6 and all(cuts[i][1]<cuts[i+1][0] for i in range(5))
for name,headers,rows in [('classes',['canonical_mask','orbit','edges','roots','gap_witness','determinant ascending'],class_rows),('roots',['mask','left','right','multiplicity','e1-e5 signs'],root_rows)]:
    with open(name+'.csv','w') as f:
        out=csv.writer(f,lineterminator='\n');out.writerow(headers);out.writerows(rows)
print(len(seen),'labelled triangle-free graphs in',len(class_rows),'classes;',len(root_rows),'interior determinant roots, six feasible')
print('Gap .035 from zero on [.08,.112] for the smallest eigenvalue;',good,'matching types positive.')
print(cuts)
# Generic: target at t lies above H=0 and below a chord
# coordinates are (collision count, negative count) per unordered tuple.
T=Q(1,5);u=(s.sqrt(445)-20)/45;v=(s.sqrt(13)-2)/9
assert s.simplify(x.subs(l,u)-Q(2,21))==s.simplify(x.subs(l,v)-Q(1,15))==0
positive(-s.diff(x,l),0,T)
assert 0<u<Q(1,40)<Q('.08')<Q('.112')<v<T
def count(edge,w):
    e=sum(i*(i-1)//2 for i in w)
    return e,sum(w[i]*w[j] for i,j in G(edge))
def chord(N,a,b,A,B,allow=False):
    E,H=[math.comb(N,2)*z for z in (x,y)]
    e,h=count(*A);f,g=count(*B)
    for edges,w in [A,B]:
        assert sum(w)==N
        for j,p in enumerate(char(len(w),G(edges))):
            # only strict inside the allowed interval; matching handled separately
            if edges not in ('01 23',''):assert pos(p,a,b),(N,edges,p,a,b)
    positive((h*(f-E)+g*(E-e))/(f-e)-H,a,b)
    if not allow: positive(E-e,a,b)
    positive(f-E,a,b)
chord(7,Q(0),Q(1,40),('01 23',[2,2,1,1,1]),('',[7]),True)
for a,b,pattern in [('0','.109',('01 23',[2,2,1,1])),('.109','.12015',('01 02',[2,2,1,1])),('.12015','.123',('01 12 23',[1,2,2,1]))]:
    chord(6,Q(a),Q(b),('01 23',[2,1,1,1,1]),pattern)
chord(6,Q('.123'),Q('.179'),('01 12 23 34',[1,2,1,1,1]),('',[6]),True)
chord(5,Q('.178'),T,('01 12 23 34 04',[1]*5),('',[5]))
# Exceptional occupancies
tables=[
 [(0,'211111'),('','22111'),('01 23','22111')],
 [(1,'211121'),(1,'122111'),('','22211')],
 [(2,'211121'),(2,'122111'),('','22211')],
 [(3,'122111'),(3,'211211'),('','22211')],
 [(4,'111112'),('','22111'),('01 23','22111')],
 [(5,'121111'),('','22111'),('01 12 23 34 04','22111')]]
with open('phase.csv','w') as f:
    out=csv.writer(f,lineterminator='\n')
    out.writerow(['mask','left','right','edges','order','p','q','r','phase_center_approx'])
    for i,rows in enumerate(tables):
        a,b=cuts[i];N=8 if 1<=i<=3 else 7
        pts=[]
        for g,w in rows:
            assert sum(map(int,w))==N and (g=='' or g=='01 23' or g==i or (i==5 and b>Q('.165')))
            pts.append(count(graphs[g] if type(g)==int else g,list(map(int,w))))
        M=s.Matrix([[e,h,1] for e,h in pts]).T
        for p in M.inv()*s.Matrix([math.comb(N,2)*x,math.comb(N,2)*y,1]):
            positive(p,a,b)
        if i==0:
            positive(30-280*x-28*y,a,b)
            for comb in it.combinations(range(6),2):
                assert count(graphs[0],[1+(j in comb) for j in range(6)])[1]>=10
        else:positive((Q(1,14) if N==7 else Q(1,12))-x,a,b)
        out.writerow([masks[i],a,b,graphs[i],N,*[' '.join(map(str,p)) for p in pts],float((a+b)/2)])
print('PASS six generic chords and six exceptional triangles.')
m=Q('.996');e=Q(1,16)
assert 1-5*Q('.004')>0 and Q('.035')-5*Q('.004')==Q('.015')
assert 5*Q('.0015')/Q('.015')==Q(1,2)
cost=Q('.86')*(20*e*(1-m)+6*e**2+4*e**3+e**4)+Q('.72')*(2*e**2+e**4)
coef=Q('1.72')*m**2-Q('1.58')
assert 4*cost<coef<Q('.14') and Q('3.44')*m>Q('3.42')
print('First-order, quadratic and norm errors',cost,'<',coef/4)
