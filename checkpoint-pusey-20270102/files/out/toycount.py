import itertools
B=lambda v,w:(v[0]*w[1]+v[1]*w[0]+v[2]*w[3]+v[3]*w[2])%2
pts=list(itertools.product((0,1),repeat=4));L=[l for l in pts if any(l)]
st=set()
for a,b in itertools.combinations(L,2):
    if not B(a,b):
        for x,y in itertools.product((0,1),repeat=2):
            st.add(frozenset(p for p in pts if sum(i*j for i,j in zip(a,p))%2==x and sum(i*j for i,j in zip(b,p))%2==y))
print('toy pure states',len(st),'states over each hidden point',{sum(p in s for s in st) for p in pts})
for n in(1,2,3,4,5):
    S=2**n
    for j in range(1,n+1): S*=2**j+1
    m=5*3**(n-2) if n>1 else None
    print(n,'futures',S,'toy hidden points',4**n,'signed hidden states >=',-(-S//m) if m else '-')
