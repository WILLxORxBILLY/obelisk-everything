from relink import *
def shapes(m,K):
    R=[]
    for d in itertools.product(range(6),repeat=m):
        if (sum(W[i][0] for i in d),sum(W[i][1] for i in d))==K: R.append([W[i] for i in d])
    return R
def go(a):
    A,B,n,mode=a; out=collections.Counter(); ex={}
    M2=(2*len(A))**2
    for w in range(6):
        w=W[w]
        for x in range(-4,5):
            for y in range(-4,5):
                if sq(x,y)>16: continue
                for ph in (0,1):
                    s=Net(); s.add(A,B,(0,0)); at=(x-w[0]*9-0,y-w[1]*9)
                    L=([(-w[0],-w[1])]*n,[w]*n); s.add(*(L if ph==0 else L),at); 
                    if ph: # the light one with its two halves the other way about in time: shift its bead sets
                        for i in range(2*len(A),len(s.q)): s.h[i]^=1
                    f=s.loops()
                    st=[l for l in f if l[0]==2*len(A)]; acts=0
                    for t in range(44): s.beat(); acts+=s.relink(mode=='both')
                    l=s.loops(); key=tuple(sorted((k,sq(*P)) for k,P in l))
                    if key==tuple(sorted((k,sq(*P)) for k,P in f)) and acts==0: out['passes by']+=1; continue
                    keep=[z for z in key if z[0]**2-z[1]==M2 and z[1]>0]
                    out[('SAME M, MOVING' if keep else 'other',key)]+=1; ex.setdefault(('SAME M, MOVING' if keep else 'other',key),(A,B,n,w,(x,y),ph,f,l))
    return out,ex
if __name__=='__main__':
    for m in (2,3):
        S0=[(A,B) for A in shapes(m,(0,0)) for B in shapes(m,(0,0))]
        for n in (1,2,3,4):
            for mode in ('both','active'):
                with Pool() as pool: R=pool.map(go,[(A,B,n,mode) for A,B in S0],1)
                c=sum((r[0] for r in R),collections.Counter()); ex={}
                for r in R:
                    for k,v in r[1].items(): ex.setdefault(k,v)
                good=[(k,v) for k,v in c.items() if k[0]=='SAME M, MOVING']
                print('still string of',2*m,'links, light of',2*n,mode,': shapes',len(S0),'hits',sum(v for k,v in c.items() if k!='passes by'),'same M and moving:',sum(v for k,v in good),good[:3],flush=True)
                if good: print('   e.g.',ex[good[0][0]])
