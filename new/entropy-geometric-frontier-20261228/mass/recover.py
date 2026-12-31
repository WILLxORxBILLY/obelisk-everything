"""Calibration without supplied mass numbers. Every test uses the same input law."""
import runpy
from pathlib import Path
globals().update({k:x for k,x in runpy.run_path(str(Path(__file__).with_name("mass.py"))).items() if not k.startswith('_')})
def label(slots,series):
    return [sum(series[(i+d)%512]<<j for j,d in enumerate(slots))for i in I]
def spectrum(G):
    return [sum(x*inv(parity(u&t))for x,t in zip(f,G))for u in range(8)]
def early(series):
    for end in range(2,18):
        out=[]
        for x,y in combinations(range(end),2):
            k=[x,y,end]
            cs=spectrum(label(k,series))
            if all(cs[1:]):out.append(dict(offsets=k,C=cs))
        if out:return out
bit=[(1-x)//2 for x in f]
P=early(bit)
Q0=early(s)
print('First three one-bit writes with complete contrast',P)
print('First three raw sign writes',Q0)
assert P[0]==dict(offsets=[1,3,5],C=[0,16,44,-4,20,4,8,-8])
assert Q0[0]==dict(offsets=[1,2,4],C=[0,-36,-8,4,32,4,-40,12])
G=label(P[0]['offsets'],bit)
assert sorted((x^g,i)for x in range(8)for i,g in enumerate(G))==[(x,i)for x in range(8)for i in I]
S=[i for i in range(286)]
def window(i):return [(i+j)%286 for j in range(17)]
allflags=list(map(window,S))
assert allflags[269]==list(range(269,286)) and set(allflags[269]).isdisjoint(allflags[0])
assert set(Counter(k for row in allflags for k in row).values())=={17}
assert sorted((i*17)%286 for i in S)==S
def marks(flat):
    F=sum(flat)
    y=[sum(flat[i] for i in flag) for flag in allflags]
    assert sum(y)==17*F
    assert all(y[(i+1)%286]-y[i]==flat[(i+17)%286]-flat[i]for i in S)
    return [F-2*s for s in y]
# A naive design: every one-for-one replacement leaves |b| constant.
m=[Q(4)]*269+[Q(67)]*17
assert 269*4-17*67==-63 and -63+2*(67-4)==63
assert max(abs(x) for x in marks(m))>63
print('Single exchanges all pass the unsigned comparison at weights 4:67. Two disjoint exchanges give',-63+4*63)
# A kernel for a design missing a single window. Solve for a signed flat correction
# with Bz zero on every window but row zero. A one-dimensional perturbation of
# the shell parameter later restores total mass.
# Bz=252*e0 => sum(z)=1. window sums (1-252*[i=0])/2.
z=[None]*286
z[0]=Q(0)
for k in range(285):
    i=k*17%286
    z[(i+17)%286]=z[i]+126*((i==0)-((i+1)%286==0))
off=(1-sum(z))/286
z=[q+off for q in z]
assert marks(z)==[252]+[0]*285 and sum(z)==1
aa,bb=shell(Q(9,8)+Q(1,10**8))
flat=[bb/252+(1-aa-286*bb/252)*q for q in z]
assert min(flat)>0 and sum(flat)==1-aa
assert [i for i,b in enumerate(marks(flat))if R(aa,b)!=0]==[0]
print('Remove any one window. Explicit positive impostor up to relabeling',min(flat),max(flat))
def observed(a,p,g):
    C=[[Q(0),Q(0)]for _ in range(8)]
    for i in I:
        for j,row in enumerate(p):
            d=C[j^g[i]]
            d[0]+=row[i];d[1]+=row[i]*f[i]
    return sum(z for w,z in C),sum(z*z/w for w,z in C)
def test(M):
    a,b,z,q=M['a'],M['b'],M['z'],M['w']
    flat=[Q(x)for x,n in M['flats'] for _ in range(n)]
    p=[[w*((1-t)/512+t*(i==0)) for i in I] for w,t in zip(q,z)]
    u,v=observed(a,p,[0]*512)
    D=marks(flat)
    assert b==D[269] and u==0 and R(a,b,u,v)==0
    count=sum(R(a,y,u,u*u)==0 for y in D)
    anchors=sum(R(a,D[i],-u,u*u)==0 for i in (269,0))
    up,vp=observed(a,p,G)
    assert u==up
    post=R(a,b,up,vp)
    assert (count==286 and anchors==2 and post==0)==(M['name']=='Counted')
    print(M['name'],'coarse flags',count,'complements',anchors,'routed residual',post)
    return dict(count=count,anchors=anchors,post=post,coarse=R(a,b,u,u*u))
M=json.loads(Path("mass.json").read_text())['models']
for item in M:
    for key in ('a','b','v'):item[key]=Q(item[key])
    for key in ('w','z'):item[key]=list(map(Q,item[key]))
tests=list(map(test,M))
# Exact losses for single-mode tilts, no rounded crossing comparisons.
for e in range(1,8):
    q=[Q(1,8)+Q(inv(parity(i&e)),16)for i in range(8)]
    u,v=observed(A,[[w/512]*512 for w in q],G)
    hist=[G.count(i)for i in range(8)]
    L=sum(h*inv(parity(i&e))for i,h in enumerate(hist))
    assert v==Q(P[0]['C'][e]**2,4*512**2-L**2)>0 and u==0
    assert R(A,B,u,v)>0
    print('contrast',e,'conditional squared prediction',v)
save('recover',dict(four=P,sign=Q0,combinations=G,flags=allflags,tests=tests,kernel=z))
print('PASS')
