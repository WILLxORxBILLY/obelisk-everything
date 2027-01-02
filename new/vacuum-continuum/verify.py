"""Exact finite replay and independent countermodels. Python >=3.10."""
import hashlib, json, subprocess, sys
from fractions import Fraction as F
from pathlib import Path
assert __debug__
root, exe, out = map(Path, sys.argv[1:])
sys.path.insert(0,str(root.resolve()))
import hosts, evaluate
out.mkdir(exist_ok=True,parents=True)

def pairs(h):
    return sorted((s,h.partner[s]) for s in h.sites if s[0]=='E' and s[1]!=s[2])

def scan(h,m):
    return [(s,t) for s,t in pairs(h) if (h.y[s]<m) != (h.y[t]<m)]

def native(n=4):
    h=hosts.Cone3D(n)
    arms=pairs(h)
    # An independent copy of the same two-slot interface for each pair.
    code=['model Sweep { port [a,b] compare = [[0,1],[1,0]] }']
    snapshots=[]
    for k,(s,t) in enumerate(arms):
        code.extend([f'p{k} = [a,b]',f'u{k} = braid(p{k},[0])',f'd{k} = braid(u{k},[0,0])'])
    for m in range(n+1):
        snapshots.append([('p' if m<=t[1] else 'u' if m<=s[1] else 'd')+str(k)
                          for k,(s,t) in enumerate(arms)])
    def read(name,v):
        code.append(f"read {name} = ["+','.join(map(str,v))+"]")
    read("one",[1]*(n+1))
    read("zero",[0]*(n+1))
    for k,(s,t) in enumerate(arms):
        read(f'x{k}',[f'compare(a,{row[k]})' for row in snapshots])
        read(f'y{k}',[f'compare(b,{row[k]})' for row in snapshots])
        read(f'i{k}',[int(h.y[s]<m) for m in range(n+1)])
        read(f'j{k}',[int(h.y[t]<m) for m in range(n+1)])
        code.extend([f'prove force(one,1,other(x{k},other(i{k},j{k})),0)',
                     f'prove force(one,1,y{k},1)'])
    # compress k to binary. Does k preserve the signed next change (cyclic scan)?
    K=[len(scan(h,m)) for m in range(n+1)]
    for b in range(3):read(f'w{b}',[(k>>b)&1 for k in K])
    read("side",[int(2*m>n) for m in range(n+1)])
    read("rise",[int(K[(m+1)%(n+1)]>k) for m,k in enumerate(K)])
    read("fall",[int(K[(m+1)%(n+1)]<k) for m,k in enumerate(K)])
    code+=['refute covers([w0,w1,w2],rise)','prove covers([w0,w1,w2,side],rise)',
           'prove covers([w0,w1,w2,side],fall)','prove force(w2,0,rise,"free")']
    # Three-bit population count of the six native first-slot comparisons.
    acc=['zero']*3
    for i in range(len(arms)):
        carry=f'x{i}'
        for j in range(3):
            old=acc[j]
            acc[j]=f's{i}b{j}'
            code.append(f'read {acc[j]} = other({old},{carry})')
            if j<2:
                code.append(f'read c{i}b{j} = change({old},{carry})')
                carry=f'c{i}b{j}'
    for j,val in enumerate(acc):
        code.append(f'prove force(one,1,other({val},w{j}),0)')
    def replay(label,lines,bad):
        path=out/(label+'.obl')
        path.write_text('\n'.join(lines)+'\n')
        def run():
            a=subprocess.run([exe,'run',path],stdout=subprocess.PIPE)
            assert a.returncode==(2 if bad else 0),a.stdout[:450]
            return a.stdout
        raw=run()
        assert raw==run()
        obj=json.loads(raw)['payload']
        assert obj['input']['source_sha256']==hashlib.sha256(path.read_bytes()).hexdigest()
        js=obj['result']['judgments']
        assert len(js)==19
        assert [j['index'] for j in js if not j['satisfied']]==bad
        assert js[12]['evidence']['collision']==[0,4]
        (out/(label+'.json')).write_bytes(raw)
        print(label,len(js),'judgments, rejected',bad,'collision',js[12]['evidence']['collision'])
    replay('Sweep',code,[])
    replay('Broken',[s.replace('braid(u0,[0,0])','braid(u0,[0])') for s in code],[0,1,16,17,18])

def graph():
    for n in range(2,11):
        for H in (hosts.Cone3D,hosts.Cone3DExactArea,hosts.FlatMeridian,hosts.MonotoneNull):
            h=H(n)
            v=[h.vol[s]*int(s[0]=='E') for s in h.sites]
            def slope(g):return evaluate.mv(evaluate.generator(h,g),v)
            diff=[a-b for a,b in zip(slope(1),slope(0))]
            assert sum(diff)==0
            for m in range(n+1):
                k=len(scan(h,m))
                assert k==m*(n-m)
                J=sum(d for s,d in zip(h.sites,diff) if h.y[s]<m)
                assert J==k*(1 if H==hosts.FlatMeridian else F(n+2*m,4*n))
    print('36 rational hosts, 252 cuts. Matrix contrast and incidence agree.')
    # Build full symplectic support restrictions without using a crossing formula.
    for n in range(2,9):
        h=hosts.Cone3D(n)
        N=len(h.sites)
        cols=[(1<<h.sites.index(a) | 1<<h.sites.index(b))<<off
              for a,b in ((s,h.partner[s]) for s in h.sites if s[0]=='E') for off in (0,N)]
        for m in range(n+1):
            A=sum(1<<i for i,s in enumerate(h.sites) if h.y[s]<m)
            def rank(mask):
                basis={}
                for c in cols:
                    r=c & (mask | mask<<N)
                    while r:
                        k=r.bit_length()
                        if k not in basis:
                            basis[k]=r
                            break
                        r ^= basis[k]
                return len(basis)
            assert rank(A)+rank(((1<<N)-1)^A)-N==2*len(scan(h,m))
    print('42 stabilizer cuts checked by GF(2) elimination.')

if __name__=='__main__':
    words="model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute".split()
    dictionary=json.loads(subprocess.check_output([exe,'dict']))['payload']['result']
    assert words==[word['token'] for word in dictionary['entries']]
    print('32 native tokens in recorded order')
    native()
    graph()
