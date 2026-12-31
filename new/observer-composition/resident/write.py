"""Turn-only nonlinear work. All control variants use the same decision code."""
import os,sys,lzma,struct
from hashlib import sha256
from price import *
sys.path.insert(0,'../witness/peer')
from native import run,csv
def digest(b):return sha256(b).hexdigest()
def make(n,t,fault,keep=False):
    table,ys,xs=pair(n);A=ambient(n);axes=frames(n,0);F=frames(n,t)
    phi={x:i for i,x in A.items()}
    def hit(a,b):return P(phi[a]&b)
    boot=[0]+axes+F+F
    names=['p'+str(i) for i in range(1,len(boot))]
    reg=['nilp']+names
    roots=list(range(n+1,2*n+1))
    clones=list(range(2*n+1,3*n+1))
    if fault=='Relocated':roots,clones=clones,roots
    tape=[];targets=[];cuts=[];groups=[];moves=[];look={}
    def op(d,a,t=0):
        assert d!=a
        tape.append((d,a,t))
    def add(*args):
        d=len(boot);boot.append(0);reg.append('nilp')
        for s in args:op(d,s)
        return d
    def axis(w):
        if w not in look:
            look[w]=add(*(i+1 for i in range(n) if w>>i&1))
        return look[w]
    def delta(a,b):
        z=add(b);op(z,a,1);op(z,b)
        return z
    def via(a,b):
        return next(v for v in A.values() if hit(a,v) and hit(b,v))
    u=A[(1<<n)-1];U=axis(u)
    def convert(r,h): # conditional r to conditional u
        if r==u:return h
        if not hit(r,u):h=delta(axis(via(r,u)),h)
        return delta(U,h)
    def bit(z,q):
        p=A[q]
        return convert(p,delta(axis(p),z))
    def both(a,b):
        z=delta(a,delta(axis(via(u,u)),b))
        return z
    def group(name):
        start=groups[-1][1] if groups else 0
        ts=sum(k for d,a,k in tape[start:])
        groups.append([name,len(tape),ts,len(tape)-start-ts])
    def read(x,y,step): # x,y in physical coordinates
        X=axis(x)
        # y is live when supplied by a prior use, otherwise loaded from axes
        q=via(x,u);Q=axis(q)
        signals=[];bases=[]
        for r in roots:
            h=delta(U,delta(r,y))
            signals.append(h if x==u else delta(X,delta(Q,h)))
            bases.append(delta(Q,r))
        routes=roots.copy()
        if fault=='Copy':routes[0]=clones[0]
        if fault=='Alias':routes[0]=routes[1]
        if fault=='Swap' or (fault=='Drift' and step==0):
            routes[0],routes[2]=routes[2],routes[0]
        if fault=='Skip':routes[0]=None
        if fault=='Splice' and step>=3:routes[1]=clones[1]
        start=len(tape)
        for i,(s,r) in enumerate(zip(signals,routes)):
            if r is not None:op(r,s,1)
            moves.append([step,i,r,s,len(tape)])
        body=tape[start:]
        if fault=='EarlyUndo':tape.extend(body[::-1])
        if fault=='Replay':tape.extend(body+body)
        cuts.append((len(tape),roots.copy()+clones.copy()))
        tags=[delta(Q,r) for r in roots]
        for a,b in zip(tags,bases):op(a,b)
        if fault!='EarlyUndo':tape.extend(body[::-1])
        out=add(*(delta(r,delta(U,z)) for r,z in zip(roots,tags)))
        cuts.append((len(tape),[out]))
        group('sample'+str(step))
        return out
    # The rank-six program accepts on one of two public 11-bit patterns.
    outputs=[];digits=[]
    for step,(x,y) in enumerate(zip(xs,ys)):
        z=read(A[x],axis(A[y]),step)
        outputs.append(z)
        qs=READ[step] if n==6 else axes
        digits.extend(bit(z,q) for q in qs)
    codes=[]
    for j in (0,1):
        out=list(word(n,j,range(n)))
        hp=compressed(out) if n==6 else out
        lengths=list(map(len,READ)) if n==6 else [n]*len(out)
        pat=[(a>>k)&1 for a,w in zip(hp,lengths) for k in range(w)]
        # The two code words are compiled constants, with no data about the route.
        g=U
        for h,v in zip(digits,pat):
            g=both(g,h if v else add(h,U))
        codes.append(g)
    group('classify')
    # Reuse the final product, converting the actual result back via L inverse.
    # For both frame candidates L=B in the ambient chart.
    live=add()
    for j in range(n):
        q=1<<j
        h=bit(outputs[-1],q)
        a=A[q]
        if u!=a:h=delta(axis(a),delta(axis(via(a,u)),h))
        op(live,h)
    out=read(A[xs[-1]],live,len(xs))
    group('report')
    mid=len(tape)
    release=codes+outputs+[out]+digits
    cuts.append((mid,release))
    tape.extend(tape[::-1]);group('reverse')
    N=len(boot);v=boot.copy()
    hdr=[[hit(a,b) for b in boot[1:1+3*n]] for a in boot[1:1+3*n]]
    src=['model Bind {',' port '+csv(names),' compare = '+csv(list(map(csv,hdr))),'}','nilp = other(p1,p1)']
    truth=[];changed=0;peak=0;used=set(boot);stages=[];entry=None
    by={}
    for k,l in cuts:by.setdefault(k,[]).append(l)
    by[len(tape)]=[list(range(N))]
    for k,(d,a,g) in enumerate(tape,1):
        before=v[d]
        if not g or hit(v[d],v[a]):v[d]^=v[a]
        changed+=before!=v[d];used.add(v[d]);peak=max(peak,len(set(v)))
        name='w'+str(k)
        src.append(name+' = '+('turn' if g else 'other')+'('+reg[a]+','+reg[d]+')')
        reg[d]=name
        for l in by.get(k,[]):
            targets.extend(reg[i] for i in l)
            truth.extend(v[i] for i in l)
            if k!=len(tape):stages.append([v[i] for i in l])
        if k==mid:
            entry=[v[j] for j in release]
            flags_at_cut=[reg[j] for j in codes]
            assert all(v[r]==boot[r] for r in roots+clones)
    assert v==boot
    flags=entry[:2];answers=entry[2:3+len(xs)]
    assert set(flags)<=set([0,u])
    ok=fault in ('Honest','Relocated','Replay','Drift','Splice')
    assert flags==[u*int(ok and j==t) for j in (0,1)],(fault,flags,answers)
    if ok:
        assert answers[:-1]==list(word(n,t,range(n)))
        assert (answers[-2]==answers[-1])==(fault!='Splice'),(fault,answers)
    # Explicitly judge the live decoder and check all rows separately.
    src+=['case data = '+csv(targets)]
    tests={}
    for i in range(n):
        tests[f'r{i}']=[hit(a,axes[i]) for a in truth]
        src.append(f'read r{i} = compare(p{i+1},data)')
    src+=['read nils = '+csv([0]*len(truth))]
    tests["verdict"]=[int(bool(v)) for v in flags]
    src+=["case flags = "+csv(flags_at_cut),"read verdict = compare(p1,flags)","read zero = [0,0]",("prove" if ok else "refute")+" force(zero,0,other(verdict,"+csv([1-t,t])+"),0)"]
    raw=('\n'.join(src)+'\n').encode()
    assert run(os.environ['B'],raw,tests)==1
    binary=b''.join(struct.pack('<HHB',*a) for a in tape)
    key=str(n)+'EU'[t]+fault
    if keep:
        for file,b in [(key+'.obl.xz',raw),(key+'.bin.xz',binary)]:
            path=Path(file)
            if path.exists():assert lzma.decompress(path.read_bytes())==b
            else:path.write_bytes(lzma.compress(b))
    return key,dict(n=n,frames=t,boot=boot[:3*n+1],calls=len(tape),mid=mid,slots=N,
       turns=sum(k for d,a,k in tape),directions=len({(a,b) for a,b,k in tape}),
       changed=changed,peak=peak,used=len(used),checks=len(truth)*n,
       stages=stages,groups=groups,entries=entry,verdict=flags,outputs=answers,
       anchors=roots,slotsAtRelease=release,body=moves,
       binary=digest(binary),source=digest(raw),bytes=len(raw))
if __name__=='__main__':
    report={}
    for n in [6,8]:
        for t in (0,1):
            for f in (['Honest','Copy','Swap','Alias','Skip','EarlyUndo','Replay','Drift','Relocated','Splice'] if n==6 else ['Honest','Copy']):
                k,r=make(n,t,f,(n==6 and (f=='Honest' or (t and f in ['Copy','Splice','Relocated']))) or (n==8 and t and f=='Honest'))
                report[k]=r
                print(k,r['calls'],r['turns'],r['slots'],r['outputs'],r['verdict'],flush=True)
    Path('write.json').write_text(json.dumps(report,separators=(',',':'))+'\n')
