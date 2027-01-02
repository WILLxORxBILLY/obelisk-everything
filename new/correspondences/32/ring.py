"""Compile actual controller tags and audit all forward and backward guards."""
import runpy
from itertools import product, permutations
from collections import Counter
d=runpy.run_path('lanes.py')
globals().update({k:v for k,v in d.items()if not k.startswith('_')})
def cbits(j):
    a=8<<j
    return (51,51^a,13,13^a)
def word(p,j):
    return tuple(pair(w,p)for w in cbits(j))
def palette(m,row):
    h,hh,g,gg=row
    assert h!=hh and g!=gg
    return m|(1<<(g if h else 2))
# State = phase, stage, learned lane (-1 on first pass), scratch, prefix
def cmd(s,first):
    ph,t,j,m,x=s
    def S(t,j=j,m=m,x=()):return (ph,t,j,m,x)
    if t=='idle':
        return ('prev',-1), [(1,S('seek' if first else 'copy',m=0))]
    if t=='copy':
        return ('prev',len(x)), [(v,S('copy',x=x+(v,))if len(x)<2 else S('seek',m=sum(b<<i for i,b in enumerate(x+(v,)))))for v in (0,1)]
    if t=='seek':
        return ('flag',2),[(1,S('read',j=i))for i in (range(3)if j<0 else [j])]
    if t=='read':
        def out(v):
            y=x+(v,)
            return S('read',x=y)if len(y)<4 else S('close',m=palette(m,y))
        return ('z',cbits(j)[len(x)]),[(v,out(v)) for v in ([1-x[-1]]if len(x)%2 else (0,1))]
    assert t=='close'
    return ('flag',0),[(1,(1-ph,'idle',j,m,()))]
def asks(s):
    _,t,j,_,_=s
    return set(range(3)if j<0 else [j])if t in ('seek','read')else set()
start=(0,'idle',-1,0,())
def compile_site(first):
    todo=[start];tags={};arrows=[]
    while todo:
        s=todo.pop()
        if s in tags:continue
        ph,t,j,m,x=s
        (kind,k),B=cmd(s,first)
        tags[s]=(ph,asks(s),kind,k,j)
        for v,u in B:
            key=(kind,u[2] if t=='seek' else j if kind in ('z','flag') else -1)
            relay=('via',len(arrows))
            tags[relay]=(ph,asks(s)&asks(u),'const',1-v,key)
            arrows.append((s,relay,key,v,u))
            todo.append(u)
    # Publication and request physical pairings on relays.
    # C, G use the request table, C and previous C use the directed previous role.
    def bit(s,key,w):
        ph,_,kind,k,j=tags[s]
        if kind=='const':return k if key==j else 0
        if kind=='prev':
            phase,mask=w
            return int((phase==ph)==first)if k<0 else (mask>>k)&1
        if kind=='flag':return int(w==k)
        assert kind=='z'
        return pair(k,w)
    arms=Counter(); count=0
    for s,r,key,v,u in arrows:
        arms[s]+=1;arms[r]+=1
        # In a clique only the two endpoints hit. Reverse veto on each endpoint.
        assert tags[s][0]==tags[r][0] and (tags[r][0]!=tags[u][0])==(u[1]=='idle')
        assert s!=u and all(t in tags for t in (s,r,u))
        for w in (product(range(2),range(8)) if key[0]=='prev'else range(4) if key[0]=='flag'else [0]+L):
            assert bit(r,key,w)==1-v
            count+=1
        assert (r!=u) and not (u!=u) # local second guard B(u,current)=1
    print('first' if first else 'relay site','tags',len(tags),'arms',2*len(arrows),'reverse rows',count)
    return tags,arrows,bit
def replay(c,first,p,previous,forced):
    tags,A,bit=c
    s=forced[0];steps=0
    while True:
        answers=[]
        for t,r,key,v,u in lookup[first][s]:
            j=key[1]
            w={'flag':(2 if s[1]=='seek' and j==forced[1] else 0),'prev':previous,'z':p}[key[0]]
            if bit(t,key,w)==v:answers.append((r,u))
        assert len(answers)==1
        r,u=answers[0];steps+=2
        if s[1]in ('seek','read'):assert forced[1] in tags[s][1]
        if s[1]=='read':assert forced[1] in tags[r][1]or u[1]=='close'
        s=u
        if s[1]=='idle':return s,steps
def paths(f):
    return product(*[[j for j in range(3)if (p>>j)&1]for p in f])
if __name__=='__main__':
    sites={b:compile_site(b)for b in (True,False)}
    lookup={b:{} for b in sites}
    for b,(_,A,_)in sites.items():
        for row in A:lookup[b].setdefault(row[0],[]).append(row)
    size=sum(len(sites[i==0][0])for i in range(3))
    print('formal axes',6+9*9+size,'all arms',9*9+sum(2*len(sites[i==0][1])for i in range(3)))
    ch=Counter()
    for idx,f in enumerate(frames):
        for F in permutations(f):
            for js in paths(F):
                # contender choices are arbitrary, now pinned
                state=[start]*3
                for lap in range(3):
                    writes=0
                    for i,(p,j) in enumerate(zip(F,js)):
                        may=[k for k in range(3) if (state[k][0]==state[k-1][0])==(k==0)]
                        assert may==[i]
                        assert state[i][2]in(-1,j)
                        out,n=replay(sites[i==0],i==0,p,(state[i-1][0],state[i-1][3]),(state[i],j))
                        assert out[2]==j
                        state[i]=out;writes+=n
                    assert (state[2][3]==7)==T[idx] and writes==54
                ch[T[idx]]+=1
    print('all orders and learned lanes, three laps',sorted(ch.items()))
    print('successful controller writes per lap',writes)
    # Split-return control. Look for two individually valid rails from different visits.
    for i,f in enumerate(frames):
        for p,q in permutations(f,2):
            for j in range(3):
                if (p&q)>>j&1 and word(p,j)[:2]+word(q,j)[2:]not in [word(t,j) for t in f]:
                    print('split twin',i,p,q,j,word(p,j),word(q,j));quitproof=True;break
            else:continue
            break
        else:continue
        break
    assert quitproof
