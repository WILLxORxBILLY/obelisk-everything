"""The nine-role gate with signs. Agent-written, Jan 1, 2027 (chain step 286). Own code, whole numbers, no chance. python3 -I nine.py FOLDER BACK
FOLDER holds all-seeds-shortest-replay.json of the joint frontier lane (40fa2e77f), 270 installed banks; BACK is back.c compiled.
A bank is nine signed things in nine places. A hit of i on j: if the two are other, j becomes j times i in its own place. Signs are kept in two ways, each resident squaring to +1 or to -1. Writes nine.json."""
import json, itertools, collections, subprocess, sys
from multiprocessing import Pool
from pathlib import Path
J8=[22,41,73,134,97,146,148,104]; L=[0]*256; say=print; out={}
def par(x): return x.bit_count()&1
for x in range(1,256): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J8[k]
B=[[par(L[x]&y) for y in range(256)] for x in range(256)]
H=(36,67,96,99,100); ROOT={'E':[1<<i for i in range(8)],'U':[14,13,11,7,16,32,64,128]}
def words(tag,chi):
    R=ROOT[tag]; co=[0]*256; hi=[0]*256; row=[sum((B[R[i]][R[j]] if i>j else chi if i==j else 0)<<j for j in range(8)) for i in range(8)]
    for m in range(256):
        g=0
        for i in range(8): g^=R[i]*(m>>i&1); hi[m]^=row[i]*(m>>i&1)
        co[g]=m
    return [[par(hi[co[a]]&co[b]) for b in range(256)] for a in range(256)]
C={(t,c):words(t,c) for t in 'EU' for c in (0,1)}
for c in C.values(): assert all(c[a][b]^c[b][a]==B[a][b] for a in range(0,256,3) for b in range(0,256,5))
def rels(v):
    """for each place that depends on those before it: the set of places that adds up to nothing"""
    base={}; r=[]
    for i,x in enumerate(v):
        m=1<<i
        while x:
            t=x.bit_length()
            if t in base: y,q=base[t]; x^=y; m^=q
            else: base[t]=(x,m); break
        if not x: r.append(m)
    return r
def hit(c,st,i,j):
    g,s=st; assert i!=j and B[g[i]][g[j]]; g=list(g); s=list(s); s[j]^=s[i]^c[g[j]][g[i]]; g[j]^=g[i]; return tuple(g),tuple(s)
def real(c,st):
    """the real signs: of each set that adds up to nothing, the sign of its product"""
    g,s=st; o=[]
    for m in rels(g):
        p=q=0
        for i in range(len(g)):
            if m>>i&1: p^=s[i]^c[q][g[i]]; q^=g[i]
        assert q==0; o.append((m,p))
    return tuple(o)
def charge(tag):
    """the one charge that gives every resident 1 and adds up with the comparison"""
    return [C[tag,1][x][x] for x in range(256)]
def rank(vs):
    b=[]
    for v in vs:
        for w in b: v=min(v,v^w)
        if v: b.append(v)
    return len(b)
d=json.load(open(Path(sys.argv[1])/'all-seeds-shortest-replay.json')); banks=[]; free=0
for tag in 'EU':
    for p in d[tag]['paths']:
        v=list(ROOT[tag])+[p['seed']]; Q=charge(tag); assert [Q[x] for x in v]==[1]*8+[0]; free+=rank([x<<1|(Q[x]^1) for x in v])==9
        for i,j in p['path']: assert B[v[i]][v[j]]; v[j]^=v[i]; assert len(rels(v))==1
        assert v==p['final']; prep=None
        T=[j for j in range(9) if v[j] not in H and sum(B[v[j]][h] for h in H)==2]
        if not T:
            j=next(j for j in range(9) if v[j] not in H and sum(B[v[j]][h] for h in H)==4); a=next(i for i in range(9) if v[i] in H and B[v[i]][v[j]]); v[j]^=v[a]; prep=(a,j); T=[j]
        t=7 if 7 in T else T[0]; yes=[v.index(h) for h in H if B[v[t]][h]]; no=[v.index(h) for h in H if not B[v[t]][h]]; banks.append((tag,tuple(v),t,(yes[0],no[0],yes[1],no[1],no[2]),prep,p['turns']))
say('1.',len(banks),'installed banks, all legal; sets of held grades that add up to nothing: always one, the five axes:',all(sorted(v[i] for i in range(9) if rels(v)[0]>>i&1)==sorted(H) for _,v,*_ in banks),'; start banks free in meaning together with charge:',free,'; banks that need one hit first to get a target:',sum(b[4] is not None for b in banks))
# 2. the two routes, with and without one more hit
def route(c,v,t,ax,end,extra=None):
    """the gate: a b c d hit, e is refused, d again, then the last three. extra: (after how many hits, who, whom). None if the gate is not kept"""
    A,b,G,D,e=ax; st=(v,(0,)*len(v)); k=0; tr=[st]
    def more(st):
        if extra and extra[0]==k:
            if not B[st[0][extra[1]]][st[0][extra[2]]]: return None
            st=hit(c,st,extra[1],extra[2]); tr.append(st)
        return st
    st=more(st)
    for a in (A,b,G,D,None,D)+tuple(end):
        if st is None: return None
        if a is None:
            if any(st[0][q]!=v[q] for q in ax) or B[st[0][e]][st[0][t]]: return None
            continue
        if st[0][a]!=v[a] or not B[v[a]][st[0][t]]: return None
        st=hit(c,st,a,t); k+=1; tr.append(st); st=more(st)
    return None if st is None else (st,tr)
def two(x):
    tag,v,t,ax,prep,_=x; plain=collections.Counter(); one=collections.Counter(); size=collections.Counter(); A,b,G,D,e=ax
    for chi in (0,1):
        c=C[tag,chi]; (n,_),(p,_)=route(c,v,t,ax,(A,b,G)),route(c,v,t,ax,(G,b,A)); assert n[0]==p[0]==v
        plain['real signs alike' if real(c,n)==real(c,p) else 'real signs differ', 'word of the target: '+('the first route has the minus' if n[1][t] else 'the second route has the minus')+(', squares -1' if chi else ', squares +1')]+=1; assert n[1][t]!=p[1][t]
        for cut in range(9):
            for i,j in itertools.permutations(range(9),2):
                if j==t: continue
                x,y=route(c,v,t,ax,(A,b,G),(cut,i,j)),route(c,v,t,ax,(G,b,A),(cut,i,j))
                if x is None or y is None: continue
                x,y=x[0],y[0]
                if x[0]!=y[0]: one[cut,'the meanings differ']+=1; continue
                f,g=real(c,x),real(c,y)
                if f==g: one[cut,'not told']+=1
                else: one[cut,'TOLD: the target hits '+{D:'the fourth axis',e:'the refused axis'}[j] if i==t else 'TOLD otherwise']+=1; size[f[0][0].bit_count()]+=1
    return plain,one,size
pool=Pool(4); plain=collections.Counter(); one=collections.Counter(); size=collections.Counter()
for a,b_,c_ in pool.imap(two,banks,8): plain+=a; one+=b_; size+=c_
say('2. no more hit:',dict(plain)); say('   one more hit, every pair of places at every moment:'); 
for k in range(9): say('     after',k,'hits:',{a:n for (q,a),n in sorted(one.items()) if q==k})
say('   things in the set that then tells:',dict(size)); out['one_more']={f'{k[0]} {k[1]}':n for k,n in one.items()}; out['size']=dict(size)
# 3. all sixteen histories with four different axes first: what is told, and by what
told=collections.Counter(); early=collections.Counter(); atend=collections.Counter()
for tag,v,t,ax,prep,_ in banks:
    A,b,G,D,e=ax; c=C[tag,1]; ends={}; half={}
    for u,w,x,y in itertools.product((0,1),repeat=4):
        first=(A,G)[u],(b,D)[w],(G,A)[u],(D,b)[w]; last=(b,D)[x],(A,G)[y],(D,b)[x],(G,A)[y]
        for ex in (0,1):
            st=(v,(0,)*9); ok=True
            for k,a in enumerate(first+last):
                if k==4: half[u,w]=st; assert not B[v[e]][st[0][t]]
                if k==5 and ex: st=hit(c,st,t,e)
                st=hit(c,st,a,t)
            order=first+last; turned=sum(B[v[order[i]]][v[order[j]]] for i in range(8) for j in range(i+1,8) if order[i]>order[j])%2
            ends[ex,u,w,x,y]=(st,turned)
    assert len({(s[0],real(c,s)) for s in half.values()})==1; early['the four first halves are one bank up to names']+=1
    assert len({(ends[0,*q][0][0],real(c,ends[0,*q][0])) for q in itertools.product((0,1),repeat=4)})==1; atend['without one more hit all 16 ends are one bank up to names']+=1
    for q in itertools.product((0,1),repeat=4):
        s,tn=ends[1,*q]; told['with it: grades alike in all 16' if s[0]==ends[1,0,0,0,0][0][0] else 'with it: grades show the fifth hit']+=1
    g0={}
    for q in itertools.product((0,1),repeat=4): s,tn=ends[1,*q]; g0.setdefault(s[0],[]).append((q,real(c,s)[0][1]))
    for gr,l in g0.items():
        # within equal grades: does the sign read follow the order of the last three alone?
        assert len({(q[2],q[3],r) for q,r in l})==len({(q[2],q[3]) for q,r in l}); told['sign read is a matter of the last three hits only']+=1
say('3.',dict(early),';',dict(atend)); say('   ',dict(told))
# 4. a sign put in by stealth at one place after k hits: is it seen at the end, by the sign read? By comparing it never is
def four(x):
    tag,v,t,ax,prep,_=x; seen=collections.Counter()
    A,b,G,D,e=ax; c=C[tag,1]
    for ex in (None,(5,t,e)):
        for end in ((A,b,G),(G,b,A)):
            good,tr=route(c,v,t,ax,end,ex); acts=[(a,t) for a in (A,b,G,D,D)]+([(t,e)] if ex else [])+[(a,t) for a in end]
            for k in range(len(acts)+1):
                for place in range(9):
                    st=tr[k]; s=list(st[1]); s[place]^=1; st=(st[0],tuple(s))
                    for a in acts[k:]: st=hit(c,st,*a)
                    assert st[0]==good[0]; seen['with one more hit' if ex else 'as it is','target' if place==t else 'axis' if place in ax else 'other','seen' if real(c,st)!=real(c,good) else 'not seen']+=1
    return seen
pool=Pool(4); seen=sum(pool.imap(four,banks,8),collections.Counter())
say('4. a minus put in by stealth, each place and moment, both routes:'); [say('    ',k,n) for k,n in sorted(seen.items())]; out['stealth']={' / '.join(k):n for k,n in seen.items()}
# 5. the way back
def back(jobs):
    k=-(-len(jobs)//4); return sum(Pool(4).map(back1,[jobs[i:i+k] for i in range(0,len(jobs),k)]),[])
def back1(jobs):
    r=subprocess.run([sys.argv[2]],input='\n'.join(f"{tag} {chi} {mode} {len(v)} {' '.join(map(str,v))} {len(h)} {' '.join(f'{i} {j}' for i,j in h)}" for tag,chi,mode,v,h in jobs)+'\n',capture_output=True,text=True); return list(map(int,r.stdout.split()))
jobs=[]; keys=[]
for tag,v,t,ax,prep,_ in banks:
    A,b,G,D,e=ax
    for nm,end in (('first route',(A,b,G)),('second route',(G,b,A))):
        h=[(A,t),(b,t),(G,t),(D,t),(D,t),(t,e)]+[(a,t) for a in end]
        for chi in (0,1):
            for mode in ((1,0) if chi or _==5 else (1,)): jobs.append((tag,chi,mode,v,h)); keys.append((nm,'grades and the real sign' if mode else 'every signed word','squares '+('-1' if chi else '+1')))
r=back(jobs); cnt=collections.defaultdict(collections.Counter); [cnt[k].update([x]) for k,x in zip(keys,r)]
say('5. hits needed after the sign is read, to bring all back:'); [say('    ',k,dict(x)) for k,x in sorted(cnt.items())]; out['back']={' / '.join(k):dict(x) for k,x in cnt.items()}
# 6. ten places: the tenth holds one maker of the target
ten=collections.Counter(); jobs=[]; keys=[]; outside=collections.Counter()
for tag,v,t,ax,prep,_ in banks:
    A,b,G,D,e=ax; c=C[tag,1]; hyper=0
    for x in range(1,256):
        r2=rels(v+(x,)); hyper+=any(m>>t&1 and m>>9&1 or m>>t&1 for m in r2)
    outside[hyper]+=1; w=v+(v[t]^v[A],); assert B[w[9]][v[A]]; signs={}
    for u,z,x,y in itertools.product((0,1),repeat=4):
        order=((A,G)[u],(b,D)[z],(G,A)[u],(D,b)[z],(b,D)[x],(A,G)[y],(D,b)[x],(G,A)[y]); st=(w,(0,)*10)
        for a in order: st=hit(c,st,a,t)
        st=hit(c,st,A,9); assert st[0][9]==st[0][t]==v[t]; turned=sum(B[v[order[i]]][v[order[j]]] for i in range(8) for j in range(i+1,8) if order[i]>order[j])%2; signs.setdefault(turned,set()).add(st[1][9]^st[1][t])
    assert all(len(s)==1 for s in signs.values()) and signs[0]!=signs[1]; ten['"same or opposite" of two things tells the whole sign in all 16 histories']+=1; assert len(rels(w))==2
    for nm,end in (('first route',(A,b,G)),('second route',(G,b,A))):
        h=[(A,t),(b,t),(G,t),(D,t),(D,t)]+[(a,t) for a in end]+[(A,9)]
        for chi in (0,1): jobs.append((tag,chi,1,w,h)); keys.append((nm,'squares '+('-1' if chi else '+1')))
say('6.',dict(ten),'; grades for the tenth place that make the target\'s sign real, of 255:',dict(outside)); r=back(jobs); cnt=collections.defaultdict(collections.Counter); [cnt[k].update([x]) for k,x in zip(keys,r)]
say('   hits needed after that reading, grades and both real signs back:',{' / '.join(k):dict(x) for k,x in sorted(cnt.items())}); out['ten']={' / '.join(k):dict(x) for k,x in cnt.items()}
# 7. full passes: all of a set that adds up to nothing, once each
def passes(hs): return sum(all_ok for x in range(256) for o in itertools.permutations(hs) for all_ok in [pas(x,o)])
def pas(x,o):
    for a in o:
        if not B[a][x]: return 0
        x^=a
    return 1
say('7. the five true axes: starts and orders in which all five hit, of 30,720:',passes(H),'; the three axes-and-edges 3, 4, 7 (they add up to nothing and are',[B[3][4],B[4][7],B[3][7]],'):',passes((3,4,7)))
K=lambda m:[[int(i!=j) for j in range(m)] for i in range(m)]
say('   m things all other to each other that add up to nothing: a full pass asks for m + (number of pairs) to be even:',{m:(m+m*(m-1)//2)%2==0 for m in range(3,16,2)})
json.dump(out,open(Path(__file__).with_name('nine.json'),'w'),indent=0)
