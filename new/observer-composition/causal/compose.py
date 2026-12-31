"""Two independent programs. The seam is a packet of charged rail values."""
import json,struct,sys,subprocess,tempfile,hashlib,os
from pathlib import Path
from itertools import combinations
from collections import Counter
from functools import reduce,cache
from operator import xor,or_
sys.path.insert(0,str(Path('../internal').resolve()))
from route.switch import route,normalize,read
from recipient.machine import Graph,bits,num,manifest,edges
def actual(n,h,x,y):
    return sum((h>>j)&((x>>a&y>>b)^(x>>b&y>>a))&1 for j,(a,b) in enumerate(edges(n)))&1
def packed(n,rows):return num(sum((bits(x,n)+bits(y,n)+[1,1] for x,y in rows),[]))
def build(n):
    data=json.loads(Path('trees.json').read_text())[str(n)]
    K=manifest(n);S=data['base'];k=K-len(S);tree=data['tree'];D=2*n+2
    # Compile projection from paths alone. Retain the first sufficient subset.
    M=1<<(n*(n-1)//2);ALL=(1<<M)-1
    C=[(ALL//(1+(1<<i)))<<i for i in [1<<k for k in range(len(edges(n)))]]
    @cache
    def test(x,y):
        return reduce(xor,(C[j] for j,(a,b) in enumerate(edges(n)) if ((x>>a&y>>b)^(x>>b&y>>a))&1),0)
    valid=ALL
    for u in range(1,1<<n):valid&=reduce(or_,[test(u,1<<j) for j in range(n)])
    base=valid
    for a,b in S:base &= test(a,b)
    def pick(path):
        for e in combinations([(x,y) for x,y,b in path if b],k):
            z=base
            for x,y in e:z &= test(x,y)
            if z.bit_count()==1:return packed(n,tuple(S)+e),z.bit_length()-1
        raise AssertionError(path)
    I=[1,2,3,5,8,1,1];L,R=5,6;ops=[];bill=Counter();undo=[];hooks={};tests=[];ends=[]
    def put(x=1):I.append(x);return len(I)-1
    def hook(x):return hooks.setdefault(x,put(x)) if x not in hooks else hooks[x]
    def issue(name,v):
        ops.extend(v);bill[name]+=len(v)
    def branch(v):issue('control',v);undo.extend(v)
    def word(t,x,y,w):
        A={'x':x,'y':y,'3':2,'5':3,'8':4}
        return [(A[a],t) for a in w]
    def physical(current):
        rec=put()
        slots={j:s for j,(_,_,s) in enumerate(current)}
        X=route(slots,{j:hook(a*16+9) for j,(a,b,s) in enumerate(current)},L,0)
        Y=route(slots,{j:hook(b*16+1) for j,(a,b,s) in enumerate(current)},R,0)
        issue('forward',X+Y);tests.append(len(ops));issue('contact',[(L,R)])
        issue('read',read(L,R,rec,0,1,False)[1:]+normalize(R,rec,1,2,3,4))
        return X,rec
    def release(X,after):
        y=route(dict(enumerate([s for z,s in after])),{i:hook(z*16+1) for i,(z,s) in enumerate(after)},R,0)
        issue('return',y[::-1]+X[::-1]);ends.append(len(ops))
    def children(s,b):
        hi=put();lo=put()
        branch(word(hi,s,b,'3x5y585x5y385'));branch(word(lo,s,hi,'35x85yx5x85yx3'))
        return lo,hi
    answers=[];root=1
    for a,b in S:
        X,q=physical([(a,b,1)])
        neg=put();ops1=word(neg,q,None,'x35x5x')
        issue('guard',ops1)
        release(X,[(b,neg),(a^b,q)])
        issue('guard',ops1[::-1]);answers.append(q)
        if root==1:root=q
        else:
            y=put();branch(word(y,root,q,'3x5y585x5y385'));root=y
    fail=put();branch(word(fail,root,None,'x35x5x'))
    current=[(len(tree)-1,root,())]
    for _ in range(2*k):
        X,q=physical([(*tree[i][:2],s) for i,s,_ in current]+[(0,0,fail)])
        answers.append(q);after=[];nxt=[]
        for i,s,path in current:
            a,b,l,r=tree[i];lo,hi=children(s,q) if l!=-2 else (s,s)
            for j,p,t in [(0,l,lo),(1,r,hi)]:
                if p==-2:continue
                after.append((b^(j*a),t));nxt.append((p,t,path+((a,b,j),)))
        release(X,after+[(0,fail)]);current=nxt

    protected=[put() for i in range(D*K)]
    leaves={}
    for pc,s,path in current:
        assert pc==-1
        proof,h=pick(path);assert h not in leaves
        leaves[h]=(path,proof)
        for i,b in enumerate(bits(proof,D*K)):
            if b:issue('emit',[(s,protected[i]),(0,protected[i])])
    assert len(leaves)==base.bit_count()
    issue('release control',undo[::-1]);cut=len(ops)
    presented=[put() for x in protected]
    for x,t in zip(protected,presented):issue('copy',word(t,x,None,'x35x5x3'))
    service=Graph(n);a=2;x=1<<(n-2)
    wires=protected+presented+[put(1+b) for b in bits(a,n)+bits(x,n)]
    wires.extend(put() for _ in range(service.size-len(wires)))
    def idx(v):return wires[v] if v>=0 else {3:2,5:3,8:4}[-v]
    issue('recipient',[(idx(v),idx(t)) for v,t in service.ops])
    info=dict(n=n,turns=len(ops),slots=len(I),setupSums=((1<<n)-1-n)+sum(1+int(v%16==9 and v>15) for v in hooks if v!=1),hooks=len(hooks),bill=dict(bill),cut=cut,tests=tests,ends=ends,
              programBits=2*(len(I)-1).bit_length()*len(ops),positionBits=len(ops).bit_length(),pins=n+4,
              digest=hashlib.sha256(b''.join(struct.pack('<HH',*o) for o in ops)).hexdigest())
    return I,ops,hooks,answers,protected,presented,wires,service,leaves,info
def audit(d):
    I,ops,hooks,answers,A,P,w,g,leaves,info=d;n=g.n
    base=json.loads(Path('trees.json').read_text())[str(n)]['base']
    from survey import laws
    pop=list(leaves);bad={}
    for h in laws(n):
        mask=tuple(actual(n,h,x,y) for x,y in base)
        if not all(mask):bad[mask]=h
    pop+=list(bad.values())
    # Both values of the private input, all base failures up to identical replies.
    data=[(h,y) for h in pop for y in [0,1]]
    L=len(data);allbits=(1<<L)-1;N=n+4
    def const(x):return tuple(v*allbits for v in bits(x,N))
    @cache
    def C(x):return const(x)
    def col(s):return int(''.join(str(int(v)) for v in s)[::-1],2)
    def bank(s):
        Y=list(s);return tuple(col(x>>i&1 for x in Y) for i in range(N))
    M=bank(y+1 for h,y in data)
    X=[C(x) for x in I];X[w[g.private]]=M
    Y=X.copy()
    U=[col(h>>j&1 for h,y in data) for j in range(len(edges(n)))]
    paths=[];proofs=[]
    for h,y in data:
        r=leaves.get(h,([(0,0,0)]*(len(answers)-len(base)),0))
        paths.append([(x,z,actual(n,h,x,z)) for x,z in base]+list(r[0]))
        proofs.append(r[1])
    def write(ids,nums):
        for j,i in enumerate(ids):Y[i]=bank(1+(x>>j&1) for x in nums)
    write(answers,[num([t[2] for t in path]) for path in paths])
    write(A,proofs);write(P,proofs)
    write([w[g.status]],[int(h in leaves) for h,y in data])
    write([w[g.out]],[int(h in leaves)*actual(n,h,2,1<<(n-2))*y for h,y in data])
    tests=set(info['tests']);ends=set(info['ends'])
    counts=[0]*22;peak=0;outside=0;service=0;where=[];j=0
    for step,(a,t) in enumerate(ops):
        u=X[a];v=X[t]
        b=(u[0]&v[1])^(u[1]&v[0])^(u[2]&v[3])^(u[3]&v[2])
        if step in tests:
            assert a==5 and t==6 and b==0
            for z,op in enumerate([u,v]):assert op[4:]==bank(path[j][z] for path in paths)[:n]
            b=reduce(xor,(p&((u[4+i]&v[4+l])^(u[4+l]&v[4+i])) for (i,l),p in zip(edges(n),U)))
            assert b==col(path[j][2] for path in paths)
            j+=1
        elif any(u[4:]) and any(v[4:]):
            assert not (reduce(or_,u[4:])&reduce(or_,v[4:])&reduce(or_,[x^y for x,y in zip(u[4:],v[4:])]))
        X[t]=r=tuple(y^(x&b) for x,y in zip(u,v))
        for z,p in enumerate(counts):
            if not b:break
            counts[z]^=b;b&=p
        pieces=[allbits]
        for e in r:
            if e and e!=allbits:pieces=[a for i in pieces for a in (i&e,i&~e) if a]
        if len(pieces)>peak:peak=len(pieces);where=[step,t]
        if t not in [5,6]:outside=max(outside,len(pieces))
        if step>=info['cut']:service=max(service,len(pieces))
        if step+1 in ends:assert X[5:7]==Y[5:7]
    assert X==Y,[(i,I[i]) for i,x in enumerate(X) if x!=Y[i]][:10]
    # Undo the service through the exact handoff. Undo issuance only on a disposable copy.
    restored=[C(x) for x in I];restored[w[g.private]]=M
    for step in reversed(range(len(ops))):
        a,t=ops[step];u=X[a];v=X[t];assert a!=t
        b=(u[0]&v[1])^(u[1]&v[0])^(u[2]&v[3])^(u[3]&v[2])
        if step in tests:b^=reduce(xor,(p&((u[4+i]&v[4+l])^(u[4+l]&v[4+i])) for (i,l),p in zip(edges(n),U)))
        X[t]=tuple(y^(x&b) for x,y in zip(u,v))
        if step==info["cut"]:
            assert X==[Y[i] if i in A+answers else r for i,r in enumerate(restored)]
    assert X==restored
    cnt=[num([a>>i&1 for a in counts]) for i in range(L)]
    info.update(peak=peak,at=where,nonbus=outside,post=service,effective=[min(cnt),max(cnt)],trials=L,failMasks=len(bad),valid=len(leaves))
    print('closed composition',info,flush=True)
    return info

def native(d,h,private=1,save=None):
    I,ops,hooks,answers,A,P,w,g,leaves,info=d;n=g.n
    names=['p1','p3','p5','p8']+['u'+str(1<<i) for i in range(n)]
    labels=[1,3,5,8]+[16<<i for i in range(n)]
    def dot(a,b):return (((((a&5)<<1)|((a&10)>>1))&b).bit_count()&1)^actual(n,h,a>>4,b>>4)
    lines=['model Compose {',' port ['+','.join(names)+']',' compare = '+json.dumps([[dot(a,b) for b in labels] for a in labels]),'}','p2 = turn(p3,p1)']
    for i in range(1,1<<n):
        a=i&-i
        if a!=i:lines.append(f'u{i} = other(u{a},u{i-a})')
    W=[f'p{i}' for i in I];W[w[g.private]]=f'p{1+private}'
    for v,i in hooks.items():
        t=v>>4;z=v%16
        f='p1'
        if t:
            lines.append(f'f{i} = other(u{t},p1)');f=f'f{i}'
        if z==9:
            lines.append(f'j{i} = other({f},p8)');f=f'j{i}'
        W[i]=f
    assert sum(' = other(' in l for l in lines)==info['setupSums']
    def inspect(tag,ids):
        lines.append(f'case {tag} = ['+','.join(W[j] for j in ids)+']')
        lines.append(f'read r{tag} = compare(p1,{tag})')
    for j,(a,t) in enumerate(ops,1):
        lines.append(f't{j} = turn({W[a]},{W[t]})');W[t]=f't{j}'
        if j==info['cut']:inspect('proof',A)
        if j==info['turns']-len(g.ops)+g.checked:
            inspect('reply',[w[i.i] for i in g.law+[g.valid,g.s]])
    inspect('done',answers+A+P+[w[g.private],w[g.status],w[g.out]])
    src=('\n'.join(lines)+'\n').encode();sha=hashlib.sha256(src).hexdigest()
    if save:Path(save).write_bytes(src)
    with tempfile.TemporaryDirectory() as td:
        path=Path(td)/'Compose.obl';path.write_bytes(src)
        p=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True)
        assert p.returncode==0,(p.returncode,p.stderr[:300],p.stdout[:300])
        body=json.loads(p.stdout)['payload']
        assert body['input']['source_sha256']==sha
        Y=body['result']['values']
    S=json.loads(Path('trees.json').read_text())[str(n)]['base']
    initial=[actual(n,h,a,b) for a,b in S]
    assert (h in leaves)==bool(all(initial))
    tail,proof=leaves.get(h,([(0,0,0)]*(len(answers)-len(S)),0))
    valid=int(h in leaves);hit=actual(n,h,2,1<<(n-2))*valid
    assert num(Y['rproof'])==proof and Y['rreply'][-2:]==[valid,hit]
    if valid:assert num(Y['rreply'][:-2])==h
    assert Y['rdone']==initial+[v for _,_,v in tail]+bits(proof,len(A))*2+[private,valid,hit*private]
    row=dict(n=n,h=h,private=private,digest=sha,readbacks=len(A)*3+len(g.law)+len(answers)+5,valid=valid,hit=hit,reply=private*hit,
             packet=proof,answers=Y['rdone'][:len(answers)])
    print('wired native',n,h,private,valid,hit,sha,flush=True)
    return row
if __name__=='__main__':
    if len(sys.argv)>1:native(build(int(sys.argv[1])),int(sys.argv[2]),1,sys.argv[3])
    else:
        log={}
        for n,h,rival,bad in [(4,12,22,14),(6,656,4882,657)]:
            d=build(n);row=audit(d)
            out=next(i for i in range(1,1<<len(edges(n))) if i not in d[-2] and i in __import__('survey').laws(n))
            assert h in d[-2] and rival in d[-2] and actual(n,h,2,1<<(n-2)) and not actual(n,rival,2,1<<(n-2))
            row['native']=[native(d,i) for i in [h,rival,out]]
            log[n]=row
        Path('composition.json').write_text(json.dumps(log,indent=2)+'\n')
