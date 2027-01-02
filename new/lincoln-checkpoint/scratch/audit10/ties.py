from start_kept import meanings, run
for name,n,E in (('two silent pairs, one item each',4,[(0,1),(2,3)]),('a pair beside a path of four',6,[(0,1),(2,3),(3,4),(4,5)]),('two silent paths of four',8,[(0,1),(1,2),(2,3),(4,5),(5,6),(6,7)])):
    S,B,cnt=meanings(n,E); S=[s for s in S if s]; h=run(S,B,cnt,10,1)
    comp={S[0]}; 
    while True:
        new={b for a in comp for b in S if B(a,b)}-comp
        if not new: break
        comp|=new
    print(name,'| members',len(comp),len(S)-len(comp),'| share of the items in the first part after 0..10 rounds:',[round(float(__import__('fractions').Fraction(sum(x[s] for s in comp),sum(x.values()))),6) for x in h])
