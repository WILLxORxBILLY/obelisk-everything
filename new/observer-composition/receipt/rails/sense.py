"""A physical six-turn sensing cell and the finite issued controller. No access to h in drive."""
import json,hashlib,struct,sys,subprocess,os,tempfile
from pathlib import Path
from collections import Counter
here=Path(__file__).resolve().parent
root=here.parent/'law'
sys.path.insert(0,str(root))
from model import *
data=json.loads((root/'results.json').read_text())

def policy(n,mode):
    d=data[str(n)][mode+'ROM'];k=d['counter']
    f=(root/f'{mode}{n}.bin').read_bytes()
    assert hashlib.sha256(f).hexdigest()==d['sha']
    s=(d['bitsPerNode']+7)//8
    assert len(f)==s*d['nodes']
    def field(i,w):return i&((1<<w)-1)
    for off in range(0,len(f),s):
        word=int.from_bytes(f[off:off+s],'little')
        assert word<1<<d['bitsPerNode']
        row=[]
        for j in [n,n,1,1,k,k]:
            row.append(field(word,j));word>>=j
        yield row

def drive(table,sensor):
    pc=2;out=[];code=0;rows=[]
    while pc>1:
        u,v,retain,tag,miss,hit=table[pc-2]
        b=sensor(u,v,retain)
        assert b in (0,1)
        if b and tag:out.append((u,v))
        if retain:code|=b<<len(rows)
        rows.append([u,v,b,retain,tag*b])
        pc=hit if b else miss
    return pc,code,out,rows

def pairing(n,h):
    F=form(n,h)
    def B(x,y):
        return F(x>>4,y>>4)^dot(((x&5)<<1)|((x&10)>>1),y)
    return B
def trial(B,u,v):
    a=(u<<4)|2;r=v<<4
    def turn(x,y):return y^(x*B(x,y))
    w=turn(a,r);z=1
    for c in (w,3,w,3):z=turn(c,z)
    assert z in [1,2] and turn(a,w)==r
    return B(1,z)

def model(n,h,UV):
    B=pairing(n,h)
    # External port installation. All available for each episode, accessed by name.
    names={'p1':1,'p3':3,'p5':5,'p8':8}
    names.update({'d'+str(i):1<<(4+i) for i in range(n)})
    matrix=[[B(x,y) for y in names.values()] for x in names.values()]
    s='model Issue {\n port ['+','.join(names)+']\n compare = '+json.dumps(matrix,separators=(',',':'))+'\n}\n'
    # Law-independent bank construction. These are profiles, never coerced to line endpoints.
    s+='tagtwo = turn(p3,p1)\n'
    for u in range(1,1<<n):
        if u&(u-1):
            s+=f'r{u} = other(r{u&-u},r{u&(u-1)})\n'
        else:
            s+=f'r{u} = d{u.bit_length()-1}\n'
        s+=f'a{u} = other(r{u},tagtwo)\n'
    return s
def script(n,h,UV,retain):
    s=model(n,h,UV);out=[];rest=[];slots=[]
    for i,(u,v) in enumerate(UV):
        w=f'w{i}';z='p1';s+=f'{w} = turn(a{u},r{v})\n'
        for j,c in enumerate([w,'p3',w,'p3']):
            t=f'g{i}v{j}';s+=f'{t} = turn({c},{z})\n';z=t
        out.append(z)
        rest.append(f'turn(a{u},{w})');slots.append('r'+str(v))
    for key,items in [('answer',out),('back',rest),('start',slots)]:
        s+='case '+key+' = ['+','.join(items)+']\n'
    probes=['p1','p3','p5','p8']+['d'+str(i) for i in range(n)]
    s+='read value = compare(p1,answer)\nread z = other(value,value)\n'
    for i,p in enumerate(probes):
        s+=f'read check{i} = compare({p},answer)\n'
        s+=f'prove force(z,0,other(compare({p},back),compare({p},start)),0)\n'
    s+='case store = ['+','.join(z if r else f'turn(p3,{z})' for z,r in zip(out,retain,strict=True))+']\n'
    s+='read installed = compare(p1,store)\n'
    return s
def evaluator(n,h,UV,path,retain):
    src=script(n,h,UV,retain);path.write_text(src)
    r=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']
    assert r['input']['source_sha256']==hashlib.sha256(src.encode()).hexdigest()
    vals=r['result']['values']
    val=vals['value'];assert len(val)==len(UV)
    assert vals['check2']==val and all(vals['check1'])
    assert not any(any(vals['check'+str(j)]) for j in range(3,n+4))
    assert vals["installed"]==[int(b) if r else 1-int(b) for b,r in zip(val,retain,strict=True)]
    return val
def paths(n):
    m=n*(n-2)//2
    return struct.iter_unpack('<HHB%ds'%(6*m),(root/f'paths{n}.bin').read_bytes())
def study(n):
    m=n*(n-2)//2
    direct=list(policy(n,'signed'));tree=list(policy(n,'positive'))
    marked=set();hist=Counter()
    for h,code,k,path in paths(n):
        B=pairing(n,h)
        trial0=lambda u,v,r:trial(B,u,v)
        pc,c,out,rows=drive(tree,trial0)
        assert pc==1 and code==c and len(out)==m and len(rows)==2*m
        assert k==sum(r[3] for r in rows)
        assert path==bytes(q for u,v,b,r,j in rows for q in (u,v,b+2*j))
        hist[12*m+2*m-k]+=1
        pc,c,out,rows=drive(direct,trial0)
        assert pc==1 and c not in marked and len(rows)==len(coords(n))-1 and not out
        marked.add(c)
    # Fault handling for both the transported proof and a missing promised prefix.
    assert drive(tree,lambda u,v,r:0)[0]==0
    traces=[]
    for tag in ['standard','hard']:
        h=data[str(n)]['samples'][tag]['h']
        with tempfile.TemporaryDirectory() as tmp:
            r=Path(tmp)/'Probe.obl'
            def sensor(u,v,keep):return evaluator(n,h,[(u,v)],r,[keep])[0]
            pc,c,out,rows=drive(tree,sensor)
            assert pc==1 and c==data[str(n)]['samples'][tag]['code']
            assert len(out)==m
            if tag=='standard':
                # Simultaneous native controls compare all restored rails, with a refusal.
                q=[(u,v) for u,v,*_ in rows]
                val=evaluator(n,h,q,r,[z[3] for z in rows])
                assert val==[r[2] for r in rows]
                s=r.read_text()+'refute force(z,0,value,0)\nrefute force(z,0,value,1)\n'
                (here/f'Sense{n}.obl').write_text(s)
            traces.append(dict(tag=tag,h=h,code=c,pc=pc,out=out,rows=rows))
    return dict(turns=hist,paidCalls=2*m,feedback=2*m,retained=len(coords(n))-1,
        setupTurns=1,setupOther=2*((1<<n)-1)-n,pairedHooks=2**n-1,pureRecipients=2**n-1,railSlots=2*m,fixedNames=3,
        eventBits=m*(2*n+1),outcomes=traces)
if __name__=='__main__':
    obj={n:study(n) for n in (4,6)}
    (here/'sense.json').write_text(json.dumps(obj,indent=2)+'\n')
    for n,v in obj.items():print(n,v['turns'],'native sequential control',[(r['tag'],r['code']) for r in v['outcomes']])
