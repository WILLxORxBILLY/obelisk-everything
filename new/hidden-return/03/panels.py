"""Exact state posteriors and pullbacks for the public atlas."""
from fractions import Fraction as Q
from pathlib import Path
from recovery import write
from machines import machines
import csv,json
from itertools import product

def rows(name):
    return list(csv.DictReader(Path('data/'+name+'.csv').open()))
def turn(a):return [0,3,1,2][a]
def norm(x):return [a/sum(x) for a in x]
def forecast(mode,q,a,pulse):
    k0=(a//2)^(a%2)
    p=[Q(3,4) if k==k0 else Q(1,4) for k in range(2)]
    if mode=='signed':p=[Q(2,3),Q(1,3),Q(0),Q(0)]
    if mode in machines:
        d=len(machines[mode])//2
        p=[p[x//d] if x%d==0 else Q(0) for x in range(2*d)]
    n=len(p);L=range(n)
    sign=lambda x:x//(n//2) if mode in machines else x%2
    A=[a];f=[p];P=[]
    for t in range(6):
        M=[[Q(0) for _ in L] for _ in L]
        for x in L:
            if mode in machines:
                M[x][x]+=1-q
                M[x][machines[mode][x]]+=q
            elif mode=='pulse':
                i=x^((A[t]>>1)*pulse)
                M[x][i]=1-q;M[x][1-i]=q
            elif mode=='signed':M[x][x^((x%2)*2)]=Q(1)
            else:M[x][x]=Q(1)
        P.append(M)
        f.append([sum(f[-1][x]*M[x][y] for x in L) for y in L])
        A.append(A[-1] if mode in ('cycle','signed') else turn(A[-1]))
    b=[[Q(sign(x)) for x in L]]
    for M in P[::-1]:b.insert(0,[sum(M[x][y]*b[0][y] for y in L) for x in L])
    s=[norm([u*v for u,v in zip(row,lik)]) for row,lik in zip(f,b)]
    rev=[[[M[x][y]*f[t][x]/f[t+1][y] if f[t+1][y] else Q(0) for x in L] for y in L] for t,M in enumerate(P)]
    for t in range(6):
        assert all(sum(s[t+1][y]*rev[t][y][x] for y in L)==s[t][x] for x in L)
    return dict(A=A,K=list(map(sign,L)),f=f,s=s,b=b,P=P,rev=rev)
def generate():
    repo={}
    for mode in [*machines,'pulse','signed','cycle']:
        for q,a,u in product(map(Q,(['0'] if mode=='pulse' else [])+['1/588','1/8','1/4','1/3','1/2']),range(4),range(2 if mode=='pulse' else 1)):
            repo[f'{mode}|{q}|{a}|{u}']=forecast(mode,q,a,u)
    Path('data/paths.json').write_text(json.dumps(repo,default=str,separators=(',',':'))+'\n')
    print('posterior and reverse checks for',len(repo),'six-dispatch paths')
if __name__=='__main__':generate()
