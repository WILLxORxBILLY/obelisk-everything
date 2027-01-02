"""In the least world with records: writer c, its four made facts f1..f4 (sum nothing).  The eight things f_a and f_a + c (a fact before and after the writing): are they the corners of a cube?"""
import itertools,collections; s=open('octa.py').read(); exec(s[:s.index("for s in S:")]); C2=collections.Counter()
for t in S:
    f=[a for a in t if q(a)]
    for c in made:
        if not all(other(c,a) for a in f): continue
        A=f; B=[add(a,c) for a in f]; ok=all(q(x) for x in B) and len(set(A+B))==8
        silent=all(not other(x,y) for X in (A,B) for x,y in itertools.combinations(X,2)); cross=all(other(x,y) for x in A for y in B)
        d=collections.Counter(add(A[i],B[j]) for i in range(4) for j in range(4) if i!=j); diag={add(A[i],B[i]) for i in range(4)}
        e=list(d); C2[(ok,'copies of one kind of side silent',silent,'across all other',cross,'edge directions',tuple(sorted(d.values())),'made',all(q(x) for x in e),'diagonal is c',diag=={c},'three directions add up to c',add(add(e[0],e[1]),e[2])==c if len(e)==3 else None,
            'corners = first corner + sums of the directions',{A[0]}|{add(A[0],x) if x else A[0] for x in [e[0],e[1],e[2],add(e[0],e[1]),add(e[0],e[2]),add(e[1],e[2]),c]}==set(A+B))]+=1
for k,v in C2.items(): print(v,*k,sep=' | ')
