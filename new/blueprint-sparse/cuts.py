"""Small native witness, and the literal stopping prefix of the 63-site program."""
from native import *
def witness(bit,issued):
    symbols=['u'+str(k) for k in range(8)]+['r26','r27','actor']
    r=1+2*bit
    y=[1<<k for k in range(8)]+[r,1,83]
    z=['model Cut {',' port '+csv(symbols),' compare = '+json.dumps([[hit(v,w) for w in y] for v in y],separators=(',',':')),'}',
       'mid = turn(actor,r26)','restored = turn(actor,mid)','diff = other(r26,mid)',
       'tapped = compare(r26,mid)']
    q={'tapped':1}
    z+=[f'y{k} = compare(u{k},diff)' for k in range(4)]
    labels=[]
    for k in range(10):
        deps=[f'y{t}' for t in range(4) if col(26,t)>>k&1]
        z.append(f'code{k} = '+(plus(deps) if deps else 'other(y0,y0)'))
        q['code'+str(k)]=(789>>k)&1
    # This small witness uses a supplied recipient and a fixed actor.
    z+=['axis17 = other(u0,u4)','axis18 = other(u1,u4)',
        'axis50 = other(u5,axis18)','axis19 = other(u0,axis18)',
        'returnTag = other(turn(restored,u5),u5)',
        'answer32 = other(turn(u5,returnTag),returnTag)',
        'answer = turn(axis19,turn(axis50,answer32))',
        'site26 = other(other(u1,u3),u4)','nextRef = other(site26,answer)']
    labels=['r26','r27','mid','diff','restored','answer','nextRef']
    actual=[r,1,r^83,83,r,bit,26^bit]
    if issued:
        z+=['stay = other(answer,u0)']
        for src,i,old,v in [('stay',26,'restored',r),('answer',27,'r27',1)]:
            z+=[f'g{i} = other(turn(actor,{src}),other(turn(u4,{src}),turn(axis17,{src})))',
                f'active{i} = turn(g{i},{old})',f'back{i} = turn(g{i},active{i})']
            labels.extend([f'active{i}',f'back{i}'])
            actual.extend([v^(83 if i==26+bit else 0),v])
    z+=['case visible = '+csv(labels),'read base = '+csv([0]*len(labels))]
    for k in range(8):
        z.append(f'read axis{k} = compare(u{k^4},visible)')
        q['axis'+str(k)]=[x>>k&1 for x in actual]
    for k in range(8):z.append(f'prove force(base,0,other(axis{k},'+csv(q['axis'+str(k)])+'),0)')
    return ('\n'.join(z)+'\n').encode(),q
def halt():
    p=Circuit().build()
    p.cmd=p.cmd[:p.groups[2][1]]
    s=Source(p,*init(bank(1),83,26))
    vals=s.boot[:74]+bits(789,10)+[26,1,27]+[0]*10
    raw,q=s.render({len(p.cmd):list(enumerate(vals))},{})
    full=lzma.decompress((ROOT/'native/Twin1.obl.xz').read_bytes())
    assert full.startswith(raw.split(b'case observed')[0])
    return raw,q
def main(exe,record):
    for name,fn in [('Stop',lambda:witness(1,False)),('Act',lambda:witness(1,True)),('Stay',lambda:witness(0,True)),('Halt63',halt)]:
        raw,q=fn()
        path=ROOT/'native'/(name+'.obl')
        if record:path.write_bytes(raw)
        assert path.read_bytes()==raw
        js=run(exe,raw,q)
        print(name,len(raw),raw.count(b'turn('),raw.count(b'other('),sum(len(x) if isinstance(x,list) else 1 for x in q.values()),js,digest(raw))
    assert (ROOT/'native/Act.obl').read_bytes().startswith((ROOT/'native/Stop.obl').read_bytes().split(b'case visible')[0])
if __name__=='__main__':main(sys.argv[1],'--record' in sys.argv)

