"""Writes 15_what_is_left.obl files. obelisk-lang decides every judgment."""
import sys,itertools
src=open('../LeftScan.py').read();ns={};exec(src[:src.index("for n in(1,2,3,4,5):")],ns)
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
for n,name,head in((2,'15a_two_witnesses_nothing_left','# Two witnesses. For each of the 6 full sets of facts: no word is left over (infeasible).'),(3,'15b_three_witnesses_one_left','# Three witnesses. For each of the 45 full sets of facts: every word left over acts (forced), so it cannot be one more fact.')):
    B,size=ns['setup'](n);N=4**n;F=ns['full_sets'](n)
    L=[head,"# left = silent to every fact held, and not itself one of them. Cases: all words.","model Words {\n  case ["+", ".join(f"c{i}" for i in range(N))+"]\n}",rd('acts',[size(a)%2 for a in range(N)])]
    for k,sp in enumerate(F):
        s=set(sp);L+=[rd(f'left{k}',[int(a not in s and not any(B(a,x) for x in sp)) for a in range(N)]),f'prove force(left{k}, 1, acts, '+('"infeasible")' if n==2 else '1)')]
    open(name+'.obl','w').write("\n".join(L)+"\n")
