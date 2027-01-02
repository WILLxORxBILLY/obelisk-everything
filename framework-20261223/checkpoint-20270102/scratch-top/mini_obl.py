# Scratch check of my .obl files against the evaluator's rules as read from dictionary.rs / engine.rs. Not collection code.
import re,sys,itertools,glob
def split_args(s):
    out,d,cur=[],0,''
    for ch in s:
        if ch in '([': d+=1
        if ch in ')]': d-=1
        if ch==',' and d==0: out.append(cur.strip()); cur=''
        else: cur+=ch
    if cur.strip(): out.append(cur.strip())
    return out
def ev(e,env):
    e=e.strip()
    if e.startswith('['):
        items=split_args(e[1:-1])
        if all(re.fullmatch(r'-?\d+',i) for i in items): return [int(i) for i in items]
        return ('list',[ev(i,env) for i in items])
    if re.fullmatch(r'-?\d+',e): return int(e)
    if e.startswith('"'): return e.strip('"')
    m=re.fullmatch(r'(\w+)\((.*)\)',e,re.S)
    if m:
        f,a=m.group(1),[ev(x,env) for x in split_args(m.group(2))]
        if f=='other': return [x^y for x,y in zip(*a)]
        if f=='change': return [x&y for x,y in zip(*a)]
        return (f,a)
    return env[e]
def rec(R):
    return list(zip(*R[1])) if isinstance(R,tuple) else R
def covers(R,q):
    r=rec(R); return all(q[i]==q[j] for i in range(len(q)) for j in range(len(q)) if r[i]==r[j])
def force(W,w,q):
    s={q[i] for i in range(len(q)) if W[i]==w}
    return {frozenset():'infeasible',frozenset({0}):0,frozenset({1}):1,frozenset({0,1}):'free'}[frozenset(s)]
def span(bank,n,const=True):
    S={tuple([0]*n)}
    for b in bank+([[1]*n] if const else []):
        S|={tuple(x^y for x,y in zip(s,b)) for s in S}
    return S
def build(V,T,k):
    n=len(T[0]); A=span(V,n)
    if k==0: return all(tuple(t) in A for t in T)
    # k products, each of two affine functions of bank and earlier products
    def rec_(bank,k):
        A=span(bank,n)
        if all(tuple(t) in A for t in T): return True
        if k==0: return False
        Al=sorted(A)
        for p,q in itertools.combinations_with_replacement(Al,2):
            pr=[x&y for x,y in zip(p,q)]
            if tuple(pr) in A: continue
            if rec_(bank+[pr],k-1): return True
        return False
    return rec_(V,k)
def judge(f,a):
    if f=='covers' or f=='derive': return covers(a[0],a[1])
    if f=='force':
        v=force(a[0],a[1],a[2])
        return (v in (0,1)) if len(a)==3 else v==a[3]
    if f=='build': return build(a[0][1] if isinstance(a[0],tuple) else [a[0]], a[1][1] if isinstance(a[1],tuple) else [a[1]], a[2])
    raise Exception(f)
bad=0;tot=0
for fn in sorted(glob.glob('*.obl')):
    env={}; ok=0;n=0
    for line in open(fn):
        line=line.split('#')[0].strip()
        if not line or line.startswith(('model','case','}')): continue
        m=re.fullmatch(r'read (\w+) = (.*)',line)
        if m: env[m.group(1)]=ev(m.group(2),env); continue
        m=re.fullmatch(r'(prove|refute) (\w+)\((.*)\)',line)
        if m:
            r=judge(m.group(2),[ev(x,env) for x in split_args(m.group(3))])
            good=(r if m.group(1)=='prove' else not r); n+=1; ok+=good
            if not good: print('FAIL',fn,line)
            continue
        print('UNPARSED',fn,line)
    print(f'{fn}: {ok}/{n} judgments as written'); tot+=n; bad+=n-ok
print('total',tot,'failures',bad)
