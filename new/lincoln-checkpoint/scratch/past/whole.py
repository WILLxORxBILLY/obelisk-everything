# My own check of the audit's find. From a start, let all go in beats: at each beat every two others not yet compared (each order once) make a thing. After each beat ask each meaning: is it other to all that is there, taken together (an odd number of others)? Is that always what it answers to the start taken together?
import itertools,collections
def run(n,net,beats):
    A=[0]*n
    for a,b in net: A[a]|=1<<b; A[b]|=1<<a
    row=lambda v: __import__('functools').reduce(lambda r,i: r^(A[i] if v>>i&1 else 0),range(n),0)
    f=lambda a,b: bin(row(a)&b).count('1')&1
    things=[1<<i for i in range(n)]; done=0; out=[]; start=0
    for i in range(n): start^=1<<i
    for k in range(beats):
        N=len(things); new=[]
        for i in range(N):
            for j in range(N):
                if i!=j and (i>=done or j>=done) and f(things[i],things[j]): new.append(things[i]^things[j])
        done=N; things+=new
        whole=0
        for t in things: whole^=t
        out.append((len(things),whole==start,all(f(t,whole)==f(t,start) for t in set(things))))
        if len(things)>1500: break
    return out
bad=tot=0
for n in (2,3,4):
    E=list(itertools.combinations(range(n),2))
    for r in range(1,1<<len(E)):
        o=run(n,[e for i,e in enumerate(E) if r>>i&1],3); tot+=len(o); bad+=sum(1 for x in o if not x[2])
print('beats looked at',tot,'| the whole answers otherwise than the start:',bad)
print('one x and one y, things after each beat, whole = start:',run(2,[(0,1)],4))
# who is odd: x, y, [x, y] against the whole of {x, y, [x,y], [y,x]}
f=lambda a,b:(a&1)&(b>>1)^(a>>1)&(b&1)
print('x, y, [x,y] to the whole after the first beat:',[f(t,1^2^3^3) for t in (1,2,3)],'| with three things only:',[f(t,1^2^3) for t in (1,2,3)])
