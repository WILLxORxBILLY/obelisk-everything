"""Emit an unrolled candidate checker. No candidate has elementary port status."""
from query import *
from collections import Counter
from hashlib import sha256

def emit(rows):
    terms=[];counter=Counter();obs=[];truth=[];cuts={}
    def csv(v):return '['+','.join(map(str,v))+']'
    def add(e,name=None):
        name=name or 't'+str(len(terms))
        terms.append(name+' = '+e)
        return name.split(' ')[-1]
    def op(name,*args):
        counter[name]+=1
        return add(name+'('+','.join(args)+')')
    def cut(s):cuts[s]=dict(assignments=len(terms),ops=dict(counter))
    names=['p'+str(i) for i in K]
    lines=['model Panel {',' port '+csv(names),' compare = '+csv(csv(int(bool(E[j]&B[i])) for j in K) for i in K),'}']
    n=len(rows)
    def col(bits,name):return add(csv(bits),'read '+name)
    zero=col([0]*n,'zeros')
    one=col([1]*n,'ones')
    def xors(*args):
        return reduce(lambda a,b:op('other',a,b),args) if args else zero
    def mul(a,b):return op('change',a,b)
    def observe(w,expect):
        truth.append(expect)
        obs.append(w)
    # 10 independent coefficients x 52 cases, in ascending decimal order.
    D={t:col([(row['d']>>i)&1 for row in rows],'d'+str(i)) for i,t in enumerate(T)}
    for i,j in combinations(range(5),2):
        D[i,j,5]=xors(*(D[t] for t in T if i in t and j in t))
    C=lambda i,j,k: D[tuple(sorted((i,j,k)))]
    cut('coefficients')
    # Each matrix is symmetric, diagonal x and off-diagonal entries contracted with x.
    def matrix(x):
        m=[[None]*N for _ in K]
        for i in K:
            m[i][i]=x[i]
            for j in range(i):
                m[i][j]=m[j][i]=xors(*(mul(x[k],C(i,j,k)) for k in K if k not in (i,j)))
        return m
    def dot(a,b):return xors(*[mul(u,v) for u,v in zip(a,b)])
    def call(m,y):return [dot(t,y) for t in m]
    def const(y):return [one if i&y else zero for i in E]
    # Audit M_e^2 = M_e in all columns by explicitly feeding the first column back.
    for i in K:
        m=matrix(const(E[i]))
        for j in K:
            v=call(m,m[j])
            for k in range(j+1):observe(xors(v[k],m[j][k]),[0]*n)
    cut('basis')
    ports=dict(zip(E,names))
    def prepare(a,b):
        ports[a^b]=op('turn',ports[a],ports[b])
    def directions(p):
        return [col([op('compare',i,ports[p])]*n,'g'+str(len(terms))) for i in names]
    def probe(label,ridx,axes):
        x,y,z=axes
        m=matrix(x);u=call(m,y);v=call(m,u)
        b=dot(z,[xors(a,w) for a,w in zip(u,v)])
        for ix,w in enumerate((u,v)):
            for k,value in enumerate(w):observe(value,[(r[label][ridx][ix]>>k)&1 for r in rows])
        observe(b,[r[label][ridx][2] for r in rows])
        return b
    sig=xors(*(probe('witness',i,[const(p) for p in q]) for i,q in enumerate(Q)))
    observe(sig,[int(not r['valid']) for r in rows])
    cut('abstract')
    prepare(2,16)
    axes={p:directions(p) for p in sorted(ports)}
    for i,q in enumerate(TP):probe('repair',i,[axes[p] for p in q])
    cut('oneProduction')
    for a,b in [(4,8),(1,32)]:prepare(a,b);axes[a^b]=directions(a^b)
    sig=xors(*(probe('positive',i,[axes[p] for p in q]) for i,q in enumerate(PP)))
    observe(sig,[int(not r['valid']) for r in rows])
    cut('threeProductions')
    for a,b in [(1,32),(4,8),(2,16)]:
        r=op('turn',ports[a],ports[a^b])
        for i,p in enumerate(names):
            v=op('compare',p,r)
            observe(col([v]*n,'u'+str(len(terms))),[int(bool(B[i]&b))]*n)
    cut('restore')
    # Known vectors belong solely to the final audit. Fold blockwise mismatches into a bitwise OR.
    out=zero
    for w,v in zip(obs,truth):
        err=xors(w,csv(v))
        out=xors(out,err,mul(out,err))
    cut('audit')
    add(out,'read residual')
    add(sig,'read verdict')
    judgments=['prove force(zeros,0,residual,0)','refute covers(zeros,verdict)']
    raw=('\n'.join(lines+terms+judgments)+'\n').encode()
    return raw, dict(bytes=len(raw),sha256=sha256(raw).hexdigest(),columns=len(obs),bits=n*len(obs),lanes=n,cuts=cuts),{'residual':[0]*n,'verdict':[int(not r['valid']) for r in rows]}
if __name__=='__main__':
    from pathlib import Path
    raw,a,b=emit(enumerate_rows())
    print(a)
    Path('Panel.obl').write_bytes(raw)
