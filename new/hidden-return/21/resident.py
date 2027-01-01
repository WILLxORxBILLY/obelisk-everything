"""Mount the selected pair in place. A single three-turn selector, then identical slots."""
from experiment import *

def select(kind):
    p,u,v,*_=setup[kind]['order']
    return [(u,v,0),(v,p,0),(v,u,0)]

def resident(kind,choice):
    front,scan=program(kind,63,63)
    st=select(kind) if choice==94 else []
    return st+front+scan+rev(st)

def audit():
    obj={}
    for k in 'EU':
        p,u,v,x,r,t=setup[k]['order']
        obj[k]={}
        for mask in range(256):
            fresh=prepare(k,mask)
            C=mul(fresh[p],fresh[u])
            fresh.append(C)
            for i in [63,94]:
                other=63^94^i
                h=resident(k,i)+resident(k,other)
                start=fresh.copy()
                snapshots=[start.copy()]
                for z in [i,other]:
                    path=resident(k,z);n=3*int(z==94)
                    run(start,path[:n])
                    assert [start[p][0],start[u][0]]==[36^z,100^z]
                    assert hit(start[p],start[v])==(z==94)
                    assert mul(start[p],start[u])==C
                    run(start,path[n:])
                    snapshots.append(start.copy())
                assert snapshots==check(k,[i,other],[i,other],mask)['snaps']
                run(start,rev(h))
                assert start==fresh
                if mask==0:obj[k][i]=h
        for old in (63,94):
            for new in (63,94):
                # A stronger attacker can reselect between service and scan.
                s=select(k)
                a,w=program(k,63,63)
                path=(s if old==94 else [])+a+(s if old==63 and new==94 else rev(s) if old==94 and new==63 else [])+w+(rev(s) if new==94 else [])
                run(fresh2:=fresh.copy(),path)
                target=check(k,[old],[new],255)['snaps'][-1]
                assert fresh2==target
    dump('resident',obj)
    print('Resident program on both rosters, all 256 signs, both orders, switch at seam, inverse OK')
if __name__=='__main__':audit()
