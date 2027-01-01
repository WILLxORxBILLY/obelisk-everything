"""Observation compiler. Input is a word count and local probe masks only."""
from host import *
def packed(v):return sum(x<<j for j,x in enumerate(v))
local=json.loads((out/'evidence/local.json').read_text())
words=local['words']
span=(1<<17)-1
readouts=[packed(w['taps']+w['phase']) for w in words]
one=1023<<7
def pairs():
    for i,x in enumerate(readouts):
        for j,y in enumerate(readouts):
            for d in range(2):
                e=d^words[i]['q']^words[j]['q']
                yield span^(x^y^(one*d)),2*d+e,(i,j)
pairs=list(pairs())
@lru_cache(None)
def collisions(mask):
    choices={}
    for shared,k,p in pairs:
        if shared&mask==mask:choices.setdefault(k,p)
    return choices
@lru_cache(None)
def relations():
    t=bytearray(1<<17)
    for shared,k,p in pairs:t[shared]|=1<<k
    for j in range(17):
        b=1<<j
        for x in range(len(t)):
            if not x&b:t[x]|=t[x|b]
    return t
def trim(ds):
    n=len(ds)
    left=[False]
    for x in ds:left.append(bool(x&2 or (left[-1] and x&8)))
    free=[False]*(n+1)
    for i in reversed(range(n)):
        x=ds[i]
        free[i]=left[i] and bool(x&4 or (free[i+1] and x&8))
    switch=[bool(x&2 and free[i+1] or x&4 and free[i]) for i,x in enumerate(ds)]
    return free,switch
def partition(ds):
    blocks=[];current=None
    free,switch=trim(ds)
    for i,s in enumerate(switch):
        if not free[i]:current=None
        if not s:blocks.append([i]);continue
        if current is None:current=[];blocks.append(current)
        current.append(i)
    return blocks
def prices(blocks):
    n=c=1
    for b in blocks:
        k=len(b)
        n*=2*3**k-2**k
        c*=max(6**k,8**k//2)
    return n,c
def separate(masks,target):
    # Return two indistinguishable sequences with different target, or None.
    known={(0,0)};trace=[]
    for mask,h in zip(masks,target,strict=True):
        back={}
        for k,p in collisions(mask).items():
            d,e=divmod(k,2)
            for b in (0,1):
                if (d,b) in known:back[e,b^((d^e)&h)]=((d,b),p)
        trace.append(back);known=back.keys()
    z=(0,1)
    if z not in known:return None
    result=[]
    for back in reversed(trace):
        z,p=back[z];result.append(p)
    return list(reversed(result))
def decode(masks,read,terminal,target):
    # Two-state partial parity DP. Input values must use the declared taps.
    known={(0,0)}
    for mask,r,h in zip(masks,read,target,strict=True):
        known={(d^w['q'],b^(w['q']&h)) for d,b in known for x,w in zip(readouts,words)
               if (x^(one*d))&mask==r}
    return {b for d,b in known if d==terminal}
def wire(masks):
    return '1'*len(masks)+'0'+''.join(f'{x:017b}'[::-1] for x in masks)
def transduce(s):
    m=s.find('0')
    if m<0 or len(s)!=1+18*m or set(s)-set('01'):return '0'
    t=relations()
    ds=[t[int(s[i:i+17][::-1],2)] for i in range(m+1,len(s),17)]
    blocks=partition(ds)
    packet=['1','1'*len(blocks),'0']
    for b in blocks:
        active=set(b)
        packet.append(''.join('1' if i in active else '0' for i in range(m)))
    for a in prices(blocks):
        u=bin(a)[2:];packet+=['1'*len(u),'0',u]
    return ''.join(packet)
if __name__=='__main__':
    import sys
    for s in sys.stdin:print(transduce(s.removesuffix('\n')))

