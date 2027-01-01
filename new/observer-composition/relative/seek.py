from itertools import product
ops=dict(A=(0,2),B=(1,2),C=(0,3),D=(1,3),X=(3,2),Y=(2,3))
def step(k,t):
    a,b=ops[t];v=[1,2,k>>4,k%16]
    if v[a]%4!=v[b]%4:v[b]^=v[a]
    return 16*v[2]+v[3]
tbl={i:bytes(step(k,i)for k in range(256))for i in ops}
def call(x,w):
    for i in w:x=x.translate(tbl[i])
    return x
def pair(x,y,u=1,v=2):return 16*(x+1+4*u)+y+1+4*v
xy=list(product(range(3),repeat=2))
start=bytes(pair(x,y)for x,y in xy)
def target(m,rot):
    return bytes(pair((m[0]*x+m[1]*y)%3,(m[2]*x+m[3]*y)%3,*(rot if x+y else (1,2)))for x,y in xy)
def find(ms):
    seen={start:''};wave=[start];turn=0
    while ms:
        nxt=[]
        for state in wave:
            for a,t in tbl.items():
                z=state.translate(t)
                if z not in seen:
                    seen[z]=seen[state]+a;nxt.append(z)
        turn+=1;print(turn,len(seen),flush=True)
        rev={}
        for z in nxt:
            w=seen[z][::-1]
            for tag,goal in ms.items():
                if (h:=call(goal,w)) in seen:
                    u=seen[h]+w[::-1]
                    if len(u)<len(rev.get(tag,'x'*100)):rev[tag]=u
        for tag,w in rev.items():
            assert call(start,w)==ms.pop(tag)
            if tag==('Z',(3,2)):assert len(w)==19
            if tag==('H',(1,2)):assert len(w)==16
            if tag[0]=='u' and tag[1]!=(1,2):assert len(w)==17
            print(tag,len(w),w,flush=True)
        wave=nxt
        if turn>11:break
    assert not ms
if __name__=='__main__':
    find({(i,r):target(m,r) for i,m in {'Z':(1,0,0,2),'u':(1,2,2,0),'H':(1,1,1,2)}.items()for r in [(3,2),(1,3),(2,1),(1,2)]})
