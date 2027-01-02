# rows of links: n links, n+1 points, a made thing is a pair of points. As far as comparing tells a set is the same as its rest.
# can a record p of h be written by two acts, without any r: p' acts on p, then the thing that is carried for h + p'. And how many can hold a record of one h?
import itertools
for n in range(3,12):
    P=range(n+1); full=(1<<n+1)-1; made={1<<a|1<<b for a,b in itertools.combinations(P,2)}; even=(n+1)%2==0
    same=lambda u,v:u==v or (even and u^v==full); om=lambda a,b:bin(a&b).count('1')&1
    carried=lambda u:next((m for m in made if same(m,u)),None); w=[]
    for h,p,q in itertools.permutations(sorted(made),3):
        if om(p,q) and not om(p,h) and not om(q,h):
            y=carried(h^q)
            if y is not None:
                r=p^q; r=r^y if om(r,y) else r
                if same(r,p^h) and (h^y if om(h,y) else h)==h: w.append((h,p,q,y)); break
    print('row of',n,'links,',n+1,'points: written without r, as far as comparing tells:',[[i+1 for i in P if x>>i&1] for x in w[0]] if w else 'no')
