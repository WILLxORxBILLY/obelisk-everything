"""Finite compiler for total permutation commands, binary panels, common bit display.
Usage from kit: python3 -B compile.py example.json DIRECTORY
Oracle-free execution after compilation via the labeled blocks, one fixed block per named input.
"""
from itertools import combinations,product
from pathlib import Path
import json,sys,os,subprocess,re
from pulse import pins,toggle,word_eval
from register import head,cases,run
def canonical(X):
    d={}
    return [d.setdefault(x,len(d)) for x in X]
def refines(x,y):
    return len(set(zip(x,y)))==len(set(x))
def width(n):return (n-1).bit_length()
def codes(rows,J):
    return [sum(((x>>j)&1)<<i for i,j in enumerate(J)) for x in rows]
def quotient(C):
    Y=C['view']
    N=len(Y)
    assert N and all(y in [0,1] for y in Y)
    A=C['updates']
    assert all(sorted(a)==list(range(N)) for a in A)
    Y=canonical(Y); seq=[Y]
    while True:
        T=canonical((Y[i],*(Y[a[i]] for a in A)) for i in range(N))
        if T==Y:break
        Y=T;seq.append(T)
    m=len(set(Y));d=width(m)
    r=C['panel']
    assert len(r)==N and all(0<=x<1<<C['pins'] for x in r)
    for k in range(d,C['pins']+1):
        for J in combinations(range(C['pins']),k):
            z=codes(r,J)
            if refines(z,Y):
                if k==d and refines(Y,z):labels=z
                else:labels=Y
                return seq,J,labels
    a,b=next((i,j) for i,j in combinations(range(N),2) if r[i]==r[j] and Y[i]!=Y[j])
    raise ValueError(('loader conflict',a,b))
def monomials(t):
    t=list(t)
    for i in range(width(len(t))):
        for a in range(len(t)):
            if a>>i&1:t[a]^=t[a^(1<<i)]
    return [a for a,x in enumerate(t) if x]
def route(p):
    # Factor as descending triangular updates when possible. Otherwise sort by swaps.
    d=width(len(p));R=[]
    for j in reversed(range(d)):
        for a in monomials([(p[x]^x)>>j&1 for x in range(len(p))]):
            if a>>j:break
            R.append((j,[i for i in range(j) if a>>i&1]))
        else:continue
        break
    else:return R
    R=[]
    def adjacent(u,v):
        t=(u^v).bit_length()-1
        C=[j for j in range(d) if j!=t]
        Z=[(j,[]) for j in C if not u>>j&1]
        R.extend(Z+[(t,C)]+Z[::-1])
    def swap(u,v):
        path=[u]
        for i in range(d):
            if (u^v)>>i&1:path.append(path[-1]^(1<<i))
        steps=list(zip(path,path[1:]))
        for a,b in steps+steps[:-1][::-1]:adjacent(a,b)
    X=list(range(len(p)))
    for x,q in enumerate(p):
        a,b=X[x],q
        if a!=b:
            swap(a,b)
            X=[a if v==b else b if v==a else v for v in X]
    assert X==list(p)
    return R
def tables(C):
    seq,J,L=quotient(C)
    m=len(set(L));d=width(m)
    if d>9:raise ValueError("compiled templates support at most nine register bits")
    init=dict(zip(codes(C['panel'],J),L))
    view=dict(zip(L,C['view']))
    rows=[]
    for a in C['updates']:
        b={v:L[a[i]] for i,v in enumerate(L)}
        assert set(b)==set(b.values())
        p=[b.get(x,x) for x in range(1<<d)]
        w=route(p)
        Z={k:toggle(k) for k in set(len(c) for _,c in w)}
        assert word_eval(w,d,Z)==p
        assert word_eval(w[::-1],d,{k:t[::-1] for k,t in Z.items()})==[p.index(x) for x in range(len(p))]
        rows.append(dict(state=p,route=w,letters=Z,turns=sum(len(Z[len(c)]) for _,c in w)))
    return dict(ladder=seq,panel=J,width=d,labels=L,load=init,display=view,commands=rows)
def bits(name,V):
    return 'read '+name+' = ['+','.join(map(str,V))+']'
def emit_bank(P,dest):
    # Small native demonstration. Test all attained rows, compare the actual emitted circuits too.
    d=P['width']
    if not d or d>3 or len(P['panel'])>3:return
    blocks=[(P['load'],len(P['panel']),d),(P['display'],d,1)]
    blocks.extend((dict(enumerate(c['state'])),d,d) for c in P['commands'])
    lines=[head]
    for i,(M,n,k) in enumerate(blocks):
        U=[f'i{i}x{j}' for j in range(n)];V=[f'o{i}x{j}' for j in range(k)]
        lines+=[bits(z,[x>>j&1 for x in M]) for j,z in enumerate(U)]
        lines+=[bits(z,[x>>j&1 for x in M.values()]) for j,z in enumerate(V)]
        lines.append('prove covers(['+','.join(U)+'],['+','.join(V)+'])')
        if len(M)!=(1<<n):
            # Emit each program separately if different truth-column lengths are required.
            raise ValueError('native build demo needs full input cubes')
        for cost in range(5):
            claim='build(['+','.join(U)+'],['+','.join(V)+'],'+str(cost)+')'
            path=dest/'Bank.obl'
            path.write_text('\n'.join(lines+['prove '+claim])+'\n')
            v=subprocess.run([os.environ['B'],'run',str(path)],stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
            if v.returncode==0:lines.append('prove '+claim);break
            assert v.returncode==2 and b'judgments did not match' in v.stderr
            lines.append('refute '+claim)
        else:raise ValueError('budget exceeded')
    result=json.loads(subprocess.check_output([os.environ['B'],'emit','lattice',str(path)]))['payload']['result']
    bristol=result['bristol']
    (dest/'Bank.bristol').write_text(bristol)
    parsed=re.split(r'# --- NEXT_CIRCUIT_BLOCK j\d+ ---\n',bristol)
    assert len(parsed)==len(blocks)
    P['products']=[]
    for block,(M,n,k) in zip(parsed,blocks):
        L=[x.split() for x in block.strip().splitlines() if x.strip()]
        assert int(L[1][1])==n and int(L[2][1])==k
        for x,y in M.items():
            v=[(x>>j)&1 for j in range(n)]
            for *args,g in L[3:]:
                a,b,*q,t=map(int,args)
                assert a==len(q) and b==1 and len(v)==t
                u=v[q[0]]
                assert g in ('XOR','AND','INV')
                v.append(u^1 if g=='INV' else u^v[q[1]] if g=='XOR' else u&v[q[1]])
            assert sum(t<<j for j,t in enumerate(v[-k:]))==y
        P['products'].append(block.count('AND'))
def main(C,dest):
    dest.mkdir(exist_ok=True)
    P=tables(C)
    if C.get('native_demo'):emit_bank(P,dest)
    (dest/'design.json').write_text(json.dumps(P,indent=2)+'\n')
    print('Register',list(map(lambda r:len(set(r)),P['ladder'])),P['panel'],P.get('products'),[r['turns'] for r in P['commands']])
    return P
if __name__=='__main__':
    if len(sys.argv)>1: main(json.loads(Path(sys.argv[1]).read_text()),Path(sys.argv[2]))
    else:
        from itertools import permutations
        C=json.loads(Path('example.json').read_text())
        P=main(C,Path('.'))
        assert P['width']==3 and P['products']==[0,0,1]
        try:quotient({**C,'panel':[x&3 for x in range(16)]})
        except ValueError as e:print(e)
        else:raise AssertionError
        for p in permutations(range(4)):
            assert word_eval(route(p),2,{k:toggle(k) for k in [0,1]})==list(p)
        print('All two-wire permutations, panel denial and emitted bank passed.')
