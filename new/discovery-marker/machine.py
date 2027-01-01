"""Compile closed controller loops. Emit executable C and independent reference vectors."""
from route import *
from discover import digest
import struct
def netcode(name,g,wide):
    k=g['k']
    s=[f'static inline uint64_t {name}(uint32_t x, unsigned a, unsigned *q) {{',
       'unsigned v0=0,v1=1;']
    for i in range(k):
        v=f'a>>{i-k+3}' if i>=k-3 else (f'q[{i}]' if wide else f'x>>{i}')
        s.append(f'unsigned v{i+2}=({v})&1;')
    for i,(op,j,h) in enumerate(g['nodes']):
        s.append(f"unsigned v{i+2+k}=v{j}{'^' if op=='other' else '&'}v{h};")
    for i,v in enumerate(g['roots'][64:]):s.append(f'q[{i}]=v{v};')
    s.append('return '+'|'.join(f'((uint64_t)v{v}<<{i})' for i,v in enumerate(g['roots'][:64]))+';}')
    return '\n'.join(s)
def machine():
    c=Core();_,T,info=finite_source(c);c.close()
    R,K,acc,m=meta()
    # The root is the unique row with no pop. Other ranks use the ten raw readings.
    ids=sorted(range(len(R)),key=lambda i:(T[K[i]]>>37&1,K[i]))
    assert ids[0]==0 and len(ids)==231
    ix={i:z for z,i in enumerate(ids)}
    nxt=[];desc=[];words=[];flat=[0]*8192;entry=[255]*1024
    for i in ids:
        r=R[i];k=K[i]
        entry[k]=ix[i]
        desc.append(T[k]|(k<<48)|(((1<<r['last']) if i else 0)<<58))
        for a in range(8):
            j=r['next'][a] if a<5 else r['parent'] if a==5 else -1
            hit=j>=0;back=hit and a==5
            if not hit:j=i
            b=(1<<(r['last'] if back else a)) if hit else 0
            y=T[k]|(int(hit)<<47)|(K[j]<<48)|(b<<58)|(int(back)<<63)
            flat[k*8+a]=y
            nxt.append(ix[j]);words.append(y)
    for k in range(1024):
        if k not in T:flat[k*8:k*8+8]=[k<<48]*8
    assert len(set(desc))==231
    def file(n,data):(OUT/n).write_bytes(data)
    file('ids.bin',bytes(ids));file('next.bin',bytes(nxt));file('enter.bin',bytes(entry))
    file('descriptor.bin',struct.pack('<231Q',*desc))
    file('raw.bin',struct.pack('<8192Q',*flat))
    file('expected.bin',struct.pack('<1848Q',*words))
    traces=bytearray()
    for i,r in enumerate(R):
        if r['p']==None:continue
        z=[ord(a)-65 for a in r['h']]
        traces.extend(z+[5]*len(z))
    file('returns.bin',traces)
    baseline=json.loads((Path(__file__).resolve().parents[1]/'force-discovery/evidence/circuit.json').read_text())
    net,_=step(baseline,m,False)
    rank=json.loads((Path(sys.argv[1])/'rank0.json').read_text())
    cross=json.loads((Path(sys.argv[2])/'cross.json').read_text())
    source='\n'.join(netcode(n,g,b) for n,g,b in [('split',net,0),('small',rank,0),('wide',cross,1)])
    (OUT/'logic.h').write_text(source+'\n')
    dump('metadata.json',dict(entry=K[0],order=ids,keys=[K[i] for i in ids],bytes=231*16,
        inputs=[digest(read('native/DeriveControl.obl')),digest(read('evidence/atlas.json'))]))
    print(K[0],len(traces),len(source))
if __name__=='__main__':machine()
