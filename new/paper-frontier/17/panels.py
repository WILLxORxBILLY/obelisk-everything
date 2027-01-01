import sys,itertools,json,collections
from pathlib import Path
sys.path[:0]=[str(Path(__file__).resolve().parent),'../16']
from joint import L,b,edge,rank,dot,parity,bits
C=itertools.combinations
B=[[b(8,x,y) for y in range(256)]for x in range(256)]
A=[set(x^y for x,y in C(X,2)) for X in L]
U=sorted(set.union(*A))
P=sorted(set.union(*[set((x,y)for x,y in C(sorted(Y),2)if not B[x][y])for Y in A]))
def Q(x):return (x.bit_count()+sum(B[1<<i][1<<j] for i,j in C(bits(x),2)))%2
def graph(charge):
 E=[edge(x,x^y)for x in range(256) if Q(x)==charge for y in U if B[x][y]and x<(x^y)]
 I={e:i for i,e in enumerate(E)}
 F=[]
 for a,c in P:
    for x in range(256):
        if Q(x)==charge and B[x][a] and B[x][c]and x<min(x^a,x^c,x^a^c):
            f=[x,x^a,x^a^c,x^c]
            F.append(tuple((I[edge(i,j)],1 if i<j else -1)for i,j in zip(f,f[1:]+f[:1])))
 return E,I,F
def tree(E):
 d={}
 for i,(x,y) in enumerate(E):
    d.setdefault(x,[]).append((i,y))
    d.setdefault(y,[]).append((i,x))
 T=set();todo=[];components=[]
 while d:
    todo.append(min(d));V=[]
    while todo:
        x=todo.pop(0);V.append(x)
        for i,y in d.pop(x):
            if y in d and y not in todo:T.add(i);todo.append(y)
    components.append(V)
 return T,components
def square(t,a,c):return [t,t^a,t^a^c,t^c]
def around(f):return zip(f,f[1:]+f[:1])
def addresses(chart):
 for a,c in C(sorted(chart),2):
    if not B[a][c]:
        for t in range(256):
            if B[t][a] and B[t][c] and t<min(t^a,t^c,t^a^c):
                yield t,a,c
settings={int(k):v for k,v in json.load(open('settings.json')).items()}
def move(t,a,p,s,strip=False):
 x,y,f=settings[a]
 return t^a,p^x,s^dot(p,y)^(0 if strip else dot(t,f))
