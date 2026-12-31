from survey import *
# Frame after the successful (1,32) opening is 2,4,8,16.
def components():
 reps={wedge(4,u,v):(u,v) for u,v in combinations(range(1,16),2)}
 entries=list(reps)
 H={q:bitset(4,q)&nd(4) for q in entries}
 raw={}
 for subset in combinations(entries,4):
    u=nd(4)
    for w in subset:u&=H[w]
    if u.bit_count()==1:
        raw[tuple(sorted(subset))]=u.bit_length()-1
 assert len(raw)==2520
 seed=tuple(sorted(wedge(4,x>>1,y>>1) for x,y in ref[1:]))
 G=[];out=[];unused=set(raw)
 for F in itertools.permutations(range(1,16),4):
    if span_rank(F)==4:G.append(F)
 while unused:
    start=seed if not out else min(unused)
    pairs=[reps[i] for i in start]
    M={}
    for F in G:
        e=tuple(sorted(wedge(4,image(F,u),image(F,v)) for u,v in pairs))
        M.setdefault(e,F)
    assert M.keys()<=unused
    unused-=M.keys()
    # canonical representative
    out.append(([(1,32)]+[(x*2,y*2) for x,y in pairs],M))
 return out
if __name__=='__main__':
 out=components();assert len(out)==1 and len(out[0][1])==2520
 for q,V in out:print(q,len(V))
