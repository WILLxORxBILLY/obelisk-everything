"""Writes 11_one_witness.obl. obelisk-lang decides every judgment."""
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
E=[(0,1),(0,2),(1,2),(2,3)];pc=lambda x:bin(x).count('1')
B=lambda u,v:sum((u>>i&1)*(v>>j&1)+(u>>j&1)*(v>>i&1) for i,j in E)%2
q=lambda u:(pc(u)+sum((u>>i&1)*(u>>j&1) for i,j in E))%2
C=range(16);nm=lambda u:'+'.join('uvtW'[i] for i in range(4) if u>>i&1)
L=["# Step 59's world: the pair u, v, its trace t, its reader W. Cases: all 16 meanings m. Charge = the word acts (squares to -1).",
"model Meanings {\n  case ["+", ".join(f"c{i}" for i in C)+"]\n}"]+[rd(f'i{j}',[c>>j&1 for c in C]) for j in range(4)]+[rd('charge',[q(c) for c in C])]
L+=["# the difference between the trace and its meaning, r = u + v + t: only a meaning that contains the reader W is other to it",rd('other_r',[B(7,c) for c in C]),"prove covers([i3], other_r)","prove covers([other_r], i3)",rd('is_r',[int(c==7) for c in C]),"prove force(is_r, 1, charge, 0)"]
L+=["# keep one made item J. For m silent to J, exactly one of m, m + J acts. For m other to J, both act or neither does"]
for J in C:
    if q(J):
        k=nm(J).replace('+','')
        L+=[f"# J = {nm(J)}",rd(f'other_{k}',[B(J,c) for c in C]),rd(f'one_{k}',[q(c)^q(c^J) for c in C]),f"prove force(other_{k}, 0, one_{k}, 1)",f"prove force(other_{k}, 1, one_{k}, 0)",f'prove force(other_{k}, 0, charge, "free")']
open('11_one_witness.obl','w').write("\n".join(L)+"\n")
