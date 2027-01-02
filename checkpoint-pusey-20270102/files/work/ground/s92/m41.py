import itertools
D='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/'
# 41a: all 16 ways
F=[(0,1,1,0)]+[f for f in itertools.product((0,1),repeat=4) if f!=(0,1,1,0)]
nm=['f'+''.join(map(str,f)) for f in F]
L=['# Step 106. All 16 ways to answer a made thing from the answers on its two makers. Each case is a way, named by its answers on 00, 01, 10, 11.',
'# back_first: the made thing and the second maker give back the first. back_second: the made thing and the first give back the second. 0 is yes.','model Ways {','  case ['+', '.join(nm)+']','}']
for i,k in enumerate(('00','01','10','11')): L.append(f'read a{k} = '+str([f[i] for f in F]))
L+=['read back_first = '+str([int(f[0]==f[2] or f[1]==f[3]) for f in F]),'read back_second = '+str([int(f[0]==f[1] or f[2]==f[3]) for f in F]),
'# adding up, but for a constant bit a00: a01 and a10 are the other bit, a11 is the same','d1 = other(a01, a00)','d2 = other(a10, a00)','d3 = other(a11, a00)','# if nothing is lost, it adds up; the constant is open',
'prove force([back_first, back_second], 0, d1, 1)','prove force([back_first, back_second], 0, d2, 1)','prove force([back_first, back_second], 0, d3, 0)','prove force([back_first, back_second], 0, a00, "free")',
'# if only one maker comes back, it need not','refute force(back_first, 0, d1, 1)','refute force(back_second, 0, d2, 1)']
open(D+'41a.obl','w').write('\n'.join(L)+'\n')
# 41b: three bare pairs: 36 charged, 720 ordered other pairs. Any rule that singles out nothing: what it tells is the same along charged turns. Here: are all 720 reached?
def B(a,b): return sum((a>>2*i&1)&(b>>2*i+1&1)^(a>>2*i+1&1)&(b>>2*i&1) for i in range(K))%2
for K in (1,2,3):
    q=lambda p: sum((p>>2*i&3)!=0 for i in range(K))%2
    ch=[p for p in range(1,1<<2*K) if q(p)]; pairs=[(p,r) for p in ch for r in ch if B(p,r)]; seen=set(); orb=[]
    for s in pairs:
        if s in seen: continue
        st=[s]; seen.add(s); n=0
        while st:
            p,r=st.pop(); n+=1
            for t in [(p^a if B(p,a) else p, r^a if B(r,a) else r) for a in ch]:
                if t not in seen: seen.add(t); st.append(t)
        orb.append(n)
    print(K,'bare pair(s):',len(pairs),'ordered other pairs, in pieces of',orb)
