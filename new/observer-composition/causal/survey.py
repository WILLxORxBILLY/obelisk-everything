import sys,itertools,json
from pathlib import Path
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'receipt/law'))
from check import *
ref=[(1,32),(4,8),(10,16),(6,10),(4,26)]
def sub(S):
 z=nd(6)
 for a,b in S:z&=bitset(6,wedge(6,a,b))
 return z
def indices(S):
 while S:
    b=S&-S;yield b.bit_length()-1;S-=b
def tests(S):
 R={}
 for u,v in combinations(range(1,64),2):
    H=bitset(6,wedge(6,u,v))&S
    if H and H!=S:R.setdefault(H,(u,v))
 return R
def bases(aff):
 Z=[0];A=[]
 for x in sorted(aff):
    if x not in Z:A.append(x);Z.extend(i^x for i in Z[:])
 return A,Z
def init():
 U=sub(ref)
 R=tests(U)
 S=list(indices(U))
 A,Z=bases([i^656 for i in S])
 m={z:i for i,z in enumerate(Z)}
 V=sum(1<<m[x^656] for x in S)
 def compress(g):return sum(1<<m[x^656] for x in indices(g))
 return V,{compress(g):v for g,v in R.items()},A,Z
if __name__=='__main__':
 V,R,A,Z=init()
 print(len(R),V.bit_count(),len(Z),A)
 print(Counter((t.bit_count(),(V^t) in R) for t in R))
 print(len(set(x^y for x in indices(V) for y in indices(V))))
 print(len(set(u for u in R if (V^u) in R)))
 print([hex(x) for x in A])
 print(Counter((u&15).bit_count() for u in indices(V)))
