# ONE mark that only goes forward, ONE held thing, a finite mind. It reads one thing only: the meaning of the thing at the mark.
# Meanings: 1 = x, 2 = y, 3 = x + y.  Each tick: read, let a few pairs act (among x, y, held, at the mark), maybe take the thing at the mark into the hand, go on by one.
import sys
CODE={('c',0):(1,1),('c',1):(1,2),('p',1):(1,3),('w',0):(2,1),('w',1):(2,2),('p',2):(2,3),('e',):(3,1),('p',3):(3,3)}; DEC={v:k for k,v in CODE.items()}
ch=lambda v:v[1]+1 if v[0]=='d' else v[1]                      # meaning of a value: ('d',0) = x, ('d',1) = y, ('p',m) = a made thing that means m
up=lambda n:min(2,n+1)
def stepK(st,k):                                              # finite: new state, symbols to write, recipe of a new thing, take?
    (mode,n)=st
    if k==('e',):
        out=[('e',)]
        if mode==('inc',1): out=[('c',0),('w',0),('e',)]; n=up(n)
        return ((('red','p0') if n==2 else ('inc',1)),0),out,None,False
    if mode[0]=='inc':
        if k[0]=='c': d=k[1]^mode[1]; return (('inc',k[1]&mode[1]),up(n)),[('c',d),('w',d)],None,False
        return st,[],None,False
    if k[0]=='c': return st,[k],None,False
    f=mode[1:]; v=('d',k[1]) if k[0]=='w' else k
    if f[0]=='p0': return (('red','p1',v),n),[],None,k[0]=='p'
    if f[0]=='p1': return (('red','p2',f[1],k[1] if k[0]=='w' else 1),n),[],None,False
    if f[0]=='p2':
        a,o=f[1],f[2]
        if o==0 and ch(a)!=ch(v): return (('red','p3'),up(n)),[('p',ch(a)^ch(v))],(a,v),False
        return (('red','p3'),up(n)),[('w',a[1] if a[0]=='d' else 0)],None,False
    return (('red','p0'),up(n)),[('w',k[1] if k[0]=='w' else 0)],None,False
def delta(q,m):                                               # finite mind: (state, meaning at the mark) -> state, acts, take
    if q=='b0': return 'b1',[('x','y')],False
    if q=='b1': return 'b2',[],False
    if q=='b2': return ('rd',(('inc',1),0)),codes([('e',)]),False
    if q[0]=='rd': return ('r1',q[1],m),[],False
    if q[0]=='r1': return ('r2',q[1],DEC[(q[2],m)]),[],False
    if q[0]=='r2':
        st,out,mk,take=stepK(q[1],q[2]); acts=codes(out)
        if q[2][0]=='p': return ('pay',st,mk,take),acts,False
        if mk: acts=acts+[(who(mk[0],'h'),who(mk[1],None))]
        return ('rd',st),acts,False
    if q[0]=='pay': return ('rd',q[1]),([(who(q[2][0],'h'),who(q[2][1],'at'))] if q[2] else []),q[3]
who=lambda v,s:'xy'[v[1]] if v[0]=='d' else s
def codes(out): return [ {1:('y','at'),2:('x','at'),3:('x','y')}[m] for k in out for m in CODE[k]+(3,)]
def run(N,want):
    L=['x','y']; M=[1,2]; held=None; hm=0; q='b0'; p=0; states=set(); found={}; blocked=0
    while p<N:
        assert p<len(L); at,am=L[p],M[p]; states.add((q,am)); q,acts,take=delta(q,am)
        th={'x':('x',1),'y':('y',2),'h':(held,hm),'at':(at,am)}
        for a,b in acts:
            (u,um),(v,vm)=th[a],th[b]
            if um==vm: blocked+=1; continue                   # the law: silent things do not act
            t=(u,v); L.append(t); M.append(um^vm)
            if t in want and t not in found: found[t]=(p,len(L))
        if take: held,hm=at,am
        L[p]=None; p+=1
    return found,len(L),len({s[0] for s in states}),blocked
mm={'x':1,'y':2}; by={1:['x','y']}
for n in range(2,5):
    by[n]=[]
    for i in range(1,n):
        for a in by[i]:
            for b in by[n-i]:
                if mm[a]!=mm[b]: mm[(a,b)]=mm[a]^mm[b]; by[n].append((a,b))
depth=lambda t:0 if isinstance(t,str) else 1+max(depth(t[0]),depth(t[1]))
want=[t for n in (2,3,4) for t in by[n]]; two=[t for t in want if depth(t)<=2]
N=int(sys.argv[1]); f,l,s,b=run(N,set(want))
print('ticks',N,'| list',l,'| states of mind seen',s,'| acts the law stopped',b)
print('allowed things of depth 1 and 2 with up to 4 parts:',len(two),'| made:',sum(t in f for t in two),'| last one at tick',max((f[t][0] for t in two if t in f),default=None))
print('depth 3 (4 parts):',len(want)-len(two),'| made so far:',sum(t in f for t in want if t not in two))
