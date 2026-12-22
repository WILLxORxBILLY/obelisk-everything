#!/usr/bin/env python3
"""Reproducible illustrative cell placements and sector-column gap diagnostic.

This is an explicit application-only drawing, not an implementation or adoption
of the Obelisk candidate sector rule. See CONDITIONAL-GEOMETRY.md.
"""
import hashlib, json, math
from pathlib import Path

ROOT = Path(__file__).resolve().parent
WORK = ROOT.parent / 'pair-input' / 'WORKING-STORY.json'
raw = WORK.read_bytes()
assert hashlib.sha256(raw).hexdigest() == '3655ef9d02c27029dabbc4df0b08c328fa6f05dd003ac373ac1676f232fb1014'
w = json.loads(raw)
# id -> (height, azimuth degrees, departure, concise semantic rationale)
BASE = {
'C00':(.82,0,.05,'Gospel-wide order; highly constitutive, small stipulated departure.'),
'C01':(.82,180,.07,'Congregational accountability as local order; small departure.'),
'C02':(.82,160,.08,'Pastoral mandate as local governing authority.'),
'C03':(.50,180,.09,'Elders allocate and oversee the congregation budget.'),
'C04':(.50,35,.10,'Sermon practice mixes wider gospel teaching with output.'),
'C05':(.15,90,.07,'Worship as an enacted output of the church.'),
'C06':(.15,155,.10,'Pantry delivery mixes local care with public output.'),
'C07':(.15,85,.18,'Organized evangelism output; inactive until pilot.'),
'C08':(.50,235,.10,'Budget allocation combines local needs and incoming resources.'),
'C09':(.15,260,.10,'Recruitment receives volunteers for local practices.'),
'C10':(.15,180,.10,'Material upkeep of this congregation building.'),
'C11':(.15,110,.08,'Youth ministry is an enacted service/output.'),
'C12':(.50,280,.08,'External scripture and training enter the congregation.'),
'C13':(.82,170,.08,'Member governance procedures constitute local authority.'),
'C14':(.50,175,.28,'Role sanction is a local institutional enforcement practice.'),
'C15':(.50,165,.07,'Local member care is organized practice.'),
'C16':(.15,280,.09,'Giving commitments supply resources to the church.'),
'C17':(.82,190,.10,'Mandate revision is local constitutive rulemaking.')}
# Absent cells are genuine absences in this representative model; no zero cell.
ABSENT_INIT={'C07','C14','C17'}
# Changes apply cumulatively from each moment onward. A present cell keeps the
# same phenomenon, while new/returning organized activity has explicit presence.
CHANGES={
'M00':{},
'M01':{'C09':{'d':.20},'C10':{'d':.16}},
'M02':{'C02':{'d':.12}},
'M03':{'C04':{'h':.58,'theta':75,'d':.22},'C02':{'d':.16}},
'M04':{},
'M05':{'C02':{'h':.90,'d':.28},'C13':{'d':.22},'C09':{'d':.22}},
'M06':{'C07':{'present':True},'C14':{'present':True},'C06':{'d':.23},'C08':{'d':.24},'C16':{'d':.20}},
'M07':{'C14':{'d':.18},'C06':{'d':.18},'C13':{'d':.14},'C02':{'h':.86,'d':.26}},
'M08':{'C02':{'h':.94,'d':.42},'C04':{'h':.63,'d':.28}},
'M09':{'C02':{'h':.82,'d':.13},'C14':{'present':False},'C04':{'h':.50,'theta':35,'d':.12},'C16':{'d':.55},'C09':{'d':.50},'C07':{'present':False}},
'M10':{'C02':{'d':.09},'C17':{'present':True},'C07':{'present':True,'d':.12},'C09':{'d':.22},'C06':{'d':.25},'C16':{'d':.22}},
'M11':{'C09':{'d':.16},'C06':{'d':.18},'C16':{'d':.16},'C17':{'present':False}}}
NOTES={
'M00':('Ordinary covenant and governance coexist with maintained care, output and received resources.','A representative baseline is not itself a prior-to-current change.'),
'M01':('Recruitment and maintenance departure are stipulated to increase as unfilled care commitments and overdue upkeep depart from the faithful-care reference; shortages alone would not prove that judgment.','A local/input lower bulge represents those particular constraints; no upper crisis is implied.'),
'M02':('C02 changes under the newly negotiated mandate; d rises slightly in this example because its discretionary scope remains ambiguous against accountable discernment.','A small upper local rise describes a constitutive vulnerability, not elevation of the pastor as a person.'),
'M03':('Teaching C04 rotates from a gospel-wide/output blend toward mission output and its assigned departure rises because the practice is stipulated to neglect an agreed care obligation, not because evangelism is wrong.','The sermon-cell sector migration is a real semantic change; it is not a rigid spin.'),
'M04':('A resource transfer is proposed but not enacted; this deliberately holds all currently placed cells fixed.','The target moves in the story, but the present configuration and gap stay identical in this constructed comparison.'),
'M05':('Mandate C02 and decision procedure C13 depart further as actual rival enforcement practices contest the prior accountable process; recruitment is more strained.','The upper local expansion represents claims made binding over budget and roles; it is not a headcount of elites.'),
'M06':('The board-authorized pilot transfers resources, sanctions are imposed, and depleted gifts and care practices have stipulated departures.','The upper mandate is carried into middle enforcement and lower provision; the added mid local/input and lower local/input/output areas make the mechanism visible.'),
'M07':('Minimum pantry funding and agreed approval procedure reduce the stipulated departures of care and governance, though the pastor only partly accepts.','This conditional narrowing is caused by explicitly changed placements and overlap under the diagnostic, not by a vote being inherently restorative.'),
'M08':('The pastor refuses the adopted restriction while still claiming some congregational accountability in this principal placement; C02 departure rises sharply and teaching departs further.','An upper local lobe captures contested constitutive authority and a mid output lobe captures how sermons mobilize mission. The alternative reading makes the claim unplaceable rather than merely farther out.'),
'M09':('The proper removal vote precedes pastor/minority exit; C14 and the pilot cease, C02 persists through vacancy, C04 returns to a gospel-wide blend, while fewer gifts and recruits strain commitments.','Upper and mid areas shrink while lower input expands: the split sorts authority but depletes material capacity. Net direction is a computed property, not a moral verdict.'),
'M10':('Interim leaders revise the mandate, restore limited outreach and restart a smaller pantry. Care departure rises during the short restart before recovery.','Rewritten upper governance, renewed output and constrained local material care can pull different bands in opposing directions.'),
'M11':('Recruitment, gifts and pantry commitments partially stabilize and active mandate revision ends.','A rebound in lower provision and end of the revision event can narrow the diagnostic without returning the story or all coordinates to baseline.')}
SHAPES={
'M00':{'pattern':'multi-band baseline','meaning':'Coexisting covenant, governance and provision; no prior whole-gap direction.'},
'M01':{'pattern':'lower local/input bulge','meaning':'Represented unmet upkeep and recruitment commitments move the material footprints.'},
'M02':{'pattern':'upper local bulge','meaning':'An ambiguous mandate is a governing-ought vulnerability, not a high-ranking person.'},
'M03':{'pattern':'differentiated rotation and shear','meaning':'C04 turns from 35 to 75 degrees and rises from .50 to .58 while other cells do not rigidly rotate; teaching shifts from global principle toward produced mission.'},
'M04':{'pattern':'unchanged configuration','meaning':'Proposed transfer is a target and no placed cell moves.'},
'M05':{'pattern':'upper/lower differential expansion','meaning':'Binding authority and provision have distinct trajectories; C02 rises to .90 as the mandate claim becomes more constitutive.'},
'M06':{'pattern':'middle/lower bulge','meaning':'A high-level authority decision is enacted through sanction, pilot, budget and resource practice.'},
'M07':{'pattern':'middle/lower local narrowing','meaning':'The assumed protected floor and compromise lower those footprints; upper gap is unchanged through overlap.'},
'M08':{'pattern':'upper local and middle output expansion','meaning':'The mandate rises to .94 and the decision refusal acts through teaching; the competing order is conditionally placeable.'},
'M09':{'pattern':'upper/middle narrowing with lower input bulge','meaning':'Removal and exit reduce governing footprints but leave a larger shortage of received gifts and recruits, increasing this whole gap.'},
'M10':{'pattern':'lower input rebound','meaning':'Replacement recruitment and gifts improve assumed fulfillment of obligations even while pantry output remains constrained.'},
'M11':{'pattern':'partial recovery, not return','meaning':'Recruited support and service stabilize but overall gap remains above M00.'}}
BANDS={'lower':(0.0,1/3),'middle':(1/3,2/3),'upper':(2/3,1.0)}
SECTORS={'global':0,'output':90,'local':180,'input':270}
WIDTH=math.pi/2

def sector(theta):
    return list(SECTORS)[int(((theta+45)%360)//90)]
def band(h):
    return next(k for k,(a,b) in BANDS.items() if a <= h < b)
def area_int(radius,lo,hi):
    # 0.5 * angular width * integral (r^2 - cone-radius^2)_+ dh
    start=max(lo,1-radius)
    if start>=hi: return 0.0
    return WIDTH/2*(radius*radius*(hi-start)-((1-start)**3-(1-hi)**3)/3)
def volume(states):
    out={b:{s:0.0 for s in SECTORS} for b in BANDS}
    for b,(lo,hi) in BANDS.items():
        for s in SECTORS:
            rs=[1-c['h']+c['d'] for c in states.values() if c['present'] and band(c['h'])==b and sector(c['theta'])==s]
            out[b][s]=area_int(max(rs),lo,hi) if rs else 0.0
    return out
def sign(v,eps=1e-10): return 'up' if v>eps else 'down' if v < -eps else 'same'
def r9(v): return round(v,9)
def t9(d): return {k:r9(v) for k,v in d.items()}
state={k:{'h':v[0],'theta':v[1],'d':v[2],'present':k not in ABSENT_INIT} for k,v in BASE.items()}
moments=[]; prev=None
for m in w['moments']:
    mid=m['id']; before={k:dict(v) for k,v in state.items()}
    for cid,change in CHANGES[mid].items(): state[cid].update(change)
    cells=[]
    for cid,c in state.items():
        if not c['present']: continue
        h,theta,d=c['h'],c['theta'],c['d']; r=1-h+d; a=math.radians(theta)
        assert 0<=h<1 and 0<=theta<360 and d>=0 and r>=1-h-1e-12
        cells.append({'id':cid,'h':h,'theta_degrees':theta,'d':d,'r':r9(r),'x':r9(r*math.cos(a)),'z':r9(r*math.sin(a)),'band':band(h),'sector':sector(theta),'base_meaning':BASE[cid][3]})
    vols=volume(state); bands={b:sum(v.values()) for b,v in vols.items()}; sectors={s:sum(vols[b][s] for b in BANDS) for s in SECTORS}; total=sum(bands.values())
    if prev is None: bd=sd=None; delta=None; direction='baseline'
    else:
        bd={b:bands[b]-prev['bands'][b] for b in BANDS}; sd={s:sectors[s]-prev['sectors'][s] for s in SECTORS}; delta=total-prev['total']; direction=sign(delta)
    changes=[]
    for cid,ch in CHANGES[mid].items():
        changes.append({'cell':cid,'before':before[cid] if before[cid]['present'] else None,'after':dict(state[cid]) if state[cid]['present'] else None,'fields_changed':list(ch)})
    moment={'id':mid,'title':m['title'],'date_or_stage':m['date_or_stage'],'prior_moment':None if prev is None else prev['id'],'evidential_status':'fictional story and illustrative assumed placements; computed for this diagnostic only','population_and_placement_changes':changes,'story_meaning':NOTES[mid][0], 'morphology_interpretation':NOTES[mid][1], 'shape_prediction':SHAPES[mid], 'neck_or_split':'No neck or topological split is inferred from band/sector totals; any such appearance needs a rendering and connectedness test.', 'cells':cells,
       'upper':{'gap':r9(bands['upper']),'change':None if bd is None else r9(bd['upper']),'direction':None if bd is None else sign(bd['upper'])},
       'middle':{'gap':r9(bands['middle']),'change':None if bd is None else r9(bd['middle']),'direction':None if bd is None else sign(bd['middle'])},
       'lower':{'gap':r9(bands['lower']),'change':None if bd is None else r9(bd['lower']),'direction':None if bd is None else sign(bd['lower'])},
       'sectors':{s:{'gap':r9(sectors[s]),'change':None if sd is None else r9(sd[s]),'direction':None if sd is None else sign(sd[s]),'height_breakdown':{b:r9(vols[b][s]) for b in BANDS}} for s in SECTORS},
       'whole_gap':{'value':r9(total),'change':None if delta is None else r9(delta),'direction':direction,'conditional_on':'same illustrative sector-column diagnostic and stipulated coordinates','rival_possibility':'Different defensible placements, overlap, cell identity, or another eligible drawing may change the direction; without coordinates the story alone does not determine it.'}}
    moments.append(moment); prev={'id':mid,'bands':bands,'sectors':sectors,'total':total}
result={'system':w['system'],'boundary':w['boundary'],'candidate_A':w['candidate_A'],
'invocation':{'A_fixed':True,'L1':'stipulated operative for continuing church M00–M11','L2':'0.8 stipulated per window, not inferred','M08_placeability':'principal reading assumes challenge to specific decision while claiming accountable discernment; if accountability categorically rejected, placeability is unresolved and a different A may require separate invocation','L3':'not computed; normalization not selected','V':'not computed'},
'coordinate_semantics':{'h':'0 material, 1 constitutive, cells h<1; does not encode status','theta_degrees':'global 0, output 90, local 180, input 270; sector nearest cardinal with boundaries ±45','d':'stipulated departure relative to this A, only after placeability; not disagreement or scarcity alone','r':'1-h+d','cartesian':'x=r*cos(theta), z=r*sin(theta)'},
'drawing':{'name':'illustrative sector-column diagnostic','status':'explicit application-only example; NOT an adoption or a claim to implement the canonical sector, tent, Minkowski, or fin candidate','formula':'At each band and quarter-turn sector let R be max(1-h_i+d_i) over its present cells. Add points in that sector and band with 1-h <= r <= max(1-h,R). Union with cone; empty sectors add no region. Integrate 1/2 * sector_angle * integral(max(0,R^2-(1-h)^2)) dh.','angular_width_radians':WIDTH,'bands':BANDS,'no_hull_bridge':True,'limitations':'Stepwise constant radial columns are coarse and can exaggerate one cell across a whole quadrant; gaps are illustrative display units, not measured quantities, and drawing cannot be treated as settled theory.'},
'cells':[{'id':cid,'meaning':next(x['meaning'] for x in w['cells'] if x['id']==cid),'baseline_h_theta_d':list(BASE[cid][:3]),'explanation':BASE[cid][3]} for cid in BASE],
'moments':moments,
'counterexamples':['A rigid azimuthal quarter-turn of all cells permutes sectors and preserves total diagnostic volume, while meaning changes; story trajectories are not rigid.','One band can narrow while another broadens. M09 is a computed example; whole sign depends on summed magnitudes.'],
'unresolved':['Actual social measurement and placeability of the categorical M08 claim.','Partner signoff, independently specified coordinates and cell lifecycles.','This application-only diagnostic is not an adopted candidate drawing or empirical volume.','No L3 normalization, dynamics, or empirical activation instrument is selected.']}
(ROOT/'MAP.json').write_text(json.dumps(result,indent=2,ensure_ascii=False)+'\n')
lines=['# Conditional geometry: explicit simulation commitments','','This is a deliberately coarse, reproducible **sector-column diagnostic**, not the implemented or adopted tent/sector candidate. It is a drawing assumption for this illustrative case only. Radius in each band and cardinal sector is the maximum cell radius in that band/sector; add the region between the cone and this radius, clipped where the cone is wider. The four disjoint angular sectors are each 90°. There is no convex hull bridge. A cell can influence a whole quadrant; this intentionally crude projection must not be mistaken for empirical measurement. See `build_conditional_map.py` for the exact integral and `MAP.json` for all 18 cell identities, individual present-cell coordinates at every moment, sector values and deltas.','', 'L2 = 0.8 is a separately stipulated system scalar for each window; A is assumed operative. Values below are raw volumes of this illustration, **not L3 or V**, because no normalization is selected. The narrative alone does not determine these signs; these signs do follow from this explicit invented configuration and drawing.','', '| ID | whole gap | change | upper Δ | middle Δ | lower Δ | whole direction |','|---|---:|---:|---:|---:|---:|---|']
for m in moments:
    f=lambda v: '—' if v is None else f'{v:+.6f}'
    lines.append('| {} | {:.6f} | {} | {} | {} | {} | {} |'.format(m['id'],m['whole_gap']['value'],f(m['whole_gap']['change']),f(m['upper']['change']),f(m['middle']['change']),f(m['lower']['change']),m['whole_gap']['direction']))
lines+=['','## Causal/semantic reading by transition','']
for m in moments: lines.append('**'+m['id']+' — '+m['title']+'.** '+m['story_meaning']+' '+m['morphology_interpretation'])
lines+=['','## Bounds and alternatives','','These movements are explicitly stipulated compatibility judgments, not automatic consequences of budget cuts, sincere disagreement, or sanctions. A different semantically justified departure, overlapping footprint or drawing can reverse a sign. An exact equal-volume semantic rotation is obtained by shifting every θ by +90° under this diagnostic: heights and departures stay fixed, sector columns permute, and volume stays equal. This is a counterexample, not the actual differentiated church trajectory. No 180° azimuth alone proves formal opposition. If the pastor categorically rejects congregational accountability, the main map\'s placeability stipulation fails; a distinct invocation may be needed rather than changing the apex in place.']
(ROOT/'CONDITIONAL-GEOMETRY.md').write_text('\n'.join(lines)+'\n')
print('moments',len(moments),'cells',len(BASE),'trajectory records',sum(len(m['cells']) for m in moments))
for m in moments: print(m['id'],m['whole_gap']['value'],m['whole_gap']['change'],m['whole_gap']['direction'],*[m[b]['direction'] for b in ('upper','middle','lower')])
