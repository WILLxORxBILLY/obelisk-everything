"""A minimal evaluator of the .obl core words, written by me (Dec 24) from the definitions in
1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md section 03 and
fundamental-9d56c052/DICTIONARY.md (as quoted in ALGORITHM.md section 2.4). It is not the Obelisk Core or the Rust engine.

  q ::= input | other(q,q) | change(q,q)
  other(p,q)(x) = p(x) XOR q(x);  change(p,q)(x) = p(x) AND q(x)
  covers(W,q): for all i<j, W(i)=W(j) implies q(i)=q(j); returns a first-appearance decoder or the least collision
  force(W,w,q): scan the fibre W^-1(w) in order 0..N-1 into {} infeasible, {0}, {1}, {0,1} free, with least witnesses
  perp(S): pairs i<j that every read in S leaves equal
"""
class Bank:
    def __init__(self, cases): self.cases=list(cases); self.N=len(self.cases)
    def read(self, f): return [f(x) for x in self.cases]
def other(p,q): return [a^b for a,b in zip(p,q)]
def change(p,q): return [a&b for a,b in zip(p,q)]
def record(*cols): return [tuple(c[i] for c in cols) for i in range(len(cols[0]))]
def covers(W,q):
    first={}
    for j,w in enumerate(W):
        if w in first:
            i=first[w]
            if q[i]!=q[j]: return False,(i,j)
        else: first[w]=j
    return True,{w:q[i] for w,i in first.items()}
def force(W,w,q):
    seen={}
    for i,(wi,qi) in enumerate(zip(W,q)):
        if wi==w and qi not in seen: seen[qi]=i
    if not seen: return "infeasible",{}
    if len(seen)==1: return list(seen)[0],seen
    return "free",seen
def perp(S,N):
    return [(i,j) for i in range(N) for j in range(i+1,N) if all(s[i]==s[j] for s in S)]
def judge(name,W,q,expect=None):
    ok,info=covers(W,q)
    line=("prove " if ok else "refute ")+f"covers({name})"+("" if ok else f"   least collision {info}")
    if expect is not None: line+=f"   [{'as stated' if ok==expect else 'NOT as stated'}]"
    print(line); return ok
