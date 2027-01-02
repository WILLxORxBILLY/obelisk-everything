# Result 8: a picker with two marks on the kept list, three moves, and ONE yes-or-no it reads: "are the two marks at the same place?". It reads no meaning, no count, nothing about what was made.
import sys
m={'x':1,'y':2}; L=['x','y']; have=set(L); reach=[]; rep=0
def mean(t): return m[t]
def act(p,q):
    global rep
    u,v=L[p],L[q]
    if m[u]==m[v]: return                       # the LAW reads the pair; silent: nothing
    t=(u,v); m[t]=m[u]^m[v]; rep+=t in have; have.add(t); reach.append(len(L)-min(p,q)); L.append(t)
a,b,empty=0,1,0
while b<700:
    empty+= b>=len(L)
    act(a,b); act(b,a); a+=1                    # move mark a on by one
    if a==b: a=0; b+=1                          # the one bit read; mark a to the front, mark b on by one
def allowed(N):
    mm={'x':1,'y':2}; by={1:['x','y']}
    for n in range(2,N+1):
        by[n]=[]
        for i in range(1,n):
            for p in by[i]:
                for q in by[n-i]:
                    if mm[p]!=mm[q]: t=(p,q); mm[t]=mm[p]^mm[q]; by[n].append(t)
    return by
A=allowed(5)
print('made',len(L),'repeats',rep,'mark at an empty place',empty,'| not yet made, by parts:',{n:sum(t not in have for t in A[n]) for n in A},'| furthest reach back',max(reach))
# roles that sit ever further back and still miss: "the oldest of each meaning" and "the newest of each meaning", any picker
def closure(kind):
    # all role-fillings reachable by ANY picker: roles = one thing per meaning
    start=(('x'),('y'),None); seen={start}; todo=[start]; got={'x','y'}; mm={'x':1,'y':2}
    size=lambda t:1 if isinstance(t,str) else size(t[0])+size(t[1])
    while todo:
        r=todo.pop()
        av=[t for t in r if t]+['x','y']
        for u in av:
            for v in av:
                if mm[u]==mm[v] or size(u)+size(v)>5: continue
                t=(u,v); mm[t]=mm[u]^mm[v]; got.add(t); q=list(r); i=mm[t]-1
                if kind=='newest' or q[i] is None: q[i]=t
                q=tuple(q)
                if q not in seen: seen.add(q); todo.append(q)
    return got
for kind in ('oldest','newest'):
    g=closure(kind); print(kind,'of each meaning, whatever picks: never made, by parts:',{n:sum(t not in g for t in A[n]) for n in A}, next((t for n in A for t in A[n] if t not in g),None))

# "the newest of each meaning" can reach further back than any k: let one role sit still for longer and longer, then use it.
L=['x','y']; M={'x':1,'y':2}; new={1:0,2:1}; far=0; seen=set(L); again=0
def do(p,q):
    global far,again
    t=(p,q)+(len(L),)  # short name for the thing made; it is new when its pair of places is new
    if (p,q) in seen: again+=1
    seen.add((p,q)); 
    for r in (p,q):
        if r>1: far=max(far,len(L)-r)
    L.append(t); M[len(L)-1]=M_(p)^M_(q); new[M_(len(L)-1)]=len(L)-1
def M_(p): return 1 if p==0 else 2 if p==1 else M[p]
do(0,1)
for phase in range(1,60):
    do(new[2],new[3])                       # makes a new thing meaning x; that role now sits still
    for i in range(2*phase): do(0,new[3] if i%2==0 else new[2])   # x with the newest z or y: makes only y's and z's
    do(new[1],new[3])                       # the old one is used
print('newest of each meaning, one run: made',len(L)-2,'| repeats',again,'| furthest reach back',far)
