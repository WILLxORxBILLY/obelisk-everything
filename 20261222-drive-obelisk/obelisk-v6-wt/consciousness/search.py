"""Shortest fixed turn program that moves exactly the records with no internal explanation."""
from collections import defaultdict

def dot(x,y):
    return bin(x & y).count('1') & 1

def cross(x,y):
    a,b,c = ((x>>i)&1 for i in range(3))
    d,e,f = ((y>>i)&1 for i in range(3))
    return (b*f^c*e)|((a*f^c*d)<<1)|((a*e^b*d)<<2)

def turn(g,q,b):
    return b ^ (cross(g,q) if dot(q,b) else 0)

masks=range(1,8)
tables={q: [bytes(turn(g,q,b) for b in range(8)) for g in masks] for q in masks}
# For each g take two independent internal records and one outside.
example={g: [x for x in masks if not dot(g,x)][:2]+[g & -g] for g in masks}
start=bytes(x for g in masks for x in example[g])
def step(u,q):
    return bytes(tables[q][i//3][a] for i,a in enumerate(u))

def find(limit):
    """At each depth join two half-words agreeing on all internal planes.
    For each g, agreement on the two basis columns implies agreement on
    the whole internal plane. A difference at one point off that plane
    then gives a difference everywhere off it by linearity. Each turn is
    its own inverse, so append the reverse of one half to the other.
    The first successful depth rules out all smaller half-lengths.
    """
    seen={start}
    front={start:()}
    groups=defaultdict(list)
    groups[start[::3]+start[1::3]].append((start[2::3],()))
    counts=[1]
    for level in range(1,limit+1):
        nxt={}
        best=None
        for u,w in front.items():
            for q in masks:
                v=step(u,q)
                if v in seen:continue
                seen.add(v)
                word=w+(q,)
                nxt[v]=word
                bucket=groups[v[::3]+v[1::3]]
                out=v[2::3]
                for z,old in bucket:
                    if all(x!=y for x,y in zip(z,out)):
                        candidate=word+old[::-1]
                        if best is None or len(candidate)<len(best):
                            best=candidate
                bucket.append((out,word))
        counts.append(len(nxt))
        if best is not None:
            return best,counts
        front=nxt
    return None,counts
if __name__=='__main__':print(find(7))

def other_records():
    """Use the Obelisk equal-record test also for full paths and both endpoints."""
    from itertools import product
    cases=tuple(product(masks,range(8)))
    # Only pairs starting with identical answers and asking for opposite verdicts matter.
    conflicts=[(i,j) for i,(g,r) in enumerate(cases) for j,(h,s) in enumerate(cases)
               if i<j and r==s and dot(g,r)!=dot(h,s)]
    identity=bytes(range(56))
    ops={q:bytes(8*(g-1)+turn(g,q,x) for g,x in cases)+bytes(range(56,256)) for q in masks}
    def agrees(u,i,j):
        return (u[i]&7)==(u[j]&7)
    def path(limit):
        # Keep an originally conflicting pair only while its entire trace still agrees.
        def extend(u,remaining,n):
            if not remaining:return ()
            if not n:return None
            for q,m in ops.items():
                v=u.translate(m)
                rest=[(i,j) for i,j in remaining if agrees(v,i,j)]
                if len(rest)<len(remaining) or v!=u:
                    suffix=extend(v,rest,n-1)
                    if suffix is not None:return (q,)+suffix
            return None
        for n in range(limit+1):
            found=extend(identity,conflicts,n)
            if found is not None:return found
    def endpoints(limit):
        bank={identity:()}
        seen={identity}
        for _ in range(limit):
            nxt={}
            for u,w in bank.items():
                for q,m in ops.items():
                    v=u.translate(m)
                    if v in seen:continue
                    if all(not agrees(v,i,j) for i,j in conflicts):return w+(q,)
                    seen.add(v)
                    nxt[v]=w+(q,)
            bank=nxt
    return path(5),endpoints(8)

def meter_search():
    """Solve for a fixed word writing the target into one blank coordinate.

    For a current reading r and flag m represent the desired bit as
    m + h[g] dot r. Pushing through a turn with lift c replaces h[g]
    by h[g] + (h[g] dot (g cross q) + c) q. This is an involution.
    Join the search from h[g]=g to the search from all h[g]=0.
    """
    actions = {}
    for q in masks:
        for c in (0,1):
            def update(g,h):
                return h ^ (q if dot(h,cross(g,q)) ^ c else 0)
            actions[q,c]=bytes(8*(g-1)+update(g,h) for g in masks for h in range(8))+bytes(200)
    start=bytes(8*(g-1)+g for g in masks)
    end=bytes(8*(g-1) for g in masks)
    front=[{start:()},{end:()}]
    seen=[dict(f) for f in front]
    counts=[[1],[1]]
    for depth in range(1,11):
        side=depth%2
        rest=seen[1-side]
        nxt={}
        found=None
        for u,w in front[side].items():
            for q,m in actions.items():
                v=u.translate(m)
                if v in seen[side] or v in nxt:continue
                if v in rest and found is None:
                    joint=w+(q,)+rest[v][::-1]
                    found=joint[::-1] if side else joint
                nxt[v]=w+(q,)
        counts[side].append(len(nxt))
        front[side]=nxt
        seen[side].update(nxt)
        if found is not None:
            return found,counts
    raise AssertionError('Meter not reached')
