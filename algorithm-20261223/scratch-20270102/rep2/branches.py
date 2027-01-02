exec(open('/tmp/claude-0/s/756915953289/scratchpad/rep2/standing.py').read().split("print(")[0])
nbr={x:[x^a for a in axes if B(a,x)] for x in range(1,256)}
orb=lambda x:min(x,R(x))
def onbrs(o):
    return {orb(y) for x in (o,R(o)) for y in nbr[x]}-{o}
def boundary(branch):
    out=set()
    for o in branch: out|=onbrs(o)
    return out-set(branch)
rows=[(127,[255]),(157,[189]),(149,[173,165])]
res=[(rep,br,sorted(boundary([orb(b) for b in br])),[c(orb(b)) for b in br],c(rep)) for rep,br in rows]
w=lambda x:bin(z(x)).count('1')
anch_ok=all(w(x^a)==w(x) for x in range(1,256) for a in axes[:8] if B(a,x))
J=axes[8]; J_ok=all(abs(w(x^J)-w(x))==2 for x in range(1,256) if B(J,x))
Rw=all(w(R(x))==w(x) for x in range(256))
print("branches (required repeat, branch, boundary orbits, branch colours, repeat colour):",res)
print("ordinary anchors preserve w:",anch_ok,"| active J changes w by exactly 2:",J_ok,"| reversal preserves w:",Rw,"| weight layers:",sorted({w(x) for x in range(1,256)}))
