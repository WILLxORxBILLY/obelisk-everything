"""Writes 18_asker_counted_in.obl. obelisk-lang decides every judgment."""
import random
src=open('../AskerScan.py').read();ns={};exec(src[:src.index("rng=random.Random(5)")],ns)
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
N=4;M=4**N;B,size=ns['setup'](N);F=ns['full_sets'](2);rng=random.Random(8)
L=["# Four witnesses: two are the world, two are the asker. Cases: all 256 words.","# The world holds a full set with the fact f; the asker holds a full set with b. The question is g; the asker's word al will carry the answer.",
"# The act is f + g + al. Forced: every held fact it is silent to stays; g alone is not held after it; g + al is; f + b still is.","model Words {\n  case ["+", ".join(f"c{i}" for i in range(M))+"]\n}"]
for k in range(12):
    A=rng.choice(F);C=[y<<4 for y in rng.choice(F)];S={x^y for x in A for y in C}
    g=rng.choice([r for r in range(1,16) if size(r)%2==0 and r not in A]);al=rng.choice([r<<4 for r in range(1,16) if size(r)%2==0 and r<<4 not in C])
    f=next(x for x in A if B(x,g));b=next(y for y in C if B(y,al));a=f^g^al;T={x^a if B(a,x) else x for x in S}
    L+=[rd(f'held{k}',[int(w in S)*(1+B(a,w)) for w in range(M)]),rd(f'after{k}',[int(w in T) for w in range(M)]),rd(f'asked{k}',[1 if w==g else 2 if w==g^al else 3 if w==f^b else 0 for w in range(M)]),
        f'prove force(held{k}, 1, after{k}, 1)',f'prove force(asked{k}, 1, after{k}, 0)',f'prove force(asked{k}, 2, after{k}, 1)',f'prove force(asked{k}, 3, after{k}, 1)']
open('18_asker_counted_in.obl','w').write("\n".join(L)+"\n")
