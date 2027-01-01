"""Report 24 finite benchmarks, complete immutable source lock."""
from pathlib import Path
import hashlib, json, subprocess, sys
root=Path(__file__).resolve().parent
P="ce21ee528958022e965d54ea2a2ae08ef388832c"
multi="3-studies/computation/multi-cut-complexity/"
s4=multi+"hc4-mod16-and-hc5/"
modules={
 'Obelisk.Recovery': "2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean",
 'SinkRankTwo': multi+"sink-rank-two/SinkRankTwo.lean",
 'ObeliskV6.Analysis.Complexity.HC4Nine': multi+"hc4-kernel-and-scaling/HC4Nine.lean",
 'HC4Fourteen': "4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-frontier/lanes/hcfour/HC4Fourteen.lean",
 'GlobalWalshTwoAdic': "3-studies/computation/pnp-cycle10/GlobalWalshTwoAdic.lean",
}
sources=dict(modules,**{
 'HC4':multi+'hc4-kernel-and-scaling/REPORT.md',
 'S4':s4+'s4-top-four/REPORT.md',
 'pair':s4+'s4-cubic-reduction/REPORT.md',
 'compose':s4+'s4-compose/REPORT.md',
 'correction':s4+'s4-compose/joint54/recursive/CORRECTION.md',
 'corrected':s4+'s4-compose/joint54/recursive/correction2709/REPORT.md',
 'resume':'3-studies/computation/pnp-resume-01a29159/context/README.md',
 'survey':'recovery-20261228/reports/MULTI-CUT-COMPLEXITY-AND-ADMISSION.md'
})
def save(name,x):
    p=root/name
    s=json.dumps(x,indent=1,sort_keys=True)+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s,p
def archive(repo):
    blobs={name:subprocess.check_output(['git','-C',repo,'show',P+':'+p])for name,p in sources.items()}
    save('pins.json',{'commit':P,'sources':{k:{'path':sources[k],'sha256':hashlib.sha256(v).hexdigest(),'bytes':len(v)}for k,v in blobs.items()}})
    return {k:v.decode()for k,v in blobs.items()}
