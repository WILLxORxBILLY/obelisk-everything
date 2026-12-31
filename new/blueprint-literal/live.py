"""Direct physical execution via the archived parser. No Boolean evaluation here."""
import tempfile,subprocess as sp
from machine import *
HEADER="""model Rails {
 port [p1,p3,p5,p8]
 compare = [[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]
}
p2 = turn(p3,p1)
"""
def sha(b):return hashlib.sha256(b).hexdigest()
def source(w,reg,all_slots=False,bindings=None):
    labels=['p'+str(a) for a in reg]
    if bindings:
        for i,name in bindings.items():labels[i]=name
    out=[HEADER];touched=set();turns=0
    for i,op in enumerate(w):
        t=slot(op[0]);touched.add(t)
        q=labels[t]
        for k in word(op):
            actor=labels[op[1]] if k=='x' else labels[op[2]] if k=='y' else 'p'+k
            q=f'turn({actor},{q})';turns+=1
        labels[t]=f'z{i}';out.append(f'z{i} = {q}\n')
    ix=sorted(touched) if not all_slots else list(range(len(labels)))
    out.append('case live = ['+','.join(labels[i] for i in ix)+']\n')
    for c in '1358':out.append(f'read r{c} = compare(p{c},live)\n')
    return ''.join(out).encode(),ix,turns
def invoke(engine,file,src,ix,reg):
    file.write_bytes(src)
    payload=json.loads(sp.check_output([engine,'run',file]))['payload']
    assert payload['input']['source_sha256']==sha(src)
    v=payload['result']['values'];b=v['r1']
    assert len(b)==len(ix) and all(v['r3']) and v['r5']==b and not any(v['r8'])
    for i,x in zip(ix,b,strict=True):reg[i]=1+x
def prepare(s,op,values,end):
    k=bits(s)
    widths=dict(Join=[k,k],Split=[k],Load=[6,6],Open=[k])[op]
    assert len(widths)==len(values)
    reg=bytearray([1])*end
    pos=2*k if op=='Split' else 0
    for v,n in zip(values,widths,strict=True):
        assert type(v)==int and 0<=v<1<<n
        for j in range(n):reg[pos+j]=1+(v>>j&1)
        pos+=n
    return reg
def run(s,op,vs,engine,path,size=5000,block=0,limit=0):
    end,w=program(s,op,block)
    reg=prepare(s,op,vs,end);entries=[];k=bits(s);io=sum(shape(s,op))+1
    before=sha(reg)
    for i in range(0,len(w),size):
        src,ix,t=source(w[i:i+size],reg)
        invoke(engine,path,src,ix,reg)
        entries.append([i,t,len(ix),len(src),sha(src),sha(reg)])
        if len(entries)%20==1:print(s,op,len(entries),i,t,flush=True)
        if limit and limit==len(entries):return
    assert all(z==1 for z in reg[io:])
    def field(i,n):return sum((reg[i+j]-1)<<j for j in range(n))
    widths=[k,k,k,1] if op in ['Join','Split'] else [*shape(s,op),1]
    result=[field(sum(widths[:i]),n) for i,n in enumerate(widths)]
    print('complete',s,op,result,flush=True)
    return dict(scheme=s,op=op,inputs=vs,outputs=result,block=block,size=size,slots=end,initial=before,
                program=sha(pack(w)),turns=sum(a[1] for a in entries),chunks=entries)
if __name__=='__main__':
    engine,fn,*jobs=sys.argv[1:];results=[]
    with tempfile.TemporaryDirectory() as folder:
        for spec in jobs:
            s,op,*args=spec.split(',')
            if op=='emit':
                name,*vs=args;end,w=program(s,name)
                sys.stdout.buffer.write(source(w,prepare(s,name,list(map(int,vs)),end),True)[0])
                continue
            args=[int(a) for a in args]
            limit,size=(1,-args.pop()) if args[-1]<0 else (0,5000)
            results.append(run(s,op,args,engine,Path(folder)/'Body.obl',size,limit=limit))
            Path(fn).write_text(json.dumps(results,indent=1)+'\n')
