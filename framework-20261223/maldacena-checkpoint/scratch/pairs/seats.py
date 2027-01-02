import numpy as np, itertools
rng=np.random.default_rng(11); L=60; mv=[(1,0),(0,1),(-1,1)]   # rows of x, y, z=y-x; seat 0 goes on, seat 1 goes back
def act(s):          # both seats of row a full, both of row c empty, just one of row b
    m=s.copy()
    for a,b,c in itertools.permutations(range(3)):
        f=s[a,0]&s[a,1]&(s[b,0]^s[b,1])&~s[c,0]&~s[c,1]; m[a]&=~f; m[c]|=f
    return m
inside=lambda s:s[:,::-1].copy()                                 # link turn within a place
def between(s):                                                  # link turn: odd seat of a place with the even seat of the next
    n=s.copy()
    for a in range(3): n[a,0]=np.roll(s[a,1],mv[a],(0,1)); n[a,1]=np.roll(s[a,0],(-mv[a][0],-mv[a][1]),(0,1))
    return n
def signed(s):       # step 230: act, then go on by the sign
    s=act(s); return np.array([[np.roll(s[a,0],mv[a],(0,1)),np.roll(s[a,1],(-mv[a][0],-mv[a][1]),(0,1))] for a in range(3)])
s=rng.random((3,2,L,L))<.5; s0=s.copy(); a=s.copy(); b=s.copy(); same=True
for t in range(200): a=between(inside(act(a))); b=signed(b); same&=(a==b).all()
print("200 cycles: the run on seats is the signed run, seat for seat:",same)
print("act and the turn within a place change places:",(act(inside(s))==inside(act(s))).all(),"; act twice is nothing:",(act(act(s))==s).all())
c=s.copy(); d=s.copy()
for t in range(50): c=between(act(inside(act(c)))); d=between(inside(d))
print("act before AND after the turn within a place: the same as no act at all:",(c==d).all())
# backwards: exchange the seats, run on, exchange again
e=act(inside(a)); 
for t in range(200): e=between(inside(act(e)))
print("backwards by exchanging the seats and running on:",(act(inside(e))==s0).all() or (inside(act(e))==s0).all())
# which seat is called even: chosen line by line, by chance
i,j=np.meshgrid(np.arange(L),np.arange(L),indexing='ij'); line=[j,i,(i+j)%L]; flip=[rng.random(L)<.5 for _ in range(3)]
def rename(s): n=s.copy(); [n.__setitem__((a,slice(None)),np.where(flip[a][line[a]],s[a,::-1],s[a])) for a in range(3)]; return n
print("names of the seats changed line by line: the act does not see it:",(act(rename(s))==rename(act(s))).all())
# in balance: two goers and a looker-on by signs; does that act see the names?
def bal(s):          # goers u,-w ... x and z' : here x(+) and y(-) with looker z(+) = y-x: x->x+z=y, y(-)-> -y+z=-x
    m=s.copy(); f=s[0,0]&s[1,1]&s[2,0]&~s[1,0]&~s[0,1]; m[0,0]&=~f; m[1,1]&=~f; m[1,0]|=f; m[0,1]|=f; return m
print("in balance the act does see it:",not (bal(rename(s))==rename(bal(s))).all())
