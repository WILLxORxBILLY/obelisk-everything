"""One after the other (CHAIN step 610). Agent-written, Jan 2, 2027. Proof: OneAfterOther.lean.
Steps and marks as in steps 602 and 606.
1. Do all steps at one place in every order, and let each order count the same, with the sign that it has against the first. What is left? Beside it the steps round a ring of 4, 6 and 10 links.
2. To act by what u and v make is to act by u, by v, and by u again. So an act that is made can be done by steps and marks, one after the other: 1 for a step or a mark, and 2 more each time something is turned by a step or a mark. What is the least number for the act that undoes just the marks at one place? For a place with three links, each of whose neighbours has two links more (the Ellis session's net close by): with the mark of one link farther on. For a place with six links, and one link farther on: by itself.
3. Done so on every step and mark there, one after the other, is it the same as the act itself?"""
import math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from StepWritesScan import Words
def orders(n,other): # the sum of the signs of all orders
    f=[0]*(1<<n); f[0]=1; near=[sum(1<<j for j in range(n) if other(i,j)) for i in range(n)]
    for m in range(1,1<<n):
        for i in range(n):
            if m>>i&1: f[m]+=f[m^(1<<i)]*(-1)**bin((m^(1<<i))&near[i]&~((1<<(i+1))-1)).count('1') # i is done last: a minus for each later one that it is other to and that is done already
    return f[-1]
def least(w,S,goal): # from the steps and marks on, one turn more at a time, until the goal is there
    par=lambda x: bin(x).count('1')&1; a,b=w.n,w.m; P,Q=(1<<a)-1,(1<<b)-1
    meet=[(s&P)|((s>>(a+b))<<a)|(((s>>a)&Q)<<(a+b)) for s in S]; come={s:None for s in S}; Z=list(S); d=0
    while goal not in come:
        N=[]; d+=1
        for x in Z:
            for s,m in zip(S,meet):
                if par(x&m) and x^s not in come: come[x^s]=(x,s); N.append(x^s)
        if not N: return None,len(come),None
        Z=N
    way=[]; x=goal
    while come[x]: x,s=come[x]; way.append(s)
    return 2*d+1,len(come),way+[x]+way[::-1]
if __name__=='__main__':
    print('1. all steps at one place, 2 to 6 links, every order alike',[orders(d,lambda i,j:i!=j) for d in range(2,7)],'; round a ring of 4, 6 and 10',[orders(d,lambda i,j:(i-j)%d in (1,d-1)) for d in (4,6,10)],'of',[math.factorial(d) for d in (4,6,10)],'orders')
    three=[(0,1),(0,2),(0,3),(1,4),(1,5),(2,6),(2,7),(3,8),(3,9)]; six=[(0,i) for i in range(1,7)]+[(1,7)]
    for nm,l,n,d,far in (('three links, and two more at each neighbour',three,10,3,3),('six links, and one farther on',six,8,6,None)):
        w=Words(n,l); S=[w.step(e) for e in range(len(l))]+[w.mark(e) for e in range(len(l))]; g=0
        for e in range(d): g^=w.step(e)
        if far is not None: g^=w.mark(far)
        k,seen,way=least(w,S,g); same=True
        for x in S:
            y=x
            for s in way:
                if w.other(s,y): y^=s
            same&=y==(x^g if w.other(g,x) else x)
        print('2.',nm,': the least number of steps and marks, one after the other',k,'; steps among them',sum(s in S[:len(l)] for s in way),'; other to the marks of links',[e for e in range(len(l)) if w.other(g,w.mark(e))]); print('3. the same as the act itself on every step and mark there',same)
