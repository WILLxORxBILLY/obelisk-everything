"""Lower raw named mass registers, issue the walk, test all native cuts and inverse."""
from pair import *
from native import Source,csv,run as interpreter
import lzma,os,concurrent.futures
SAMPLES={
  'I':(I,1,1,'live'),'II':(II,1,1,'live'),'Reply':(II,1,0,'live'),
  'Base':(BASE,0,1,'live'),'Odd':(perturb(4,5),0,1,'live'),
  'Late':(perturb(1,5),0,1,'live'),'Negative':(perturb(1,2,-1),0,1,'live'),
  **{x.title():(II,1,1,x) for x in ['omit','substitute','bypass','duplicate','shadow']}}
def load():
    # Initial register layout reserves positions 420..440 for the mass words.
    # They are all zero before control passes to the primary walk.
    z=Circuit(441)
    for i,p in enumerate(T):
        for j in range(5):
            m=z.mark()
            s=z.probe(420+i,j)
            n=len(z.cmd)
            z.op(p+j,s)
            z.clear(m,n)
        for j in range(5):
            m=z.mark()
            s=z.to_axis(p+j,j)
            n=len(z.cmd)
            z.op(420+i,s)
            z.clear(m,n)
    z.cmd.extend(reversed(z.cmd[:29]))
    return z.cmd

def model(x,ref,b):
    names=[f'axis{i}' for i in range(8)]+['left','middle','third','reference']+[f'mass{i}{j}' for i,j in CELLS]
    profiles=[1<<k for k in range(8)]+[1,1+2*b,3,ref]+x
    matrix=[[hit(a,b) for a in profiles] for b in profiles]
    src=['model Six {',' port '+csv(names),' compare = '+json.dumps(matrix,separators=(',',':')),'}','nilp = other(axis0,axis0)']
    reg=['nilp']+names[:12]+['nilp']*407+names[12:]
    boot=[0]+profiles[:12]+[0]*407+x
    assert len(boot)==len(reg)==441
    return src,reg,boot
def flat(rows,widths):return sum((bits(x,w) for x,w in zip(rows,widths,strict=True)),[])
def fixture(name):
    x,ref,b,mode=SAMPLES[name]
    frames,v=run(x)
    U=expected_prefix(x,II if ref else BASE)
    ok=int(mode in ['live','shadow'])
    private=[0,0,b,1]
    ids=[];count=[];ans=[]
    for h,(_,k) in enumerate(SCHEDULE):
        f=mode if h==1 else 'live'
        idx=1 if f=='substitute' else k
        count.append(dict(omit=0,bypass=0,duplicate=2).get(f,1))
        ids.append(16*idx+1 if count[-1]==1 else 0)
        ans.append(private[idx] if count[-1]==1 else 0)
    # On II, the fault window and its substitute both read exactly zero.
    if mode!='live':assert v[0]==v[1]==0
    nxt=ok*(1+(b^int(U[4]!=0)))
    packet=flat(v,WIDTH)+flat(ids,[10]*10)+flat(count,[2]*10)+ans
    fields=packet+flat([ok*q for q in U],[6]*10)+[ok]+bits(nxt,2)+bits(1+16*nxt if nxt else 0,10)+[private[nxt]]
    assert len(fields)==302
    return frames,v,fields,nxt

def build(name,cls=Walk,cases=SAMPLES,oracle=fixture,actor=lambda h,mode:17):
    x,ref,b,mode=cases[name]
    p=cls().build(mode)
    f,values,fields,nxt=oracle(name)
    s=Source(p,*model(x,ref,b))
    port=load()
    L=len(port)
    cuts={};taps={}
    c={k:n+L for k,n,_,_ in p.groups}
    by=list(enumerate(flat(x,[5]*21),13))
    cuts[L]=by+[(i,0) for i in range(420,456)]
    for t in range(1,5):
        w=5+2*t
        cuts[c['tick'+str(t)]]=list(enumerate(flat(f[t-1],[w]*21),p.states[t-1][0]))
        h=sum(u<=t for u,k in SCHEDULE)
        keep=sum(WIDTH[:h])
        cuts[c['read'+str(t)]]=list(enumerate(fields[:keep]+[0]*(98-keep),118))
    for n,h,k,r,site in p.events:
        active=(mode!='bypass' or h!=1) if h<10 else nxt==k
        v=s.boot[site]
        changed=v^(actor(h,mode) if active else 0)
        taps[n+L]=[(r,changed),(site,changed if site==r else v)]
    for group,lim in [('retain',346),('validate',407),('decode',406),('clear',407),('continue',420)]:
        if group=='validate':pairs=[(406,fields[288])]
        else:pairs=list(enumerate(fields[:lim-118],118))
        pairs.extend(list(enumerate(s.boot[9:13],9)))
        if group in ('clear','continue'):
            pairs.extend([(a,0 if fields[288] else v) for a,v in by])
        if group in ('retain','continue'):pairs.extend([(i,0) for i in range(430,p.high)])
        cuts[c[group]]=pairs
    cuts[c['undo']]=by+[(i,0) for i in range(118,p.high)]
    cuts[c['undo']+L]=list(enumerate(s.boot))
    p.cmd=port+p.cmd+list(reversed(port))
    p.groups=[['load',L,0,0]]+[[k,n+L,t,a] for k,n,t,a in p.groups]
    raw,q=s.render(cuts,taps)
    turn=sum(op[2] for op in p.cmd)
    assert raw.count(b'turn(')==turn and raw.count(b'other(')==len(p.cmd)-turn+2
    body=raw.split(b'nilp = other(axis0,axis0)\n')[1].split(b'case observed = ')[0]
    cost=[len(p.cmd),turn,len(set((a,d) for a,d,k in p.cmd)),p.high]
    return raw,q,digest(body),values,nxt,cost
def issue(job,compile_case=build):
    name,exe,record=job
    raw,q,h,v,nxt,cost=compile_case(name)
    path=ROOT/'native'/(name+'.obl.xz')
    if record:path.write_bytes(lzma.compress(raw,preset=1))
    assert lzma.decompress(path.read_bytes())==raw
    n=interpreter(exe,raw,q)
    return [name,csv(v),nxt,*cost,len(raw),sum(map(len,q.values())),n,digest(raw),h,digest(json.dumps(q,sort_keys=True).encode())]
if __name__=='__main__':
    keys=[k for k in SAMPLES if k in sys.argv[2:]] or list(SAMPLES)
    with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.getenv('JOBS','1'))) as pool:
        for row in pool.map(issue,[(k,sys.argv[1],'--record' in sys.argv) for k in keys]):
            print(*row,flush=True)

