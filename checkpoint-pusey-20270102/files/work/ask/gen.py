"""Writes 17a and 17b. obelisk-lang decides every judgment."""
src=open('../AskScan.py').read();ns={};exec(src[:src.index("rng=random.Random(11)")],ns)
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
def bank(n,head): return [*head,"model Words {\n  case ["+", ".join(f"c{i}" for i in range(4**n))+"]\n}"]
n=2;B,size=ns['setup'](n);N=4**n
L=bank(n,["# Two witnesses. For each full set of facts and each question g whose answer is not held. Cases: all 16 words.","# A held fact silent to g is in the new state; a held fact other to g is not. Both forced: the question decides what goes."]);k=0
for sp in ns['full_sets'](n):
    for g in range(1,N):
        if size(g)%2 or g in sp: continue
        K=[x for x in sp if not B(x,g)];new={x^y for x in K for y in(0,g)}
        L+=[rd(f'record{k}',[int(w in sp)*(1+B(w,g)) for w in range(N)]),rd(f'new{k}',[int(w in new) for w in range(N)]),f'prove force(record{k}, 1, new{k}, 1)',f'prove force(record{k}, 2, new{k}, 0)'];k+=1
open('17a_question_decides.obl','w').write("\n".join(L)+"\n")
n=3;B,size=ns['setup'](n);N=4**n
L=bank(n,["# Three witnesses. For 10 full sets and an act of the witness left over. Cases: all 64 words, as questions.","# After the act, every question still compares the same way with every held fact (forced). But some questions are moved."])
L.append(rd('flat',[0]*N));k=0
for sp in ns['full_sets'](n)[:10]:
    still=[a for a in range(1,N) if size(a)%2 and not any(B(a,x) for x in sp)]
    for a in (still[0],still[4],still[-1]):
        t=[w^a if B(a,w) else w for w in range(N)]
        L+=[rd(f'same{k}',[int(all(B(t[w],x)==B(w,x) for x in sp)) for w in range(N)]),rd(f'moved{k}',[int(t[w]!=w) for w in range(N)]),f'prove force(flat, 0, same{k}, 1)',f'prove force(flat, 0, moved{k}, "free")'];k+=1
open('17b_leftover_moves_questions.obl','w').write("\n".join(L)+"\n")
