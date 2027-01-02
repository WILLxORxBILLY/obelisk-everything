import itertools
B=lambda x,y:(((x&1)*((y>>1)&1))^(((x>>1)&1)*(y&1))^(((x>>2)&1)*((y>>3)&1))^(((x>>3)&1)*((y>>2)&1)))
V=list(range(1,16))
tris=sorted({frozenset((x,y,x^y)) for x in V for y in V if x!=y and B(x,y)},key=sorted)
mask=lambda S:sum(1<<(v-1) for v in S)
T=[mask(t) for t in tris]
def ssum(m):
    r=0
    for v in V:
        if m>>(v-1)&1: r^=v
    return r
ctx={0:{0}}
ctx[1]={0}|set(T)
ctx[2]=ctx[1]|{a|b for a in T for b in T}
reach={0}; frontier=[0]
while frontier:
    m=frontier.pop()
    for t in T:
        if m|t not in reach: reach.add(m|t); frontier.append(m|t)
row=[[ssum(m|c) for m in range(1<<15)] for c in []]
res={}
for k in (0,1,2):
    C=sorted(ctx[k])
    sig_all=len({tuple(ssum(m|c) for c in C) for m in range(1<<15)})
    sig_tri=len({tuple(ssum(m|c) for c in C) for m in reach})
    res[k]=(len(C),sig_all,sig_tri)
print("triangles",len(tris),"triangle-union supports",len(reach),"| depth: (contexts, classes on all subsets, classes on triangle unions):",res)
# two triangles meeting at x: empty vs full support, and XOR merge
x=1; ts=[t for t in tris if x in t][:2]
print("full support sums to zero:",ssum((1<<15)-1)==0,"| bits needed for 6,115 supports:",(len(reach)-1).bit_length())
