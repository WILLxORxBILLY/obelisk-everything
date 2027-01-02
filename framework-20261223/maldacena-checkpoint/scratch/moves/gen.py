from circuit import *
def L(ws): return "["+", ".join(f"({k}, {x}, {z})" for k,x,z in ws)+"]"
print("def zmask : Nat :=",zmask)
print("def hubA : List W :=",L(hubwords("a"))); print("def hubB : List W :=",L(hubwords("b")))
print("def ringT : List (List W) := ["+",\n  ".join(L(ringwords(e)) for e in range(4))+"]")
print("def ringF : List Nat :=",[ringflip(e) for e in range(4)]); print("def hubF : List Nat :=",[bit("zs",0)|bit("zs",2),bit("zs",1)|bit("zs",3)])
print("def zcell : List (Nat × Nat) := -- (cell mask, which question it copies: 0-3 ring edge, 4 p, 5 q)\n  ["+", ".join(f"({bit(t,i)}, {q})" for i in range(4) for t,q in(("zl",(i-1)%4),("zr",i),("zs",4+i%2)))+"]")
print("def free : List Nat :=",[bit(t,i) for i in range(4) for t in("L0","L1","R0","R1","K0","K1")])
print("def atVertex : List Nat :=",[sum(1<<c for c in range(n) if vert[c]==i) for i in range(4)])
# subsets test: uniform weights on ANY set of >=2 loop states, flat on all cuts?
exc=[]
def blk(r,A): return (r[A[0]-1],r[A[0]]) if len(A)==1 else r
for m in range(1,256):
    S_=[even[i] for i in range(8) if m>>i&1]
    if len(S_)<2: continue
    if all(len({sum(1 for t in S_ if blk(t,A)==blk(r,A))/2**(2*least(r,A)) for r in S_})==1 for A in cuts): exc.append(S_)
import sys; print("uniform sets flat on all cuts:",exc,file=sys.stderr)
