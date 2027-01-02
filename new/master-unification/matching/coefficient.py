"""One-sided rational certificates. Run after native.py has issued the rank table."""
from pathlib import Path
exec(Path('../stability/rate.py').read_text().split('def cert(')[0])
from math import prod
from decimal import Decimal,localcontext
D=16
def table(folder):
    bank=json.loads((Path(folder)/'rank.json').read_text())
    assert bank['terms']==[[5,6,6,5],[6,5,5,6]]
    z=[17-r['minimum'] for r in bank['levels'] if not r['forced']]
    assert z==[4,3,2,1]
    return bank['miss'],z
def sci(x):
    with localcontext() as ctx:
        ctx.prec=8
        return f'{Decimal(x.numerator)/Decimal(x.denominator):.6E}'
def down(x):
    assert x>0
    scale=10**max(0,20+len(str(x.denominator))-len(str(x.numerator)))
    return Q(int(x*scale),scale)
def estimate(h,f,e,tau=Q('0.01'),tie=False,folder='data'):
    miss,Z=table(folder)
    assert 0<=e and 0<=f<=1 and 0<tau<1
    if tie:
        # B=15/16, c=221/605 and h=(1+sqrt(1-c^2))/2.
        assert e==Q(163,768)
        co=Q(221,605); h=(1+root(1-co*co))/2
    else:
        assert 0<=h<=1
        co=c(h,True)
    report=dict(h_lower=str(h),f=str(f),epsilon=str(e),target=str(tau),tie=tie)
    if e>=Q(1,4) or h<=Q(15,16):return report
    b=1-(1-e)*(1-co)/8
    C=root(Q(2,3)+e,True)
    B=b if e<Q(1,5) else max(b,C)
    if tie:assert b==C==Q(15,16)
    report.update(b_upper=str(b),B_upper=str(B))
    if f<=B:return report
    delta=f-B
    g={}
    for k in range(1,16):
        if k==8:g[k]=Q(1,2);continue
        u=root(Q(miss[k],16))-root(1-h,True)
        if u<=0:return report
        g[k]=down(u*u/2)
    L=down(prod((1-(k-1)*e)*g[k]/(16-k) for k in range(1,6))/16)
    r=[down(g[1]*(1-z*e)/(32*z)) for z in Z]
    a10=down(min(r[-1],Q(1,2**33))/4)
    a6=down(a10*prod(r))
    J=min(Q(1,4),32*(Q(1,5)-e)) if e<Q(1,5) else Q(1,4)
    K=down(L*a6*g[6]*J)
    gap=down(K*delta**2)
    calls=12*ceil(log_upper(16/tau)/gap)
    assert K<=L*a6*g[6]*J and gap<=K*delta**2
    assert 512*gap/L<=Q(1,2**30) and 256*gap/L<delta**2/16
    assert gap/a6<=L/4096 and calls*gap>=12*log_upper(16/tau)
    report.update(g=[str(g[k]) for k in range(1,9)],L=str(L),r=list(map(str,r)),a10=str(a10),
        a6=str(a6),J=str(J),K=str(K),delta_lower=str(delta),block_gap=str(gap),calls=str(calls))
    # Master X all-region branch. Compare two explicit sufficient constructions only.
    t=min((Q(1,4)-e)/32,(h-Q(15,16))/8,delta**2/16)
    if e<Q(1,5):t=min(t,(Q(1,5)-e)/32)
    if t:
        old=11*ceil(log_upper(16/tau)*2**241/t**96)
        report.update(x_calls=str(old))
    return report
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--point',type=Q,nargs=4,metavar=('h','f','epsilon','target'))
    p.add_argument('--folder',default='data')
    a=p.parse_args()
    if a.point:
        print(json.dumps(estimate(*a.point,folder=a.folder),indent=2))
    else:
        out={}
        for name,h,f,e in [
          ('early','1','.92','.199'),('jump','1','.92','.2'),('transient','1','.95','.2'),
          ('tie','1','.95','163/768'),('late','1','.95','.23'),
          ('perfect','1','1','.23'),('near cap','1','.97','.249'),
          ('complementary','.94','.99','.2'),('small','.99','.96','.01'),
          ('wall','1','1','.25'),('at boundary','1','.875','0'),
          ('tie .001','1','.9385','163/768'),('tie .0005','1','.938','163/768')]:
            j=estimate(Q(h),Q(f),Q(e),tie=name.startswith('tie'),folder=a.folder)
            out[name]=j
            if 'K' in j:
                print(name,'K',sci(Q(j['K'])),'gap',sci(Q(j['block_gap'])),'calls',sci(Q(j['calls'])),'X global digits',len(j['x_calls']))
            else:print(name,'no certificate')
        assert [s for s in out if 'calls' not in out[s]]==['jump','wall','at boundary']
        x,y=[out[k] for k in ('tie .001','tie .0005')]
        assert Q(x['block_gap'])==4*Q(y['block_gap'])
        assert 0<=4*int(x['calls'])-int(y['calls'])<48
        print('exact tie and halved margin, positivity, obstruction and integer budgets PASS')
        Path(a.folder,'budgets.json').write_text(json.dumps(out,indent=1)+'\n')
