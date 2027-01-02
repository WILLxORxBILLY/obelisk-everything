"""Synthesize three different input-side contracts. Variables 2..11 are the ten key pins."""
from execute import *
import importlib.util
def binary(tag,n,g,v,xs,ys):
    native(tag,n,g,v,xs,ys,[f"refute covers(r0,r{v[1]})"])
    print(tag,n,'inputs',len(xs),'native',len(v),'outputs',netstats(g))
    for bank in 'EU':
        ops=runnet(bank,g,v,range(n),range(n,n+len(v)),n+len(v))
        slots=n+len(v)+len(g.nodes)
        print(bank,'slots',slots,'issued',len(ops),'inverse orientation',sum(i for x,y,i in ops),'fixed',sum(x<0 for x,y,i in ops))
def integer(net,bits):
    # Conditional shift and add. A partial product on promised inputs never exceeds 49 bits.
    def AND(a,b):return net.gate('change',a,b)
    def XOR(a,b):return net.gate('other',a,b)
    def addv(x,y):
        c=0;z=[]
        for u,v in zip(x,y):
            t=XOR(u,v)
            z.append(XOR(t,c))
            c=XOR(AND(t,c),AND(u,v))
        return z
    v=[1]+[0]*48
    for p,x in zip(P,bits,strict=True):
        w=[0]*49
        for r in selected(p-1):
            w=addv(w,[0]*r+v[:49-r])
        v=addv(v,[AND(x,y) for y in w])
    return v
def main():
    y,K,f=live_data()
    xs=[x+(r<<10) for x in K for r in range(8)]
    zs=[enc(w&1023,f)+((w>>10)<<8) for w in xs]
    a1=Net(13)
    z=sender(a1,list(range(2,12)),f)+[12,13,14]
    w=[lin(a1,[z[j] for j in selected(m)]) for m in G]
    binary('Transmit',13,a1,w,xs,[encode(z) for z in zs])
    assert netstats(a1)[0]==1
    def rep(x):return math.prod(P[j] for j in selected(x))
    allz=list(range(2048));ds=[rep(x) for x in allz]
    t=Net(11);v=integer(t,list(range(2,13)))
    t,v=shrink(t,v)
    assert evalnet(11,t,allz,v)==cols(ds,49)
    binary('Prepare',11,t,v,allz[::17]+[2047],ds[::17]+[ds[-1]])
    # Apply the same constant remainder recurrence to the longer chart.
    spec=importlib.util.spec_from_file_location('arith33',here/'parity/check.py')
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    orig=module.f.P
    module.f.P=P
    e=Net(49);_,o=module.acquire_net(e,list(range(2,51)),G)
    module.f.P=orig
    e,o=shrink(e,o)
    assert evalnet(49,e,ds,o)==cols(list(map(encode,allz)),15)
    binary('Extract',49,e,o,ds[::17]+[ds[-1]],list(map(encode,allz[::17]+[2047])))
    print('Full bit-sliced prepare and integer-access extraction',len(ds),'inputs, including unused')
    def join(g,local,val,inp):
        assert len(inp)==local.k
        wires=[0,1]+inp
        for op,i,j in local.nodes:wires.append(g.gate(op,wires[i],wires[j]))
        return [wires[j] for j in val]
    # Give the test bench 15 explicit fault pins. The receiver sees only the disturbed word.
    net=Net(28)
    z=sender(net,list(range(2,12)),f)+[12,13,14]
    D=join(net,t,v,z);clean=join(net,e,o,D)
    recv=[net.gate('other',x,j+15) for j,x in enumerate(clean)]
    labels,T=raw()
    reply=lift(net,recv,labels,T)
    after=lift(net,reply[:15],labels,T)[:15]
    comp,out=shrink(net,recv+reply+after)
    samples=[];ans=[]
    for z,x in zip(zs,xs):
        a0,y0=T[z]
        for i in range(16):
            err=(1<<i)>>1
            r=encode(z)^err
            samples.append(x+(err<<13))
            ans.append(r+((encode(a0)^err)<<15)+(y0<<30)+(r<<94))
    for i in range(0,len(samples),2048):
        assert evalnet(28,comp,samples[i:i+2048],out)==cols(ans[i:i+2048],109)
    # Include x=5, request 0, first-bit fault and all 16 fault patterns.
    pick=[samples.index(5+8192)]+list(range(0,len(samples),401))
    binary('Pipeline',28,comp,out,[samples[i] for i in pick],[ans[i] for i in pick])
    print('Arithmetic through packet and inverse, bit-sliced',len(samples),'cases, 109 outputs, sample',pick[0])
    a.save('evidence/ingress.json',a.native)
if __name__=='__main__':main()
