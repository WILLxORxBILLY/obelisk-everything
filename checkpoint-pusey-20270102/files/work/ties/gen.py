"""Writes the .obl files for ties. obelisk-lang decides every judgment."""
import itertools
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
b=lambda x,y:int(x!=0 and y!=0 and x!=y)
C=[(y,z) for y in(1,2,3) for z in(1,2,3)]
L=["# Two ties that meet at one witness: one uses its meaning y, the other its meaning z. Cases: the 9 pairs (y, z), 1 = u, 2 = v, 3 = u+v.","model Meet {\n  case ["+", ".join(f"c{i}" for i in range(9))+"]\n}",
rd('other_ties',[b(y,z) for y,z in C]),rd('same',[int(y==z) for y,z in C]),"# they can be held together (silent) exactly when they use the same meaning","prove force(other_ties, 0, same, 1)","prove force(other_ties, 1, same, 0)"]
open('14a_ties_that_meet.obl','w').write("\n".join(L)+"\n")
W=list(itertools.product(range(4),repeat=3));acts=[sum(x>0 for x in w)%2 for w in W];t=[sum(x>0 for x in w) for w in W]
f=(0,1,1);sil=[(b(w[1],1)+b(w[2],1)+1)%2 for w in W];n=[acts[W.index((w[0],w[1]^1,w[2]^1))] for w in W]
L=["# Three witnesses. Cases: all 64 words. Fact held between the second and the third: u with u.","model Three {\n  case ["+", ".join(f"c{i}" for i in range(64))+"]\n}",rd('acts',acts),rd('touched',t),
"# a joint word of exactly two witnesses never acts; of all three it does","prove force(touched, 2, acts, 0)","prove force(touched, 3, acts, 1)",
"# among words silent to the fact, a word and the word plus the fact agree on acting; elsewhere they need not",rd('silent_to_fact',sil),rd('agree',[int(x==y) for x,y in zip(acts,n)]),"prove force(silent_to_fact, 1, agree, 1)","refute force(silent_to_fact, 0, agree, 1)"]
open('14b_three_witnesses.obl','w').write("\n".join(L)+"\n")
