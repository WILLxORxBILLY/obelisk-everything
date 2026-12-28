#!/usr/bin/env python3
"""Deterministic voxel quadrature of union of cone-to-cell tent shadows.

This is a worked illustrative top-down scenario, not empirical calibration.
"""
import json, pathlib, math, datetime, hashlib
import numpy as np
P=pathlib.Path(__file__).resolve().parent
w=json.loads((P.parent/'pair-input'/'WORKING-STORY.json').read_text())
mp=json.loads((P/'MAP.json').read_text())
# (height, degrees, departure): immutable bases; absent cells activate on birth.
base={
'C00':(.18,90,.20),'C01':(.22,105,.19),'C02':(.12,110,.22),'C03':(.20,220,.30),
'C04':(.78,20,.18),'C05':(.77,45,.18),'C06':(.72,0,.18),'C07':(.76,200,.20),
'C08':(.83,75,.23),'C09':(.53,155,.22),'C10':(.68,315,.16),'C11':(.55,270,.38),
'C12':(.55,290,.20),'C13':(.47,95,.70),'C14':(.18,110,.18),'C15':(.55,70,.17),
'C16':(.46,205,.20),'C17':(.12,180,.50)}
birth={'C11':5,'C12':7,'C13':6,'C14':10,'C15':11,'C16':3,'C17':11}
exit_after={'C13':6}
# Updates persist until a later update, independent changes let us see shear.
updates={
1:{'C00':(.18,90,.25),'C02':(.12,110,.35),'C03':(.20,220,.46)},
2:{'C04':(.78,25,.26),'C05':(.80,50,.28),'C06':(.75,5,.24),'C07':(.79,195,.31)},
3:{'C05':(.83,40,.30),'C07':(.82,210,.33),'C09':(.55,170,.30)},
4:{'C03':(.20,230,.68),'C09':(.58,175,.48),'C02':(.12,115,.42),'C04':(.82,25,.30)},
5:{'C10':(.70,320,.23)},
6:{'C08':(.86,75,.23)},
7:{'C02':(.12,120,.50),'C09':(.58,165,.43)},
8:{'C04':(.82,55,.28),'C09':(.58,145,.38),'C07':(.82,195,.31)},
9:{'C03':(.22,240,.25),'C08':(.86,65,.11),'C09':(.60,125,.18),'C12':(.58,285,.13),'C07':(.82,190,.24)},
10:{'C01':(.23,95,.13),'C02':(.12,105,.30),'C00':(.18,95,.18)},
11:{'C03':(.22,230,.31),'C09':(.60,115,.19),'C16':(.50,190,.23)} }
why={
'C00':('material access to actual instruction','district-delivered output','uneven access compared with A'),
'C01':('classroom teaching is an embodied output','lessons are produced locally','fit of actual teaching to accessible accountable education'),
'C02':('staff and materials are material provisioning','procurement supports locally produced lessons','resource fit, not expense alone'),
'C03':('translation is an embodied access service','family participation supplies locally situated input','barriers to accessible participation'),
'C04':('adoption authority constitutes decision order','general authority linked to district decisions','compatibility of the operational authority rule'),
'C05':('inquiry is an order-guiding educational norm','general inquiry principle directed toward instructional output','fit of the articulated inquiry principle'),
'C06':('safeguarding is an educational duty','general student-protection principle','fit of the articulated protection principle'),
'C07':('parental review defines participation authority','district-specific authority linked to local practice','fit of review as articulated, not dissent'),
'C08':('disclosure sets a constitutive accountability duty','district-facing public decision output','fit of the articulated disclosure duty, not the scandal itself'),
'C09':('hearing procedure mediates norms and operations','local decision process and district outputs','fit of actual procedural access and decision rules'),
'C10':('received standards prescribe educational duties','general guidance entering the district','fit of received guidance relative to A'),
'C11':('received interventions affect procedures, not all practices','advocacy and legal advice enter as input','fit of the specific received claims, not outsider identity'),
'C12':('audit procedure is an institutional bridge','evidence received to produce oversight','fit of the oversight design and practice'),
'C13':('the represented omission is a specific administrative action','withheld estimate affects a district output packet','hypothetical placeable action-level departure, not the fact of scandal itself'),
'C14':('alternative assignment is a classroom implementation','district-produced instruction','fit of the implemented alternative with accessibility'),
'C15':('annual review is a continuing institutional practice','district produces an accountability report','fit of the actual review practice'),
'C16':('watchdog monitoring is a civic practice','district-specific input to decisions','fit of monitoring as practiced relative to A'),
'C17':('family exit is an embodied access/participation change','district-specific departure from provision','hypothetical fit of district-access outcome; not assumed motive or apathy')}
states=[]
cur=base.copy()
for i in range(12):
 cur.update(updates.get(i,{})); entries=[]
 for c in sorted(base):
  if i<birth.get(c,0) or i>exit_after.get(c,99): continue
  h,t,d=cur[c]; r=1-h+d; x=r*math.cos(math.radians(t)); z=r*math.sin(math.radians(t))
  assert 0<=h<1 and d>=0 and abs(math.hypot(x,z)-(1-h+d))<1e-10
  entries.append({'id':c,'h':h,'theta_degrees':t,'d':d,'x':x,'z':z,
                  'rationale_h':why[c][0],'rationale_theta':why[c][1],'rationale_d':why[c][2]})
 states.append(entries)
# Region equals union over cells of conv(reference cone, each single cell).
# At height y, a tent cross-section is disks centered lambda*(x,z), radii
# (1-y)-lambda*(1-h), 0<=lambda<=min(y/h,(1-y)/(1-h)).
# Membership is minimization of squared distance minus squared radius over lambda.
def integrate(N):
 xy=np.linspace(-1.8,1.8,N,endpoint=False)+(3.6/N)/2
 X,Z=np.meshgrid(xy,xy,indexing='xy'); norm2=X*X+Z*Z
 # sectors: global, output, local, input centered at 0,90,180,270.
 sector=np.floor(((np.degrees(np.arctan2(Z,X))%360)+45)/90).astype(int)%4
 unit=(3.6/N)**2/N; results=[]
 for cells in states:
  band=np.zeros(3); sect=np.zeros(4)
  for k in range(N):
   y=(k+.5)/N; B=1-y; outside=norm2>B*B; covered=np.zeros_like(outside)
   for c in cells:
    h=c['h']; x=c['x']; z=c['z']; a=1-h; R2=x*x+z*z; den=R2-a*a
    if den<1e-13: continue # d=0 tent adds no gap
    L=min(y/h if h>0 else 1.0,(1-y)/a,1.0)
    lam=np.clip((X*x+Z*z-B*a)/den,0,L)
    q=norm2-2*lam*(X*x+Z*z)+lam*lam*R2-(B-lam*a)**2
    covered |= q<=0
   gap=covered & outside
   bi=min(int(y*3),2); band[bi]+=gap.sum()*unit
   for s in range(4): sect[s]+=(gap & (sector==s)).sum()*unit
  results.append({'total':float(band.sum()),'bands':band.tolist(),'sectors':sect.tolist()})
 return results
coarse=integrate(90); fine=integrate(130)
assert all(v['total']>=0 for v in fine)
# Discrete convergence check: signs are reported as stable only when both grids agree.
def sign(x,tol=1e-6): return 'up' if x>tol else 'down' if x< -tol else 'same'
for i,m in enumerate(mp['moments']):
 m['illustrative_cells']=states[i]
 m['illustrative_tent_gap']=fine[i]
 m['coarse_tent_gap']=coarse[i]
 m['illustrative_grid_resolution']=130
 if i:
  fd=fine[i]['total']-fine[i-1]['total']; cd=coarse[i]['total']-coarse[i-1]['total']
  m['illustrative_whole_gap_direction']=sign(fd) if sign(fd)==sign(cd) else 'grid_sensitive'
  m['illustrative_delta']=fd; m['coarse_delta']=cd
 else: m['illustrative_whole_gap_direction']='baseline_only'
mp['illustrative_geometry']={'status':'explicit fictional counterfactual, not a calibrated or empirically fitted representation',
 'drawing':'union of per-cell tents conv(cone, cell), not convex hull across cells',
 'quadrature':'midpoint voxel grid; x,z in [-1.8,1.8], h in [0,1]; N=130 per axis, comparison N=90; one cell tent union per moment; gap excludes cone',
 'bands':'lower h in [0,1/3), middle [1/3,2/3), upper [2/3,1]',
 'sectors':'four centered angular quadrants around global 0, output 90, local 180, input 270 degrees',
 'caveats':'Grid disagreement makes a direction grid-sensitive; agreement is numerical convergence evidence, not a rigorous error bound. Cell coordinates are top-down stipulations, not partner output.',
 'births':birth,'exit_after':exit_after,'cell_placement_provenance':'explicit proposed coordinates, not empirical measurements',
 'action_C13':'An M06 representation of an earlier omission, not ongoing misconduct; its d assumes placeability, which remains disputed.'}
mp['unresolved'].append('Illustrative top-down numeric placements and the partner bottom-up numeric map are independent; numerical agreement has not been checked.')
(P/'MAP.json').write_text(json.dumps(mp,indent=2,ensure_ascii=False)+'\n')
# Compose human-readable moment calculations and change the preliminary all-undetermined language.
r=(P/'REPORT.md').read_text()
r=r.replace('For each moment, all gap tendencies are *underdetermined* unless the conditional premise is explicitly imposed; births and stronger claims do not themselves produce larger volume. No coordinates, gap integration, L3 or V are computed in this top-down report.',
'''Narrative alone leaves every direction underdetermined; the next section imposes an explicit provisional cell map and calculates the tent union to make testable predictions. Births and stronger claims do not themselves produce larger volume. Coordinates and the resulting gap are illustrative, not measured or agreed by the partner; neither L3 nor V is computed because a normalization and a reconciled map remain unselected.''')
r=r.replace('**Whole-gap direction:** underdetermined.', '**Whole-gap direction from narrative alone:** underdetermined; see the explicit worked calculation below.')
r=r.replace('No coordinates, gap integration, L3 or V are computed in this top-down report.','The worked example below computes a provisional tent gap, but not L3 or V.')
r=r.replace('Thus no L3 or V is supplied.', 'An illustrative gap was calculated above, but no L3 or V is supplied.')
r=r.replace('No external sources, volume computations, empirical instruments or partner agreement are asserted.', 'No external historical sources, empirically calibrated volumes, empirical instruments or partner agreement are asserted.')
r=r.replace('No normalization or measured endpoint volume has been selected.', 'No normalization or empirically measured endpoint volume has been selected.')
shapes=[
'The baseline is widest in the middle band by volume; no previous record establishes a neck or rebound.',
'A lower/middle swelling accompanies access and resource departures, with added local and input gap; this is not a moral ranking.',
'All three height bands expand, including the upper band as competing inquiry and family duties differentiate; no distinct split is established.',
'The output sector contracts slightly while local and input regions expand: a conditional sector shear rather than a rigid widening.',
'The lower band and the input/local sectors swell most, expressing family-access bottlenecks alongside the authorization dispute.',
'The input sector grows strongly as external arguments are received; upper obligations cast shadows into lower heights under this tent rule.',
'The temporary action produces an output-facing bulge across the bands in this example; it is not evidence that every accountability norm moved out.',
'The prior output bulge retracts after the action cell exits, though the input region grows slightly as audit begins; this is sectoral redistribution, not uniform healing.',
'The local region contracts while output grows: authority and agenda reorient in a differential shear, not rotation of the entire configuration.',
'Local and input regions contract substantially as notice, access, hearing and oversight improve; a local narrowing is supported here but is not universal.',
'Lower/output gap contracts with changed instruction and materials; upper gap changes little, showing implementation can move separately from constitutive claims.',
'The lower local region rebounds outward as family exit is represented; this does not prove collapse or erase the continuing review and oversight.'
]
transitions=[
'Baseline: instruction C01 and material allocation C02 sit low and output-facing; authority C04 and duties C05–C08 sit higher. This is maintained provision, not an empty system.',
'Access trouble pushes C03 outward while material availability C02 also moves outward; concrete family access is a practical constraint on the higher claim that schooling is accessible.',
'The proposal makes inquiry C05 and review C07 more explicitly constitutive and changes authority C04. Their rivals compete to direct what teachers may teach, while the old lesson C01 remains in place.',
'Coalitions express inquiry and review as duties, and the hearing procedure C09 moves toward district-specific decisions. Monitoring C16 begins: organized claims now seek agenda access, not a generic rotation of all cells.',
'Overloaded translation C03 and hearing access C09 move outward. Decisions about who may speak and staff allocation connect higher authority claims to actual family access and teacher time.',
'Received outside arguments C11 add an input-facing tent; state guidance C10 also changes. Their proposed duties can influence what the board considers, while old classroom teaching stays fixed.',
'The observed withholding action C13 is provisionally placeable and briefly adds a mid/output shadow; the disclosure duty C08 becomes more explicitly constitutive but its d is not increased merely because the duty was violated.',
'The action C13 leaves the present configuration; audit C12 begins. Interim purchases C02 remain constrained: the upper obligation to investigate now consumes practical resources and changes mid-band oversight.',
'New decision authority C04 turns toward output and C09 shifts as elected members reassign the agenda. This models upper/middle shear while old classroom C01 persists; no person is positioned at the apex.',
'Audit and oversight lead to revised notice, disclosure and review: C03, C08, C09 and C12 move inward. That stipulated reform connects constitutive duties to translated access and an actual procedure, not merely a new slogan.',
'Instruction C01, provision C00 and materials C02 improve relative to A in this stipulated configuration, while alternative-assignment practice C14 is born. Higher policy compromise changes lower classroom work, though it does not make everyone agree.',
'Annual review C15 and family exit C17 appear, while C03 and watchdog C16 shift. Durable oversight feeds back into practical access; some exit is a material consequence, not proof of apathy.' ]
section='''## Worked top-down prediction: an explicit tent-union simulation

The preceding conditional prose is the unconditional narrative-level judgment. Here is one concrete, testable scenario, not an empirical reconstruction or a claim that the bottom worker selected these coordinates. The complete h/θ/d coordinates, Cartesian coordinates, identity rationales and births/exits for **every** represented cell at every moment are in MAP.json. I use the working spine's C00–C17, not the top seed's conflicting IDs. All cells lie outside or on the cone, h<1. C13 is a representation *at discovery* of a past omission, present only M06; its positive d assumes it is placeable, an unresolved judgment rather than a moral score.

For each cell form the tent **conv(reference cone, that cell)** and take the **union** of those individual tents. This is not the convex hull of the cells and does not bridge cells. Subtract the cone and integrate over h∈[0,1], x,z∈[−1.8,1.8] using deterministic midpoint voxels. The displayed values use a 130³ grid; a 90³ grid checks the sign of each change. Matching signs are numerical evidence, not a rigorous error bound. Bands are h<1/3, 1/3≤h<2/3, and h≥2/3. Sector wedges are centered on global, output, local and input. Gap values are dimensionless illustrative volumes, not observations, L3 or V. All directional commitments below are conditional on these coordinates and this drawing.

'''
for i,m in enumerate(mp['moments']):
 f=fine[i]; c=coarse[i]; direction=m['illustrative_whole_gap_direction']; band=f['bands']; sec=f['sectors']
 bandstr=', '.join(f'{s} {v:.4f}' for s,v in zip(('lower','middle','upper'),band))
 sectstr=', '.join(f'{s} {v:.4f}' for s,v in zip(('global','output','local','input'),sec))
 if i:
  changes=[f['bands'][j]-fine[i-1]['bands'][j] for j in range(3)]
  signed=', '.join(f'{s} {v:+.4f}' for s,v in zip(('lower','middle','upper'),changes))
  sector_changes=[f['sectors'][j]-fine[i-1]['sectors'][j] for j in range(4)]
  sector_signed=', '.join(f'{s} {v:+.4f}' for s,v in zip(('global','output','local','input'),sector_changes))
  m['illustrative_band_delta'] = dict(zip(('lower','middle','upper'),changes))
  m['illustrative_sector_delta'] = dict(zip(('global','output','local','input'),sector_changes))
  statement=f"**Whole gap {direction}**: {f['total']:.4f} (Δ {m['illustrative_delta']:+.4f}; coarse Δ {m['coarse_delta']:+.4f}). Band changes: {signed}. Sector changes: {sector_signed}."
 else: statement=f"**Baseline gap:** {f['total']:.4f}; no prior direction."
 m['illustrative_shape_interpretation']=shapes[i]
 section+=f"### {m['id']} — {m['title']}\n\n{transitions[i]} {statement} Bands: {bandstr}. Sectors: {sectstr}. {shapes[i]}\n\n"
section+='''These calculations establish a conditional sign for this particular numeric example, not a robust sign from the narrative alone. Two bands can move in opposite directions, and the sectors' volumes need not track each other. Compare the band deltas rather than inferring a single neck, split or closed loop from the storyline. A reported *grid-sensitive* transition is not assigned a sign. Rotation and shear are meaningful shifts among obligations, inputs, outputs and local decisions; they are not decorative rotation. Rival coordinate choices and alternative drawing rules can yield different signs.

'''
marker='## Counterexamples and checks a simulator must meet'
assert marker in r
r=r.replace(marker,section+marker)
(P/'REPORT.md').write_text(r)
(P/'MAP.json').write_text(json.dumps(mp,indent=2,ensure_ascii=False)+'\n')
# Validate all numerics and mark actual tests; fresh COMPLETE only after final artifacts exist.
assert len(mp['moments'])==12 and all(len(m['illustrative_cells'])>=11 for m in mp['moments'])
assert all(abs(sum(m['illustrative_tent_gap']['bands'])-m['illustrative_tent_gap']['total'])<1e-9 for m in mp['moments'])
assert all(abs(sum(m['illustrative_tent_gap']['sectors'])-m['illustrative_tent_gap']['total'])<1e-8 for m in mp['moments'])
assert all(m['illustrative_whole_gap_direction'] in ('baseline_only','up','down','same','grid_sensitive') for m in mp['moments'])
agreement=json.loads((P/'STORY-AGREEMENT.json').read_text())
assert agreement['working_story_sha256']==hashlib.sha256((P.parent/'pair-input'/'WORKING-STORY.json').read_bytes()).hexdigest()
required=['STORY-SEED.md','STORY-SEED.json','PHASE1.json','REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json','build_phase2.py','illustrative_geometry.py']
assert all((P/f).is_file() for f in required)
complete=json.loads((P/'COMPLETE.json').read_text()); complete['files']=required+['COMPLETE.json']
complete['checks_actually_run'] += ['illustrative coordinate domains and reconstruction for every cell at every moment','executed per-cell tent union midpoint quadrature at 90^3 and 130^3 grids','verified bands and sectors sum to whole gap','recorded grid sign agreement or sensitivity at each transition']
complete['not_run']=['formal quadrature error bounds','comparison with bottom worker coordinate/domain checks','peer acceptance or joint reconciliation','empirical validation','L3 normalization or V calculation']
complete['unresolved']=mp['unresolved']; complete['completed_at_utc']=datetime.datetime.now(datetime.timezone.utc).isoformat()
(P/'COMPLETE.json').write_text(json.dumps(complete,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({'totals':[round(a['total'],5) for a in fine], 'directions':[m['illustrative_whole_gap_direction'] for m in mp['moments']], 'coarse_deltas':[round(mp['moments'][i].get('coarse_delta',0),5) for i in range(12)], 'fine_deltas':[round(mp['moments'][i].get('illustrative_delta',0),5) for i in range(12)],'cell_counts':[len(s) for s in states]},indent=2))
