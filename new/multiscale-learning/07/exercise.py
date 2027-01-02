"""Pin-level challenge of unchanged AVR executable. The native DD table is external to the MCU."""
from record import *
import subprocess,itertools as it,concurrent.futures as cf
turns=json.loads(Path('native.json').read_text())['turns']
def run(args):
    out=subprocess.check_output(['./plant',*map(str,args)],text=True)
    rows=out.splitlines()
    assert rows[-1].startswith('end')
    log=[l for l in rows if l[0] in 'PBCRNSVFX']
    edges=[list(map(int,l.split()[1:4])) for l in rows if l.startswith('@')]
    assert all(b[0]-a[0]>1000000 for a,b in zip(edges,edges[1:]))
    if args[0]!=10:assert [a for _,a,_ in edges]==[int(l[1:3],16) for l in log if l.startswith('P')]
    return log,edges,out
def cold(job):
    w,expected=job
    rows,edges,out=run([0,w,(w*53+11)&127,8,90,0])
    if expected is None:
        assert rows==['F0C'] and not edges
    else:
        assert rows[-1]=='S%02X'%expected
        assert all(1<<(k//2)==(w^expected) for _,k,_ in edges)
        assert inspect(rows)['repairs']==int(w!=expected)
    return len(edges)
def main():
    cases=[]
    for w in range(128):
        near=[v for v in legal if (v^w).bit_count()<=1]
        assert len(near)<=1
        cases.append((w,near[0] if near else None))
    with cf.ThreadPoolExecutor(max_workers=3) as ex:
        counts=list(ex.map(cold,cases))
    for u in range(8):
        x,y,t,d,r=turns[f'{u:03b}']
        log,edges,out=run([0,127-u,17*u,u,0,0])
        assert '? 64' in out and '? 128' in out
        assert log[-1]=='S%02X'%word(x*y,d,0) and r==t
        inspect(log)
        log,edges,out=run([0,word(x*y,x*y,1)^(1<<((u+2)%7)),u*7,u,90,0])
        assert '? 64' not in out and '? 128' in out and log[-1]=='S%02X'%word(x*y,d,0)
        inspect(log)
    faults=['0A','04','07','07','0C','05','09','04','02']
    for j,code in enumerate(faults,1):
        log,e,out=run([j,1 if j in [1,2,7,8] else 0,0,8,90,0])
        assert log[-1]=='F'+code,(j,log)
        assert len(e)==(2 if j==1 else 1 if j in [2,7,8] else 0)
    log,e,out=run([10,1,3,8,90,0])
    assert len(e)==1
    stalled=e[0][2]
    log,e,out=run([0,43,77,7,255,255])
    f=inspect(log)
    assert f['commissioned'] and f['last']=='S2D'
    Path('simulated.uart').write_text('\n'.join(log)+'\n')
    Path('simulated.log').write_text(out)
    for bad in [log[:-1]+['F0C'],log[:10],log+['P000021002103C303C30000'],['P000012002103C303C30000','S00']]:
        try:inspect(bad)
        except ValueError:pass
        else:raise AssertionError(bad)
    print(json.dumps(dict(simulation_only=True,boot_words=len(cases),healthy=len(legal),
      corrected=sum(v is not None and w!=v for w,v in cases),rejected=sum(v is None for w,v in cases),
      boot_pulses=sum(counts),live_transactions=8,resumed=8,fault_stops=len(faults),
      stalled_cutoff_cycles=stalled,factory_plus_111=f,
      pulse_cycles=sorted(set(x[2] for x in e))),indent=2))
if __name__=='__main__':main()
