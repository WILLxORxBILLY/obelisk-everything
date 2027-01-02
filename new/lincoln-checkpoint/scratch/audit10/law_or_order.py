# Item level, one pair (x, y and their sum), every item kept separately. Exact whole numbers.
# (1) single acts, oldest first, each ordered positive pair performed once: the states met when the first k items are done.
# (2) single acts, each ordered positive pair of present items equally likely (repeats allowed): which pairs ever perform?
import random
B=lambda a,b: a!=b                      # meanings 1,2,3 of one pair: all three are other to each other
def oldest(kmax):
    it=[1,2]; k=0; done=0; seen=[(1,1,0)]; marks=[2]
    while k<kmax:
        for j in range(k):
            if B(it[j],it[k]): it.append(it[j]^it[k]); it.append(it[j]^it[k])
        k+=1
        if k==marks[-1]:
            seen.append(tuple(it.count(m) for m in (1,2,3))); marks.append(len(it))
    return seen,marks
print('oldest first, single acts: state each time all pairs among the items present at the last mark are done:',oldest(92)[0])
rnd=random.Random(1); res=[]
for rep in range(400):
    it=[1,2]; done=set(); 
    while len(it)<3000:
        i,j=rnd.randrange(len(it)),rnd.randrange(len(it))
        if B(it[i],it[j]): done.add((min(i,j),max(i,j))); it.append(it[i]^it[j])
    f=[sum((i,j) in done for i in range(k) for j in range(i) if B(it[i],it[j])) if 0 else sum(((min(i,j),max(i,j)) in done) for i in range(k) for j in range(i) if B(it[i],it[j]))/max(1,sum(B(it[i],it[j]) for i in range(k) for j in range(i))) for k in (5,20,100)]
    pos=(len(it)**2-sum(it.count(m)**2 for m in (1,2,3)))/2
    res.append(f+[len(done)/pos])
n=len(res)
print('equally likely acts, 3,000 items, mean share of the unordered positive pairs that ever performed: among the first 5 items %.3f, first 20 %.3f, first 100 %.3f, all items %.5f'%tuple(sum(r[c] for r in res)/n for c in range(4)))
