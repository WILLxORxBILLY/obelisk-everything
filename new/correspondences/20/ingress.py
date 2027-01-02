"""Explicit reversible encoder for already acquired *addresses*, not a black-box acquisition."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from necklace import *
from engine import compiler,functools
def main():
    labels,_=build()
    code={k:v for v,k in bind(labels).items()}
    # Assign requested images by in-place swaps on the codomain of a total permutation
    p=list(range(32768));inverse=p[:];seq=[]
    for k,t in sorted(code.items()):
        a=p[k];b=inverse[t]
        if a!=t:
            seq.append((a,t));p[k],p[b]=t,a;inverse[t],inverse[a]=k,b
    assert all(p[i]==x for i,x in code.items()) and all(inverse[y]==i for i,y in enumerate(p))
    # Position 14 is data. Shift the scratch offset used in the 13-bit raw driver up one.
    def gates(i,j):
        path=[]
        for b in range(15):
            if not ((i^j)>>b&1):continue
            controls=[x for x in range(15)if x!=b]
            neg=[(x,)for x in controls if i>>x&1==0]
            chain=[];x=controls[0]
            for v,y in enumerate(controls[1:-1]):
                chain.append((x,y,v+15));x=v+15
            path.append(neg+chain+[(x,controls[-1],b)]+chain[::-1]+neg[::-1])
            i^=1<<b
        assert i==j
        return sum(path+path[-2::-1],[])
    hist=collections.Counter()
    for i,j in seq:hist.update(gates(i,j))
    print('15 wires plus 12 clean workers. Transpositions',len(seq),'gates',sum(hist.values()),'selector bits',sum(len(compiler.compile_bits(27,[g]))*c for g,c in hist.items()))
    print('lookup alternative: 8192 x 15 bits with two zero pads, or full permutation 32768 x 15')
if __name__=='__main__':main()
