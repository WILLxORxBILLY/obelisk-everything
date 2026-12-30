"""Unary full transcript. Exhaust every binary emitter and permutation through size five."""
from fractions import Fraction as F
from itertools import permutations,product
from controls import write

def orbit(word):
    return {word[i:]+word[:i] for i in range(len(word))}
def extend(word,n):
    return (word*(1+n//len(word)))[:n]
def run():
    # Three pure cycles and one transient word. At length ten, all possible
    # coincidences with a period <= 5 have been separated (two periods suffice
    # against the transient; the common period test uses p+q-gcd(p,q)).
    laws={
      'retained':[('0',F(2,3)),('01',F(1,3))],
      'mixture':[('0',F(1,4)),('01',F(1,4)),('001',F(1,4)),(None,F(1,4))],
      'overwrite':[('0',F(1,2)),(None,F(1,2))],
    }
    costs={};words={}
    for name,law in laws.items():
        assert sum(w for _,w in law)==1
        costs[name]={min(orbit(s)):(len(orbit(s)),w) for s,w in law if s}
        words[name]={extend(s,10) if s else '1'+'0'*9:w for s,w in law}
    rows=[]
    for n in range(1,6):
        best=dict.fromkeys(laws,F(0));count=0
        for edge in permutations(range(n)):
            for bits in product('01',repeat=n):
                count+=1
                emitted=set()
                for i in range(n):
                    s=''
                    for _ in range(10):
                        s+=bits[i];i=edge[i]
                    emitted.add(s)
                for name,d in words.items():
                    best[name]=max(best[name],sum(d.get(s,0) for s in emitted))
        for name,C in costs.items():
            hit=max(sum(w*b for (_,w),b in zip(C.values(),mask))
                    for mask in product(range(2),repeat=len(C))
                    if sum(l*b for (l,_),b in zip(C.values(),mask))<=n)
            assert hit==best[name]
            rows.append(dict(law=name,states=n,min_TV=1-hit,devices=count))
    write('streams',rows)
    print('unary TV minima verified through five states with all binary permutation emitters')
if __name__=='__main__':run()
