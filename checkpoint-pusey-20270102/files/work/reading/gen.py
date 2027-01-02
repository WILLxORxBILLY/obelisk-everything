"""Writes 12_only_reading.obl. obelisk-lang decides every judgment."""
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
E=[(0,1),(0,2),(1,2),(2,3)];pc=lambda x:bin(x).count('1')
B=lambda u,v:sum((u>>i&1)*(v>>j&1)+(u>>j&1)*(v>>i&1) for i,j in E)%2
q=lambda u:(pc(u)+sum((u>>i&1)*(u>>j&1) for i,j in E))%2
C=range(16);nm=lambda u:'+'.join('uvtW'[i] for i in range(4) if u>>i&1)
L=["# Step 59's world: the pair u, v, its trace t, its reader W. Cases: all 16 meanings m.","# 'moves' = how many of the actors that leave the kept items alone are other to m. If it is not 0, a double turn sends m to -m,",
"# so a reading that no such actor can change is 0 on m. Claim: moves is 0 exactly on what the kept items span.","model Meanings {\n  case ["+", ".join(f"c{i}" for i in C)+"]\n}"]
act=[u for u in C if q(u)];read=[u for u in C if u and not q(u)];n=0
def add(S,title):
    global n
    free=[a for a in act if not any(B(a,s) for s in S)];sp={0}
    for s in S: sp|={x^s for x in sp}
    L.extend([f"# kept: {title}",rd(f'moves{n}',[sum(B(a,m) for a in free) for m in C]),rd(f'kept{n}',[int(m in sp) for m in C]),f"prove force(moves{n}, 0, kept{n}, 1)",f"prove covers(moves{n}, kept{n})"]);n+=1
add([],'nothing')
for r in read: add([r],f'the readable word {nm(r)}')
for J in act: add([J],f'the actor {nm(J)}')
for J in act:
    for r in read:
        if not B(J,r): add([J,r],f'the actor {nm(J)} and the readable word {nm(r)}')
open('12_only_reading.obl','w').write("\n".join(L)+"\n")
