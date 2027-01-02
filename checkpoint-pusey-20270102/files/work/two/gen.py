"""Writes the .obl files for two witnesses. obelisk-lang decides every judgment."""
import itertools
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
C=list(itertools.product(range(4),repeat=3))
L=["# Three witnesses, each one started other pair. Cases: all 64 words (one meaning of each; 0 = neither).",
"# acts = the word squares to -1, from the charge of step 23: x1 + x2 + x1 x2 on each witness, added up.","model Words {\n  case ["+", ".join(f"c{i}" for i in range(64))+"]\n}"]
names=[]
for w in range(3):
    for b in range(2): n=f"w{w}b{b}";names.append(n);L.append(rd(n,[c[w]>>b&1 for c in C]))
q=[sum((x&1)^(x>>1)^((x&1)&(x>>1)) for x in c)%2 for c in C]
L+=[rd('acts',q),rd('touched',[sum(x>0 for x in c) for c in C]),"prove covers(touched, acts)","prove force(touched, 1, acts, 1)","prove force(touched, 2, acts, 0)","prove force(touched, 3, acts, 1)"]
open('13a_acting_is_odd.obl','w').write("\n".join(L)+"\n")
A=list(itertools.product((0,1),repeat=9));P=list(itertools.permutations(range(3)))
odd=lambda p:sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2
holds=lambda a,p:sum(a[3*i+p[i]] for i in range(3))%2==odd(p)
L=["# The nine readable words between two witnesses. Cases: all 512 tables of fixed answers (0 = +1, 1 = -1).",
"# Six matchings, each with its rule of signs. All six together: no table. Force says infeasible. Drop any one rule: free.","model Tables {\n  case ["+", ".join(f"c{i}" for i in range(512))+"]\n}",
rd('first',[a[0] for a in A]),rd('all_six',[int(all(holds(a,p) for p in P)) for a in A]),'prove force(all_six, 1, first, "infeasible")']
for k,d in enumerate(P): L+=[rd(f'without{k}',[int(all(holds(a,p) for p in P if p!=d)) for a in A]),f'prove force(without{k}, 1, first, "free")']
open('13b_nine_words_no_table.obl','w').write("\n".join(L)+"\n")

D=list(itertools.product(range(4),repeat=2));qq=[sum((x&1)^(x>>1)^((x&1)&(x>>1)) for x in c)%2 for c in D]
L=["# Two witnesses. Cases: all 16 words. A readable word (not acting, not neither) is about both witnesses.","model Pairs {\n  case ["+", ".join(f"c{i}" for i in range(16))+"]\n}"]
L+=[rd(f'w{w}b{b}',[c[w]>>b&1 for c in D]) for w in range(2) for b in range(2)]
L+=[rd('acts',qq),rd('readable',[int(not a and any(c)) for a,c in zip(qq,D)]),rd('about_first',[int(c[0]>0) for c in D]),rd('about_second',[int(c[1]>0) for c in D]),
"prove force(readable, 1, about_first, 1)","prove force(readable, 1, about_second, 1)","# acting costs one paid change for each witness","prove build([w0b0, w0b1, w1b0, w1b1], [acts], 2)","refute build([w0b0, w0b1, w1b0, w1b1], [acts], 1)"]
open('13c_facts_are_relations.obl','w').write("\n".join(L)+"\n")
