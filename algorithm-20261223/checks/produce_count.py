"""The record's production counts, replayed exhaustively (Dec 29, mine). Read-only; prints only.
Source: 3-studies/whole-picture-and-reviews/blueprint-01a288cc/proofs/README.md lines 69 to 73 (128, 56, the cyclic
cancellation, the terminal test) and 3-studies/obl-language/word-spectrum-01a288cc/README.md lines 67 and 68 (fixed
readers 56 -> 16 -> 1; terminal silence on (A C), ((A A) A), (B (C A)) 56 -> 16 -> 4 -> 1). The cited rules.py and the
forcing/... folders are not in the collection, so the panel is rebuilt from the README's words: A, B positive
endpoints (B(A,B) = 1), C nonzero and silent to both. Space: four ports, compare = two hyperbolic pairs, B and the
turn built from other (XOR) and change (AND). A rule is the seven bits of ALGORITHM.md 1.19 row 68 (seven_bits)."""
import itertools
def other(u,v): return u^v
def B(x,y):  # pairs (bit0,bit1), (bit2,bit3)
    return ((x&1)&((y>>1)&1)) ^ (((x>>1)&1)&(y&1)) ^ (((x>>2)&1)&((y>>3)&1)) ^ (((x>>3)&1)&((y>>2)&1))
def T(a,x): return other(x,a) if B(a,x) else x
V=range(16)
def rule(P):
    al,be,ga,p0,q0,p1,q1=P
    def F(x,y):
        if x==0 and y==0: return 0
        if y==0: return x if al else 0
        if x==0: return y if be else 0
        if x==y: return x if ga else 0
        p,q=(p1,q1) if B(x,y) else (p0,q0)
        return (x if p else 0)^(y if q else 0)
    return F
rules={P:rule(P) for P in itertools.product((0,1),repeat=7)}
tables={P:tuple(F(x,y) for x in V for y in V) for P,F in rules.items()}
print("seven-bit rules:",len(rules),"| distinct as functions:",len(set(tables.values())),
      "| each respects every turn:",all(F(T(a,x),T(a,y))==T(a,F(x,y)) for F in rules.values() for a in V for x in V for y in V))
prod=[P for P,F in rules.items() if any(F(x,y) not in (0,x,y) for x in V for y in V)]
print("productive (some value other than 0 and both inputs):",len(prod))
def J(F,x,y,z): return F(F(x,y),z)^F(F(y,z),x)^F(F(z,x),y)
jac=[P for P,F in rules.items() if all(J(F,x,y,z)==0 for x in V for y in V for z in V)]
print("cyclically cancelling, all 128:",jac,"| among the productive:",[P for P in jac if P in prod],"(produce = (0,0,0,0,0,1,1))")
A,Bv,Cv=1,2,4   # B(A,B)=1; C silent to A and B
assert B(A,Bv)==1 and B(Cv,A)==0 and B(Cv,Bv)==0
step=[P for P in prod if J(rules[P],A,A,Bv)==0]; step2=[P for P in step if J(rules[P],A,A,Cv)==0]
print("fixed readers, cyclic sums at (A,A,B) then (A,A,C) equal to 0:",len(prod),"->",len(step),"->",len(step2),step2)
def silent(v): return B(A,v)==0 and B(Bv,v)==0
chain=[lambda F:F(A,Cv), lambda F:F(F(A,A),A), lambda F:F(Bv,F(Cv,A))]
cur=list(prod); counts=[len(cur)]
for c in chain:
    cur=[P for P in cur if silent(c(rules[P]))]; counts.append(len(cur))
print("terminal silence with A and B on (A C), ((A A) A), (B (C A)):"," -> ".join(map(str,counts)),cur)
# The fixed-reader chain "56 -> 16 -> 1" (word-spectrum README line 67) uses a "stated consistency test" whose
# definition is in a folder not in the collection. Four readings of it, at the same triples (A,A,B) then (A,A,C):
def terms(F,x,y,z): return (F(F(x,y),z),F(F(y,z),x),F(F(z,x),y))
def rd(v): return (B(A,v),B(Bv,v))
variants={
 "cyclic sum zero":lambda F,t:J(F,*t)==0,
 "three nested returns equal":lambda F,t:len(set(terms(F,*t)))==1,
 "readers A, B see equal bits on the three returns":lambda F,t:len({rd(v) for v in terms(F,*t)})==1,
 "readers A, B see the cyclic sum silent":lambda F,t:rd(J(F,*t))==(0,0),
}
for name,test in variants.items():
    s1=[P for P in prod if test(rules[P],(A,A,Bv))]; s2=[P for P in s1 if test(rules[P],(A,A,Cv))]
    print(f"fixed readers, {name}: {len(prod)} -> {len(s1)} -> {len(s2)}")
