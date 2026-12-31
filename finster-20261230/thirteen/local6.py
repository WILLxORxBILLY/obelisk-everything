import sys,subprocess,os; from jets6 import *; import jets6
R1=float(os.environ.get('R1','.01')); KP=int(os.environ.get('KP','6')); KT=8
def prep(fn,out):
    o=build(fn,KT); MON,DEG=jets6.MON,jets6.DEG; p2=o['P2']; lowP2=p2[0]-(np.abs(p2)*R1**DEG)[1:].sum(); o['same']=o['same0']-o['P3dT2']/(4*lowP2)
    tails=tail(fn,KT,R1,lowP2)
    R=o['R']; assert R[0]-sum(np.abs(R[DEG==d]).sum()*(1.001*R1)**d for d in range(1,5))>0   # R > 0 on the whole neighbourhood
    for nm in ('other','opp','same'):
        c=o[nm]; mid=sum(np.abs(c[DEG==d]).sum()*R1**(d-2) for d in range(KP+1,KT+1)); tl=tails[('other','opp','same').index(nm)]
        R=o['R']; rr=(np.abs(R[DEG==3]).sum()*R1**3+np.abs(R[DEG==4]).sum()*R1**4)*2.2; rest=mid+tl+rr+1e-9; k=np.where((DEG>=2)&(DEG<=KP))[0]
        with open(f'{out}_{nm}.txt','w') as h:
            h.write(f'{len(k)} {R1} {float(rest)!r} 1e-5\n'); [h.write(' '.join(map(str,MON[i]))+f' {float(c[i])!r}\n') for i in k]; h.write(f'{float(R[0])!r}\n'+' '.join(repr(float(R[jets6.IDX[tuple(int(a==b) for b in range(6))]])) for a in range(6))+'\n'); q=np.where(DEG==2)[0]; h.write(f'{len(q)}\n')
            for i in q: s=[a for a in range(6) for _ in range(MON[i][a])]; h.write(f'{s[0]} {s[1]} {float(R[i])!r}\n')
        yield nm,rest,mid,tl
if __name__=='__main__':
    for nm,rest,mid,tl in prep(sys.argv[1],'loc'): print(nm,'rest %.1e (orders 7-8: %.1e, beyond: %.1e)'%(rest,mid,tl),subprocess.run(['./local6',f'loc_{nm}.txt',sys.argv[2]],capture_output=True,text=True).stdout.strip(),flush=True)
