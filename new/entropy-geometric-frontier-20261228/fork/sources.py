"""Receipt for the reconstructed screen blocks and the sources used here."""
from pathlib import Path
from hashlib import sha256
import re,sys
if not __debug__:raise RuntimeError("Enable assertions")
repo=Path(__file__).resolve().parents[3]
reports=repo/'recovery-20261228/reports'
core=repo/'2-core-and-proofs/20261222-repo-obelisk-v6'
archive=repo/'3-studies/gravity-and-charge/earlier/gravity-complexity'
def receipt(p):
    b=p.read_bytes()
    print(sha256(b).hexdigest(),len(b),p.relative_to(repo))
    return b
b=b''.join(receipt(reports/'RECOVERED-THREADS.md.parts'/f'{j:04}.part') for j in (1,2,3))
print('Joined',sha256(b).hexdigest(),len(b))
assert sha256(b).hexdigest()=='e02450436be628889c76b7e10701879ec8439fb4ee8c80e970812fea1487901c'
at={line[3:12]:(i,line[15:]) for i,line in enumerate(b.decode().splitlines(),1)
    if re.match(r'^## T\d\d-B\d{4} ',line)}
assert sum(k.startswith('T04-') for k in at)==297
for j,x,y in [(3,189,194),(4,1,16),(4,17,41),(4,23,26),(4,32,33),(4,42,48),(4,49,57),
              (4,58,78),(4,79,86),(4,87,98),(4,120,129),(4,213,219),(4,272,274)]:
    a,z,t=[f'T{j:02}-B{i:04}' for i in (x,y,y+1)]
    print(a,z,at[a][0],at[t][0]-1,at[a][1],at[z][1])
for name in ('Codex-midnight-to-morning-breakthrough-chain','Codex-verbatim-load-bearing-excerpts',
             'Codex-15-minute-checked-excerpts','BREAKTHROUGH-READING-MAP',
             'HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE','PROOF-BANK-AND-MEMORY-LAW'):
    receipt(reports/(name+'.md'))
for name in ('core/Obelisk/Readings/ArchimedesChart','core/Obelisk/Readings/BlochHalfBall',
             'ObeliskV6/Analysis/Information/FormEntropy','ObeliskV6/Analysis/Information/BlochBall'):
    receipt(core/(name+'.lean'))
for name in ('Cover','ThreePorts','Early','Walk','Radius','Projection','Bridge','Port'):
    receipt(archive/(name+'.lean'))
receipt(archive/'prediction.md')
receipt(archive/'hardness.md')
