"""Stream native turns. The host carries the exact rails across whole-word cuts."""
import sys, subprocess, tempfile, os
from lower import *
HEADER="""model Rails {
 port [p1,p3,p5,p8]
 compare = [[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]
}
p2 = turn(p3,p1)
"""
def source(w,reg,check=True,spell=letters):
    names=['p'+str(x) for x in reg]
    out=[HEADER];i=0;touched=set()
    for op in w:
        t=target(op[0]);touched.add(t)
        q=names[t]
        for k in spell(op):
            a=names[op[1]] if k=='x' else names[op[2]] if k=='y' else 'p'+k
            i+=1
            out.append(f'z{i} = turn({a},{q})\n')
            q=f'z{i}'
        names[t]=q
    ix=sorted(touched) if check else range(len(reg))
    out.append('case live = ['+','.join(names[j] for j in ix)+']\n')
    for j in '1358':out.append(f'read r{j} = compare(p{j},live)\n')
    return ''.join(out).encode(),ix,i
def initial(mode,q,a,u):
    n=build(mode)[0]
    assert 0<=q<2**56 and 0<=a<64 and 0<=u<2
    if mode=='edge':assert u==int(a==0)
    r=q+(a<<56)+((u if mode!='edge' else 0)<<62)
    return bytearray(1+(r>>j&1) for j in range(n))
def chunks(mode,q,a,u,size=7500,limit=None):
    R=initial(mode,q,a,u)
    rows=[];w=schedule(mode)
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)/'F18.obl'
        for start in range(0,len(w),size):
            src,ix,n=source(w[start:start+size],R)
            p.write_bytes(src)
            response=json.loads(subprocess.check_output([os.environ['B'],'run',str(p)]))
            data=response['payload']
            hs=hashlib.sha256(src).hexdigest()
            assert data['input']['source_sha256']==hs
            r=data['result']['values']
            bits=r['r1'];assert len(bits)==len(ix)
            assert all(r['r3']) and r['r5']==bits and not any(r['r8'])
            for t,z in zip(ix,bits,strict=True):R[t]=1+z
            rows.append([start,n,len(ix),hs,hashlib.sha256(R).hexdigest()])
            if len(rows)%10==1:print('native block',len(rows),start,n,flush=True)
            if limit and len(rows)>=limit:return
    assert sum(row[1] for row in rows)==count(w)['turns']
    ans=sum((x-1)<<j for j,x in enumerate(R) if x!=1)
    return dict(mode=mode,input=[q,a,u],output=str(ans),blocks=rows)
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='emit':
        _,_,mode,q,a,u=sys.argv
        sys.stdout.buffer.write(source(schedule(mode),initial(mode,int(q),int(a),int(u)),False)[0])
    elif len(sys.argv)>1 and sys.argv[1]=='chunks':
        _,_,mode,q,a,u=sys.argv
        print(json.dumps(chunks(mode,int(q),int(a),int(u))))
    elif len(sys.argv)>1 and sys.argv[1]=='bench':
        chunks('edge',69353063684157,0,1,int(sys.argv[2]),1)
    else:
        out=chunks('edge',69353063684157,0,1)
        n=int(out['output'])
        print('native pop',n%(1<<56),(n>>56)&63,n>>62,flush=True)
        assert n==1+(4<<56)+(1<<62)
        (HERE/'native.json').write_text(json.dumps(out,indent=2)+'\n')
