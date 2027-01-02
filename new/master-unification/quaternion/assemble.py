"""Merge existing source graphs. The atlas embeds only the finite controls it uses."""
import json,graphlib
from pathlib import Path
def read(f):return json.loads(Path(f).read_text())
nodes=[];edges=[]
for folder in ['../recorder','peers','fusion','tomography','closing']:
    part=read(folder+'/graph.json')
    for v in part['nodes']:
        if not v['source'].startswith('http'):
            v['source']=folder+'/'+v['source']
            assert Path(v['source'].split('#')[0]).exists(),v
        nodes.append(v)
    edges.extend(part['edges'])
def add(i,title,s,path='MACHINE.md',e='Written proof and finite controls'):
    nodes.append(dict(id=i,title=title,statement=s,source=path,status=e))
add('pad4','Reversible extension','All 120 transports force four oriented cases over every grade. They suffice on the two changing slots, giving 480 cases.')
add('repair4','The lost orientation','The old conditional command fails on exactly 48 newly admitted cases. The missing product Jt can be added in 216 turns.')
add('packet4','One clean packet','The repaired packet restores the controller, the regular reference and the 16-dimensional data on both coherent branches. It uses 21,968 controller attempts with tracker.')
add('simple4','Negative sector','The full sharp menu generates all real matrices on the 240-dimensional negative sector.')
add('braid4','A shared tag fails','Constant Z tags of any width cannot achieve scalar squares and silent commutators together with all projective hot braids.')
add('cycle4','Eleven comparisons','The quaternion cycle detects the pulled-back cubic on each of the 6,720 ordered charged hot pairs. The cochain itself is not strictly invariant.','FRAME.md')
add('small4','Fixed phase reference','A scalar attachment for the half-cubic needs at least eight distinguishable positions. Three bits attain it with a hyperbolic representative.','FRAME.md')
add('transport4','Full movement','A transported sharp position register costs 256 dimensions. The next possible size is 512, which suffices for the actual central displacement.','FRAME.md')
add('joint4','One reference','The joint marked, sharp and fully transported service needs 512 reference dimensions and 8,192 real dimensions with data. A common signed regular frame attains both.')
add('orient4','Seven orientations','Seven distinct nonzero internal twists are necessary and sufficient to cover all quaternion planes by their untwisted restrictions.','OBLIGATIONS.md')
add('defect4','Relative closure','Does a coherent attachment on the compensated group satisfy orientation reversal, graded recoupling and the independent nappe slant?','OBLIGATIONS.md','Open interface')
add('source4','Physical pulse','What source-bound operation realizes the relative phase and reversal on the same recipient, ruling out an escaped hit copy?','README.md','Open interface')
add('reverse4','Forward-only reversal','A charged step takes five positive pulses to reverse with its exact sign. Three suffice up to a central minus.','FORWARD.md')
add('loop4','Clean tomography','With a separate exact return after every setting, all 100 coordinates need 30 positive pulses. Five balanced loops attain the bound on every start.','FORWARD.md')
for r in """reverse4 loop4 obstruction Each useful setting must make a positive identity loop of at least six pulses.
to4-pareto loop4 resource The four-panel exclusion applies to the setting seen at each cut.
joint4 loop4 construction Signed regular transport, data and controller return on the same instruction stream.
pad4 reverse4 construction Preserve the entire oriented fibre when changing the order of the helpers.
loop4 source4 unresolved The coherent return does not unmeasure a spent specimen.
core3 pad4 construction Retain the old silent fibre and transport it.
pad4 repair4 construction Test the conditional command on all attainable new starts.
repair4 packet4 construction Synchronize the corrected K with both conditional rotations.
meter3 packet4 resource Each monitored contact must retain its hit until the meter unwinds.
pad4 simple4 implication Generate all diagonal grade projections and transport the base algebra.
prot3 braid4 obstruction A fifth silent actor contradicts a common flip.
ref3 fu4-frame instantiation The fusion quartet has one missing dual coordinate.
ref3 braid4 obstruction Hot braids impose equal flips on the entire connected bank.
pe4-q to4-split instantiation The two commuting cell algebras determine the permitted panel.
pe4-q fu4-adj construction Cross the two fusion pairs at their shared quaternionic plane.
pe4-anom cycle4 instantiation Substitute every actual hot pair and compare two representatives.
cycle4 small4 obstruction A stabilizer with a quaternion plane cannot have a scalar attachment.
small4 transport4 resource Charge separately for every image of a projected stabilizer.
transport4 joint4 resource A complete covariant frame has no dimension strictly between 256 and 512.
pe4-sharpport joint4 resource The 377-dimensional bound falls in the forbidden interval.
fu4-frame joint4 construction Borrow the central register bit and correct the actual data on both branches.
fu4-nap joint4 resource A commuting additional nappe needs two copies of the full service.
to4-pareto joint4 construction All three frontiers recover the 136 real symmetric coordinates.
pe4-nest end4-actor resource The missed grade 95 uniquely restores the four-turn game optimum.
pe4-sharpport end4-one implication Generate all sharp symmetric grades from one read.
end4-one joint4 resource One common nonconstant sharp grade read suffices for the overlap bound.
end4-desc braid4 shared-lemma Positive production relates the sign choices of different actors.
end4-comp orient4 construction Restrict each orientation to the planes on which its character vanishes.
pe4-third cycle4 shared-lemma The signed cycle has zero integer boundary.
pe4-five defect4 unresolved Degree three gives no degree-five extension.
pe4-seam defect4 obstruction No naive embedding identifies the two central operations.
pe4-super defect4 unresolved An anti-automorphism and multiplicative square root impose different laws.
orient4 defect4 unresolved Different orientation systems do not glue automatically.
end4-anom defect4 obstruction The abelian restriction kernel changes under twisting.
joint4 source4 unresolved Sharp algebraic capacity assumes a calibrated phase interaction.
packet4 source4 unresolved A returning endpoint does not certify an issued pulse.
bridge3 source4 unresolved Liveness is an independent physical question.""".splitlines():
    a,b,t,c=r.split(' ',3)
    edges.append(dict(zip(('from','to','type','claim'),[a,b,t,c])))
ids={v['id'] for v in nodes}
assert len(ids)==len(nodes)
sort=graphlib.TopologicalSorter()
for a in ids:sort.add(a)
for e in edges:
    assert e['from'] in ids and e['to'] in ids,e
    sort.add(e['to'],e['from'])
level={}
for v in sort.static_order():level[v]=max([0]+[1+level[e['from']] for e in edges if e['to']==v])
g=dict(nodes=nodes,edges=edges,level=dict(sorted(level.items())))
Path('graph.json').write_text(json.dumps(g,indent=1,ensure_ascii=False)+'\n')
print(len(nodes),'statements',len(edges),'typed links, acyclic, longest path',max(level.values()))
if Path('template.html').exists():
    m=read('data/machine.json')
    small={k:m[k] for k in ('G','rows','charts','cycle','spin','cases','maps','failed')}
    obj=[g,small,read('tomography/panels.json'),read('data/packet.json'),read('data/prices.json')]
    obj[2]['schemes']['clean']=read('data/roster.json')
    Path('atlas.html').write_text(Path('template.html').read_text().replace('/*DATA*/',json.dumps(obj,ensure_ascii=False,separators=(',',':')).replace('</','<\\/')))
