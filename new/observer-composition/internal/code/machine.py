"""Paired installation and live chart service on dense, nonstandard-law fixtures."""
import json,os,sys,subprocess,tempfile,hashlib
from pathlib import Path
from compile import *
# The fixtures are independent literals, with all off-diagonal comparisons positive.
# n,q,c,a,x,new q,new c,initial two XOR flags
fixtures=[
 (4,1,63,2,1,12,31,0),       # Hit, chart changes
 (4,1,63,2,2,12,31,2),       # Miss, chart changes
 (4,1,63,1,14,1,63,1),       # Hit, chart fixed
 (6,3,196607,9,1,10,258559,0), # Enter overflow
 (6,3,196607,9,2,10,258559,1), # Miss, still enter overflow
 (6,10,258559,1,3,52,147455,3), # Leave overflow
 (6,10,258559,7,8,50,127487,2), # Remain in overflow
 (6,10,258559,2,1,10,258559,0)] # Hit while chart fixed
def dense(a,x):
    return ((a.bit_count()&x.bit_count())^(a&x).bit_count())&1
def Q(q,x):
    return ((q&x).bit_count()^(x.bit_count()*(x.bit_count()-1)//2))&1
def receipts(entry,S,w,expected):
    reg=[1+(entry>>i&1) for i in range(S)]
    counts={k:dict(fired=0,silent=0) for k in '35xy8'}
    for z in w:
        t=target(z[0])
        for l in spell(z):
            a=reg[z[1]] if l=='x' else reg[z[2]] if l=='y' else int(l)
            b=sum((a>>i&1)*(reg[t]>>(i^1)&1) for i in range(4))%2
            reg[t]^=b*a
            counts[l]['fired' if b else 'silent']+=1
    assert reg==[1+(expected>>i&1) for i in range(S)]
    return counts
def emission(index,mode):
    n,q,c,a,x,v,k,flags=fixtures[index]
    M=len(pairs(n));d=width(n)
    assert v==q^sum((dense(a,1<<i)&(1-Q(q,a)))<<i for i in range(n))
    assert sum(1-Q(q,b) for b in range(1<<n))==(1<<n-1)+(1<<(n//2-1))
    b=dense(a,x);y=x^(b*a)
    r=Q(q,x)
    assert Q(v,y)==r
    def pins(coordinate,payload,st):
        return coordinate+(a<<d)+(payload<<(d+n))+(st<<(d+2*n))
    if mode=='install':entry=(((1<<M)-1)+(q<<M))<<d;expected=c
    elif mode=='recover':expected=(((1<<M)-1)+(q<<M))<<d;entry=c
    else:entry=pins(c,x,flags);expected=pins(k,y,flags^b^(r<<1))
    S,w,F=program(n,mode)
    body,_,count=source(w,bytearray(1+(entry>>j&1) for j in range(S)),False,spell)
    def case(name,num):
        return f'case {name} = ['+','.join('p'+str(1+(num>>j&1)) for j in range(S))+']\n'
    tail=case('expected',expected)+case('before',entry)
    tail+='read silent = other(r1,r1)\n'
    for z in '1358':tail+=f'prove force(silent,0,other(r{z},compare(p{z},expected)),0)\n'
    tail+='refute force(silent,0,other(r1,compare(p1,before)),0)\n'
    body+=tail.encode()
    return body,dict(mode=mode,n=n,q=q,c=c,actor=a,x=x,q2=v,c2=k,flags=flags,hit=b,role=r,y=y,
                     entry=entry,expected=expected,slots=S,turns=count,issued=receipts(entry,S,w,expected),sha=hashlib.sha256(body).hexdigest())
if __name__=='__main__':
    if len(sys.argv)>1:
        _,i,mode,path=sys.argv
        Path(path).write_bytes(emission(int(i),mode)[0])
    else:
        audit=Path('../../boundary/native.py').resolve()
        records=[]
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp)
            tests=[(i,m) for m in ['install','recover'] for i in (0,5)]+[(i,'serve') for i in range(len(fixtures))]
            controls=[]
            for i,mode in tests:
                body,r=emission(i,mode)
                path=root/(mode.title()+str(r['n'])+'Case'+str(i)+'.obl')
                path.write_bytes(body)
                out=json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']
                assert out['input']['source_sha256']==r['sha']
                v=out['result']['values']
                assert all(v['r3']) and v['r1']==v['r5'] and not any(v['r8'])
                assert len(v['r1'])==r['slots'] and num(v['r1'])==r['expected']
                assert len(out['result']['judgments'])==5 and all(q['satisfied'] for q in out['result']['judgments'])
                records.append(r)
                if i in (0,5) and mode!='recover':controls.append(path.name)
                print('paired native',path.name,r['turns'],r['sha'],flush=True)
            subprocess.run([sys.executable,'-B',str(audit),*controls],cwd=root,check=True)
        Path('native.json').write_text(json.dumps(records,indent=2)+'\n')
