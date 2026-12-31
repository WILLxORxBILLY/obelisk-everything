"""Blueprint 20. Nonlinear tag release, integer chart and full inverse in unchanged native jobs."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import json,re,subprocess as sp,sys,tempfile
ROOT=Path(__file__).resolve().parent
def arr(xs):return '['+','.join(map(str,xs))+']'
def sha(raw):return sha256(raw).hexdigest()
def encode(x):
    a,b,c,d=[(x&m).bit_count()%2 for m in [3,4,8,48]]
    C=a^c^(c&(a^b^d))
    B=a^c^d^(b&C)
    return [C,B,b,c,x&1,x>>4&1]
def row(x):
    p=[1<<k for k in range(10)]+[x]
    m=[36,20,11,4,2,1,128,64,512,256]
    def dot(a,b):return sum((m[k]&b).bit_count() for k in range(10) if a>>k&1)%2
    names=['p'+str(k) for k in range(10)]+['ingress']
    head='model Tag {\n port '+arr(names)+'\n compare = '+arr(arr(dot(a,b) for b in p)for a in p)+'\n}\n'
    ops=[]
    def add(f,a,b):
        name='v'+str(len(ops))
        ops.append(f'{name} = {f}({a},{b})')
        return name
    def xor(a,b):return add('other',a,b)
    def mult(a,b):return add('change',a,b)
    def bit(i,z):return add('compare','[p'+str(i)+']','['+z+']')
    values={1<<k:n for k,n in enumerate(names[:-1])}
    for a,b in [(8,512),(4,512),(128,516),(520,644),(2,520),(522,16),(1,520),(521,32),(64,644),(256,516),(772,64),(836,32),(868,16)]:
        values[a^b]=xor(values[a],values[b])
    actors=[values[t] for t in [140,538,553,708,884]]
    z='ingress'
    for p in actors:z=add('turn',p,z)
    a,b,c,d,z0,z4=[bit(i,z) for i in [7,6,9,8,0,4]]
    u=xor(a,c)
    C=xor(u,mult(c,xor(xor(a,b),d)))
    B=xor(xor(u,d),mult(b,C))
    record=[C,B,b,c,z0,z4]
    for p in actors[::-1]:z=add('turn',p,z)
    delta=xor('ingress',z)
    diffs=[bit(i,delta)for i in range(10)]
    ok=add('covers',arr([0]*11),arr(diffs+[0]))
    # Decode solely from record, independently of the restored input.
    W=xor(B,mult(b,C))
    U=xor(C,mult(c,xor(xor(W,c),b)))
    A=xor(U,c)
    D=xor(W,U)
    output=[z0,xor(z0,A),b,c,z4,xor(z4,D)]
    body=('\n'.join(ops)+'\nread packet = '+arr([ok]+record+output)+'\n').encode()
    return head.encode()+body,body
def main(exe,build):
    if not __debug__:raise RuntimeError('assertions required')
    receipts=[]
    with tempfile.TemporaryDirectory() as td:
        path=Path(td)/'tag.obl'
        body=row(0)[1]
        for x in range(64):
            src,same=row(x)
            assert body==same
            expected=[1]+encode(x)+[(x>>k)&1 for k in range(6)]
            zero=arr([0]*len(expected))
            tail=f' force({zero},0,other(packet,{arr(expected)}),0)\n'.encode()
            hashes=[]
            for verdict,code in [(b'prove',0),(b'refute',2)]:
                raw=src+verdict+tail
                if x==21 and not code:
                    if build:(ROOT/'Tag.obl').write_bytes(raw)
                    assert (ROOT/'Tag.obl').read_bytes()==raw
                path.write_bytes(raw)
                r=sp.run([exe,'run',path],capture_output=True)
                assert r.returncode==code,(x,r.returncode,r.stderr[:250],r.stdout[:250])
                info=json.loads(r.stdout)['payload']
                assert info['input']['source_sha256']==sha(raw)
                assert info['result']['all_satisfied']==(not code)
                assert info['result']['values']['packet']==expected
                hashes.append(sha(raw))
            receipts.append([x,*hashes])
    out='\n'.join(','.join(map(str,item))for item in receipts)+'\n'
    if build:(ROOT/'jobs.csv').write_text(out)
    assert (ROOT/'jobs.csv').read_text()==out
    print('Tag release, extraction, reconstruction and full inverse on 64 inputs, 64 individual inversions')
    print('Body digest',sha(body),'native assignments',len(body.splitlines()),dict(sorted(Counter(re.findall(r'(\w+)\(',body.decode())).items())))
if __name__=='__main__':main(sys.argv[1],'--build'in sys.argv)
