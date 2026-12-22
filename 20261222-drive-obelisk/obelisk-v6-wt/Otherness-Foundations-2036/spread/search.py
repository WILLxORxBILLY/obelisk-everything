import json
def B(x,y):
    z=(((x&85)<<1)|((x&170)>>1))&y
    return bin(z).count('1')&1

def one(a):
    # bit-mask exact cover, canonical point choice
    cand={x:[] for x in range(1,64)}
    for x in cand:
        for y in range(x+1,64):
            z=x^y
            if z<=y:continue
            t=(x,y,z)
            for j in t:cand[j].append((sum(1<<k for k in t),B(x,y),t))
    def solve(left,r,s):
        if not left:return []
        avail=None
        mask=left
        while mask:
            low=mask&-mask;mask-=low
            j=low.bit_length()-1
            opts=[e for e in cand[j] if e[0]&left==e[0] and (r if e[1] else s)]
            if not opts:return None
            if avail is None or len(opts)<len(avail):avail=opts
        for m,t,row in sorted(avail,key=lambda e:(e[1]!=int(r>s),e[2])):
            val=solve(left^m,r-t,s-1+t)
            if val is not None:return [row]+val
    return solve((1<<64)-2,a,21-a)
if __name__=='__main__':
    results={}
    for a in [0,20,2,4,6,8,10,12,14,16,18]:
        data=one(a)
        print(a, 'yes' if data else 'no', flush=True)
        results[a]=data
        open('W.json','w').write(json.dumps(results,indent=1))
