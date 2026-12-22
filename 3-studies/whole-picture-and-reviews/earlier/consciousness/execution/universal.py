"""Synthesis using only the earlier writer's lifted axes plus e.
No choice in the program depends on the comparison table."""
from verify import I,wt,name,close,target,text,spec,turn,test,d,e
from itertools import permutations

def hand(q):
    return ((q & 3)<<1) ^ (3 if q&4 else 0)
def rotate(q):
    return (q & 48)^hand(q&7)
def seven(w):
    s=()
    for _ in range(7):
        s+=w
        w=tuple(map(rotate,w))
    return s
def tailored(g):
    return tuple(x for q in range(1,8) if q < q^g
                 for x in [q^d,q^g^d,g^d,e])
block=(17,18,17,32,19,18,23,17)
program=seven(block)

def table(g,t):
    def b(x,y):
        return (int(bool(x&d) and bool(y&e)) + int(bool(x&e) and bool(y&d))+
                sum((x>>i)&(y>>k)&(g>>(3-i-k))&1 for i in range(3) for k in range(3) if i!=k)+
                (x>>3&1)*wt(y&t)+(y>>3&1)*wt(x&t))%2
    return {q:tuple(x^q if b(x,q) else x for x in range(64)) for q in (*range(1,8),*range(17,24),e)}
def run(w,x,T):
    for q in w:x=T[q][x]
    return x
def check():
    print("Lifted controls and e. Seven successive blocks")
    for i in range(0,56,8):print(*map(name,program[i:i+8]))
    count=0
    for g in range(1,8):
        for t in range(1,8):
            if wt(t&g)%2==0:continue
            T=table(g,t)
            for w in (program,tailored(g)):
                assert all(run(w,x,T)==T[g][x] for x in range(64))
            count+=64
    print("Both uniform 56 and table-dependent 12 verified on",count,"cases, seven tables and all 28 nondegenerate extensions.")
    for menu in (tuple(range(17,24))+(e,),tuple(range(1,7))+tuple(range(17,23))+(e,),
                 tuple(range(1,7))+tuple(range(17,24)),(1,2,4,17)):
        group=close(menu)
        print("Menu",*map(name,menu),"maps",len(group),"target",text(group.get(target)),"clean writer",text(group.get(spec)))
        if menu[0]==17:
            assert len(group[target])==12
        else:
            assert target not in group and spec in group
    # Replay the independent original triples in the fixed 4-coordinate space.
    N=0
    for a,b,c in permutations(range(1,16),3):
        if a^b==c:continue
        root=(a if test(b,c) else 0)^(b if test(a,c) else 0)^(c if test(a,b) else 0)
        assert root
        def physical(q):
            return (q&48)^(a if q&1 else 0)^(b if q&2 else 0)^(c if q&4 else 0)
        moves=tuple(physical(q) for q in program)
        assert root not in moves
        for x in range(64):
            y=x
            for q in moves:y=turn(q,y)
            assert y==turn(root,x)
            N+=1
    print("All",N,"independently embedded triple and joint-state trials passed, no target axis used directly.")
if __name__=="__main__":check()
