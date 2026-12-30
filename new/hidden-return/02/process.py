"""Exact path, filter, reverse-channel, observation span and service controls."""
from fractions import Fraction as F
from itertools import product
from gates import move,bit,write,G,dot
from math import prod
from pathlib import Path
import json
T=6
R=[F(1),F(293,294),F(3,4),F(2,3),F(1,2),F(1,4),F(0)]
states=range(8)
def init(c):
    return [F(1+c*(-1)**(x.bit_count()),8) for x in states]
def kernel(p,pulse=False):
    def entry(x,y):
        if y//2!=move(x//2): return F(0)
        k=x%2 ^ (int(pulse)*(x>>2))
        return (1-p)/2+p*(y%2==k)
    return [[entry(x,y) for y in states] for x in states]
def step(a,M):
    return [dot(a,col) for col in zip(*M)]
def norm(a):
    return [v/sum(a) for v in a]
def tv(a,b):return sum(abs(i-j) for i,j in zip(a,b))/2
def rev(a,M):
    b=step(a,M)
    B=[[a[x]*M[x][y]/b[y] if b[y] else F(0) for x in states] for y in states]
    for x,y in product(states,repeat=2):
        assert a[x]*M[x][y]==b[y]*B[y][x]
    assert step(b,B)==a
    return B

def run(c,p,pulse):
    M=[kernel(p,pulse and t==0) for t in range(T)]
    prior=[init(c)]
    f=[norm([a*(x>=4) for x,a in enumerate(prior[0])])]
    back=[[F(x%2) for x in states]]
    reverse=[]
    for m in M:
        reverse.append(rev(f[-1],m))
        prior.append(step(prior[-1],m))
        f.append(step(f[-1],m))
    for m in M[::-1]:
        back.insert(0,[dot(row,back[0]) for row in m])
    smooth=[norm([u*v for u,v in zip(row,b)]) for row,b in zip(f,back)]
    # f is the forecast from the first keep. Assimilate the second keep at the terminal tick.
    for t in range(T): assert step(smooth[t+1],reverse[t])==smooth[t]
    for t in range(T+1):
        assert dot(f[t],back[t])==F(1,2)
        assert sum(smooth[t][1::2])==(1+(-1 if not t and pulse else 1)*p**(T-t))/2
        assert sum(prior[t][1::2])==F(1,2)
        assert tv(prior[t],init(-0))==abs(c)*p**t/2
    return prior,f,back,smooth,M,reverse

def exhaustive(c,p,pulse):
    prior,f,back,smooth,M,_=run(c,p,pulse)
    # Path oracle enumerates the unobserved cases and actual service calls.
    rows=[[F(0)]*8 for _ in prior]
    def visit(a,k,w,path):
        path=path+[2*a+k]
        if len(path)==T+1:
            if k:
                for row,x in zip(rows,path): row[x]+=w
            return
        k^=int(pulse and len(path)==1)*(a>>1)
        for same,b,r in [(0,0,p),(1,0,(1-p)/2),(1,1,(1-p)/2)]:
            if r:
                turn=same & (b^k)
                visit(move(a),k^turn,w*r,path)
    for x in range(4,8):
        if prior[0][x]:visit(x//2,x%2,prior[0][x],[])
    assert all(sum(a)==F(1,4) for a in rows)
    assert [norm(a) for a in rows]==smooth

def geometry(a,g):
    m=[1-8*a[2*j+1]*bit(g,j) for j in range(4)]
    d=abs(sum(m)/4)
    U=sum(1-v*v for v in m)/4
    V=sum(v*v for v in m)/4-d*d
    assert d*d+U+V==1 and 0<=U<=1 and V>=0
    return d,U,V,1-V

def rank_and_classes(p,menu):
    # Responses are read before the selected update.
    options={'blind':[(lambda x:0,False)],
             'K':[(lambda x:x%2,False)],
             'VK':[(lambda x:x%2*(x//2%2),False)],
             'pair':[(lambda x:x%4,False)],
             'switch':[(lambda x:x%2,g) for g in (False,True)]}[menu]
    ops=[]
    for obs,pulse in options:
        for o in set(map(obs,states)):
            ops.append([row if obs(x)==o else [F(0)]*8
                        for x,row in enumerate(kernel(p,pulse))])
    basis={}
    def insert(v):
        for i in states:
            if not v[i]: continue
            if i in basis:v=[a-v[i]*b for a,b in zip(v,basis[i])]
            else:
                basis[i]=[a/v[i] for a in v]
                return
    insert([F(1)]*8)
    ranks=[]
    while len(basis) not in ranks:
        ranks.append(len(basis))
        for v in list(basis.values()):
            for m in ops:insert([dot(row,v) for row in m])
    classes=list(zip(*basis.values()))
    def partition(keys):
        return sorted({tuple(x for x in states if keys[x]==k) for k in keys})
    pred=partition(classes)
    blocks=[tuple(states)]
    while True:
        new=partition([(i,tuple(sum(m[x][y] for y in b) for m in ops for b in blocks))
                      for x in states for i,B in enumerate(blocks) if x in B])
        if new==blocks:break
        blocks=new
    assert pred==blocks
    return dict(rho=p,menu=menu,classes=len(pred),rank=len(basis),
                steps=' '.join(map(str,ranks)),blocks=' '.join(''.join(map(str,b)) for b in pred))

def service():
    rows=[]
    for p in [F(1),F(1,2),F(1,294)]:
        for h in range(9):
            s=p*h/8
            best=0
            for probs in product(range(5),repeat=4):
                # probability of output one on match, indexed by k,b
                succ=[p*(4-probs[i]+probs[i+1])/8 for i in (0,2)]
                if min(succ)<s:continue
                r=abs(1-p+p*(sum(probs[2:])-sum(probs[:2]))/8)
                best=max(best,r)
            assert best==min(1,1+p-2*s)
            rows.append(dict(match=p,guarantee=s,retention=best))
    write('service',rows)
    print('service grid: 27 optima over 625 controls each')
def generate():
    ranks=[rank_and_classes(p,m) for p in R for m in ['blind','K','VK','pair','switch']]
    write('classes',ranks)
    panel=[];geo=[];edges=[];laws=[]
    for c,p,action in product([F(1),F(-1),F(1,2),F(-1,2),F(0)],R,[0,1]):
        prior,f,b,s,M,B=run(c,p,action)
        if p in [1,F(3,4),0] or c==1:exhaustive(c,p,action)
        for t,a in enumerate(prior):
            tag=dict(c=c,rho=p,pulse=action,t=t)
            q=(1+abs(c)*p**t)/2
            laws.append(dict(**tag,TV=2*q-1,entropy=f'h2({q})',q=q,
                             K_forecast=sum(f[t][1::2]),K_smooth=sum(s[t][1::2])))
            for x in states:
                panel.append(dict(**tag,x=x,law=a[x],forecast=f[t][x],
                                  backward=b[t][x],smooth=s[t][x]))
                if t<T:
                    for y in states:
                        if M[t][x][y]:
                            edges.append(dict(**tag,x=x,y=y,P=M[t][x][y],
                                    reverse=B[t][y][x] if f[t+1][y] else 'NA',
                                    smoothed_mass=B[t][y][x]*s[t+1][y]))
            for g in range(7):
                d,u,v,r=geometry(a,g)
                geo.append(dict(**tag,gate=G[g],d=d,U=u,V=v,r2=r))
    for name,items in [('laws',laws),('states',panel),('geometry',geo),('edges',edges)]:
        write(name,items)
        print(name,len(items))
    service()
    for p in R:
        P=kernel(p)
        U=init(F(0))
        B=rev(U,P)
        for x in states:
            assert step(P[x],B)==[F(x==j)*p*p+(1-p*p)/2*(j//2==x//2) for j in states]
    print("exact paths, posterior, adjoints, minimal classes and geometry passed")
if __name__=='__main__':generate()
