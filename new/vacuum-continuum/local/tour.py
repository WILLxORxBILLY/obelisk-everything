"""Directed cube Euler circuit. No signed rules in construction."""
def tour(n):
    adj=[list(reversed(range(n))) for _ in range(1<<n)]
    stack=[(0,None)]
    out=[]
    while stack:
        x,i=stack[-1]
        if adj[x]:
            j=adj[x].pop()
            stack.append((x^(1<<j),j))
        else:
            stack.pop()
            if i is not None:out.append(i)
    x=0
    seen=set()
    for i in reversed(out):
        seen.add((x,i))
        x^=1<<i
    assert x==0 and len(seen)==len(out)==n*(1<<n)
    return out[::-1]
