"""Fail closed on missing shots. Outcomes are integers, site i is bit i."""
import json,math,sys
from pathlib import Path
def lower(p,n,a):
    # Chernoff KL bound for independent Bernoulli scores, allowing unequal means.
    l,r=0.,p
    for _ in range(70):
        q=(l+r)/2
        if not q:break
        d=p*math.log(p/q)+((1-p)*math.log((1-p)/(1-q)) if p<1 else 0)
        if d*n>math.log(1/a):l=q
        else:r=q
    return l
def score(manifest,counts):
    assert set(counts)==set(manifest)
    raw={}
    for key,m in manifest.items():
        assert isinstance(counts[key],dict) and all(isinstance(v,int) and v>=0 for v in counts[key].values())
        c={int(k,0):v for k,v in counts[key].items()}
        assert len(c)==len(counts[key]) and min(c)>=0 and max(c)<2**m['sites'] and sum(c.values())==m['shots'],key
        raw[key]=c
    def pr(k,x):return raw[k].get(x,0)/manifest[k]['shots']
    def expect(k,bits):
        return sum((-1)**((i&bits).bit_count()&1)*v for i,v in raw[k].items())/manifest[k]['shots']
    def joint(v,active):
        k='K_'+v+'_'
        mask=(255|(6<<24)) if active else (1<<28)-1
        d=sum(n/manifest[k+t]['shots'] for t,b in [('D0',0),('D1',237)]
                for i,n in raw[k+t].items() if i&mask==b)
        e=sum(expect(k+t,237|(6<<24)) for t in ('XX','XZ','ZX','ZZ'))/4
        return d,e,d+e-.5
    report={}
    for i in range(8):
        keys=[k for k in manifest if manifest[k].get('a')==2**i]
        assert len(keys)==32
        avg=sum(pr(k,manifest[k]['target']) for k in keys)/32
        report['actor'+str(2**i)]=dict(success=avg,lower=2*lower(avg,4096,.002)-1)
    report['scan']=[(expect(f'S{i}_Z',1),expect(f'S{i}_X',3)) for i in range(9)]
    m=sum(report['scan'][4])
    report['midpoint']=dict(value=m,lower=m-math.sqrt(4*math.log(1/.008)/1024))
    for name in ('main','full','phase','wrong'):
        v='main' if name=='full' else name
        d,e,w=joint(v,name!='full')
        n=manifest['K_'+v+'_XX']['shots']
        alpha=.005 if v=='main' else .008
        r=math.sqrt(3*math.log(1/alpha)/(2*n))
        report[name]=dict(diagonal=d,interference=e,score=w)
        report[name]['lower' if v=='main' else 'upper']=w+(-r if v=='main' else r)
    # Predeclared operational tests. Additional apparatus bounds required for a state claim.
    report['passes_raw_screen']=(min(v['lower'] for k,v in report.items() if k.startswith('actor'))>.95
        and report['midpoint']['lower']>1.08 and report['main']['lower']>9/16+.08
        and max(report[v]['upper'] for v in ('phase','wrong'))<9/16)
    report["passes_with_spectators"]=report["passes_raw_screen"] and report["full"]["lower"]>9/16+.08
    return report
if __name__=='__main__':
    print(json.dumps(score(*(json.loads(Path(x).read_text()) for x in sys.argv[1:3])),indent=2))
