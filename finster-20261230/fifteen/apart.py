"""New demand: what tells two things of a place apart is itself a thing of that place, or nothing.  Only MADE things enter.
Place = all that is made from m things, each two other to each other (acts: [x,y] = x+y when x and y are other). Alike = compares alike with each of the m things."""
pc=lambda a:bin(a).count('1'); B=lambda a,b:(pc(a)*pc(b)+pc(a&b))&1
for m in range(2,13):
    T=[1<<i for i in range(m)]; made=set(T); new=list(T)
    while new:                                  # acts, until nothing new comes
        x=new.pop()
        for y in list(made):
            if B(x,y) and x^y not in made: made.add(x^y); new.append(x^y)
    row=lambda a:sum(B(a,t)<<i for i,t in enumerate(T)); rows={row(a) for a in made}|{0}; L=sorted(made)
    bad=[(a,b) for i,a in enumerate(L) for b in L[:i] if row(a^b) not in rows]; sil=[(a,b) for a,b in bad if B(a,b)]
    print('m %2d  ways %2d  made %3d  pairs whose difference is no thing there: %5d (of these other to each other: %d)  %s'%(m,m-1,len(made),len(bad),len(sil),'HOLDS' if not bad else ''))
