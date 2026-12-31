"""Installed bank, five-turn injection, one-piece physical Load, name strobes."""
from machine import *
from live import source,HEADER,sha
import subprocess as sp

def B(x,y):
    return (((((x&85)<<1)|((x&170)>>1))&y).bit_count()&1)
def preamble():
    ports={'p1':1,**{f'b{i}':2+4*i for i in range(1,64)}}
    matrix=[[B(x,y) for x in ports.values()] for y in ports.values()]
    text='model Jack {\n port ['+','.join(ports)+']\n compare = '+json.dumps(matrix,separators=(',',':'))+'\n}\n'
    text+='p2 = other(b3,other(b1,b2))\np3 = other(p1,p2)\np5 = other(p3,b1)\np8 = other(p2,b2)\n'
    for i in range(6):
        text+=f'm1e{i} = other(p3,b{1<<(i^1)})\n'
    return text
def plug(name,i,z='p2',back=False):
    letters=[f'm1e{i}',name,f'm1e{i}',name,f'b{1<<(i^1)}']
    for a in letters[::-1] if back else letters:z=f'turn({a},{z})'
    return z
def probe(label,names):
    return 'case '+label+' = ['+','.join(names)+']\n'+''.join(
        f'read {label}r{i} = compare({name},{label})\n' for i,name in enumerate(['p2','p1',*[f'other(p2,b{1<<(i^1)})' for i in range(6)]]))
def sweep():
    s=preamble();before=[];after=[]
    for x in range(1,64):
        for i in range(6):
            a=f'z{x}e{i}'
            s+=a+' = '+plug('b'+str(x),i)+'\n'
            before.append(a);after.append(plug('b'+str(x),i,a,True))
    return (s+probe('sent',before)+probe('back',after)).encode()
def actual():
    s=preamble()+'line specimen = line(b10,b11)\ncase sight = [specimen]\nread tip = compare(b11,sight)\n'
    bindings={}
    for j in range(12):
        bindings[j]='input'+str(j)
        s+=bindings[j]+' = '+plug('b10' if j<6 else 'b1',j%6)+'\n'
    end,w=program('Dense','Load')
    body,_,_=source(w,[1]*end,True,bindings)
    body=body.decode().removeprefix(HEADER)
    a,b=body.split('case live = [')
    slots=b.split(']')[0].split(',')
    for j in range(12):
        assert slots[j]==bindings[j]
        slots[j]=plug('b10' if j<6 else 'b1',j%6,slots[j],True)
    return (s+a+probe('allout',slots)).encode()
def fan():
    front=[(69+j,j,'N') for j in range(6)]
    def literal(j,b):return j if b else 69+j
    for k in [0,3]:
        base=75+4*k
        for v in range(4):
            front.append((base+v,literal(k,v&1),literal(k+1,v>>1),'A'))
        for v in range(8):
            front.append((base+4+v,base+v%4,literal(k+2,v>>2),'A'))
    return front+[(5+i,79+i%8,91+i//8,'A') for i in range(1,64)]+inv(front)
def read(v,k,n):
    cols=[v[k+'r'+str(i)] for i in range(8)]
    assert all(len(c)==n for c in cols)
    return [sum(c[j]<<i for i,c in enumerate(cols)) for j in range(n)]
def strobe():
    # Six address rails, 63 freshly prepared strobe endpoints and 30 scratch.
    stream=[]
    for v in range(64):
        for t,*c,k in fan():stream.append((t+99*v if t>=0 else ~(~t+99*v),*[i+99*v for i in c],k))
    raw=[1+(v>>j&1) if j<6 else 1 for v in range(64) for j in range(99)]
    return source(stream,raw,True)[0]
def run(engine,dest):
    controls={'Jack':sweep(),'PlugLoad':actual(),'Strobe':strobe()}
    for name,data in controls.items():(dest/(name+'.obl')).write_bytes(data)
    notes={}
    cases=[(p.stem,p) for p in sorted((ROOT/'peers').glob('*.obl'))]+[(n,dest/(n+'.obl')) for n in controls]
    for name,p in cases:
        r=json.loads(sp.check_output([engine,'run',p]))['payload']
        assert r['input']['source_sha256']==sha(p.read_bytes()) and r['result']['all_satisfied']
        v=r['result']['values']
        notes[name]=[sha(p.read_bytes()),sha(json.dumps(v,sort_keys=True).encode()),len(v)]
        if name=='Strobe':
            assert all(v['r3']) and not any(v['r8']) and v['r5']==v['r1']
            assert v['r1']==[i>>j&1 if j<6 else int(0<i and i==j-5) for i in range(64) for j in range(99)]
        if name=='Jack':
            assert read(v,'sent',378)==[1+(x>>j&1) for x in range(1,64) for j in range(6)]
            assert read(v,'back',378)==[2]*378
        if name=='PlugLoad':
            a=read(v,'allout',303)
            assert v['tip']==[1] and a==[2]*12+[1+(356>>j&1) for j in range(68)]+[2]+[1]*222
        if name=='Literal':
            for i in range(1,64):assert v[f'test{i}']==[B(i,j) for j in range(1,64)]
    p=ROOT/'peers/GeneratedPort.obl.reject'
    r=sp.run([engine,'run',p],capture_output=True)
    assert r.returncode!=0 and b'generated profiles are not boundary ports' in r.stderr
    notes['GeneratedPort']=r.stderr.decode().strip()
    (dest/'ports.json').write_text(json.dumps(notes,indent=1)+'\n')
    print('Installation, probes, integrated Load, bypass, alias and cast controls matched')
if __name__=='__main__':run(sys.argv[1],Path(sys.argv[2]))
