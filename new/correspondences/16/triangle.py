import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from panel import *
def trial(w):
    A,X,J=[w['prepared'][j]for j in (w['a'],7,w['j'])]
    V=w['start'].copy()
    for k,(i,j)in enumerate(w['path']):move(V,i,j,t=int(k+1!=len(w['path'])))
    assert grades(V)==w['prepared'] and X==J and hit(A,X) and not mul(A,A)
    assert all(not hit(v,y)for h,v in enumerate(V)if h not in [w['a'],7,w['j']] for y in [A,X])
    def obs(a,x,j):
        q=lambda y:mul(y,y)>>8
        return [hit(x,j),hit(a,j),hit(a,x),q(a),q(x),q(j),hit(a,A),hit(x,A),hit(j,X)]
    out=[]
    for b in [0,1]:
        r=[A,X^(A*b),J]
        for step in [None]+[e for e in product(range(3),repeat=2)if hit(r[e[0]],r[e[1]])]:
            h=r.copy()
            if step:move(h,*step)
            out.append((b,step,0 if not step else 1 if not b and step==(0,1) else 2,obs(*h)))
    return out
def good(z):return len(set((s,f) for s,f in z))==len(set(s for s,f in z))
def repairs(rr,k):
    return [m for m in range(1,1<<len(k)) if good([((b,v[0],mask(m,[v[j]for j in k])),t) for b,e,t,v in rr])]
if __name__=='__main__':
 c=Counter()
 for w in W:
    r=trial(w);q=mul(w['x'],w['x'])>>8
    p=repairs(r,[6,7,8]);u=repairs(r,[2,1,3,4,5])
    assert 7 in p and (14 in u)==(not q)
    assert not good([((b,tuple(v[:3])),t)for b,e,t,v in r])
    assert good([((b,tuple(v[:6])),t)for b,e,t,v in r])==(not q)
    c[q,tuple(p),tuple(u)]+=1
 print('q, entry masks, intrinsic masks, count',sorted(c.items()))
def anchored(w,z):
    A,X=w['start'][w['a']],w['x']
    q=mul(X,X)>>8
    out=[]
    for b,e,t,v in trial(w):
        h=[A,X^(A*b),X]
        if e:move(h,*e)
        out.append((b,e,t,v+[hit(y,z)for y in h]+[hit(h[0]^h[1],104)*q]))
    return out
if __name__=='__main__':
 sets={0:[],1:[]}
 for w in W:
    q=mul(w['x'],w['x'])>>8
    z=[221,181][q];r=anchored(w,z)
    assert F[z]==68+128*q and F[104]==128
    assert repairs(r,[2,1,9,10,11])==[14]
    assert good([((b,v[0],v[1]^v[3]^v[4]^v[12]),t) for b,e,t,v in r])
    assert all((v[1]^v[9]^v[10])==t0 for t0,(b,e,t,v) in zip([1,0,1,0,0,0,1,0,1,1,1,1],r))
    sets[q].append((w['start'][w['a']],w['x']))
 for q in sets:
    ok=[m for m in range(256)if all((m&v).bit_count()%2 for pair in sets[q] for v in pair)]
    print('common dual masks by square',q,ok)
 assert not any(all((m&v).bit_count()%2 for w in W for v in [w['start'][w['a']],w['x']])for m in range(256))
