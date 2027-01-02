import sys,subprocess,os; from jets7 import *; import jets7 as jets6
R1=float(os.environ.get('R1','.01')); KP=int(os.environ.get('KP','6')); KT=8
def tailR(fn,K,R1,rho=.15): # the part of R of order > K: Cauchy bound from the majorant of its polynomials on |x| <= rho
    FS,M=jets6.load(fn); f=np.array([(2*rho)**a*rho**b*(.5**.5+rho)**i for a,b,i in FS['R']]); q=R1/rho; return float(f@np.abs(M['R'])@f)*q**(K+1)/(1-q)*(1+1e-9)
def prep(fn,out):
    o=build(fn,KT); MON,DEG=jets6.MON,jets6.DEG; p2=o['P2']; lowP2=p2[0]-(np.abs(p2)*R1**DEG)[1:].sum(); o['same']=o['same0']-o['P3dT2']/(4*lowP2)
    tails=tail(fn,KT,R1,lowP2)
    R=o['R']; assert R[0]-sum(np.abs(R[DEG==d]).sum()*(1.001*R1)**d for d in range(1,KT+1))-tailR(fn,KT,1.001*R1)>0   # R > 0 on the whole neighbourhood
    for nm in ('other','opp','same'):
        c=o[nm]; mid=sum(np.abs(c[DEG==d]).sum()*R1**(d-2) for d in range(KP+1,KT+1)); tl=tails[('other','opp','same').index(nm)]
        R=o['R']; rr=(sum(np.abs(R[DEG==d]).sum()*R1**d for d in range(5,KT+1))+tailR(fn,KT,R1))*2.2; rest=mid+tl+(rr if nm=='same' else 0.)+1e-9; k=np.where((DEG>=2)&(DEG<=KP))[0]
        with open(f'{out}_{nm}.txt','w') as h:
            RM=0. if nm=='same' else float((np.abs(R[DEG<=4])*(1.001*R1)**DEG[DEG<=4]).sum()+rr)*(1+1e-9); h.write(f'{len(k)} {R1} {float(rest)!r} 1e-5 {RM!r}\n'); [h.write(' '.join(map(str,MON[i]))+f' {float(c[i])!r}\n') for i in k]; q=np.where(DEG<=4)[0]; h.write(f'{len(q)}\n'); [h.write(' '.join(map(str,MON[i]))+f' {float(R[i])!r}\n') for i in q]
        yield nm,rest,mid,tl
if __name__=='__main__':
    for nm,rest,mid,tl in prep(sys.argv[1],'loc'): print(nm,'rest %.1e (orders 7-8: %.1e, beyond: %.1e)'%(rest,mid,tl),subprocess.run(['./local7',f'loc_{nm}.txt',sys.argv[2]],capture_output=True,text=True).stdout.strip(),flush=True)
