"""Assemble universal upper certificates and independently check sharp obstructions."""
from graphs import cases
from span import *
from dual import separating
from scan import spectrum
from subprocess import check_output
from pathlib import Path
from functools import reduce
from operator import xor
def run(G,h,w):
    x=b=0;hits=[]
    for i in map(int,w):
        if (h>>i^(G[i]&x).bit_count())&1:
            b^=(G[i]&x&(-2<<i)).bit_count()%2
            hits.append(i)
            x^=1<<i
    return x,b,hits
def guards(G,h):
    return [h^sum(((g&x).bit_count()%2)<<i for i,g in enumerate(G)) for x in generators(G,h)[0]]
def request(G,C,r=0):
    return ' '.join(map(str,[len(G),40,21 if r else 23,*G,*C,sum(r<<(8*i) for i in range(len(G)) if r>>i&1)]))+'\n'
def verify(G,r,w):
    # Check the entire residual and trace by evaluating the quadratic directly.
    for h in range(1<<len(G)):
        assert run(G,h,w)[0]==r*((h&r).bit_count()%2)
    z=sum(run(G,(1<<i)^(1<<j),w)[1]^run(G,1<<i,w)[1]^run(G,1<<j,w)[1]
        for i,g in enumerate(G) for j in range(i) if g>>j&1)
    assert z%2==1
def main():
    profiles={};requests=[];V=[];bins=Counter()
    for n in (7,8):
        A=list(cases(n))
        hist,E=analyze(A)
        profiles[n]={str(k):v for k,v in sorted(hist.items())}
        assert max(l for _,l in hist)==(30 if n==7 else 36)
        if n==7:
            for G in E:
                r=next(i for i in range(1,128) if not any((i&g).bit_count()%2 for g in G))
                assert len(span(G,next(C for g,C in A if g==G)))==27
                requests.append(request(G,G,r));V.append((G,r))
        else:
            for G,C in A:
                if max(map(len,C))>=7:
                    h,l,M=separating(G,C)
                    if l==36:break
            assert h==1 and M==[1]+[0]*7
            requests.append(request(G,M))
    responses=check_output([sys.argv[1]],input=''.join(requests).encode()).decode().splitlines()
    assert len(V)==102 and len(responses)==103
    hard=[]
    for (g,r),line in zip(V,responses):
        w,count=line.split()
        verify(g,r,w)
        bins[len(w)]+=1
        hard.append([g,r,w,int(count)])
    g,r,w,count=max(hard,key=lambda x:len(x[2]))
    assert len(w)==55
    Y=guards(g,1);Z=squares(7)
    assert len(Y)==63 and rank([Z[y] for y in Y]+[trace(g)])==rank(Z[y] for y in Y)==21
    assert {run(g,y,w)[1] for y in Y}=={0,1}
    v,count=responses[-1].split()
    assert len(v)==36 and all(run(G,y,v)[0]==0 for y in range(256)) and run(G,1,v)[1]
    small=json.load(open('scan8.json'))
    for d in (4,6,8):
        peak=max(max(row[-1] or [0]) for name,group in small.items() if int(name.split('/')[1])<=d for row in group['rows'])
        assert peak=={4:12,6:28,8:28}[d]
    six=[18,37,10,20,9,2];order,loops=spectrum(six,1,True)
    assert order==51840 and len(loops[-1][1])==28
    print(json.dumps(dict(profiles=profiles,exceptionLengths=dict(sorted(bins.items())),exceptions=hard,
        seven=[g,r,w],eight=[G,v,int(count)],six=[six,loops],guards=Y),separators=(',',':')))
if __name__=='__main__':main()
