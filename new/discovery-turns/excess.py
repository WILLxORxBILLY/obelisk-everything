from local import *
# identify 64 exterior points as their own labels
blocks=[[k for k in F if len(g&k)==7] for g in I]
def mask(s):return sum(1<<outside.index(v) for v in s)
def go():
    rows=[]
    for g,line in zip(I,blocks):
        assert len(line)==8 and set.union(*(set(k)-inside for k in line))==set(outside)
        plane={rep(v) for v in g-{x}}
        R=[]
        for i,a in enumerate(line):
            for j in range(i,8):
                b=line[j]
                yes=sum(1<<(3*v+(v in a)+(v in b)) for v in plane)
                no=sum(7<<(3*v) for v in plane)^yes
                R.append((yes,no))
        rows.append(R)
    states=set()
    def join(R,b):
        if not R:
            states.add(b);return
        i=min(range(len(R)),key=lambda i:len(R[i]))
        for yes,no in R[i]:
            Q=[]
            for j,row in enumerate(R):
                if i==j:continue
                ok=[z for z in row if not z[0]&no]
                if not ok:break
                Q.append(ok)
            else:join(Q,b|yes)
    join(rows,0)
    def key(v,w):return sum(1<<(3*y+(1-B(y,v))+(1-B(y,w))) for y in W)
    full={key(v,w) for v in outside for w in outside}
    assert states==full and len(states)==2080 and all(len(set(r))==36 for r in rows)
    print(len(states),len(full),len(states-full),len(full-states))
    print(Counter(sum((b>>(3*v+1))&1 for v in W) for b in states-full))
if __name__=='__main__':go()
