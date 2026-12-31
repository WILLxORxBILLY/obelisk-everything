"""Exact peak three on initialized calls. Reuse w65 during the masked writes."""
from lower import *
from native import source
from parallel import execute,columns
from audit import pack,expected,raw,records
import subprocess,os,tempfile,sys
WORDS={'N':'x35x5x','X':'35x85yx5x85yx3','A':'3x5y585x5y385','O':'xyx5x385x5y385','C':T[1],'I':'3'}
def spell(op,_=None):
    w=WORDS[op[-1]]
    return w if op[0]>=0 else w[::-1]
def toggle(op,aux):
    t,*c=op
    if len(c)<2:return [(*op,'C' if c else 'I')]
    assert aux not in [target(t),*c]
    a=(aux,*c,'A')
    return [a,(t,aux,'C'),*inv([a])]
def body(p,first,dest,status,taps):
    w=[];v=[None,None]+p
    for i,(prod,x,y) in enumerate(G):
        t=first+i
        w.append((t,v[y],'N') if x==1 else (t,v[x],v[y],'A' if prod else 'X'))
        v.append(t)
    # Same readout as Report 28. Verify the borrowed gate is independent of the write.
    h={s:v[i] for s,i in O.items()}
    mid=section(p,first,dest,status,taps,lambda a,b:([],h))
    assert w[0]==(first,p[0],'N') and first not in h.values()
    assert all(first not in [target(t),*c] for t,*c in mid)
    z=[] if taps else w[:1]
    return w+inv(z)+[u for op in mid for u in toggle(op,first)]+z+inv(w)
def program(mode):
    n=build(mode)[0]
    if mode=='taps':
        return n,body(list(range(63)),871,list(range(63,871)),None,True)
    k=62 if mode=='edge' else 63
    start=2*k+1
    def oracle(p,q,status):
        if k==63:return body(p,start,q,status,False)
        a=p[56];r=[]
        for j,b in enumerate(p[57:62]):
            r.append((start+j,a,b,'O'));a=start+j
        r.append((a,'I'))
        return r+body(p+[a],start+5,q,status,False)+inv(r)
    a=list(range(k));b=list(range(k+1,start))
    w=oracle(a,b,k)+oracle(b,a,None)+[op for i,j in zip(a,b) for op in ((i,j,'C'),(j,i,'C'))]
    return n,w
def ledger(n,w):
    h=hashlib.sha256();c=Counter();g=Counter();d=0
    for op in w:
        t,*v,s=op;t=target(t)
        assert t not in v and len(v)==len(set(v)) and all(0<=a<n for a in [t,*v])
        c.update(spell(op));g[s]+=1
        h.update(struct.pack('<iHHc',op[0],*v,*([65535]*(2-len(v))),s.encode()))
        d+=move(op[:-1])
    m=sum(c.values())
    return dict(slots=n,blocks=len(w),sha=h.hexdigest(),byWord=dict(g),turns=m,letters=dict(c),
                coordinates=4*n,flatScheduleBits=32*m,adjacentSwaps=2*d,adjacentTurns=m+84*d)
def test():
    x=records()[0]+[pack(q,a,int(a==0)) for q in (0,69353063684157,3448637544685005,M-1) for a in range(64)]
    # Evaluate the peers' definitions in Boolean arithmetic independently of the words.
    r=[raw(v) for v in x]
    data={}
    for mode in ['edge','taps','raw']:
        n,w=program(mode)
        l=62 if mode=='edge' else 63
        pts=[]
        for p,z in zip(x,r,strict=True):
            if mode=='edge' and p>>62!=int((p>>56&63)==0):continue
            p%=1<<l
            pts.append((p,p+(z<<63) if mode=='taps' else expected(p,z,l)))
        I,Y=zip(*pts)
        assert execute(w,columns(I,l),n,len(I),spell=spell)==columns(Y,n)
        data[mode]=dict(**ledger(n,w),tests=len(I))
        print(mode,data[mode],flush=True)
    (HERE/'three.json').write_text(json.dumps(data,indent=2)+'\n')
def second(check=False):
    n,w=program('edge')
    q=3448637544685005
    R=bytearray(1+(q>>j&1) for j in range(n));rows=[]
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'Three.obl'
        for i in range(0,len(w),7500):
            u=w[i:i+7500]
            src,ix,k=source(u,R,True,spell)
            sha=hashlib.sha256(src).hexdigest()
            if not check:
                p.write_bytes(src)
                resp=json.loads(subprocess.check_output([os.environ['B'],'run',str(p)]))['payload']
                assert resp['input']['source_sha256']==sha
                vals=resp['result']['values'];z=vals['r1']
                assert all(vals['r3']) and vals['r5']==z and not any(vals['r8'])
                for j,t in zip(ix,z,strict=True):R[j]=1+t
            else:
                for t,*v,s in u:
                    b=[R[j]-1 for j in v]
                    bit={'N':lambda:1-b[0],'X':lambda:b[0]^b[1],'A':lambda:b[0]&b[1],
                         'O':lambda:b[0]|b[1],'I':lambda:1,'C':lambda:b[0]}[s]()
                    if s in 'NXAO':assert R[target(t)]==1+(bit if t<0 else 0)
                    if bit:R[target(t)]=3-R[target(t)]
            rows.append([i,k,len(ix),sha,hashlib.sha256(R).hexdigest()])
            if i%75000==0:print('Three',i,k,flush=True)
    y=sum((t-1)<<j for j,t in enumerate(R) if t!=1)
    assert y==3379284481000849+(1<<56)+(1<<62)
    obj=dict(address=str(q),result=str(y),turns=sum(t[1] for t in rows),reads=sum(t[2] for t in rows),files=rows)
    path=HERE/'second.json'
    if check:assert obj==json.loads(path.read_text())
    else:path.write_text(json.dumps(obj,indent=2)+'\n')
    print('Peak three. Opposite pop returned 1, predecessor 3379284481000849. All scratch clean.',obj['turns'],obj['reads'])
if __name__=='__main__':
    if len(sys.argv)==1:test()
    else:
        assert sys.argv[1] in ['native','check']
        second(sys.argv[1]=='check')
