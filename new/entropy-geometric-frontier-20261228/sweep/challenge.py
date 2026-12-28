"""Independently apply the fixed commands as binary turns. Compare three tapes."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from pathlib import Path
import sys
if not __debug__:
    raise RuntimeError("Assertions required")
print("Python",sys.version.split()[0])
DATA=Path(__file__).with_name("optimal")/"commands.txt"
w=[tuple(map(int,line.split())) for line in DATA.read_text().splitlines()]
N,H,F=294,512,286
assert len(w)==4096
# r_i in the low 294 coordinates. Next nine are p and the last nine q.
def B(x,y):
    i=x% (1<<N)
    j=y% (1<<N)
    a,b=x>>N,y>>N
    return (i.bit_count()*j.bit_count()+(i&j).bit_count()+
            ((a%H)&(b>>9)).bit_count()+((b%H)&(a>>9)).bit_count())%2
def actor(f,v,s):
    return (1<<f)|(1<<v)|(s<<N)
def T(a,z):
    return z^a if B(a,z) else z
def rankword(v,r):
    return (r&63) | ((v-F^(r&7)^((r>>3)&7))<<6) | ((r>>6)<<9)
def undo(word):
    v=F+((word^(word>>3)^(word>>6))&7)
    r=(word&63)|((word>>3)&448)
    return v,r
for v in range(F,N):
    for r in range(H):
        assert undo(rankword(v,r))==(v,r)

# A commutation in every block of eight. Entire period and hit data agree.
u=w.copy()
for j in range(0,len(w),8):
    assert B(actor(*u[j]),actor(*u[j+1]))==0
    assert set(u[j][:2]).isdisjoint(u[j+1][:2])
    u[j],u[j+1]=u[j+1],u[j]
assert Counter(w)==Counter(u)
# Redistribution among three aligned flat names, keeping the low-byte targets.
labels=[i for i,v,d in w]
g={66,165,126}
at=[t for t,f in enumerate(labels) if f in g]
new=[126,126,66,165,165,165,165,126,126,66,66,66,126,126,126,126]
assert len(at)==len(new)
for t,f in zip(at,new):
    labels[t]=f
tags=[t//8 for t in range(2048)]
tags[563],tags[571]=tags[571],tags[563]
q=[0]*F
z=[]
for t,i in enumerate(labels):
    k=t%2048
    z.append((i,F+t%8,(tags[k]^q[i])+(256 if t==0 else 0)))
    q[i]^=tags[k]^tags[k-8]
assert not any(q)
print("Reassigned slots",at,"new endpoints",new,"changed commands",sum(x!=y for x,y in zip(w,z)))

def product(cmds):
    loc=list(range(N))
    rank=[0]*N
    for i,j,d in cmds:
        loc[i],loc[j]=loc[j],loc[i]
        rank[i],rank[j]=rank[j]^d,rank[i]^d
    return [(loc.index(i),rank[loc.index(i)]) for i in range(N)]
assert product(w)==product(u)
def inspect(name,tape):
    p=product(tape)
    cycles=[]
    seen=set()
    for a in range(N):
        if a in seen:continue
        i,r,l=a,0,0
        while i not in seen:
            seen.add(i)
            i,d=p[i]
            r^=d
            l+=1
        assert i==a and r==256
        cycles.append((l,a))
    assert len(cycles)==2
    print(name,"cycles",cycles)
    actors=[actor(*a) for a in tape]
    answers=[]
    for l,start in cycles:
        items=Counter()
        seq=defaultdict(list)
        phase=defaultdict(list)
        state=1<<start
        active=Counter()
        for turn in range(2*l):
            if turn==l:
                assert state==((1<<start)|(256<<N))
            for t,a in enumerate(actors):
                i=(state&-state).bit_length()-1
                r=state>>N
                b=T(a,state)
                if b!=state:
                    active[(a,i,r)]+=1
                    if i<F:
                        seq[tape[t][1]].append(b>>N)
                if i<F:
                    items[i]+=1
                else:
                    items[F+rankword(i,r)]+=1
                    phase[(t,i)].append(r)
                state=b
        assert state==1<<start
        assert len(items)==F+4096 and all(items[i]==8 for i in range(F,F+4096))
        assert len(phase)==16384 and all(len(rs)==2 and rs[0]^rs[1]==256 for rs in phase.values())
        # High rank bit is the sign on c2, the comparison is its parity with c0 and c1.
        for v in range(F,N):
            rs=seq[v]
            assert sorted(rs)==list(range(H))
            assert all(a^b==256 for a,b in zip(rs[:256],rs[256:]))
            h=[(r>>6).bit_count()%2 for r in rs]
            assert Counter(zip(h,h[128:]+h[:128]))=={(i,j):128 for i in [0,1] for j in [0,1]}
            circ=h+h
            assert len({bytes(circ[j:j+256]) for j in range(H)})==512
        flat=[items[i] for i in range(F)]
        nt=sum(items.values())
        assert nt==l*8192
        U=Q(8*4096,nt)
        d=Q(sum(flat[:269])-sum(flat[269:]),nt)
        print("Start",start,"ticks",nt,"flat differences",[(i,a) for i,a in enumerate(flat) if a!=4096],
              "signed counts all 8, U",U,"d",d,"r^2",U+d*d)
        if name=='shortest':assert set(flat)=={4096}
        if name=='commuted':assert set(flat)=={4096,4094,4098}
        if name=='redistributed':assert U in (Q(1,37),Q(2,73))
        else:assert (U,d,U+d*d)==(Q(4,147),Q(6,7),Q(16,21))
        answers.append(active)
    return answers
assert inspect("shortest",w)==inspect("commuted",u)
inspect("redistributed",z)
print("All starts by cycle rotation and constant XOR. Each fixed occupied curved phase has two ranks differing on c2 alone.")
print("Half-reversal, four quarter pairs, and 512 distinct 256-reading windows verified per profile per representative.")
print("PASS")
