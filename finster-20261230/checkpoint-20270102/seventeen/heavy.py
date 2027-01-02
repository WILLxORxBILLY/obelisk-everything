"""Points; links = pairs that go; one act of four points.  Everything they make (by acts on each other).  n points that go, and perhaps one that does not."""
import itertools,collections
pc=lambda x:bin(x).count('1')
def closure(g):
    M=set(g); new=list(M)
    while new:
        x=new.pop()
        for y in list(M):
            if pc(x&y)&1:
                z=x^y
                if z not in M: M.add(z); new.append(z)
    return M
def sides(M):
    for c in M:
        A=[a for a in M if pc(a&c)&1]
        for x,y in itertools.combinations(A,2):
            if pc(x&y)&1: continue
            for z in A:
                if z not in (x,y,x^y) and not pc(z&x)&1 and not pc(z&y)&1 and any((pc(t&x)^pc(t&y))&1 for t in M) and any((pc(t&x)^pc(t&z))&1 for t in M) and any((pc(t&y)^pc(t&z))&1 for t in M): return True
    return False
for n in (5,6,7,8):
    links=[3<<i for i in range(n-1)]; a=closure(links+[0b1111]); h=closure(links+[0b0111|1<<n])
    print(n,'points that go: all four of the act go:',len(a),sides(a),'| one of the four stays put:',len(h),sides(h),'| of',2**(n-1)-1,'and',2**n-1,'even things')
