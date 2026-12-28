# Agent-written, 2026-12-24. Run in this folder: python3 -I all_orders.py <path to obelisk-lang>. Under a minute.
import itertools,subprocess,sys,tempfile,random
from concurrent.futures import ThreadPoolExecutor
B=sys.argv[1]; T=tempfile.mkdtemp()+'/'
def run(s,n):
    open(T+n,'w').write(s); return subprocess.run([B,'run',T+n],capture_output=True).returncode==0
src=open('15-Any.obl').read(); head=src[:src.index('# In some cases')]
def prog(order,tag):
    s=''; cur={'a':['a_p','a_q','a_r'],'b':['b_p','b_q','b_r']}
    for n,(fr,i) in enumerate(order,1):
        to='b' if fr=='a' else 'a'; t=cur[to]; g=cur[fr][i]; pre=f'{tag}{n}_'
        s+=f"read {pre}t = other({t[i]}, change({g}, other({g}, {t[i]})))\n"; m=t[:]; m[i]=f'{pre}t'; nn=[]
        for k in range(3):
            x,y=[m[j] for j in range(3) if j!=k]; s+=f"read {pre}{'pqr'[k]} = other({m[k]}, change(other(one, {m[k]}), change({x}, {y})))\n"; nn.append(f"{pre}{'pqr'[k]}")
        cur[to]=nn
    return s,cur
acts=[(f,i) for f in 'ab' for i in range(3)]; base,cb=prog(acts,'x')
def one(k):
    o=k[1]; y,cy=prog(o,'y'); return run(head+base+y+''.join(f"prove force(none, 0, other({cb[w][i]}, {cy[w][i]}), 0)\n" for w in 'ab' for i in range(3)),f'o{k[0]}.obl')
with ThreadPoolExecutor(4) as ex: r=list(ex.map(one,enumerate(itertools.permutations(acts))))
print('all orders of six tellings, by the compiler:',sum(r),'of',len(r),'end in the same place')
# any number of states, any questions, any meetings. A state is the set of cases it leaves open. Here in plain code, not .obl
random.seed(16); ok=still=n=0
for _ in range(400):
    N=random.randint(2,7); k=random.randint(2,5); X=range(N); true=random.randrange(N)
    st=[frozenset({true}|{x for x in X if random.random()<.6}) for _ in range(k)]
    Q=[tuple(random.randint(0,1) for _ in X) for _ in range(random.randint(1,8))]
    meet=[(i,j) for i in range(k) for j in range(k) if i!=j and random.random()<.5]
    can=lambda s:[(i,j,q) for i,j in meet for q in Q if len({q[x] for x in s[i]})==1 and len({q[x] for x in s[j]})==2]
    ends=set()
    for _ in range(6):
        s=st[:]
        while can(s):
            i,j,q=random.choice(can(s)); before=can(s); v=q[next(iter(s[i]))]; s[j]=frozenset(x for x in s[j] if q[x]==v)
            # what a sender could tell, it can still tell; a receiver may have got the same answer another way
            still+=all(len({q2[x] for x in s[a]})==1 for a,b,q2 in before); n+=1
        ends.add(tuple(s))
    ok+=len(ends)==1
print('2 to 5 states, any questions, any meetings, 6 random orders each:',ok,'of 400 end in the same place | what could be told can still be told:',still,'of',n)
