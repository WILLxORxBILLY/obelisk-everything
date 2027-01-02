"""Signed end-to-end acquisition tapes, in-place frame separation and exact clean return."""
from system import *
def tapes(V,tag,v,link):
    g,o=decoder(V)
    # 20 raw, 3 private alternative, 28 answer, 28 channel test, 29 result, gate scratch
    def xor(i,j):return gate(tag,'CNOT',i,None,j)
    fixed=[*range(8),*range(11,20)]
    peel=[]
    for i,m in enumerate(V['fromRaw'][:17]):
        for c in indices(m^(1<<fixed[i])):
            assert 8<=c<11
            peel+=xor(c,fixed[i])
    challenge=get('turns'+tag)[v-1]
    def act(i):return i if i<0 else i+(8 if link else 20)
    pulse=[(act(h),act(j),inv) for h,j,inv in challenge]
    def measure(i,post=False):
        word=[]
        for j in indices(V['send'][i]):
            if j<17:q=fixed[j]
            elif not post:
                assert j<20
                q=j-17+8
            else:
                assert j>=20
                q=(8 if i>=25 else 48)+j-20
            word+=xor(q,23+i)
        return word
    pre=sum((measure(i) for i in range(6)),[])
    post=sum((measure(i,True) for i in list(range(25,28))+list(range(6,25))),[])
    channel=sum((xor(51+i,23+i) for i in range(28)),[])
    decode=runnet(tag,g,o,range(23,51),range(79,108),108)
    stages=[peel,pre,pulse,post,reverse(pulse),reverse(peel),channel,decode]
    ops=sum(stages,[])
    n=108+len(g.nodes)
    assert all(t!=i and -9<=i<n and 0<=t<n for i,t,b in ops)
    counts=[len(p) for p in stages]
    name=tag+str(v)+('Join' if link else 'Split')
    header=struct.pack('<9I',n,*counts)
    (out/'tapes'/(name+'.bin')).write_bytes(header+b''.join(struct.pack('<hH',i,t+(int(b)<<15)) for i,t,b in ops))
    if link:print(name,n,counts,'total',len(ops),'reverse orientations',sum(int(b) for i,t,b in ops),'fixed',sum(int(i<0) for i,t,b in ops))
    return n,ops
def nativepath(V,tag,v,link,n,ops):
    R=k.live.chart_roots(tag)
    y=513977
    assert unpack(V,rankword(V,y))==y
    # Explicit one-position channel error. No branch or fault position input to the decoder.
    err=1<<10;backup=change(y)
    z,b=expected(y,v if link else 0,err,V)
    bits=a.bits(y,20)+a.bits(backup,3)+[0]*28+a.bits(err,28)+[0]*(n-79)
    ans=bits.copy();ans[23:51]=a.bits(z,28);ans[79:108]=a.bits(b,29)
    lines=a.model(tag)+['actor = produce(p0,p1)']
    refs=['p'+str(i) for i in range(8)]+['actor']
    # The product section is relative to ordered E chart. The actual lift in
    # this experiment uses positive orientation of 3, declared independently.
    names=['p'+str(i) for i in bits]
    for j in range(n):
        lines.append(f'x{j} = {names[j]}');names[j]=f'x{j}'
    regs=[(R[i],0) for i in bits]
    for q,seq in enumerate([ops,reverse(ops)]):
        for i,t,d in seq:
            u=names[i] if i>=0 else refs[-1-i]
            val='u'+str(len(lines));lines.append(val+' = turn('+u+','+names[t]+')');names[t]=val
            actor=regs[i] if i>=0 else ((R[-1-i] if i!=-9 else 3),0)
            regs[t]=step(actor,regs[t],d)
        goal=bits if q else ans
        assert regs==[(R[b],0) for b in goal]
        lines.append(f'case bank{q} = '+a.arr(names))
        for j in range(8):lines.append(f'read state{q}p{j} = compare(p{j},bank{q})')
    lines+=['refute covers(other(state0p0,state0p0),state0p0)','prove covers(state1p0,'+a.arr(bits)+')']
    name=tag+('Linked' if link else 'Separate')
    m=a.lang(name,'\n'.join(lines))
    for i,row in enumerate((ans,bits)):
        for j in range(8):assert m[f'state{i}p{j}']==[k.pair(R[j],R[b]) for b in row]
    print('Native',name,'returned',z,'answer',b,'restored',y,'turns',len(ops)*2)
def main():
    V=get('bridge');(out/'tapes').mkdir(exist_ok=True)
    for tag in 'EU':
        R=k.live.chart_roots(tag)
        for x,s in itertools.product(range(2),repeat=2):
            w=(R[0],0)
            for u,t,inv in gate(tag,'CNOT',0,None,1):
                w=step((R[x],s) if u==0 else (R[-1-u],0),w,inv)
            assert w==(R[x],0)
        for v in range(1,8):
            for link in (0,1):
                n,ops=tapes(V,tag,v,link)
                if v==7:nativepath(V,tag,v,link,n,ops)
    save('generated/native-system.json',a.native)
if __name__=='__main__':main()
