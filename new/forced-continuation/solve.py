"""Exact first-return test at the saved stopping point. Run via replay.sh."""
from probe import *
from first import space,represent
import subprocess,time,collections,struct,hashlib,resource
start=time.perf_counter()
log={}
def lap(tag):
    global start
    now=time.perf_counter();log[tag]=now-start;start=now
    print(tag,round(log[tag],6),flush=True)
def sha(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def xor(seq):
    row=list(seq)
    if not row:return 'zero'
    while len(row)>1:
        row=['other('+row[i]+','+row[i+1]+')' if i+1<len(row) else row[i] for i in range(0,len(row),2)]
    return row[0]
def selected(names,bits):return xor(v for i,v in enumerate(names) if bits>>i&1)
def dual(V,T,C):
    basis=Span(V)
    ids=[j for j,t in enumerate(T) if basis.add(t)]
    assert len(ids)==45 and len(Span(list(C.basis.values())+T))==len(C)+len(ids)
    trades={}
    for i in ids:
        s=Span(list(C.basis.values())+[T[j] for j in ids if j!=i])
        w=s.witness(T[i])
        assert all((w&t).bit_count()%2==(i==j) for j,t in enumerate(T) if j in ids)
        trades[i]=w
    dump('dual.json',{i:hex(w) for i,w in trades.items()})
    return trades

def decode(header,trades,reps):
    # In the native engine, evaluate each parity on the viable quartic representatives.
    # A unit dual test gives the corresponding coefficient of the required return.
    R=list(reps.values());names=['b'+str(i) for i in range(231)]
    src=[header,'read cls = '+str(list(range(len(R))))]
    src+=['read '+n+' = '+str([x>>i&1 for x in R]) for i,n in enumerate(names)]
    for j,w in trades.items():
        src+=['read bit'+str(j)+' = '+selected(names,w)]
        src+=[f'f{j}x{k} = force(cls,{k},bit{j})' for k in range(len(R))]
    src+=['prove covers(cls,['+','.join('bit'+str(i) for i in trades)+'])']
    res=native('Decode','\n'.join(src)+'\n')['values']
    out={}
    for k,sig in enumerate(reps):
        coeff=0
        for j in trades:
            z=res[f'f{j}x{k}']
            assert z['status']=='forced'
            coeff|=int(z['value'])<<j
        out[sig]=coeff
    return out

def run(args):
    r=subprocess.run([str(z) for z in args],capture_output=True,text=True)
    if r.returncode:raise RuntimeError(r.stderr)
    print(r.stdout.strip(),flush=True)
    return r.stdout.strip()

def program(header,V,T,examples,which):
    src=[header]
    cols=['one']+[f'r{i}' for i in range(10)]+['p']
    for name,v in list(zip(cols,V))[:-1]+[('ans',T[which])]:
        src.append('read '+name+' = '+str([v>>i&1 for i in range(231)]))
    src+=['read zero = other(one,one)','read p = change(other(r1,r8),r9)']
    rows=[]
    for idx,row in enumerate(examples):
        j,a,b,d,e,t,u,w=row
        c=u&4095;m=(u>>12)&4095
        alpha=u>>25;gamma=(u>>24)&1
        if w and not t:m^=c;alpha^=1
        d^=e if w else 0
        g=combine(V,2*a)&combine(V,2*b)
        y=(g^combine(V,c))&combine(V,2*d)
        z=(y^combine(V,m)^(alpha*g))&combine(V,e*2+t)
        v=represent(space(V)[0],T[j]^z^(gamma*g))
        assert j==which
        g0,h0,z0=[s+str(idx) for s in ('g','h','z')]
        src.append(f'read {g0} = change({selected(cols,2*a)},{selected(cols,2*b)})')
        src.append(f'read {h0} = change(other({g0},{selected(cols,c)}),{selected(cols,2*d)})')
        lhs=selected(cols+[g0,h0],m+(alpha<<12)+(1<<13))
        src.append(f'read {z0} = change({lhs},{selected(cols,2*e+t)})')
        ans=selected(cols+[g0,z0],v+(gamma<<12)+(1<<13))
        src.append(f'prove force(zero,0,other({ans},ans),0)')
        rows.append([a,b,c,d,m,alpha,2*e+t,gamma,v])
    native('Returns','\n'.join(src)+'\n')
    return rows

def witnesses(path,V,T,header,j):
    W=Span(V+T);r=len(W)
    chosen=[];gates=[]
    with path.open() as f:
        for l in f:
            row=list(map(int,l.split()))
            _,a,b,d,e,t,u,w=row
            g=combine(V,2*a)&combine(V,2*b)
            if not W.residual(g):continue
            h=(g^combine(V,u&4095))&combine(V,2*(d^(e if w else 0)))
            if len(Span(list(W.basis.values())+[g,h]))!=len(W)+2:continue
            W.add(g);W.add(h);chosen.append(row);gates.extend([g,h])
            if len(chosen)==2:break
    assert len(W)==r+4
    return program(header,V,T,chosen,j)

def main(tmp):
    keys,V,T,header=bank()
    assert V[-1]==(V[2]^V[9])&V[10]
    C=prepare(V,T)
    trades=dual(V,T,C)
    ranks=[]
    for d in range(1,5):
        S=mons(V,d)
        ranks.append([d,len(Span(S)),len(Span(S+T))])
    lap('inputs_and_duals')
    f=tmp/'cases.bin'
    summary=run([tmp/'planes',OUT/'space.bin',f])
    lap('quartic')
    q=[combine(V[1:],i) for i in range(2048)]
    groups=collections.defaultdict(list);reps={}
    for a,b,c,d in struct.iter_unpack('<4H',f.read_bytes()):
        v=q[a]&q[b]&q[c]&q[d];r=project(C,v)
        assert r
        groups[r].append([a,b,c,d]);reps.setdefault(r,v)
    masks=decode(header,trades,reps)
    lap('classify_and_native_decode')
    p2=mons(V,2)
    cnt={};survive=[]
    for r,group in groups.items():
        mask=masks[r];ans=combine(T,mask)
        assert project(C,ans)==r
        # This specialization requires singleton representatives in the recovered basis.
        assert mask.bit_count()==1
        j=mask.bit_length()-1
        k=0
        for U in group:
            w=[q[i] for i in U]
            B=Span(p2+[a&b&x for a,b in itertools.combinations(w,2) for x in V[1:]])
            if not B.residual(ans^functools.reduce(operator.and_,w)):
                k+=1;survive.append(U+[j])
        cnt[j]=[len(group),k]
    # Report the force of the surviving classes, allowing collision on the original set.
    labels=sorted(cnt);keep=[int(cnt[j][1]>0) for j in labels]
    src=header+'read live = '+str(keep)+'\nread cls = '+str(labels)+'\nread zero = other(live,live)\n'
    src+='refute covers(zero,cls)\nprove covers(live,cls)\n'
    decision=native('Select',src)['judgments'][1]['evidence']['decoder']
    j=dict(decision)[1]
    assert all(row[4]==j for row in survive)
    (OUT/'surviving.txt').write_text(''.join(' '.join(map(str,row))+'\n' for row in survive))
    lap('cubic_and_native_selection')
    prefixes=tmp/'prefixes.txt'
    lifts=run([tmp/'lifts',OUT/'v.bin',OUT/'surviving.txt',prefixes])
    assert ' balanced 0 ' in lifts and f'planes {len(survive)} ' in lifts
    lap('all_lifts')
    examples=witnesses(prefixes,V,T,header,j)
    lap('two_examples_native')
    bad=tmp/'fourth.txt'
    fourth=run([tmp/'fourth',OUT/'v.bin',prefixes,bad])
    assert bad.stat().st_size==0 and 'rank0 ' in fourth
    lap('fourth')
    # Remove the paid p as well. Every shorter program without p still
    # passes the larger-bank filters, with its leading plane inside the raw ten.
    bare=[r for r in survive if max(r[:4])<1024]
    (tmp/'bare.txt').write_text(''.join(' '.join(map(str,row))+'\n' for row in bare))
    (tmp/'bare.bin').write_bytes(b''.join(x.to_bytes(32,'little') for x in V[:-1]+[0]+T))
    small=run([tmp/'lifts',tmp/'bare.bin',tmp/'bare.txt',tmp/'outbare'])
    assert ' balanced 0 ' in small and ' solved 0 ' in small
    lap('bare')
    dump('report.json',dict(bare=small,ranks=ranks,planes=summary,classes=cnt,selected=j,lifts=lifts,
        examples=examples,fourth=fourth,hashes={p.name:sha(p) for p in [f,prefixes,bad]}))
    lap('hash')
    dump('times.json',log)
if __name__=='__main__':main(Path(sys.argv[1]))
