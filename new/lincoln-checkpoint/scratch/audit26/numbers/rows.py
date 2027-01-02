# how many acts must there be before one thing holds both ends of a row of n start items? and how deep? every thing made on the row, by which places went in and what it means
def B(a,b,n): return sum((a>>i&1)*((b>>(i+1)&1)^(b>>(i-1)&1 if i else 0)) for i in range(n))&1
for n in (2,3,4,5,6,7):
    b={(1<<i,1<<i):(0,0) for i in range(n)}        # (places used, meaning): least acts, least depth
    ch=True
    while ch:
        ch=False
        for (p,m),(a,d) in list(b.items()):
            for (q,l),(c,e) in list(b.items()):
                if B(m,l,n):
                    k=(p|q,m^l); v=(a+c+1,max(d,e)+1); o=b.get(k,(99,99)); w=(min(v[0],o[0]),min(v[1],o[1]))
                    if w!=o: b[k]=w; ch=True
    ends=[v for (p,m),v in b.items() if p&1 and p>>(n-1)&1]
    print(n,'items in a row: least acts',min(v[0] for v in ends),', least depth',min(v[1] for v in ends))
