exec(open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s262/hand.py').read().split("if __name__=='__main__':")[0])
def lk(st,order,F):
    for j in order:
        for par in (F[j],1-F[j]):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st: k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
rng=np.random.default_rng(0)
for nm,s in (('two',{(0,0,0),(0,0,1)}),('three',{(0,0,0),(0,0,1),(0,1,1)}),('five',{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)}),('six at rest',{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)})):
    r=[]
    for rows,half in ((0,0),(1,0),(0,1),(1,1)):
        h=0
        for run in range(40):
            t=s
            for b in range(150):
                t=go(lk(t,rng.permutation(3) if rows else (0,1,2),rng.integers(0,2,3) if half else (0,0,0)))
                if width(t)>6: break
            else: h+=1
        r.append(h)
    print(nm,'holds in how many of 40 runs: as it is, rows by chance, halves by chance, both:',r)
