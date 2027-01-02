from stable import *
dot2=lambda a,b:2*(a[0]*b[0]+a[1]*b[1])-(a[0]*b[1]+a[1]*b[0])        # twice the product, unit ways
def turns(s):
    """beads of the set that is to move next, side by side along r: if both ways at each bead have the part +1 along r at the one and -1 at the other, all four are turned by r. That is: coming together, the two beads change places; going apart, each goes one link further out; their neighbours stay"""
    act=[i for i in range(len(s.q)) if s.h[i]==s.t%2]; at=collections.defaultdict(list); c=0
    for i in act: at[s.q[i]].append(i)
    ways=lambda i:((s.q[s.n[i]][0]-s.q[i][0],s.q[s.n[i]][1]-s.q[i][1]),(s.q[s.p[i]][0]-s.q[i][0],s.q[s.p[i]][1]-s.q[i][1]))
    pairs=[]
    for i in act:
        if len(at[s.q[i]])>1: continue
        for r in W[:3]:
            l=at.get((s.q[i][0]+r[0],s.q[i][1]+r[1]),())
            if len(l)!=1: continue
            j=l[0]; a=[dot2(w,r) for w in ways(i)]; b=[dot2(w,r) for w in ways(j)]
            if a[0]==a[1] and b[0]==b[1] and a[0]==-b[0] and abs(a[0])==1: pairs.append((i,j,r if a[0]==1 else (-r[0],-r[1])))
    n=collections.Counter(k for p in pairs for k in p[:2])
    for i,j,r in pairs:
        if n[i]==n[j]==1: s.q[i]=(s.q[i][0]+r[0],s.q[i][1]+r[1]); s.q[j]=(s.q[j][0]-r[0],s.q[j][1]-r[1]); c+=1
    return c
def two2(a):
    seed,mode=a; rng=random.Random(seed); A,B,K=draw((2,3,4),rng,True); C,D,Q=draw((3,4,5,6,7),rng,False); s=Net(); s.add(A,B,(0,0)); s.add(C,D,(2*Q[0]+rng.randrange(-3,4),2*Q[1]+rng.randrange(-3,4))); f=s.loops(); tu=re=0
    tot=lambda l:(sum(n for n,P in l),sum(P[0] for n,P in l),sum(P[1] for n,P in l)); good=True
    for t in range(70):
        tu+=turns(s); s.beat()
        if mode=='with relinking': re+=s.relink(False)
    l=s.loops(); good=tot(l)==tot(f) and all(sq(s.q[s.n[i]][0]-s.q[i][0],s.q[s.n[i]][1]-s.q[i][1])==1 for i in range(len(s.q))); return tu,re,f,l,seed,good
if __name__=='__main__':
    for mode in ('turns only','with relinking'):
        with Pool() as pool: R=pool.map(two2,[(k,mode) for k in range(24000)],300)
        print(mode,'| N, P of both together kept and every link one long in all:',all(r[5] for r in R)); c=collections.Counter(); ex={}
        for tu,re,f,l,k,_ in R:
            if not tu: c['no turn']+=1; continue
            still=[z for z in f if z[1]==(0,0)][0]; M2=still[0]**2; push=[z for z in l if z[1]!=(0,0) and z[0]**2-sq(*z[1])==M2]; pre=[z for z in f if z[1]!=(0,0) and z[0]**2-sq(*z[1])==M2]
            moved=[z for z in l if z[0]==still[0] and z[1]!=(0,0)] and still not in l
            k2='PUSHED, SAME M' if len(push)>len(pre) and still not in l else 'the still one goes, its N the same, M less' if moved else 'same strings' if l==f else 'other'; c[k2]+=1; ex.setdefault(k2,(f,l,k))
        print('   ',dict(c)); print('   ',{k:v for k,v in ex.items() if k not in('same strings','other')},flush=True)
        P=[(f,l,k) for tu,re,f,l,k,_ in R if tu and [z for z in l if z[1]!=(0,0) and z[0]**2-sq(*z[1])==[y for y in f if y[1]==(0,0)][0][0]**2] and not [z for z in f if z[1]!=(0,0) and z[0]**2-sq(*z[1])==[y for y in f if y[1]==(0,0)][0][0]**2] and [y for y in f if y[1]==(0,0)][0] not in l]
        print('    pushed with the same M:',len(P),P[:4])
