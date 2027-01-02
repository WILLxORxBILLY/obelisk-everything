# How many pure word-states can one hidden state sit under? signed words (quantum) vs toy (no sign), two cells.
import itertools
def run(signed):
    n=2;V=list(range(1,16));X=lambda v:v&3;Z=lambda v:v>>2;pc=lambda x:bin(x).count('1')
    B=lambda v,w:(pc(X(v)&Z(w))+pc(Z(v)&X(w)))%2
    s=(lambda v,w:((pc(X(v)&Z(v))+pc(X(w)&Z(w))+2*pc(Z(v)&X(w))-pc(X(v^w)&Z(v^w)))%4)//2) if signed else (lambda v,w:0)
    states=[]
    for a,b in itertools.combinations(V,2):
        if not B(a,b) and a^b>b:
            for x,y in itertools.product((0,1),repeat=2): states.append({a:x,b:y,a^b:(x+y+s(a,b))%2})
    key=lambda d:tuple(sorted(d.items()));ix={key(d):i for i,d in enumerate(states)}
    def post(i,o,k):
        d=states[i]
        if o in d: return i if d[o]==k else None
        c=[v for v in d if not B(v,o)][0]
        return ix[key({o:k,c:d[c],o^c:(k+d[c]+s(o,c))%2})]
    N=len(states);P={(o,k):[post(i,o,k) for i in range(N)] for o in V for k in(0,1)}
    orth=[[any(v in states[j] and states[j][v]!=x for v,x in states[i].items()) for j in range(N)] for i in range(N)]
    def image(F,o,k):
        im=set()
        for i in F:
            p=P[o,k][i]
            if p is None: return None
            im.add(p)
        return frozenset(im)
    noorth=lambda F:not any(orth[i][j] for i,j in itertools.combinations(F,2))
    def step1(F):
        for o in V:
            if not any((im:=image(F,o,k)) is not None and noorth(im) for k in(0,1)): return False
        return True
    level=[frozenset([i]) for i in range(N)];fam=set(level);cnt=[len(level)]
    while level:
        nxt=set()
        for F in level:
            for j in range(max(F)+1,N):
                if not any(orth[i][j] for i in F):
                    G=F|{j}
                    if all(G-{i} in fam for i in F) and step1(G): nxt.add(G)
        level=list(nxt);fam|=nxt;cnt.append(len(nxt))
        if len(nxt)>400000: print('stop');break
    one=max(len(F) for F in fam)
    ch=True;r=0
    while ch:
        bad={F for F in fam if any(not any((im:=image(F,o,k)) is not None and im in fam for k in(0,1)) for o in V)}
        ch=bool(bad);fam-=bad;r+=1
    m=max(len(F) for F in fam)
    print('signed' if signed else 'toy   ','states',N,'| sets by size (one-step rule)',cnt,'| largest, one-step',one,'| largest, all steps',m,'| rounds',r,'| hidden states needed >=',-(-N//m))
    return fam,m
run(True)
