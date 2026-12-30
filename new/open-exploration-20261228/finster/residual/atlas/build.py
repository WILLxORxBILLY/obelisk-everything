"""Build an offline atlas and its exact data. Python >=3.10, standard library."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import lcm, prod
from pathlib import Path
import csv
import json
from random import Random
import sys

if not __debug__:
    sys.exit('Assertions must be enabled')
here = Path(__file__).parent

def pair(a,b):
    return sum(((a >> i) & 1)*((b >> (i^1)) & 1) for i in range(4)) % 2

stars = [list(w) for w in combinations(range(1,16),5)
         if all(pair(x,y) for x,y in combinations(w,2))]
assert len(stars)==6 and stars[0]==[1,2,7,11,15]
actors=[]
for a in range(16):
    perm=[stars.index(sorted(x ^ (a * pair(x,a)) for x in w)) for w in stars]
    assert all((perm[i]!=i)==(a in w) and perm[perm[i]]==i for i,w in enumerate(stars))
    actors.append(perm)
assert all(sum(p[i]==j for p in actors)==1+10*(i==j) for i,j in product(range(6), repeat=2))
assert all(sum(sum(pair(x,a) for x in w) for a in range(16))==40 for w in stars)

# Atom vectors are in the orthonormal Pauli axes. Coordinates use one common
# factor sqrt(2) for W and C, 1 for P and H. Costs here are scaled by 256.
def axes(ids):
    return [[s*int(j==i) for j in range(1,16)] for i in ids for s in (1,-1)]
V={'W':axes(stars[0]),'C':[[dict(zip(stars[0],s)).get(i,0) for i in range(1,16)]
                           for s in product((1,-1), repeat=5)],
   'P':axes(stars[0]),'H':axes(range(1,16))}
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def costs(k,x,y):
    z=dot(x,y)
    if k=='H' and z==0 and not pair(1+next(i for i,t in enumerate(x) if t),1+next(i for i,t in enumerate(y) if t)):
        return 12,16
    r=2 if k in ('W','C') else 1
    D=(r*dot(x,x)-1)*(r*dot(y,y)-1)
    s=4*max(0,(1+r*z)**2-D)
    return s,16*D+4*s
def avg(mat,weights):
    n=sum(weights)
    return tuple(Q(sum(weights[i]*weights[j]*c[b] for i,row in enumerate(mat)
                       for j,c in enumerate(row)),256*n*n) for b in range(2))
rows={}
for k,vs in V.items():
    mat=[[costs(k,x,y) for y in vs] for x in vs]
    assert all(sorted(row)==sorted(mat[0]) for row in mat)
    S,T=avg(mat,[1]*len(vs))
    rows[k]=dict(atoms=vs,costs=mat,S=S,T=T)
    print(k,'physical (S,T)',S,T,'pair counts',[(c,mat[0].count(c)) for c in sorted(set(mat[0]))])
assert [tuple(rows[k][j]*256 for j in ('S','T')) for k in V]==[
    (Q(16,5),Q(144,5)),(5,1316),(Q(24,5),Q(96,5)),(Q(112,15),Q(256,15))]
# Independent mixed pairs. W and P have h=1+sqrt(2)*dot. Balance signs
# before taking the two-root average, as D=0.
def cross(k,l):
    def f(x,y):
        if (k,l)==('W','P'):
            s=4*(1+2*dot(x,y)**2)
            return s,4*s
        return costs('H' if k=='H' else l,x,y)
    return tuple(Q(sum(f(x,y)[j] for x,y in product(V[k],V[l])),256*len(V[k])*len(V[l])) for j in (0,1))
curves={}
for k,l in ('HP','WP','WC'):
    mid=cross(k,l)
    coeff=[]
    for j,key in enumerate(('S','T')):
        a=rows[k][key]
        coeff.append([a,2*(mid[j]-a),a+rows[l][key]-2*mid[j]])
    curves[k+l]=coeff
    print(k+l,'physical cross',mid,'physical S,T coefficients',coeff)
assert [[1280*c for c in p] for p in curves['WP']]==[[16,24,-16],[144,-64,16]]
assert [[1280*c for c in p] for p in curves['WC']]==[[16,-32,41],[144,1152,5284]]
assert curves['HP']==[[Q(7,240),0,-Q(1,96)],[Q(1,15),0,Q(1,120)]]
assert -curves['WC'][0][1]/curves['WC'][1][1]==Q(1,36)
assert (rows['P']['S']-rows['W']['S'])/(rows['W']['T']-rows['P']['T'])==Q(1,6)
assert rows['W']['S']+rows['W']['T']/8==Q(17,640)
# Slight nonuniform reweightings of the ten atoms are samples, not optimizers.
rng=Random(444)
samples=[]
for i in range(38):
    r=1+i%7
    w=[rng.randint(10-r,10+r) for _ in V['W']]
    S,T=avg(rows['W']['costs'],w)
    assert S>rows['W']['S'] and T>rows['W']['T']
    samples.append(dict(weights=w,S=S,T=T))
def polynomial(k): return 1904*k*k+5272*k-2401
assert polynomial(Q(39816835,10**8))<0<polynomial(Q(39816837,10**8))
# Cap-four moment polytope. Solve every 3-column subsystem exactly.
def solve(idx):
    a=[[x**i for i in idx]+[b] for x,b in [(Q(1),1),(Q(3,8),Q(3,28)),(-Q(1,8),Q(1,28))]]
    for j in range(3):
        a[j]=[q/a[j][j] for q in a[j]]
        for i in range(3):
            if i!=j: a[i]=[p-a[i][j]*q for p,q in zip(a[i],a[j])]
    return [a[idx.index(i)][3] if i in idx else Q() for i in range(5)]
selectors={}
for idx in combinations(range(5),3):
    w=solve(idx)
    if min(w)<0: continue
    assert all(w[i]>0 for i in idx)
    key=''.join(map(str,idx))
    j=[Q(),Q(),Q(1)]
    law=[Q()]*3
    M=[[10,6,0],[8,6,2],[0,12,4]]
    for p in w:
        law=[a+p*b for a,b in zip(law,j)]
        j=[dot(j,r)/16 for r in zip(*M)]
    assert law==[Q(3,7),Q(3,7),Q(1,7)]
    bias=dot(w,[Q(5,8)**i for i in range(5)])
    mean=dot(w,range(5))
    d=[(1-bias)/6+int(i==0)*bias for i in range(6)]
    masses=[sum(d[i] for i,F in enumerate(stars) if e in F)/10 for e in range(1,16) for _ in (1,-1)]
    assert sum(masses)==1
    S,T=avg(rows['H']['costs'],masses)
    assert T==Q(1,15)+bias**2/120 and S+5*T/4==Q(9,80)
    mat2=[]
    for x in V['H']:
        row=[]
        for y in V['H']:
            row.append((20,64) if costs('H',x,y)==(12,16) else costs('W',x,y))
        mat2.append(row)
    s2,t2=avg(mat2,masses)
    assert t2==Q(37,240)-bias**2/24 and s2==Q(17,480)-11*bias**2/480
    selectors[key]=dict(p=w,mean=mean,bias=bias,changes=mean*5/16,edits=mean*5/2,S=S,T=T,S2=s2,T2=t2)
    print(key,'bias',bias,'requests',mean,'T1',T,'T2',t2)
assert list(selectors)==['013','014','023','024']
for k in ("014","023","024"):
    w1,w2=selectors["013"]["p"],selectors[k]["p"]
    D=lcm(*(x.denominator for x in w1+w2))
    assert prod(x**int(x*D) for x in w1)>prod(x**int(x*D) for x in w2)
assert min(selectors,key=lambda k:selectors[k]['mean'])=='023'
assert min(selectors,key=lambda k:selectors[k]['bias'])=='014'
print('PASS 6 frames, 16 permutations, 4 full pair matrices, 3 mixture families, 38 sampled laws, 10 selector systems')
data=dict(stars=stars,actors=actors,measures=rows,curves=curves,samples=samples,selectors=selectors,
          scales='S,T physical. Pair matrices 256 times physical. Polynomial coefficients in increasing order. W,C vectors multiplied by sqrt(2).')
data['baseline']={
    'origin':'3259233e29a166cc068d8f142115e262e0e11d33',
    'minimum_T':Q(1,15), 'projection_T':Q(3,40),
    'low_B_S_coefficients':[Q(9,80),-Q(5,4)],
    'word_T':Q(9,80), 'necessary_word_multiplier':[Q(1,36),Q(1,6)],
    'restricted_word_multiplier':[Q(1,8)+sign*Q(1,10**6) for sign in (-1,1)],
    'P_left_endpoint_polynomial':[-2401,5272,1904],
    'P_left_positive_root_bracket':[Q(39816835,10**8),Q(39816837,10**8)],
    'P_H_crossing':Q(5,4)
}
# Export a rational grid for ordinary plotting tools. Curves themselves
# are exact quadratic families, used directly by the interactive renderer.
with (here/'mixtures.csv').open('w',newline='') as f:
    csvout=csv.writer(f,lineterminator='\n')
    csvout.writerow(('family','added_mass','T','S','T_display','S_display'))
    count=0
    for k,p in curves.items():
        for u in sorted({Q(i,100) for i in range(101)}|({Q(16,41)} if k=='WC' else set())):
            S,T=[a+b*u+c*u*u for a,b,c in p]
            assert T>=Q(1,15) and S+5*T/4>=Q(9,80)
            assert S+T/8>=Q(17,640)  # finite grid only
            csvout.writerow((k,u,T,S,format(float(T),'.12g'),format(float(S),'.12g')))
            count+=1
print('PASS',count,'rational mixture rows')
raw=json.dumps(data,default=str,separators=(',',':'))
(here/'atlas.json').write_text(raw+'\n')
(here/'index.html').write_text((here/'source.html.in').read_text().replace('%%DATA%%',raw))
