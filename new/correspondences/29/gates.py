"""Finite controls for the two separate obstructions in Charges.md."""
for n in range(2,11):
    N=1<<n
    swap=[i^3 if (i&3) in (1,2) else i for i in range(N)]
    assert sum(i<j for i,j in enumerate(swap))==N//4
    if n==2:
        print('two wires have odd permutation sign, outside factorization')
        continue
    # Flip wire 2 (zero-based) and compose with the wire 0,1 swap.
    a=[i^4 for i in range(N)]
    b=[swap[i]^4 for i in range(N)]
    assert all(v[v[i]]==i and v[i]!=i for v in (a,b)for i in range(N))
    assert all(a[b[i]]==swap[i]for i in range(N))
    seen={1};todo=[1]
    while todo:
        x=todo.pop()
        for i in range(n):
            if x>>i&1:
                for j in range(n):
                    if i!=j and (y:=x^(1<<j)) not in seen:
                        todo.append(y);seen.add(y)
    assert len(seen)==N-1
    print(n,'wires, nonzero character orbit',len(seen),'lower bound',len(seen)+n)
