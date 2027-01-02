# escape routes from "one at a time runs dry". items are derivations; a repeat adds nothing. meanings 1=x, 2=y, 3=x+y
import itertools
def run(pick,steps):
    items=[(1,'x'),(2,'y')]; have=set(items); new=[]
    for n in range(steps):
        i,j=pick(items); assert i[0]!=j[0]; t=(i[0]^j[0],(i,j)); new.append(t not in have)
        if t not in have: have.add(t); items.append(t)
    return items,new
count=lambda it:tuple(sum(i[0]==m for i in it) for m in (1,2,3))
newest=lambda it,m:[i for i in it if i[0]==m][-1]
# A. sees how many: the number of things, by threes, names the two meanings; of each meaning the newest is used
def A(it): p,q={2:(1,2),0:(2,3),1:(3,1)}[len(it)%3]; return newest(it,p),newest(it,q)
it,new=run(A,18); print('A counts, newest used: new at every act',all(new),'| counts after 18 acts',count(it))
# B. sees how many, but names the rarest pair (first in order): does counting help by itself?
def B(it):
    c=count(it); pr=[(p,q) for p in (1,2,3) for q in (1,2,3) if p!=q and c[p-1] and c[q-1]]; p,q=min(pr,key=lambda t:(c[t[0]-1]+c[t[1]-1],t)); return newest(it,p),newest(it,q)
it,new=run(B,200); print('B counts, rarest pair first: new things in 200 acts',sum(new))
# C. reads what is made: the oldest pair not made yet
def C(it):
    have=set(it)
    for n in range(len(it)):
        for a,b in [(it[k],it[n]) for k in range(n)]+[(it[n],it[k]) for k in range(n)]:
            if a[0]!=b[0] and (a[0]^b[0],(a,b)) not in have: return a,b
it,new=run(C,60); print('C reads what is made: new at every act',all(new))
# how deep can a present-state picker finish? all things at most n deep, from x, y
R={(1,'x'),(2,'y')}; h=[2]
for _ in range(2): R=R|{(i[0]^j[0],(i,j)) for i in R for j in R if i[0]!=j[0]}; h.append(len(R))
print('things at most 0, 1, 2 deep:',h,'-> new things needed',[k-2 for k in h],'; a present-state picker makes at most 2')
