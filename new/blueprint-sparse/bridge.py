"""Insert a closed, reversible capture client at the exact Blueprint 13 handoff.
The original name bank, packet bindings and programs remain byte-identical.
"""
from native import *
import re
OLD=ROOT.parent/'blueprint-reference'
PERM=[0,4,1,5,2,6,3,7]
def transport(x):return sum(1<<PERM[i] for i in range(8) if x>>i&1)
def make():
    z=Circuit(98)
    const=z.cmd;z.cmd=[];z.groups=[];z.cursor=0
    # B13 p1 is f, the final y axis. The first seven tags sum to e.
    for k in range(1,8):z.op(4,8+k)
    for j,k in enumerate(PERM[:6]):
        m=z.mark()
        r=8+(1<<j)
        high=z.add(z.turn(8,r),r)
        private=z.turn(z.add(4,8),high)
        stop=len(z.cmd)
        z.op(1+k,r);z.op(1+k,private)
        z.clear(m,stop)
    z.cmd.extend(const)
    # Fixed positive actor 0x44. Transport actual handle to low six bits.
    z.op(A,3);z.op(A,7)
    for j,k in enumerate(PERM[:6]):
        m=z.mark();v=z.to_axis(z.probe(97,k),j)
        stop=len(z.cmd)
        z.op(H,v)
        z.clear(m,stop)
    z.group('calibrate')
    z.capture(A,H,R)
    z.group('capture')
    z.respond(3)
    z.group('respond')
    z.capture(A,NEXT,S)
    z.group('follow')
    return z.final()
def linked(bit):
    original=lzma.decompress((OLD/'native'/f'Twin{bit}.obl.xz').read_bytes())
    expected=(OLD/'evidence/native.log').read_text().splitlines()[bit].split()[9]
    assert digest(original)==expected
    # Locate the published register symbols, never evaluate a case or read an answer.
    ports=original.split(b'case chkhandoff = [')[1].split(b']')[0].decode().split(',')
    assert ports[0]=='p1' and ports[64:66]==['w18298','w18297']
    prefix=original.split(b'\nw36473 = ',1)[0]+b'\n'
    suffix=original[len(prefix):]
    assert suffix.startswith(b'w36473 = ') and prefix.count(b'turn(')==415906 and prefix.count(b'other(')==8631
    wires={8:ports[0],97:ports[64],**{8+i:ports[i] for i in range(1,64)}}
    reg=[f'bus{i}' if i in wires else 'absent' for i in range(98)]
    sites=[transport(i)+(8 if i==1 or (i==26 and bit) else 0) for i in range(1,64)]
    initial=[0]*8+[128]+sites+[0]*25+[transport(26)]
    z=make();src=Source(z,[],reg,initial)
    taps={}
    for h,(n,i,t,r) in enumerate(z.trace):
        x=26 if h<63 else 26+bit
        taps[n]=[(r,sites[i-1]^(68 if x==i else 0))]
    cal,cap,res,fol,end=[g[1] for g in z.groups]
    vals=bits(count_code(26,68),10)+[26,bit,26+bit]+bits(count_code(26+bit,68),10)
    qs={cal:[(k+1,1<<k) for k in range(8)]+[(A,68),(H,26)],end:list(enumerate(src.boot))}
    for step,n in [(cap,10),(res,13),(fol,23)]:
        qs[step]=list(enumerate(sites,9))+list(enumerate(vals[:n]+[0]*(23-n),74))+[(i,0) for i in range(z.startwork,z.high)]
    insert,q=src.render(qs,taps)
    body=insert.decode().replace('nilp','absent')
    for k in range(8):body=body.replace(f'axis{k}',src.targets[k])
    body=re.sub(r'\bw(\d+)\b',r'sp\1',body)
    body=re.sub(r'\bbus(\d+)\b',lambda m:wires[int(m[1])],body)
    assert ports[65] not in body and 'p1' in body and ports[64] in body
    block,checks=body.split('case observed = ')
    raw=prefix+block.encode()+suffix+b'case observed = '+checks.encode()
    assert raw[:len(prefix)]+raw[len(prefix)+len(block):len(prefix)+len(block)+len(suffix)]==original
    assert raw.count(b'turn(')==835068+z.ledger()['turns']
    assert raw.count(b'other(')==27801+z.ledger()['adds']+1
    return raw,q,z,digest(block.encode())
def job(key):
    raw,q,z,h=linked(key)
    path=ROOT/'native'/f'Bridge{key}.obl.xz'
    if '--record' in sys.argv:path.write_bytes(lzma.compress(raw,preset=1))
    assert raw==lzma.decompress(path.read_bytes())
    # Reproduce all original readings independently of the new client.
    expected = sp.check_output([sys.executable,'-B','-c',
        "from native import *;print(json.dumps(expected(SAMPLES['Twin"+str(key)+"'],Plan().build())))"],cwd=OLD)
    before=json.loads(expected)
    assert not (q.keys() & before.keys()) and sum(map(len,before.values()))==196720
    q.update(before)
    count=run(sys.argv[1],raw,q)
    print(key,count_code(26,68),count_code(26+key,68),len(raw),sum(map(len,q.values())),count,
          z.high,z.ledger()['directed'],digest(raw),h,json.dumps(z.groups,separators=(',',':')),flush=True)
if __name__=='__main__':
    for i in (0,1):job(i)

