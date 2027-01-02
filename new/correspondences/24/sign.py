import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from panel import *
roots=[0]+[1<<i for i in range(16)]+[3]
def compiled(g):
    eta=[(r&((1<<j)-1))|1<<j for j,r in enumerate(g)]
    def pair(x,y,a):return (mask(x&255,a)&(y>>8)).bit_count()%2
    def turn(i,z,inv=0):
        t=roots[i];x=z&65535
        if not (pair(x,t,g)^pair(t,x,g)):return z
        p=pair(t,x,eta)^((mask(t>>8,eta)&x).bit_count()%2)
        h=1+pair(t,t,g)+pair(x,x,g)-pair(t^x,t^x,g)
        assert h in (0,2)
        return z^t^((p^(h//2)^inv)<<16)
    return turn
def follow(step,seed,w,inv=0):
    for i in w:seed=step(i,seed,inv)
    return seed
def main():
    import itertools
    pair=[compiled(g)for g in (E,U)]
    menu={}
    for line in open('words.tsv'):
        a,b,seed,*w=map(int,line.split())
        z=[follow(t,roots[seed],w)for t in pair]
        assert all((x&65535)==word(a,b) for x in z)
        # Repair each remaining sign by a pair of like hot turns
        for n in range(3):
            for extra in itertools.combinations(range(1,18),n):
                tail=[v for i in extra for v in [i,i]]
                if all(follow(t,x,tail)==word(a,b) for t,x in zip(pair,z)):break
            else:continue
            break
        else:raise ValueError((a,b,z))
        w+=tail
        for t in pair:
            assert follow(t,roots[seed],w)==word(a,b)
            assert follow(t,word(a,b),reversed(w),1)==roots[seed]
        print(a,b,seed,'|',*w)
        menu[a,b]=2*len(w)+1
    for B in (balanced,uniform):print('pulses',sum(menu[x]for x in B))
if __name__=='__main__':main()
