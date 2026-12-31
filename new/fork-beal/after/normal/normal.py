"""Report 18. Packed calibrated input, canonical factors, term code, Force and .obl lowering.
The algorithms before fixtures never enumerate the parameter cube."""
from pathlib import Path
import sys, json, subprocess, tempfile
from itertools import combinations
from math import comb
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'reuse'))
from acquire import Rows,units,total,dot,meet,oracle,recover,frame,low,calibrated
from compiler import signature

def combine(columns,p):
    return total(x for i,x in enumerate(columns) if p>>i&1)

def span(rows):
    R=Rows()
    for u in rows:R.add(u)
    return R

def fibre(d,eq):
    R=Rows()
    for u,b in eq:
        assert 0<=u<1<<d and b in (0,1)
        R.add(u,b)
    return R

def samples(r,w,U):
    # Read the declared tensors locally. A2 proposes a frame, full equality certifies it.
    d=len(U)
    assert r>=1 and all(0<=v<1<<comb(r-1,3) for v in [w,*U])
    def at(p):
        c=w^combine(U,p)
        try:f=recover(r,calibrated(r,c))[0]
        except ValueError:return None
        return f if frame(f) and signature(f,3)==c else None
    F=[]
    for p in [0]+units(d):
        f=at(p)
        if f is None:return dict(status='not reusable',p=p)
        F.append(f)
    A=sorted(set().union(*F))
    labels={v:sum(i for i,f in zip(units(d),F[1:]) if (v in f)!=(v in F[0])) for v in A}
    adj={v:[] for v in A}
    for a,b in combinations(A,2):
        if not dot(a,b):continue
        if labels[a]!=labels[b] or (a in F[0])==(b in F[0]):
            for i,j in combinations(units(d),2):
                if all(((x in F[0])^dot(labels[x],i^j)) for x in [a,b]):
                    h=at(i^j)
                    if h is None:return dict(status='not reusable',p=i^j)
                    face=[F[0],F[i.bit_length()],F[j.bit_length()],h]
                    t=[signature(f,4) for f in face]
                    bit=low(total(t))
                    assert bit
                    return dict(status='fourth moment',conflict=[a,b],face=[0,i,j,i^j],
                                legs=list(combinations(units(r-1),4))[bit.bit_length()-1],
                                answers=[dot(h,bit) for h in t])
            raise AssertionError('a conflict needs at most two directions')
        adj[a].append(b)
        adj[b].append(a)
    left=set(A)
    parts=[]
    while left:
        v=min(left)
        stack=[v]
        seen=set()
        while stack:
            x=stack.pop()
            if x not in seen:
                seen.add(x)
                stack.extend(adj[x])
        left-=seen
        f0=sorted(seen.intersection(F[0]))
        f1=sorted(seen.difference(f0)) or f0
        assert len(f0)==len(f1) and (len(f0)>=4 if labels[v] else len(f0)==1)
        assert all(total(x for x in f0 if dot(x,y))==y for y in f1)
        parts.append(dict(row=labels[v],sides=[f0,f1]))
    return dict(status='ok',r=r,d=d,atoms=A,parts=parts,rank=len(span(labels.values()).p))

def active(C,p):
    return [v for c in C['parts'] for v in c['sides'][dot(c['row'],p)]]

def code(C,term,values=None):
    """Gate ('const',mask), ('input',name), ('xor',left,right), ('meet',left,right)."""
    h=[]
    for op,a,*b in term:
        if op in ['input','const']:
            x=a if op=='const' else values[a]
            assert 0<=x<1<<C['r']
            t=sum(dot(x,v)<<k for k,v in enumerate(C['atoms']))
        else:
            assert op in ['xor','meet']
            t=h[a]^h[b[0]] if op=='xor' else h[a]&h[b[0]]
        h.append(t)
    return h

def vector(C,t,p):
    return total(a for i,a in enumerate(C['atoms']) if t>>i&1 and a in active(C,p))

def output(C,t,z):
    """Base and row of the scalar answer."""
    base=row=0
    for c in C['parts']:
        a,b=[total(dot(x,z) for i,x in enumerate(C['atoms']) if t>>i&1 and x in side)
             for side in c['sides']]
        base^=a
        if a^b:row^=c['row']
    return base,row

def force(d,equations,requests):
    try:R=fibre(d,equations)
    except ValueError:return dict(status='infeasible')
    J=fibre(d,equations)
    p=R.solve()
    answers=[]
    independent=[]
    for i,(a,u) in enumerate(requests):
        v,t=R.reduce(u,a)
        if not v:answers.append(dict(status='forced',value=t))
        else:
            answers.append(dict(status='free',witness=[fibre(d,equations+[(u,a^j)]).solve() for j in [0,1]]))
        if J.add(u,dot(p,u)):independent.append(i)
    return dict(status='attained',example=p,bits=len(independent),basis=independent,
                multiplicity=2**(d-len(J.p)),answers=answers)

def triple(C,target):
    """A legal scalar triple realizing a row, with its public offset."""
    R=Rows()
    sel=[]
    for c in C['parts']:
        if R.add(c['row']):sel.append(c)
    q=fibre(len(sel),[(sum(dot(i,c['row'])<<j for j,c in enumerate(sel)),dot(i,target))
                      for i in units(C['d'])]).solve()
    legs=[0]*3
    base=0
    for j,c in enumerate(sel):
        if not (q>>j&1):continue
        a,b=c['sides']
        x,y,z=next(v for v in combinations(a,3) if oracle(b)(*v))
        for k,l in enumerate([x,y,z]):legs[k]^=l
        base^=oracle(a)(x,y,z)
    return legs,base


def lower(C,term,cases):
    """Compile once. Cases initialize lane columns of input bits and supplied p bits."""
    assert cases
    src=['model Section {',' port [p,q]',' compare = [[0,1],[1,0]]','}']
    def emit(text):
        name='v'+str(len(src))
        src.append('read '+name+' = '+text)
        return name
    def literal(xs):return emit('['+','.join(map(str,xs))+']')
    zero=literal([0]*len(cases))
    one=literal([1]*len(cases))
    def op(k,a,b):return emit(k+'('+a+','+b+')')
    def add(words):
        q=list(words)
        if not q:return zero
        out=q[0]
        for y in q[1:]:out=op('other',out,y)
        return out
    def inputs(get,n):return [literal([dot(get(c),i) for c in cases]) for i in units(n)]
    def read(v,w):return add(a for i,a in zip(units(len(v)),v) if i&w)
    p=inputs(lambda c:c['p'],C['d'])
    gates=[]
    for kind,a,*b in term:
        if kind=='input':
            v=inputs(lambda c:c[a],C['r'])
            h={x:read(v,x) for x in C['atoms']}
        elif kind=='const':h={x:(one if dot(a,x) else zero) for x in C['atoms']}
        else:h={x:op(dict(xor='other',meet='change')[kind],gates[a][x],gates[b[0]][x]) for x in C['atoms']}
        gates.append(h)
    out=[[] for _ in range(C['r'])]
    for c in C['parts']:
        e=read(p,c['row'])
        for k,i in enumerate(units(C['r'])):
            a,b=[add(gates[-1][x] for x in f if x&i) for f in c['sides']]
            if c['row']:a=add([a,op('change',e,add([a,b]))])
            out[k].append(a)
    for i,v in enumerate(out):src.append(f'read out{i} = other({add(v)},{zero})')
    return '\n'.join(src)+'\n'

# Fixtures below only.
def blocks(rows,extra=0):
    parts=[dict(row=row,sides=[[k<<(4*i) for k in side] for side in ([1,2,4,8],[14,13,11,7])])
           for i,row in enumerate(rows)]
    for x in units(extra):
        v=x<<(4*len(rows))
        parts.append(dict(row=0,sides=[[v],[v]]))
    A=sorted({v for c in parts for side in c['sides'] for v in side})
    return dict(r=len(rows)*4+extra,d=max(rows).bit_length(),rank=len(span(rows).p),atoms=A,parts=parts)

def encode(C):
    w=signature(active(C,0),3)
    return w,[signature(active(C,p),3)^w for p in units(C['d'])]

def save(name,data):
    s=json.dumps(data,indent=2)+'\n'
    if '--write' in sys.argv:Path(name).write_text(s)
    assert Path(name).read_text()==s,name


def check(binary):
    from acquire import frames
    from collections import Counter
    from random import Random
    from itertools import product
    rng=Random(1818)
    atlas={signature(f,3):signature(f,4) for f in frames(5)}
    counts=Counter()
    for a,b,c in product(atlas,repeat=3):
        t=a^b^c
        expected=('not reusable' if t not in atlas else
                  'fourth moment' if atlas[a]^atlas[b]^atlas[c]^atlas[t] else 'ok')
        info=samples(5,a,[a^b,a^c])
        assert info['status']==expected
        counts[expected]+=1
    negative=[samples(6,0,[256,767]),samples(5,0,[1,2]),samples(5,0,[3])]
    assert [x['status'] for x in negative]==['fourth moment','not reusable','not reusable']
    print('rank 5 ordered generator triples',dict(counts),'reject controls',negative)
    for rows in ([1],[3,3],[1,2,3]):
        B=blocks(rows,1)
        w,U=encode(B)
        C=samples(B['r'],w,U)
        assert C['status']=='ok' and C['rank']==B['rank']
        for p in range(1<<C['d']):
            F=active(C,p)
            assert frame(F) and sorted(F)==sorted(active(B,p))
            assert signature(F,3)==w^combine(U,p)
            for i,v in enumerate(C['atoms']):
                h=(1<<len(C['atoms']))-1
                for e in units(C['r']):
                    h &= code(C,[('const',e if v&e else ((1<<C['r'])-1)^e)])[0]
                assert h==1<<i and vector(C,h,p)==(v if v in F else 0)
        print('rows',rows,'rank',C['rank'],'atom bits',len(C['atoms']))
    term=[('input','x'),('input','y'),('meet',0,1),('const',0x444),('meet',2,3),
          ('xor',0,4),('meet',5,2),('xor',6,4)]
    cases=[dict(p=p,x=0x111,y=0x222) for p in range(4)]
    cases.extend(dict(p=rng.randrange(4),x=rng.getrandbits(13),y=rng.getrandbits(13)) for _ in range(64))
    answers=[]
    for case in cases:
        p,x,y=case.values()
        h=code(C,term,case)
        f=active(C,p)
        u=meet(f,x,y)
        v=meet(f,u,0x444)
        values=[x,y,u,0x444,v,x^v,meet(f,x^v,u),meet(f,x^v,u)^v]
        for t,expected in zip(h,values):
            assert vector(C,t,p)==expected
            for z in units(C['r']):
                b,row=output(C,t,z)
                assert b^dot(p,row)==dot(z,expected)
        answers.append(values[-1])


    src=lower(C,term,cases)
    if '--write' in sys.argv:Path('Section.obl').write_text(src)
    assert Path('Section.obl').read_text()==src and any(answers)
    def run(program):
        with tempfile.TemporaryDirectory() as path:
            Path(path,'Section.obl').write_text(program)
            v=json.loads(subprocess.check_output([binary,'run','Section.obl'],cwd=path))['payload']['result']['values']
            return [sum(v['out'+str(k)][j]<<k for k in range(C['r'])) for j in range(len(cases))]
    assert answers==run(src)
    wrong=run(src.replace('change(','other('))
    assert wrong!=answers
    print('Section.obl cases',len(cases),'read lines',src.count('read '),'change',src.count('change('),
          'reversed operator mismatches',sum(a!=b for a,b in zip(answers,wrong)))
    demand=[output(C,code(C,term,cases[0])[4],z) for z in (1,16,256)]
    assert demand==[(0,1),(0,2),(0,3)]
    tests=[dict(eq=eq,result=force(2,eq,demand)) for eq in
           ([],[(3,1)],[(1,1),(2,0)],[(1,1),(1,0)])]
    assert [t['result'].get('bits') for t in tests]==[2,1,0,None]
    save('normal.json',dict(r=C['r'],origin=str(w),columns=list(map(str,U)),certificate=C,negative=negative,
                            term=term,cases=cases,answers=answers,demand=demand,tests=tests))
    print('PASS canonical components, projectors, all gates, Force and native lowering')

if __name__=='__main__':check(sys.argv[1])
