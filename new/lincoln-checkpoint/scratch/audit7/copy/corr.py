# The auditor's corrections, checked with my own code (their unrun files are not used).
import itertools, random
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit7/copy/one.py').read().split("if __name__")[0])
rnd=random.Random(2)
def carry(B,w,y):
    x=y
    for a in w:
        s=y if a=='y' else a
        if B[s][x]: x^=s
    return x
bad=tot=0
for _ in range(4000):
    n=rnd.randint(2,6); E=[e for e in itertools.combinations(range(n),2) if rnd.random()<.5]; B=frame(n,E); w=[rnd.choice([1<<i for i in range(n)]+['y']) for _ in range(rnd.randint(0,7))]; c=1<<rnd.randrange(n)
    for y in [rnd.randrange(2**n) for _ in range(6)]:
        q=lambda v:B[y][carry(B,v,y)]; tot+=1; bad+=(B[c][y]&q(w))!=q(w+['y',c])^q(w+[c])
print(f'word step c(y)*q_w = q_(w,y,c) + q_(w,c): {tot} checks, {bad} failures')
def degree(B,n,f):
    v=[0]*2**n
    for y in range(2**n): v[sum(B[1<<i][y]<<i for i in range(n))]=f(y)
    for i in range(n):
        for x in range(2**n):
            if x>>i&1: v[x]^=v[x^(1<<i)]
    return max((bin(x).count('1') for x in range(2**n) if v[x]),default=0)
B=frame(4,[(0,1),(2,3)]); print('two silent pairs, word a,b,y,c,d: degree',degree(B,4,lambda y:B[y][carry(B,[1,2,'y',4,8],y)]))
# replacing the target: one pair, all reachable pairs of present things
B=frame(2,[(0,1)]); seen={(1,2)}; fr=[(1,2)]
while fr:
    s=fr.pop()
    for t in ((s[0],s[1]^(s[0] if B[s[0]][s[1]] else 0)),(s[0]^(s[1] if B[s[1]][s[0]] else 0),s[1])):
        if t not in seen: seen.add(t); fr.append(t)
print('target replaced, one pair: states',sorted(seen),'- three things present at once: never')
