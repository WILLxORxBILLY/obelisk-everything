"""From issued dynamic taps to the active PairFold numerator update."""
from device import *
def add(n,a,b):
    carry='zeroB';d=[]
    for j,(x,y) in enumerate(zip(a,b,strict=True)):
        z=n.xor(x,y);d.append(n.xor(z,carry))
        if j+1<len(a):carry=n.do('branch',z,carry,x)
    return d
def combine(n,terms):
    a=terms[0]
    for b in terms[1:]:a=add(n,a,b)
    return a
def tick(n,T,on,w):
    # Disable the inputs to the stencil and pass the previous table unchanged on hold.
    inputs=[[n.mul(on,b) for b in col] for col in T]
    def pad(col):return col+['zeroB']*(w-len(col))
    cells=[]
    for ix,terms in enumerate(STENCIL):
        out=combine(n,[pad(['zeroB']*(v-1)+inputs[k]) for k,v in terms.items()])
        cells.append([n.do('branch',on,x,y) for x,y in zip(out,pad(T[ix]))])
    return cells
def transmit(n,k,val,on,send):
    data=[];hits=[];restored=[];recipient='tap'+str(k)
    for bit in val:
        a=n.mux(on,'nilp',n.mux(bit,*send))
        mid=n.do('braid',a,recipient)
        hits.append(n.tap(recipient,mid))
        back=n.do('braid',a,mid)
        x=n.do('read',back,'0')
        change=n.xor(n.do('read',mid,'0'),x)
        data.append(n.tap('p0',csv([change])))
        restored.append(n.xor(x,recipient))
    return data,hits,restored,n.tap('p1',back)
def concat(z):return sum(z,[])
def sample(root,u,private,stop=False,clone=False,job=0):
    assert max(root)<16
    ports=cells(u)+[('job',job),('delivery',int(clone)),('copyA',actors(u)[0])]
    ports+=[('tap1',1),('tap2',2 if private else 8),('tap3',4)]
    ports+=[(f'mass{i}{j}',c) for (i,j),c in zip(CELLS,root)]
    n=Native(ports);n.identity()
    b=[n.tap('p'+str(i),'job') for i in range(3)]
    order=masks(2)
    selected=[n.pick(b,['a'+str(s[j]) for s in order+[order[0]]*2]) for j in range(2)]
    route=n.mux(n.tap('p0','delivery'),selected[0],'copyA')
    res=n.access(selected,[route,selected[1]],2)
    valid,frame=res[:2]
    valid=n.mul(valid,n.invert(n.mul(b[2],b[1])))
    on=n.new(valid,'accepted')
    n.cut('aperture')
    raw=[[n.tap(f'p{b}',f'mass{i}{j}') for b in range(4)] for i,j in CELLS]
    send=[n.xor('a2','a3'),n.xor('a0','a1')]
    n.cut('load')
    old=[raw];enables=[];pulses=[];got=[];wires=[];flags=[]
    for t in range(1,2 if stop else 5):
        w=5+2*t
        curr=tick(n,old[-1],on,w)
        old.append(curr);enables.append(on);n.cut(f'tick{t}')
        for k in range(1,4 if t%2 else 3):
            val=combine(n,[a for (_,j),a in zip(CELLS,curr) if j<k])
            data,hits,restored,reply=transmit(n,k,val,on,send)
            if t==1 and k==2:first=data;priv=reply
            got+=data;wires+=hits;pulses+=restored
        n.cut(f'read{t}')
        if t==1:
            nz='zeroB'
            for bit in first:nz=n.either(nz,bit)
            go=n.new(n.mul(valid,n.xor(nz,frame,priv)),'advance')
            on=go;n.cut('return')
    n.new(csv(got),'read packet')
    n.new(csv(wires),'read changed')
    n.cut('delivered')
    # Explicit XOR discharge with predecessors retained, in reverse order.
    clear=[]
    for t in reversed(range(1,len(old))):
        w=5+2*t
        predicted=tick(n,old[t-1],enables[t-1],w)
        clear.extend(n.xor(a,b) for a,b in zip(concat(old[t]),concat(predicted)))
    n.cut('discharge')
    # Below this cut the test harness observes. Expected data never issue commands.
    assert not clone or job==0
    n.check_access(res,u,order[job],'clone' if clone else 'live')
    enabled=int(not clone);cur=root;expect=[];stamp=[];vals=[]
    n.audit(concat(raw),concat([numbits(v,4) for v in root]))
    for t,T in enumerate(old[1:],1):
        w=5+2*t
        if enabled:cur=step(cur)
        n.audit(concat(T),concat([numbits(v,w) for v in cur]))
        for k in range(1,4 if t%2 else 3):
            value=sum(v for (_,j),v in zip(CELLS,cur) if j<k)*enabled
            vals.append(value);expect+=numbits(value,w);stamp+=[enabled]*w
        if t==1:enabled=enabled*(int(vals[1]!=0)^u^private)
    n.audit([go,priv],[enabled,private]);n.audit(got,expect);n.audit(wires,stamp)
    n.audit(clear,[0]*len(clear))
    for v in pulses:
        n.audit([n.tap(f'{p}{i}',csv([v])) for p in ['a','p'] for i in range(4)],[0]*8)
    return n,enabled,vals,sum(stamp)
CASES={'Go':(I,0,0),'Stop':(I,0,0,True),'Quiet':(II,0,0),
       'Reply':(I,0,1),'OtherFrame':(I,1,0),'Opposite':(II,1,0,False,False,4),
       'Refused':(I,0,0,False,True),'Far':(perturb(4,5),0,0,False,False,2)}
if __name__=='__main__':
    chosen=[k for k in CASES if k in sys.argv[2:]] or list(CASES)
    for label in chosen:
        n,go,values,hits=sample(*CASES[label])
        a=issue(n,label,sys.argv[1],'--record' in sys.argv)
        a.update(go=go,hits=hits,packet=values)
        print(json.dumps(a,separators=(',',':')),flush=True)
