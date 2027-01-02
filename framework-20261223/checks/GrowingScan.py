"""A closed world that grows or shrinks evenly, in a plane and time (CHAIN step 386). Needs StrengthScan.py beside it. Agent-written, Jan 2, 2027. Proofs: Growing.lean.
Closed surfaces of flat triangles, put together by lot, with lengths l by lot at the age T. All lengths grow as the age. Each cell is then a piece of flat space and time: its three things go straight, away from one event, and have the age T there. The bend at a thing is one turn less the angles between the cells round its line, measured at right angles to the line.
1. The angles straight from the lines, at the age T and at 3 T. 2. All bends together, next to 2 or 0 turns. 3. What the growth adds, next to the room times the square of the rate of growth."""
import math, random, itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import StrengthScan as S
dot=lambda x,y:x[0]*y[0]-x[1]*y[1]-x[2]*y[2]
def lines(a,b,c,T):
    """three things of age T from one event, with the distances a = 23, b = 13, c = 12: unit vectors u with u.u = 1"""
    f=lambda l:1+l*l/(2*T*T); A,B,C=f(a),f(b),f(c); s=math.sqrt(C*C-1); x=(C*B-A)/s; return (1.,0.,0.),(C,s,0.),(B,x,math.sqrt(B*B-1-x*x))
def angle(p,q,r,u):
    """between the ways to q and to r, seen from p, at right angles to p's line u"""
    w=[]
    for o in (q,r): d=[x-y for x,y in zip(o,p)]; k=dot(d,u); w.append([x-k*y for x,y in zip(d,u)])
    return math.acos(max(-1,min(1,-dot(w[0],w[1])/math.sqrt(dot(w[0],w[0])*dot(w[1],w[1])))))/S.TURN
def world(T,r,age,later):
    l={}; at={}; room=0
    for t in T:
        for e in itertools.combinations(t,2): l.setdefault(e,r.uniform(1,1.95))
    for t in T:
        a,b,c=l[t[1],t[2]],l[t[0],t[2]],l[t[0],t[1]]; u=lines(a,b,c,age); x=[[later*age*y for y in v] for v in u]; h=(a+b+c)/2; room+=math.sqrt(h*(h-a)*(h-b)*(h-c))
        for i in range(3): at[t[i]]=at.get(t[i],0)+angle(x[i],x[(i+1)%3],x[(i+2)%3],u[i])
    return {p:1-x for p,x in at.items()},room
if __name__=='__main__':
    m=5; P=lambda i,j:(i%m)*m+j%m; ball=[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]; ring=[t for i in range(m) for j in range(m) for t in ((P(i,j),P(i+1,j),P(i+1,j+1)),(P(i,j),P(i,j+1),P(i+1,j+1)))]
    for name,T0,euler in (('ball',ball,2),('ring',ring,0)):
        for age in (1,10,100):
            add=[];ratio=[];same=True
            for s in range(20):
                r=random.Random(s); T=S.flips(S.grow(T0,r.randrange(5,60),r),300,r); q=r.getstate(); b,room=world(T,r,age,1); r.setstate(q); b2,_=world(T,r,age,3); same&=all(abs(b[p]-b2[p])<1e-9 for p in b); add.append(sum(b.values())-euler); ratio.append(add[-1]*S.TURN*age*age/room)
            print('  closed like a',name,', rate of growth 1 in',age,'beats: 20 worlds, what growth adds to',euler,'turns: from %.3g to %.3g'%(min(add),max(add)),'; times a full circle, over room times rate squared: %.3f to %.3f'%(min(ratio),max(ratio)),'; each bend the same three times later:',same)
