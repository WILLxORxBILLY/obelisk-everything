"""Verify the comparison sources in Git. No checkout or peer build is run."""
import hashlib,subprocess,sys
from pathlib import Path
sources="""35c8dc3b:algorithm-20261223/ALGORITHM.md
58cf4b72:1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md
65e2b04c:new/open-exploration-20261228/finster/descent/observer/README.md
dcd19937:new/hidden-return/06/REPORT-06.md
ef1402f4:new/integration/report-06/04-nesting.md
ef1402f4:new/integration/report-06/05-descent.md
58cf4b72:new/observer-composition/REPORT-06.md
58cf4b72:new/observer-composition/REPORT-07.md
ac816f7a:new/observer-composition/REPORT-08.md
5f0546cd:new/hidden-return/07/RECURRENCE.md
8ddf7b90:new/integration/report-07/01-crossover.md
1652c4a1:new/blueprint-port/WIDTH.md
0d864633:new/fork-beal/after/glue/README.md
c899ae9f:algorithm-20261223/ALGORITHM.md
c5c26865:new/observer-composition/REPORT-09.md
c5c26865:new/observer-composition/REPORT-10.md
aca8121d:new/open-exploration-20261228/finster/boundary/ports/README.md
3e74d29e:new/blueprint-port/REPORT-06.md
28864da9:new/fork-beal/after/glue/README.md
110f3c12:framework-20261223/CHAIN.md
28864da9:new/fork-beal/after/glue/LIFT.md
b92c5b02:new/fork-beal/after/glue/FILTERS.md
5499dd56:new/hidden-return/07/REPORT-07.md
d7e352f8:new/blueprint-port/GLUE.md
8d6fe1ba:new/integration/report-07/05-junction.md
8d6fe1ba:new/integration/report-07/08-rate.md
8026bd85:new/open-exploration-20261228/finster/boundary/lift/Seventh.md
ea05fcb8:beal-pickup-20261223/NEW-RESULTS.md""".splitlines()
def git(*args):return subprocess.check_output(['git',*args])
pins=Path(__file__).with_name('pins.txt')
init=sys.argv[1:]==['--record']
refs=[] if init else pins.read_text().splitlines()
rows=[]
for i,src in enumerate(sources):
    short,path=src.split(':',1)
    rev=git('rev-parse','--verify',short+'^{commit}').decode().strip() if init else refs[i].split()[1][:40]
    assert rev.startswith(short)
    name=rev+':'+path
    rows.append(hashlib.sha256(git('show',name)).hexdigest()+'  '+name)
if init:pins.write_text('\n'.join(rows)+'\n')
else:assert refs==rows
print('Verified',len(rows),'Git source digests')
