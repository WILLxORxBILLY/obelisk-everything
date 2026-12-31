"""Separate replay from published strings. No imports from the constructors or their moment code."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import json

def load(name):
    return json.loads(Path('data',name+'.json').read_text())

def product_cells(row):
    actual=list(map(F,row['x']))
    p=row['minimum']
    tests=[(0,1,0),(0,2,0),(1,2,0),(2,2,1),(0,0,1),(1,1,1),(0,2,1),(1,2,1),(2,0,1),(2,1,1)]+[(0,1,t) for t in range(1,p)]
    assert len(actual)==10
    for (a,b,j),z in zip(tests,actual+[actual[0]]*(p-1)):
        obs=[F(0)]*4
        for v,*w in row['plans']:
            assert all(set(word)<=set('+-') and len(word)==p for word in w) and F(v)>0
            for s in (0,1):
                for i in range(p):
                    key=2*((w[a][i]=='+')^s)+((w[b][(i+j)%p]=='+')^s)
                    obs[key]+=F(v)/(2*p)
        assert obs==[(1+z)/4,(1-z)/4,(1-z)/4,(1+z)/4]
    return len(tests)

def check_profiles(a,b):
    for i in range(6):
        for j in range(6):
            assert Counter((w[i],w[j]) for w in a)==Counter((w[i],w[j]) for w in b)
    assert all(w[:3].count('-')%2==0 and w[3:].count('-')%2==0 for w in a)
    assert all(w[:3].count('-')%2==1 and w[3:].count('-')%2==1 for w in b)
    assert len(set(a))==len(set(b))==16

def check_tags(row):
    # Infer incompatibilities from collisions seen by the verifier even given delay.
    H,L=row['h'],row['L']
    worlds=[(u,(u+2*d*s)%H,d,s) for u in range(H) for d in range(1,L+1) for s in (0,1)]
    neighbors=[set() for _ in range(H)]
    lookup={}
    for u,v,d,s in worlds:
        key=(row['tags'][u],v)
        assert lookup.setdefault(key,u)==u
        for r,w,t,b in worlds:
            if v==w and t==d and b!=s:neighbors[u].add(r)
    def possible(k,history=()):
        i=len(history)
        if i==H:return True
        return any(possible(k,history+(c,)) for c in range(min(k,max(history,default=-1)+2))
                   if all(history[j]!=c for j in neighbors[i] if j<i))
    n=len(set(row['tags']))
    assert n==row['colors'] and not possible(n-1)

total=sum(product_cells(row) for row in load('region'))
assert total==756
service=load('service')
check_profiles(service['plus'],service['minus'])
for row in service['tags']:check_tags(row)
print(total,'whole pair tables, all profile pairs and',len(service['tags']),'receipt minima independently verified')
