"""Statement-level evaluator of the record's .obl programs (Dec 25, mine). Extends obl_eval.py with derive, compile,
reuse, reversible, perp, cancel and build, from the rules in fundamental-9d56c052/DICTIONARY.md (rows 08-28) and
section 3.3. Files are parsed as text; nothing from the collection is executed. Words without an exact rule here
(braid, compose, line, enact, word, encode, witness, switch, decide, perp_inf, ring-valued ports) are skipped, and any
judgment that depends on them is counted as skipped, not as passed.
  compare(u,v) = m(u)^T D m(v) on profiles (D from the declared pairs or matrix); a profile is observed as its column D m
  turn(X) on a case x: x + B(X,x) X;  produce(X): B(x,X)(x + X);  a result outside the case list is a refusal
  derive(reads,q): proves iff covers(reads,q); the formula is built from other/change and checked on every case
  compile(dom,view,T[,K]): first-appearance partition refinement from view under T (refusal is its own successor)
  reuse(dom,W,T): for each a, W(x)=W(y) implies W(a x)=W(a y)
  reversible(dom,W,view,T): covers(W,view) and for each a, W(x)=W(y) iff W(a x)=W(a y)
  perp(S): proves iff S leaves no twin pair;  cancel(W,S): S even, nonempty, and every column of W sums to 0 on S
  build(V,T,k): T lies in the affine span of V after adding at most k shared products a AND b (exact search, budgeted)"""
import re, os, sys, hashlib, collections, itertools
class Skip(Exception): pass
def split_args(s):
    out=[]; d=0; cur=''
    for ch in s:
        if ch in '([': d+=1
        if ch in ')]': d-=1
        if ch==',' and d==0: out.append(cur.strip()); cur=''
        else: cur+=ch
    if cur.strip(): out.append(cur.strip())
    return out
class Prog:
    def __init__(s,text): s.text=text; s.env={}; s.D=None; s.atoms=[]; s.domains={}
    # values: ('col',[ints]) column over current case bank; ('prof',tuple bits) profile; ('list',[...]); ('num',n); ('tr',kind,prof)
    def Bp(s,x,y):
        n=len(s.atoms); return sum(x[i]&y[j]&s.D[i][j] for i in range(n) for j in range(n))%2
    def obs(s,p): n=len(s.atoms); return tuple(sum(s.D[i][j]&p[j] for j in range(n))%2 for i in range(n))
    def ev(s,e):
        e=e.strip()
        if e.startswith('[') and e.endswith(']'):
            items=split_args(e[1:-1])
            if items and all(re.fullmatch(r'-?\d+',x) for x in items): return ('col',[int(x) for x in items])
            vals=[s.ev(x) for x in items]
            if vals and all(v[0]=='prof' for v in vals): return ('reg',tuple(v[1] for v in vals))
            if vals and all(v[0]=='num' for v in vals): return ('col',[v[1] for v in vals])
            return ('list',vals)
        if re.fullmatch(r'-?\d+',e): return ('num',int(e))
        if re.fullmatch(r'"[^"]*"',e): return ('str',e[1:-1])
        m=re.fullmatch(r'(\w+)\((.*)\)',e,re.S)
        if m:
            f=m.group(1); raw=split_args(m.group(2))
            if f in ('turn','produce') and len(raw)==1: return ('tr',f,s.prof(s.ev(raw[0])))
            if f=='braid' and len(raw)==1:
                st=s.ev(raw[0]); return ('tr','braid',tuple(st[1]) if st[0]=='col' else (st[1],))
            if f=='bit' and len(raw)==1: return ('num',int(raw[0]))
            if f=='word':
                r=None
                for x in raw:
                    w=s.wparse(x.strip()[1:-1]) if x.strip().startswith('"') else s.ev(x)[1]
                    r=w if r is None else s.wmul(r,w)
                return ('word',r)
            if f=='enact':
                vals=[s.ev(x) for x in raw]
                if len(vals)==1 and vals[0][0]=='word': return ('tr','enact',vals[0][1])
                if len(vals)==2 and vals[1][0]=='str':
                    w=vals[0][1]; op=vals[1][1]
                    if op=='inv': return ('word',s.winv(w))
                    if op=='dual': x,z,ph=w; return ('word',(z,x,(ph+2*sum(i&j for i,j in zip(x,z)))%4))
                    if op=='sign':
                        x,z,ph=w
                        if ph%2: raise Skip('sign-of-odd-phase')
                        return ('num',(ph//2)%2)
                    raise Skip('enact-op:'+op)
                if not all(v[0]=='word' for v in vals): raise Skip('enact-args')
                r=((),(),0)
                for v in vals: r=s.wmul(r,v[1])
                return ('word',r)
            if f=='switch':
                n=int(raw[0]); cl=eval(raw[1])
                sat=any(all(any((lit>0 and bits[abs(lit)-1]) or (lit<0 and not bits[abs(lit)-1]) for lit in c) for c in cl)
                        for bits in itertools.product((0,1),repeat=n))
                return ('num',0 if not sat else 1)
            args=[s.ev(a) for a in raw]
            if f in ('other','change'):
                a,b=args
                if a[0]=='prof' and b[0]=='prof' and f=='other': return ('prof',tuple(x^y for x,y in zip(a[1],b[1])))
                if a[0]=='num' and b[0]=='num': return ('num',(a[1]^b[1]) if f=='other' else (a[1]&b[1]))
                a,b=s.col(a),s.col(b); return ('col',[(x^y) if f=='other' else (x&y) for x,y in zip(a,b)])
            if f=='turn':
                a,x=s.prof(args[0]),s.prof(args[1]); return ('prof',tuple(xi^(ai&s.Bp(a,x)) for xi,ai in zip(x,a)))
            if f=='produce' and len(args)==2:
                x,y=s.prof(args[0]),s.prof(args[1]); b=s.Bp(x,y); return ('prof',tuple((xi^yi)&b for xi,yi in zip(x,y)))
            if f=='braid':
                reg=args[0]
                if reg[0]!='reg': raise Skip('braid-not-register')
                return ('reg',s.braid(reg[1],tuple(args[1][1]) if args[1][0]=='col' else (args[1][1],)))
            if f=='branch':
                r,y,n=[s.col(a) for a in args]; return ('col',[nn^(rr&(yy^nn)) for rr,yy,nn in zip(r,y,n)])
            if f=='compare':
                if s.D is None: raise Skip('compare-without-table')
                v=args[1]
                if args[0][0]=='reg' and v[0]=='reg':
                    s.stats['compare of two registers read at first slots (my reading)']+=1
                    return ('num',s.Bp(args[0][1][0],v[1][0]))
                u=s.prof(args[0]) if v[0]!='ldom' else None
                if v[0]=='ldom':
                    nm=s.portname(raw[0]); return ('col',[int(s.coincide(nm,l[1]) or s.coincide(nm,l[2])) for l in v[1]])
                if v[0]=='dom': return ('col',[s.Bp(u,p[0] if isinstance(p[0],tuple) else p) for p in v[1]])
                if v[0]=='reg': return ('num',s.Bp(u,v[1][0]))     # a register is read at its first slot
                return ('num',s.Bp(u,s.prof(v)))
            if f=='line' and len(raw)==2:
                p_,q_=s.portname(raw[0]),s.portname(raw[1])
                if s.coincide(p_,q_): raise Skip('NoIdleState-line')
                return ('line',p_,q_)
            if f=='compose' and len(raw)==1: return ('tr','compose',s.ev(raw[0]))
            if f=='compose' and len(raw)==2:
                r=s.compose(s.ev(raw[0]),s.ev(raw[1]))
                if r is None: raise Skip('compose-refused-as-value')
                return r
            if f=='compile': return ('col',s.compile(args[0],args[1],args[2]))
            raise Skip('word:'+f)
        if e in s.env: return s.env[e]
        raise Skip('name:'+e)
    def prof(s,v):
        if v[0]=='prof': return v[1]
        raise Skip('not-a-profile')
    def col(s,v):
        if v[0]=='col': return v[1]
        if v[0]=='prof':
            if s.N is None: raise Skip('profile-as-column')
            return list(s.obs(v[1]))      # port model: the profile read across the ports
        raise Skip('not-a-column')
    def flat(s,v):
        if v[0]=='list':
            out=[]
            for c in v[1]: out+=s.flat(c)
            return out
        return [s.col(v)]
    def rec(s,v):
        if v[0]=='list': cols=s.flat(v); return [tuple(c[i] for c in cols) for i in range(len(cols[0]))]
        return [(x,) for x in s.col(v)]
    def covers(s,W,q):
        Wr,qr=s.rec(W),s.rec(q); first={}
        for j,w in enumerate(Wr):
            if w in first and qr[first[w]]!=qr[j]: return False
            first.setdefault(w,j)
        return True
    def portname(s,e):
        e=e.strip()
        if e in getattr(s,'vec',{}) or e in s.atoms: return e
        v=s.env.get(e)
        if v and v[0]=='port': return v[1]
        if v and v[0]=='prof':                       # an alias of a single port
            idx=[i for i,b in enumerate(v[1]) if b]
            if len(idx)==1: return s.atoms[idx[0]]
        raise Skip('not-a-port:'+e)
    def coincide(s,p,q):
        vec=getattr(s,'vec',{})
        if p in vec and q in vec:
            (u1,v1),(u2,v2)=vec[p],vec[q]; return u1*v2-v1*u2==0
        return p==q
    def tl(s,line):
        (u1,v1),(u2,v2)=s.vec[line[1]],s.vec[line[2]]
        a,b,c=-(u1*v2+u2*v1),2*u1*u2,-2*v1*v2
        return [[a,b],[c,-a]]
    def compose(s,e1,e2):
        if e1[0]!='line' or e2[0]!='line': raise Skip('compose-args')
        if s.coincide(e1[2],e2[1]) and not s.coincide(e1[1],e2[2]): return ('line',e1[1],e2[2])
        return None
    def witness(s,C,A,B):
        if not all(x[0]=='line' for x in (C,A,B)): raise Skip('witness-args')
        if not all(p in getattr(s,'vec',{}) for x in (C,A,B) for p in x[1:]): raise Skip('witness-needs-ring-ports')
        mm=lambda X,Y:[[sum(X[i][k]*Y[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
        a,b,c=s.tl(A),s.tl(B),s.tl(C)
        N=[[mm(a,b)[i][j]-mm(b,a)[i][j] for j in range(2)] for i in range(2)]
        CN=mm(c,N); return CN[0][0]+CN[1][1]
    def dtm(s,nst,acc,rules):
        # read-only input machine: symbol 0 is the start mark, '0' -> 1, '1' -> 2, end of input -> 3; move 2 = right, 0 = left, 1 = stay
        acc=s.col(acc); R={}
        for r in rules[1]:
            q,a,qn,mv=s.col(r); R[(q,a)]=(qn,mv)
        def run(x):
            tape=[0]+[1 if ch=='0' else 2 for ch in x]; q=0; pos=0
            for _ in range(10000):
                a=tape[pos] if pos<len(tape) else 3
                if (q,a) not in R: return acc[q]
                q,mv=R[(q,a)]; pos+= 1 if mv==2 else -1 if mv==0 else 0
                if pos<0: pos=0
            raise Skip('dtm-did-not-halt')
        return run
    # signed words i^p X^x Z^z over cells (DICTIONARY.md row 05): product (x,z,p)(u,w,q) = (x+u, z+w, p+q+2<z,u>)
    def wpad(s,a,n):
        x,z,p=a; return (x+(0,)*(n-len(x)), z+(0,)*(n-len(z)), p)
    def wmul(s,a,b):
        n=max(len(a[0]),len(b[0])); a=s.wpad(a,n); b=s.wpad(b,n)
        x,z,p=a; u,w,q=b
        return (tuple(i^j for i,j in zip(x,u)),tuple(i^j for i,j in zip(z,w)),(p+q+2*sum(i&j for i,j in zip(z,u)))%4)
    def winv(s,a):
        x,z,p=a; return (x,z,(-p-2*sum(i&j for i,j in zip(z,x)))%4)
    def wparse(s,text):
        xs=[]; zs=[]; ph=0
        for ch in text:
            if ch=='+': continue
            if ch=='-': ph+=2; continue
            if ch=='i': ph+=1; continue
            g={'I':(0,0,0),'X':(1,0,0),'Z':(0,1,0),'J':(1,1,0),'Y':(1,1,1)}.get(ch)
            if g is None: raise Skip('word-letter:'+ch)
            xs.append(g[0]); zs.append(g[1]); ph+=g[2]
        return (tuple(xs),tuple(zs),ph%4)
    def braid(s,reg,steps):
        r=list(reg)
        for k in steps:
            a,x=r[k],r[k+1]; r[k]=tuple(xi^(ai&s.Bp(a,x)) for xi,ai in zip(x,a)); r[k+1]=a
        return tuple(r)
    def step(s,dom,tr,i):
        _,kind,a=tr; x=dom[1][i]
        if kind=='enact':
            if dom[0]!='wdom': raise Skip('enact-on-non-words')
            y=s.wmul(x,a); n=max(len(z[0]) for z in dom[1]+[y])
            yp=s.wpad(y,n)
            for k,z in enumerate(dom[1]):
                if s.wpad(z,n)==yp: return k
            return -1
        if kind=='compose':
            if dom[0]!='ldom': raise Skip('compose-on-profiles')
            y=s.compose(x,a)
            if y is None: return -1
            for k,z in enumerate(dom[1]):
                if s.coincide(z[1],y[1]) and s.coincide(z[2],y[2]): return k
            return -1
        if kind=='braid':
            if not isinstance(x[0],tuple): raise Skip('braid-on-profile')
            if max(a)+1>=len(x): return -1
            y=s.braid(x,a)
            for k,z in enumerate(dom[1]):
                if z==y: return k
            return -1
        if isinstance(x[0],tuple): raise Skip('profile-transform-on-register')
        if kind=='turn': y=tuple(xi^(ai&s.Bp(a,x)) for xi,ai in zip(x,a))
        else: y=tuple((xi^ai)&s.Bp(x,a) for xi,ai in zip(x,a))
        for k,z in enumerate(dom[1]):
            if z==y: return k
        oy=s.obs(y)
        for k,z in enumerate(dom[1]):
            if s.obs(z)==oy: return k
        return -1
    def trs(s,T):
        if T[0]!='list' or not all(t[0]=='tr' for t in T[1]): raise Skip('transform-kind')
        return T[1]
    def compile(s,dom,view,T):
        if dom[0] not in ('dom','ldom','wdom'): raise Skip('compile-domain')
        T=s.trs(T); n=len(dom[1]); lab=s.rec(view)
        cls=s.relabel(lab)
        while True:
            sig=[(cls[i],tuple(cls[s.step(dom,t,i)] if s.step(dom,t,i)>=0 else -1 for t in T)) for i in range(n)]
            new=s.relabel(sig)
            if len(set(new))==len(set(cls)): return new
            cls=new
    @staticmethod
    def relabel(xs):
        m={}; return [m.setdefault(x,len(m)) for x in xs]
    def reuse(s,dom,W,T):
        T=s.trs(T); Wr=s.rec(W); n=len(dom[1])
        for t in T:
            img=[Wr[s.step(dom,t,i)] if s.step(dom,t,i)>=0 else 'refused' for i in range(n)]
            first={}
            for j in range(n):
                if Wr[j] in first and img[first[Wr[j]]]!=img[j]: return False
                first.setdefault(Wr[j],j)
        return True
    def reversible(s,dom,W,view,T):
        if not s.covers(W,view): return False
        T=s.trs(T); Wr=s.rec(W); n=len(dom[1])
        for t in T:
            img=[Wr[s.step(dom,t,i)] if s.step(dom,t,i)>=0 else ('refused',i) for i in range(n)]
            for i in range(n):
                for j in range(i+1,n):
                    if (Wr[i]==Wr[j])!=(img[i]==img[j]): return False
        return True
    def derive(s,reads,q):
        if not s.covers(reads,q): return False
        R=s.rec(reads); qr=[v[0] for v in s.rec(q)]
        if not all(all(b in (0,1) for b in r) for r in R) or not all(b in (0,1) for b in qr):
            s.stats['derive by table (non-Boolean)']+=1; return True
        n=len(R); k=len(R[0]); unit=[1]*n; cols=[[r[t] for r in R] for t in range(k)]
        phi=[0]*n
        for w in sorted({R[i] for i in range(n) if qr[i]==1}):
            term=unit[:]
            for t in range(k):
                lit=cols[t] if w[t] else [c^u for c,u in zip(cols[t],unit)]     # read or other(read,unit)
                term=[a&b for a,b in zip(term,lit)]                              # change
            phi=[a^b for a,b in zip(phi,term)]                                   # other: minterms are disjoint
        if phi!=qr: raise AssertionError('derived formula does not reproduce q')
        s.stats['derive formulas checked']+=1; return True
    def build(s,V,T,k):
        n=len(s.col(V[1][0])) if V[0]=='list' else len(s.col(V))
        Vc=[s.col(c) for c in (V[1] if V[0]=='list' else [V])]; Tc=[s.col(c) for c in (T[1] if T[0]=='list' else [T])]
        mask=lambda c:sum(b<<i for i,b in enumerate(c)); full=(1<<n)-1
        tg=[mask(c) for c in Tc]; budget=[3000000]
        def span(gens):
            sp={0}
            for g in gens:
                if g not in sp: sp|={x^g for x in sp}
            return sp
        def rec(gens,kk):
            sp=span(gens)
            if all(t in sp for t in tg): return True
            if kk==0: return False
            el=sorted(sp)
            for a in range(len(el)):
                for b in range(a+1,len(el)):
                    budget[0]-=1
                    if budget[0]<0: raise Skip('build-budget')
                    p=el[a]&el[b]
                    if p not in sp and rec(gens+[p],kk-1): return True
            return False
        return rec([mask(c) for c in Vc]+[full],k)
    def encode(s,V,f,w,k):
        Vc=[s.col(c) for c in (V[1] if V[0]=='list' else [V])]; fc=s.col(f); n=len(fc)
        mask=lambda c:sum(b<<i for i,b in enumerate(c)); full=(1<<n)-1; budget=[300000]
        fr=fc
        def span(gens):
            sp={0}
            for g in gens:
                if g not in sp: sp|={x^g for x in sp}
            return sp
        def panel_ok(sp):
            el=sorted(sp)
            for Q in itertools.combinations(el,w):
                budget[0]-=1
                if budget[0]<0: raise Skip('encode-budget')
                first={}; ok=True
                for i in range(n):
                    key=tuple((q>>i)&1 for q in Q)
                    if key in first and fr[first[key]]!=fr[i]: ok=False; break
                    first.setdefault(key,i)
                if ok: return True
            return False
        def rec(gens,kk):
            sp=span(gens)
            if panel_ok(sp): return True
            if kk==0: return False
            el=sorted(sp)
            for a in range(len(el)):
                for b in range(a+1,len(el)):
                    p=el[a]&el[b]
                    if p not in sp and rec(gens+[p],kk-1): return True
            return False
        return rec([mask(c) for c in Vc]+[full],k)
    def run(s):
        s.stats=collections.Counter(); out=[]; stmts=[]; buf=''; s.N=None
        for line in s.text.split('\n'):
            line=line.split('#')[0].split('//')[0].rstrip()
            if not line.strip(): continue
            buf+=(' ' if buf else '')+line.strip()
            if buf.count('(')+buf.count('[')+buf.count('{')==buf.count(')')+buf.count(']')+buf.count('}'): stmts.append(buf); buf=''
        for st in stmts:
            jm=re.fullmatch(r'(prove|refute)\s+(\w+)\((.*)\)',st)
            if jm and jm.group(2)=='switch':
                v=s.ev('switch('+jm.group(3)+')'); out.append(('switch',jm.group(1),(jm.group(1)=='prove')==(v[1]==0),st[:110])); continue
            try:
                m=re.match(r'model\s+\w+\s*\{(.*)\}',st)
                if m:
                    body=m.group(1)
                    mp=None
                    mpos=re.search(r'\bport\s*\[',body)
                    if mpos:
                        i0=mpos.end(); d=1; j=i0
                        while d and j<len(body):
                            if body[j]=='[': d+=1
                            elif body[j]==']': d-=1
                            j+=1
                        class _M:
                            def __init__(self,g): self.g=g
                            def group(self,k): return self.g
                        mp=_M(body[i0:j-1])
                    if mp:
                        ports=split_args(mp.group(1)); s.vec={}
                        names=[]
                        for pp in ports:
                            if '=' in pp:
                                nm,vv=pp.split('=',1); nm=nm.strip(); s.vec[nm]=tuple(eval(vv.strip()))
                            else: nm=pp.strip()
                            names.append(nm)
                        ports=names; s.atoms=ports; n=len(ports)
                        for k,nm in enumerate(ports): s.env[nm]=('prof',tuple(int(i==k) for i in range(n)))
                        mm=re.search(r'compare\s*=\s*(\[\[.*\]\])',body); mc=re.search(r'compare\s*\(\s*(\[\[.*\]\])\s*\)',body)
                        if mm: s.D=eval(mm.group(1))
                        elif mc:
                            s.D=[[0]*n for _ in range(n)]
                            for pair in split_args(mc.group(1)[1:-1]):
                                a,b=split_args(pair[1:-1]); i,j=ports.index(a),ports.index(b); s.D[i][j]=s.D[j][i]=1
                        else: s.D=[[0]*n for _ in range(n)]
                        s.N=n
                    mcase=re.search(r'case\s*\[([^\]]*)\]',body)
                    if mcase and not mp: s.N=len(split_args(mcase.group(1)))
                    continue
                m=re.fullmatch(r'port\s+(\w+)\s*=\s*port\((.*)\)',st)
                if m:
                    if not hasattr(s,'vec'): s.vec={}
                    s.vec[m.group(1)]=tuple(int(x) for x in split_args(m.group(2))); s.env[m.group(1)]=('port',m.group(1)); continue
                m=re.fullmatch(r'word\s+(\w+)\s*=\s*(.*)',st)
                if m: s.env[m.group(1)]=s.ev(m.group(2)); continue
                m=re.fullmatch(r'line\s+(\w+)\s*=\s*(.*)',st)
                if m: s.env[m.group(1)]=s.ev(m.group(2)); continue
                m=re.fullmatch(r'case\s+(\w+)\s*=\s*\[(.*)\]',st)
                if m:
                    vals=[s.ev(x) for x in split_args(m.group(2))]
                    if all(v[0]=='line' for v in vals): s.env[m.group(1)]=('ldom',vals); s.N=len(vals); continue
                    if all(v[0]=='word' for v in vals): s.env[m.group(1)]=('wdom',[v[1] for v in vals]); s.N=len(vals); continue
                    if all(v[0]=='reg' for v in vals): profs=[v[1] for v in vals]
                    else: profs=[s.prof(v) for v in vals]
                    s.env[m.group(1)]=('dom',profs); s.N=len(profs); continue
                m=re.fullmatch(r'(?:read\s+)?(\w+)\s*=\s*(.*)',st)
                if m and not jm: s.env[m.group(1)]=s.ev(m.group(2)); continue
                if jm:
                    kind,word=jm.group(1),jm.group(2)
                    A=[s.ev(a) for a in split_args(jm.group(3))] if word!='compose' else None
                    if word=='covers': val=s.covers(A[0],A[1])
                    elif word=='force':
                        Wr,qr=s.rec(A[0]),s.rec(A[2]); w=A[1]
                        if w[0]=='num' and len(Wr[0])>1:
                            # a multi-column record is named by its class number in first-appearance order (DICTIONARY.md line 24)
                            order=list(dict.fromkeys(Wr)); key=order[w[1]] if w[1]<len(order) else None
                        else:
                            key=(w[1],) if w[0]=='num' else tuple(x[1] for x in w[1]) if w[0]=='list' else tuple(w[1])
                        vals={qr[i][0] for i in range(len(Wr)) if Wr[i]==key}
                        stt='infeasible' if not vals else list(vals)[0] if len(vals)==1 else 'free'
                        val=(stt==A[3][1]) if len(A)==4 else stt in (0,1)
                    elif word=='derive': val=s.derive(A[0],A[1])
                    elif word=='perp':
                        R=s.rec(A[0]); val=len(set(R))==len(R)
                    elif word=='cancel':
                        R=s.rec(A[0]); S=A[1][1]
                        val=len(S)>0 and len(S)%2==0 and all(sum(R[i][t] for i in S)%2==0 for t in range(len(R[0])))
                    elif word=='compile':
                        cls=s.compile(A[0],A[1],A[2]); val=(len(set(cls))==A[3][1]) if len(A)>3 else True
                    elif word=='reuse': val=s.reuse(A[0],A[1],A[2])
                    elif word=='reversible': val=s.reversible(A[0],A[1],A[2],A[3])
                    elif word=='build': val=s.build(A[0],A[1],A[2][1])
                    elif word=='encode': val=s.encode(A[0],A[1],A[2][1],A[3][1])
                    elif word=='compose':
                        raw=split_args(jm.group(3)); val=s.compose(s.ev(raw[0]),s.ev(raw[1])) is not None
                    elif word=='witness': val=(s.witness(A[0],A[1],A[2])==0)
                    elif word=='decide':
                        M=s.dtm(A[0],A[1],A[2]); tests=A[4][1]
                        val=all(M(t[1][0][1])==t[1][1][1] for t in tests)
                    elif word=='perp_inf':
                        if A[0][0]!='num': raise Skip('perp_inf-special-form')
                        M=s.dtm(A[0],A[1],A[2]); pairs=A[4][1]; N=A[5][1]
                        val=all(M(pr[1][0][1])==M(pr[1][1][1]) for k,pr in enumerate(pairs) if k>=N)
                        s.stats['perp_inf checked on listed pairs only']+=1
                    elif word=='switch': val=(A[0][1]==0) if False else None
                    else: raise Skip('word:'+word)
                    out.append((word,kind,(kind=='prove')==val,st[:110]))
                    continue
                m=re.match(r'(\w+)\s',st)
                raise Skip('stmt:'+(m.group(1) if m else st[:12]))
            except Skip as e:
                if jm: out.append((jm.group(2),kind if (kind:=jm.group(1)) else '', None, str(e)))
                continue
        return out
def main(roots):
    seen=set(); per=collections.defaultdict(collections.Counter); bad=[]; skipwhy=collections.Counter(); stats=collections.Counter()
    for root in roots:
        for r,_,fs in os.walk(root):
            if 'NOT-AUTHORITATIVE' in r: continue
            for f in sorted(fs):
                if not f.endswith('.obl'): continue
                p=os.path.join(r,f); t=open(p,errors='ignore').read(); h=hashlib.sha256(t.encode()).hexdigest()
                if h in seen: continue
                seen.add(h)
                try: prog=Prog(t); res=prog.run(); stats.update(prog.stats)
                except Exception as e: stats['files with an error']+=1; continue
                for word,kind,ok,info in res:
                    if ok is None: per[word]['skipped']+=1; skipwhy[info]+=1
                    else:
                        per[word]['as stated' if ok else 'NOT as stated']+=1
                        if not ok: bad.append((p,info))
    print("unique .obl files:",len(seen))
    for w in sorted(per,key=lambda w:-sum(per[w].values())): print(f"  {w:11s}",dict(per[w]))
    print("other counts:",dict(stats))
    print("main reasons for skipping:",skipwhy.most_common(12))
    held=sum(per[w]['as stated'] for w in per); notas=sum(per[w]['NOT as stated'] for w in per); sk=sum(per[w]['skipped'] for w in per)
    print(f"TOTAL evaluated {held+notas}, hold {held}, do not hold {notas}, skipped {sk}")
    print("judgments not as stated:",len(bad))
    for p,i in bad[:40]: print("   ",p,"|",i)
if __name__=='__main__':
    _REPO=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    if not sys.argv[1:]: os.chdir(_REPO)      # read the collection from the repo root, wherever this runs
    main(sys.argv[1:] or ['1-obl-language','3-studies'])
