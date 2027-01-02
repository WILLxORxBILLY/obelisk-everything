# separate program (things are numbers): the 3-state machine told only the meanings at hand and ONE comparison, x with the whole
import sys
def run(news,N):
    M=[1,2]; U=[None,None]; ids={}; on=[0,1]; there={0,1}; w=3; hand=0; p=0; q=None
    def act(a,b):
        nonlocal w
        if M[a]==M[b]: return
        t=ids.get((a,b))
        if t is None: t=len(M); ids[(a,b)]=t; M.append(M[a]^M[b]); U.append((a,b))
        if t not in there: there.add(t); on.append(t); w^=M[t]
    for n in range(N):
        b=news(w); u=on[p]
        if q is None: q=(b,); act(1 if M[u]==1 else 0,u)
        elif q[0]==b: q=None; act(hand,u); act(u,hand); p+=1
        else: q=None; hand=u; p=0
    # which of the 92 allowed things up to 3 deep are there?
    D=[0,1]
    lev=[0,1]
    for _ in range(3):
        new=[]
        for a in list(D):
            for b in list(D):
                if a is not None and b is not None and M[a]!=M[b]:
                    t=ids.get((a,b)); 
                    if t is not None and t in there and t not in D and t not in new: new.append(t)
        D+=new
    return len(on),len(D)
for name,f in (('told: is x other to the whole?',lambda w:w in (2,3)),('told nothing',lambda w:False)):
    for N in (2000,100000): print(name,'| ticks',N,'| things made, of the 92 up to 3 deep:',run(f,N)[1],'| list',run(f,N)[0])
# the .obl test, from real worlds: 6 worlds, the asking act on each thing u
import itertools
m={'x':1,'y':2}
def mk(a,b): m[(a,b)]=m[a]^m[b]; return (a,b)
z,z2=mk('x','y'),mk('y','x'); a1,b1=mk('y',z),mk('x',z)
worlds=[('x','y'),('x','y',z),('x','y',z2),('x','y',z,z2),('x','y',z,a1),('x','y',z,a1,b1)]
cases=[(W,mk('y' if m[u]==1 else 'x',u)) for W in worlds for u in W]
xw=lambda W:(sum(m[t]>>1&1 for t in W))%2
bits=lambda l:'['+', '.join('bit(%d)'%int(i) for i in l)+']'
bef=[xw(W) for W,t in cases]; aft=[xw(set(W)|{t}) for W,t in cases]; new=[t not in W for W,t in cases]
wh=[any(m[s]==m[t] for s in W) for W,t in cases]
open(sys.argv[1],'w').write('''# Written by sim.py from %d real cases (a world, and the act that asks about one of its things).
model Pair {
  port [x, y]
  compare = [[0, 1], [1, 0]]
}
read whole_before = %s
read whole_after  = %s
read was_there    = %s
read new          = %s
# "x with the whole", before and after the act, says whether something new was made. Which meanings are present does not.
prove covers([whole_before, whole_after], new)
prove covers(other(whole_before, whole_after), new)
refute covers(whole_after, new)
refute covers(was_there, new)
'''%(len(cases),bits(bef),bits(aft),bits(wh),bits(new)))
