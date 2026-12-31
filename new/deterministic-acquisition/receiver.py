"""Input to this controller consists of dimensions, public contract and delivered bits."""
from finite import *
import sys
def correct_chart(n,t,words):
    # At most seven majority errors for floor(t/4)+1 repeated whole charts.
    assert len(words)==t//4+1
    h=sum((2*sum(v>>j&1 for v in words)>len(words))<<j for j in range(n*n))
    answer=set()
    for k in range(min(7,t//((len(words)+1)//2))+1):
        for I in itertools.combinations(range(n*n),k):
            x=h^sum(1<<j for j in I)
            if sum((v^x).bit_count() for v in words)>t:continue
            a=tuple(sorted(x>>(n*j)&((1<<n)-1) for j in range(n)))
            if all(dot(u,v)==int(i==j) for i,u in enumerate(a) for j,v in enumerate(a)):
                answer.add(a)
    if not answer:return None
    a,=answer
    return list(a)
def run(r,t,kind):
    def ask(*q):
        print(*q,flush=True)
        b=int(input());assert b in (0,1)
        return b
    if kind=='chart':
        print('chart',flush=True)
        return correct_chart(r,t,[int(input())])
    if kind=='two':
        return sorted(([14,13,11,7]+axes(r)[4:]) if sum(ask(1,2,4) for _ in range(2*t+1))>t else axes(r))
    if r==6:return run6(t,ask)
    return run8(Path('data/t%d.bin'%t).read_bytes(),ask)
if __name__=='__main__':
    r,t,kind=sys.argv[1:]
    print('done',json.dumps(run(int(r),int(t),kind)))
