# writes onefact.obl. A case: one of 16 tables t, and a difference u to v that is one-way or two-way. Things give themselves 0. c is what u and v make: to u it is t(0, D(v,u)), to v it is t(D(u,v), 0) = t(1, 0).
rows=[]
for k in range(16):
    t=lambda a,b: k>>(2*a+b)&1
    for two in (0,1):
        cu,cv=t(0,two),t(1,0)                      # what c is to u and to v
        new=int((cu,cv) not in ((0,0),(0,1),(two,0)))   # told from nothing, from u (0 to u, 1 to v), from v (two to u, 0 to v)
        rows.append(dict(two=two,new=new,t00=t(0,0),t01=t(0,1),t10=t(1,0),t11=t(1,1)))
bit=lambda xs:'['+', '.join('bit(%d)'%x for x in xs)+']'
out=['# Written by onefact.py. A case: one of 16 tables, and a difference that is one-way or two-way: 32 cases. new: what the two make can be told, by asking about the two, from nothing and from each of them.','model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}']
for n in ('two','new','t00','t01','t10','t11'): out.append('read %s = %s'%(n,bit([r[n] for r in rows])))
seen=[]
for r in rows:
    if (r['two'],r['new']) not in seen: seen.append((r['two'],r['new']))
A,B=seen.index((1,1)),seen.index((0,1))
out+=['# two-way and new: the maker that is other to w decides, whichever it is','prove force([two, new], %d, t01, 1)'%A,'prove force([two, new], %d, t10, 1)'%A,'# one-way and new: two makers that are silent to w make something other to w','prove force([two, new], %d, t00, 1)'%B,'# the rest is not told by one difference','prove force([two, new], %d, t00, "free")'%A,'prove force([two, new], %d, t11, "free")'%A,'refute covers([two, new], t01)']
open('onefact.obl','w').write('\n'.join(out)+'\n'); print(seen,A,B)
