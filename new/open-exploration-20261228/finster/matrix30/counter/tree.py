"""Validate exact branch coverage on every leaf of the emitted preorder ledger."""
import hashlib,sys
f=6553600000
data=open(sys.argv[1],'rb').read()
i=0
counts=[0]*5
def walk(box):
    global i
    c=data[i]
    i+=1
    if c==40:
        j=max(range(4),key=lambda k:box[k][1]-box[k][0])
        l,u=box[j]
        mid=(l+u)//2
        assert l<mid<u
        walk(box[:j]+[(l,mid)]+box[j+1:])
        walk(box[:j]+[(mid,u)]+box[j+1:])
        assert data[i]==41
        i+=1
        return
    assert 48<=c<=52
    counts[c-48]+=1
    (h,H),(p,P),(x,X),(z,Z)=box
    assert (c==48)==(h*h+p*p>f*f or x>f+P or z>f-p)
walk([(0,f),(0,f),(0,2*f),(0,f)])
assert i==len(data)
assert counts==[27772,14075,926,1193159,92286]
digest=hashlib.sha256(data).hexdigest()
assert digest=='b4c612027844478d471095d44768d0405bcadca85638df5e663207f11dda0a0a'
print('Complete tree',sum(counts),digest)
