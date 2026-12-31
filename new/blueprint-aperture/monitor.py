"""Static recipient-side scan. Monitor wires do not move with the requested action."""
from device import *
TESTS=['proper','wrong','decoy','skip','returnFirst','moveBoth','parallelCopy']
def rack(u):
    names=['a0','a1','a2','a3','shadow']
    n=Native(cells(u)+[('shadow',actors(u)[0])])
    w=n.xor('p0','p1','p2','p3');lo=n.xor('p0','p1')
    n.cut('ready')
    checked=[]
    for mode in TESTS:
        local=[];results=[];back=[]
        chosen={'proper':[0],'wrong':[1],'decoy':[4],'skip':[],
                'returnFirst':[0],'moveBoth':[4],'parallelCopy':[0,4]}[mode]
        for i,name in enumerate(names):
            # Dedicated endpoint. In the inactive case the actor is zero.
            a=name if i in chosen else 'nilp'
            mid=n.do('braid',a,w)
            if mode!='returnFirst':local.append(n.tap(w,mid))
            d=n.xor(n.do('read',mid,'0'),w)
            results.append(d)
            end=n.do('braid',a,mid)
            if mode=='returnFirst':local.append(n.tap(w,end))
            back.append(n.xor(w,n.do('read',end,'0')))
        # The decoy has a data lead to the summing node, outside the fixed monitor.
        if mode=='parallelCopy':results[0]='nilp'
        if mode=='moveBoth':local[0]=local[4]
        first=n.xor(*results)
        r=n.tap(lo,csv([first]))
        y=n.mux(r,'p0','p2')
        bit=n.tap(csv([y]),csv([first]))
        # Labels 1,2,3,4 packed little endian. At most one monitored change.
        mark=[n.xor(local[0],local[2]),n.xor(local[1],local[2]),local[3]]
        ok=n.mul(mark[0],n.invert(n.either(mark[1],mark[2])))
        out=[r,bit,*mark,ok]
        n.new(csv(out),'read '+mode+'View')
        loc={'proper':1,'wrong':2,'parallelCopy':1,'moveBoth':1}.get(mode,0)
        active=int(mode!='skip')
        n.audit(out,[active,active*u,*numbits(loc,3),int(loc==1)])
        checked.extend(back)
        n.cut(mode)
    for x in checked:
        n.audit([n.tap(f'{p}{i}',csv([x])) for p in 'ap' for i in range(4)],[0]*8)
    return n
if __name__=='__main__':
    for u in [0,1]:
        print(json.dumps(issue(rack(u),'Rack'+str(u),sys.argv[1],'--record' in sys.argv),separators=(',',':')))
