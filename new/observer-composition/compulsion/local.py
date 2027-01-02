"""Recipient-only transport. No actor ever changes in its own elementary call."""
from roots import *
def act(v,t,s,i,j):
    a,b=v[i],v[j]
    if not B(a,b):return v,t,s
    return (v[:j]+(a^b,)+v[j+1:],
            t^((ip(b,a^b)<0)<<j),
            s^((((s>>i)&1)^eta(b,a))<<j))
def follow(g,w,t=0,s=0):
    seq=[(g,t,s)]
    for i,j in w:seq.append(act(*seq[-1],i,j))
    return seq

def main():
    for x,y in permutations(labels,2):
        if not B(x,y):continue
        for b in range(4):
            assert follow((x,y),[(0,1),(1,0)]*3,b,b)[-1]==((x,y),b^3,b)
            assert follow((x,y),[(0,1)]*2,b,b)[-1]==((x,y),b,b^2)
    print('6720 directed pairs x four signs, double and alternating six')
    out={}
    for n,g in BANKS.items():
        twist=[(0,1),(1,0)]*3
        flat=[(0,1),(2,1),(0,2),(2,1),(0,2)]
        all4=[(i+d,i+1-d) for i in range(0,8,2)for _ in range(3)for d in (0,1)]
        q=[(0,0)];seen=set(q)
        for x,y in q:
            for i,j in permutations(range(8),2):
                if not B(g[i],g[j]):continue
                for z in [(x^(1<<i)^(1<<j),y),(x,y^(1<<j))]:
                    if z not in seen:seen.add(z);q.append(z)
        assert len(q)==32768 and all(x.bit_count()%2==0 for x,y in q)
        paths={k:follow(g,w)for k,w in [('twist',twist),('four',all4),('flat',flat),('double',[(0,1)]*2)]}
        assert paths['four'][-1]==(g,255,0) and paths['twist'][-1]==(g,3,0)
        assert paths['flat'][-1][:2]==(g,0)
        print(n,'independent terminal corrections',len(q),'six',paths['twist'][-1][1:],'flat',paths['flat'][-1][1:],'four',paths['four'][-1][1:])
        out[n]=paths
    save('local.json',out)
if __name__=='__main__':main()
