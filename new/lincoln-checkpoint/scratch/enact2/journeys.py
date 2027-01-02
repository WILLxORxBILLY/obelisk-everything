# F22 read with F21: a trace h is a query by "carry a thing through h, then ask: is it other to what it was?"
# Claim: every query built by otherness is such a trace, using turns by the start items only. My own code, from the definitions.
import itertools, random
def frame(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    def B(u,v):
        s=0
        for i in range(n):
            if u>>i&1: s^=bin(adj[i]&v).count('1')&1
        return s
    return B
def word_for(S,n,B):
    """turn the expression S (set of start items) into a word of start items: replace an other pair u,v by u+v (turn = u,v,u), drop equal pairs"""
    parts=[(1<<i,[i]) for i in range(n) if S>>i&1]          # (direction, word of start items doing that turn)
    while True:
        for (p,(u,wu)),(q,(v,wv)) in itertools.combinations(enumerate(parts),2):
            if B(u,v): parts=[x for k,x in enumerate(parts) if k not in (p,q)]+[(u^v,wu+wv+wu)]; break
        else: break
    return [a for _,w in parts for a in w],len(parts)
def carry(word,y,B):
    for a in word:
        if B(1<<a,y): y^=1<<a
    return y
bad=tot=0; par=0; longest=0
for n in (1,2,3,4):
    prs=list(itertools.combinations(range(n),2))
    for k in range(len(prs)+1):
        for E in itertools.combinations(prs,k):
            B=frame(n,E)
            for S in range(2**n):
                w,parts=word_for(S,n,B); longest=max(longest,len(w)); tot+=1
                bad+=any(B(y,carry(w,y,B))!=B(S,y) for y in range(2**n))
                par+=(parts-(bin(S).count('1')+sum(1 for i,j in E if S>>i&1 and S>>j&1)))%2
print(f'every table with up to 4 things, every query: {tot} cases, {bad} failures | longest trace {longest} acts | parity = number of mutually silent turns, mismatches {par}')
rnd=random.Random(3); b2=0
for _ in range(3000):
    n=rnd.randint(5,8); E=[e for e in itertools.combinations(range(n),2) if rnd.random()<.45]; B=frame(n,E); S=rnd.randrange(2**n); w,_=word_for(S,n,B)
    b2+=any(B(y,carry(w,y,B))!=B(S,y) for y in (rnd.randrange(2**n) for _ in range(40)))
print('3000 random larger tables:',b2,'failures')
# in the language: two silent pairs, all 16 queries, all 16 things
n=4; E=[(0,1),(2,3)]; B=frame(n,E); P='abcd'
def expr(S):
    L=[P[i] for i in range(4) if S>>i&1]; e='q0'
    for x in L: e=x if e=='q0' else f'other({e}, {x})'
    return e
o=['# Every query of two silent pairs as a trace. For each thing y: carry y through the trace of query w (turns by a, b, c, d only), then compare y with what it became.','# The answers must equal w(y), for all 16 queries w at once.','model Frame {\n  port [a, b, c, d]\n  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]\n}','q0 = other(a, a)']
for S in range(16): o.append(f'w{S} = {expr(S) if S else "other(b, b)"}')
o.append('case queries = ['+', '.join(f'w{S}' for S in range(16))+']\nread z = compare(q0, queries)')
for y in range(16):
    c=[]
    for S in range(16):
        w,_=word_for(S,n,B); e=f'w{y}'
        for a in w: e=f'turn({P[a]}, {e})'
        o.append(f'y{y}_{S} = {e if w else f"other(w{y}, q0)"}'); c.append(f'y{y}_{S}')
    o.append(f'case after{y} = [{", ".join(c)}]\nread got{y} = compare(w{y}, after{y})\nread want{y} = compare(w{y}, queries)\nread gap{y} = other(got{y}, want{y})\nprove force(z, 0, gap{y}, 0)')
open('journeys.obl','w').write('\n'.join(o)+'\n')
print('silent a, c:',[P[i] for i in word_for(5,n,B)[0]],'| other a, b:',[P[i] for i in word_for(3,n,B)[0]])
