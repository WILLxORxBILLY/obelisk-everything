from fractions import Fraction as Fr
import math
def rank(rows):
    M=[r[:] for r in rows]; rk=0; ncol=len(M[0]) if M else 0
    for c in range(ncol):
        piv=next((r for r in range(rk,len(M)) if M[r][c]!=0),None)
        if piv is None: continue
        M[rk],M[piv]=M[piv],M[rk]
        pv=M[rk][c]
        for r in range(len(M)):
            if r!=rk and M[r][c]!=0:
                f=M[r][c]/pv
                M[r]=[a-f*b for a,b in zip(M[r],M[rk])]
        rk+=1
        if rk==len(M): break
    return rk
def matmul(A,B):
    Bt=list(zip(*B)); return [[sum(a*b for a,b in zip(r,c)) for c in Bt] for r in A]
def build(N,p=Fr(1,2)):
    places=[(i,j) for i in range(1,N+1) for j in range(0,N) if i+j>=N]
    idx={pl:k for k,pl in enumerate(places)}; P=len(places)
    Cs=[[Fr(0)]*P for _ in range(N+1)]; Ct=[[Fr(0)]*P for _ in range(2*(N+1))]; Cm=[[Fr(0)]*P for _ in range(N+1)]
    for (i,j),k in idx.items():
        dn,ac=i,N-j
        Cs[dn][k]+=p; Cs[ac][k]+=1-p
        Ct[dn][k]+=1; Ct[N+1+ac][k]+=1
        for q in range(ac,dn+1): Cm[q][k]+=Fr(1,dn-ac+1)
    return places,idx,Cs,Ct,Cm
for N in (6,10,14):
    places,idx,Cs,Ct,Cm=build(N); P=len(places)
    cols=sorted({i for i,j in places}); rows=sorted({j for i,j in places})
    A=[[Fr(0)]*(len(cols)+len(rows)) for _ in range(P)]
    for (i,j),k in idx.items(): A[k][cols.index(i)]=Fr(1); A[k][len(cols)+rows.index(j)]=Fr(1)
    rs,rt,rm=rank(Cs),rank(Ct),rank(Cm)
    print(f"N={N}: places={P}  patches that receive={sum(1 for r in Cs if any(r))}  arrives at A={sum(Cs[0])}")
    print(f"   rank: sharp, headings not told apart={rs}; sharp, headings told apart={rt}; spread over strip={rm}   destroyed dims: {P-rs}, {P-rt}, {P-rm}")
    print(f"   two-profile fields dim={rank(A)}; seen when headings told apart={rank(matmul(Ct,A))}; seen when not={rank(matmul(Cs,A))}")
    worst=0; cnt=0
    for (i,j) in places:
        sq=[(i,j),(i+1,j),(i,j+1),(i+1,j+1)]
        if all(s in idx for s in sq):
            v=[Fr(0)]*P; v[idx[sq[0]]]=1; v[idx[sq[1]]]=-1; v[idx[sq[2]]]=-1; v[idx[sq[3]]]=1
            for C in (Cs,Ct):
                worst=max(worst,max(abs(sum(a*b for a,b in zip(r,v))) for r in C))
            cnt+=1
    per=[sum(1 for x in Cs[k] if x) for k in range(1,N+1)]
    print(f"   unit-square (+,-,-,+) patterns: {cnt}; largest arrival any produces: {worst}; places summed per patch: min {min(per)} max {max(per)}")
# the loop, floats
N=12; places,idx,Cs,Ct,Cm=build(N); P=len(places)
C=[[float(x) for x in r] for r in Cs]; rho=0.6
def T(e):
    arr=[sum(c*x for c,x in zip(r,e)) for r in C]
    return [sum(C[k][q]*rho*arr[k] for k in range(N+1)) for q in range(P)]
v=[1.0]*P
for _ in range(300):
    w=T(v); lam=math.sqrt(sum(x*x for x in w)/sum(x*x for x in v)); n=math.sqrt(sum(x*x for x in w)); v=[x/n for x in w]
gain=1.6/lam; e=[0.3]*P
for _ in range(4000): e=[math.tanh(gain*x) for x in T(e)]
back=[math.atanh(x)/gain for x in e]
print(f"loop N={N}: top value of round trip={lam:.4f}; gain x top=1.6; lit pattern max={max(e):.3f} min={min(e):.3f}")
worst=0.0
for (i,j) in places:
    sq=[(i,j),(i+1,j),(i,j+1),(i+1,j+1)]
    if all(s in idx for s in sq):
        worst=max(worst,abs(back[idx[sq[3]]]-back[idx[sq[1]]]-back[idx[sq[2]]]+back[idx[sq[0]]]))
print(f"   what comes back to the lit pattern: largest unit-square increment={worst:.1e}")
# one profile used twice: back(i,j)=c(i)+c(N-j), c(k)=rho*p*arrival(k)
arr=[sum(c*x for c,x in zip(r,e)) for r in C]; c=[rho*0.5*a for a in arr]
print(f"   back(i,j) - [c(i)+c(N-j)] largest = {max(abs(back[k]-(c[i]+c[N-j])) for (i,j),k in idx.items()):.1e}   ({P} places fixed by a profile of {N} numbers)")
# heading mix
for a in (0,0.25,0.5,0.75,1): print(f"   heading mix a={a}: determinant {1-2*a}")
