"""Emit the entire schedule, nominal continuations, diagnostic probes and literal reversal."""
from issuer import *
import lzma,tempfile,subprocess as sp,concurrent.futures,os
SAMPLES={
    'Twin0': (11089,1,20,0,1),
    'Twin1': (11089,1,20,0,1+(1<<25)),
    'Occurrence': (11089,1,20,1,1+(1<<25)),
    'OtherHistory': (11090,1,20,0,1+(1<<25)),
    'OtherRoute': (11089,1,4,0,1+(1<<25)),
    'Padding': ((1<<68)-1,1,20,1,1+(1<<25)),
}
def names(r,items):
    return [r[k] for k in items]
def bind(z,cmd,inputs):
    p,a0,b,c,priv=inputs
    reg=['absent']*z.high
    reg[:64]=['p1']+['t'+str(i) for i in range(1,64)]
    emit=[header(priv),'absent = other(p1,p1)\n']
    test=[]
    cnt=0
    def wr(i,v):
        nonlocal cnt
        cnt+=1
        reg[i]='w'+str(cnt)
        emit.append(reg[i]+' = '+v+'\n')
    def probe(tag,terms):
        test.append('case chk'+tag+' = ['+','.join(terms)+']\n')
        for j,u in enumerate(names(reg,[0,E,*range(AX,AR)])):
            test.append(f'read diag{tag}{j} = compare({u},chk{tag})\n')
    def nominal(alias,extra,env):
        def sub(k):
            key=k[0]
            return reg[env[key]] if key in env else key.replace('cb',alias)
        for row in extra:
            # t_i in a line must remain an actual Port.
            emit.append(re.sub(r'\bcb\w+',sub,row)+'\n')
    sections={item[1]:item[0] for item in z.groups}
    end=len(cmd)
    i=0
    while i<end:
        dst=cmd[i][0]
        s=reg[dst]
        for _ in range(16):
            t,a,k=cmd[i]
            if t!=dst:break
            s=('turn' if k else 'other')+'('+reg[a]+','+s+')'
            i+=1
            if i==end or i in z.checkpoints or i in sections:break
        wr(dst,s)
        if i in sections and sections[i]=='calibrate':
            slots=[*range(AR,SOURCE+1),*range(OPEN,OPEN+68)]
            vals=bits(a0,6)+bits(b,6)+[c]+bits(p,68)
            for w,v in zip(slots,vals,strict=True):
                wr(w,'other(absent,'+reg[EF if v else 0]+')')
            reg[OPEN+68:CAP]=['p1']*(WIDTH-68)
            emit.append('wired = other(absent,absent)\n')
        if i in z.static:nominal(*z.static[i])
        if i in z.checkpoints:
            name,taps=z.checkpoints[i]
            probe(name,[reg[i] for i in taps if i!='work']+(reg[CAP:] if 'work' in taps else []))
    return ''.join(emit+test).encode()

def expected(inputs,z):
    p,a,b,c,private=inputs
    f=fixture(*inputs)
    j,r,h,l=map(f.get,('j','reply','receipt','follow'))
    tag=lambda k:k+(64*(private>>(k-1)&1) if k else 0)
    bank=[128]+[tag(i) for i in range(1,64)]
    ready=[64,192,129,2,1,2,4,8,16,32]
    rails=[frame(x) for x in bits(p,68)]+[128]*(WIDTH-68)
    actors=[frame(x) for x in bits(a,6)+bits(b,6)+[c]]
    reserve=[0]*(z.high-CAP)
    active=[tag(i)^(axis(i) if i==j and c==lane else 0) for i in range(1,64) for lane in range(2)]
    ack=[64*int(i==j and c==lane) for lane in range(2) for i in range(1,64)]
    checks={
      'route':[f['x'],f['u'],j],
      'contact':active+ack+[tag(j),64*r,64*c*int(j>0)],
      'handoff':bank+[j,h]+rails+reserve,
      'out':[j,h,r*64,f['successor'],l,64*f['reply2']]+bank[1:]+reserve,
      'restored':bank+ready+actors+[0]*6+rails+reserve}
    reads={}
    for alias,i in [('cb',j),('cc',l)]:
        checks[alias]=[tag(i)^i,i^axis(i),tag(i)]
        reads[alias+'Live']=[int(k==i) for k in range(1,64)]
        for k in range(1,64):
            reads[alias+'At'+str(k)]=[int(m==i and k in (m,m^axis(m))) for m in range(1,64)]
    for name,vs in checks.items():
        for k,probe in enumerate([128,64,1,2,4,8,16,32]):
            reads['diag'+name+str(k)]=[hit(probe,v) for v in vs]
    return reads
def verify(args):
    z,name,exe,record=args
    data=SAMPLES[name]
    raw=bind(z,z.cmd,data)
    dst=ROOT/'native'/(name+'.obl.xz')
    if record:dst.write_bytes(lzma.compress(raw,preset=1))
    else:assert raw==lzma.decompress(dst.read_bytes())
    want=expected(data,z)
    assert set(re.findall(r'^read (\w+) =',raw.decode(),re.M))==set(want)
    assert raw.count(b'turn(')==sum(m[2] for m in z.groups)
    assert raw.count(b'other(')==sum(m[3] for m in z.groups)+83
    if exe!='-':
        with tempfile.TemporaryDirectory() as tmp:
            trial=Path(tmp)/(name+'.obl')
            trial.write_bytes(raw)
            result=sp.run([exe,'run',trial],capture_output=True)
            assert result.returncode==0,(name,result.returncode,result.stderr[:500])
            v=json.loads(result.stdout)['payload']
            assert v['result']['all_satisfied'] and v['input']['source_sha256']==sha(raw)
            for k,w in want.items():
                u=v['result']['values'][k]
                if u!=w:
                    err=[(i,x,y) for i,(x,y) in enumerate(zip(u,w)) if x!=y]
                    raise ValueError((name,k,len(w),len(u),len(err),err[:6]))
    return [name,*data,len(raw),raw.count(b'\n'),sum(map(len,want.values())),sha(raw),
            sha(raw.split(b'}\n',1)[1]),sha(raw.split(b'wired = ',1)[1]),sha(json.dumps(want,sort_keys=True).encode())]
if __name__=='__main__':
    plan=Plan().build()
    jobs=int(os.environ.get('JOBS','1'))
    tests=[n for n in SAMPLES if n in sys.argv] or list(SAMPLES)
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        for row in pool.map(verify,[(plan,n,sys.argv[1],'--record' in sys.argv) for n in tests]):
            print(*row,flush=True)
