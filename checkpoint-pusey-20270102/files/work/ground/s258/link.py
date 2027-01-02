"""The link as a thing: it turns what is other to it at both of its ends, if the sum of the ways over the two places stays."""
import numpy as np, collections, itertools, time
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)            # way i along link j: +1, -1, or silent
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
for j in range(3):                                            # the turn by w=W[j]: a goes to a - (a.w) w
    for i in range(6): assert W[T[j][i]]==(W[i][0]-sg(i,j)*W[j][0],W[i][1]-sg(i,j)*W[j][1])
def links(st,order=(0,1,2)):
    for j in order:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st:
                k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
go=lambda st:{(x+W[i][0],y+W[i][1],i) for x,y,i in st}
width=lambda st:max(sq(a[0]-b[0],a[1]-b[1]) for a in st for b in st)**.5
if __name__=='__main__':
    rng=np.random.default_rng(258)
    # two things
    held=[]
    for (dx,dy) in [(0,0)]+W:
        for a in range(6):
            for b in range(6):
                s={(0,0,a),(dx,dy,b)}
                if len(s)<2: continue
                w=0; t=s
                for n in range(60): t=go(links(t)); w=max(w,width(t))
                if w<4: held.append(((dx,dy),a,b,round(w,2)))
    print('two things: starts that hold',len(held),'of which all one way',sum(a==b for _,a,b,_ in held)); print([h for h in held if h[1]!=h[2]])
    for n in (3,4,5,6,8,12):
        c=collections.Counter()
        for run in range(200):
            s=set()
            while len(s)<n: s.add((int(rng.integers(-1,2)),int(rng.integers(-1,2)),int(rng.integers(6))))
            for t in range(200): s=go(links(s))
            # groups: things within 3 links
            L=list(s); g=list(range(n))
            for a in range(n):
                for b in range(a):
                    if sq(L[a][0]-L[b][0],L[a][1]-L[b][1])<=9:
                        ga,gb=g[a],g[b]; g=[gb if z==ga else z for z in g]
            for z,k in collections.Counter(g).items():
                ways={L[a][2] for a in range(n) if g[a]==z}; c[(k,'one way' if len(ways)==1 else 'body')]+=1
        print(n,'things from a heap, after 200 beats, groups:',dict(sorted(c.items())))
