"""One adaptive three-contact program for every trajectory in 777f."""
from policy import *
from check import A,B,P,charge

def build():
    instr=[];pos=7
    def op(t,a,k=0):
        assert t!=a
        instr.append((t,a,k))
    def add(*a):
        nonlocal pos
        pos+=1
        for s in a:op(pos,s)
        return pos
    e,f,g,h=1,2,3,4
    ef=add(e,f);fh=add(f,h);efg=add(ef,g);allfour=add(efg,h)
    def read(v,x,y,d):
        # Delta is local. Only the scalar product readout leaves the aperture.
        z=add(x);op(z,v,1);op(z,x)
        b=add(z);op(b,y,1);op(b,z)
        c=add(b);op(c,d,1);op(c,b)
        if d==f:op(c,ef,1)
        return c
    a=read(5,allfour,e,f)
    flag=add(a,e);op(flag,ef,1);op(flag,fh,1)
    x=add(e,flag);y=add(f,flag)
    b=read(6,x,y,e)
    c=read(7,efg,efg,f)
    # reply 2 true -> a, else complement of c
    t=add(c,e);z=add(t,a);op(z,ef,1)
    ans=add(t,z);op(z,b,1);op(ans,z)
    return instr+instr[::-1],pos+1,(a,x,y,b,c,ans)

def main():
    cmd,n,reg=build();num=0;bad=[];pathlog=[]
    for b,factors in enumerate((A,B)):
        for seq in product(range(4),repeat=3):
            valid=all(i==3 or j!=3 for i,j in zip(seq,seq[1:]))
            inputs=list(P)+[factors[i] for i in seq]
            names=['k0','k1','k2','k3','first','second','third']
            rows=['model Path {',' port '+csv(names),' compare = '+csv([csv([hit(i,j) for i in inputs]) for j in inputs]),'}','nilp = other(k0,k0)']
            v=[0]+inputs+[0]*(n-8);s=['nilp']+names+['nilp']*(n-8);init=v[:]
            taps=[];truth=[]
            for i,(d,a,g) in enumerate(cmd,1):
                rhs=('turn' if g else 'other')+'('+s[a]+','+s[d]+')'
                v[d]=act(v[a],v[d]) if g else v[d]^v[a]
                rows.append(f'z{i} = '+rhs);s[d]=f'z{i}'
                taps.append(s[d]);truth.append(v[d])
                if 2*i==len(cmd):
                    y,x2,y2,r,t,u=[v[j] for j in reg]
                    assert hit(240,inputs[4])==1
                    assert y==16*hit(16,inputs[4])
                    assert (x2,y2)==((16,32) if y else (144,160))
                    assert r==16*hit(inputs[5],x2)*hit(inputs[5],y2)
                    assert t==16*hit(inputs[6],112)
                    assert u==(y if r else 16^t)
                    if valid:assert u==16*b
                    if u!=16*b:bad.append((b,seq))
                    pathlog.append([b,*seq,int(valid),y//16,r//16,t//16,u//16])
                    rows.extend(['case endRead = ['+s[reg[-1]]+']','read result = compare(k1,endRead)'])
            assert v==init
            rows+=['case audit = '+csv(taps)]
            answers={'result':[u//16]}
            for k,name in enumerate(names):
                rows.append(f'read audit{k} = compare({name},audit)')
                answers['audit'+str(k)]=[hit(inputs[k],v) for v in truth]
            rows.extend(['read nils = [0]',('prove' if u==0 else 'refute')+' force(nils,0,result,0)'])
            body=('\n'.join(rows)+'\n').encode()
            if seq==(3,0,1):Path('Move'+str(b)+'.obl').write_bytes(body)
            assert native(os.environ['B'],body,answers)==1
            num+=int(valid)
    assert bad
    print('Moving aperture, all 128 native paths and reversals verified.',num,'legal,',len(bad),'failures outside the contract.')
    print('Instructions, turns, width, directed pairs',len(cmd),sum(c for a,b,c in cmd),n,len({(a,b) for a,b,c in cmd}))
    Path('paths.json').write_text(json.dumps(pathlog,separators=(',',':'))+'\n')
if __name__=='__main__':main()
