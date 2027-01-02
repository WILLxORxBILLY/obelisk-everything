from pathlib import Path
import subprocess as sp,json
def git(*args):return sp.check_output(['git',*args],text=True)
def refs(p):return {k:v for v,k in map(str.split,Path(p+'.tsv').read_text().splitlines())}
old=refs('refs');tips=refs('closing')
assert old.keys()==tips.keys()
events=[]
for key,v in tips.items():
    if old[key]==v:continue
    events.append(dict(head=key,base=old[key],tip=v,
        commits=git('rev-list',old[key]+'..'+v).splitlines(),
        paths=git('diff','--name-only',old[key],v).splitlines()))
claims="""block|Small must-hit blocks|Section 52 reports too few small forced blocks in the tested cases to support that proposed proof. The all-size conclusion remains open.|beal-pickup-20261223/NEW-RESULTS.md
past|Past-dependent weights|The peer reports that the one-retained-item weight is again free in all 142 linked starts.|framework-20261223/closure/attacks/README.md
four|Complete places|In the stated complete model the record threshold is three cells and the largest place below it gives four ways per thing.|finster-20261230/FIFTEEN.md
rank|Rank counterexample|Two labels suffice in the stated three-case query model where the rank prescription returns three.|new/lincoln-notes/README.md
sums|Signed sum and actual act|Step 288 uses an opposite-pair value of minus one in its squared-sum read. The read does not produce its paired act.|framework-20261223/CHAIN.md
trace|Which trace|The fermion referee reports that replacing the designated fermionic trace by the ordinary partial trace invalidates the formulas.|deep-pass-20261222/visual-atlas/CHANGELOG.md
port|Physical input localization|The private original-eight intervention test at a trusted 16-port forces localization at perfect score. All 256 single basis words instead admit a displaced implementation.|new/quaternionic-descent/PORT.md
law|Dynamism extremes|For the actual logical H=J96 the two stabilizer axes have equal return one and dynamism zero versus half the activation-connectivity product.|new/joint-acquisition-frontier/core-concordance-v1/L2-L3-STATE-LAW-AND-NATIVE-INTERFACE.md
history|Nine turns|Under the acyclic-start premise the peer reports at least nine effective resident turns to the observed cube and seven possible first contacts among shortest histories.|new/empty-history/README.md
boundary|Defect sectors|In the peer boundary convention each compatible sector has 2g+max(0,(u+o)/2−1) logical qubits. Even disk with two unmatched vertices has two sectors and no internal qubit.|new/correspondences/22/Boundary.md
factory|Eight raw states|Eight raw CCZ states suffice for the stated accepted Steane service. Eight uses are necessary in the stated exact single diagonal layer.|new/protected-realization/physical/VERIFIED.md""".splitlines()
nodes=[]
def add(tip,line):
    i,t,s,p=line.split('|')
    git('cat-file','-e',tip+':'+p)
    nodes.append(dict(id='closing6-'+i,title=t,statement=s,status='Peer statement, selected passages at closing pin',source='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+tip+'/'+p))
for e,line in zip(events,claims,strict=True):
    add(e['tip'],line)
    assert line.split('|')[-1] in e['paths']
add('76dbd9d73b7e1512726ed192987ba284b0ac640c','xii|Neutral program tariff|At the even helper cut without added entanglement, M classical values and quantum dimension Q achieve fidelity min(1,MQ/256) with unrestricted reads.|new/joint-acquisition-frontier/core-concordance-v1/PARITY-DESCENT-AND-COHERENT-RECOVERY.md')
print('closing',len(tips),'tips',len(events),'intervals',len({c for e in events for c in e['commits']}),'commits',sum(len(e['paths']) for e in events),'paths by head')
data=dict(events=events,nodes=nodes,edges=[])
Path('late.json').write_text(json.dumps(data,indent=1,ensure_ascii=False)+'\n')
