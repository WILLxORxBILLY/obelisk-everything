#!/usr/bin/env python3
"""Illustrative top-down FBI tent storyboard; not historical measurement."""
import json, math, pathlib, hashlib
import numpy as np

ROOT=pathlib.Path('/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031')
HERE=ROOT/'fbi/top'
workpath=ROOT/'fbi/pair-input/WORKING-STORY.json'
work=json.loads(workpath.read_text())
sha=hashlib.sha256(workpath.read_bytes()).hexdigest()
assert sha=='b673b1b7ce6a4dd741b703787cd82fadd5c75dfc0ae49ebdcab02f562d9a1196'
# h, theta, d: semantic placements are invented scenario inputs, NOT data.
base={
'C00':(.90,0,.025),'C01':(.80,330,.16),'C02':(.78,15,.06),
'C03':(.68,35,.12),'C04':(.34,220,.08),'C05':(.28,230,.06),
'C06':(.24,130,.08),'C07':(.22,255,.055),'C08':(.68,300,.30),
'C09':(.77,350,.04),'C10':(.72,5,.05),'C11':(.25,120,.50),
'C12':(.22,175,.045),'C13':(.66,285,.06),'C14':(.52,275,.15),
'C15':(.82,330,.08),'C16':(.88,50,.06),'C17':(.12,145,.08),
'C18':(.15,210,.025),'C19':(.44,260,.08)}
# C08 is this selected committee-accusation activity, not McCarthy's life;
# C11 is covert disruption practice, distinct from the named program.
first={'C08':2,'C11':4,'C14':8,'C15':10,'C16':11}
last={'C08':3}
D={
'C01':[.16,.18,.35,.26,.40,.42,.52,.56,.52,.42,.35,.25],
'C03':[.12,.14,.16,.17,.37,.46,.55,.60,.58,.46,.38,.20],
'C04':[.08,.12,.15,.15,.20,.25,.32,.36,.36,.29,.25,.18],
'C11':[None,None,None,None,.50,.65,.85,.95,.90,.40,.42,.30],
'C14':[None,None,None,None,None,None,None,None,.15,.18,.22,.17],
'C15':[None,None,None,None,None,None,None,None,None,None,.08,.08],
'C16':[None,None,None,None,None,None,None,None,None,None,None,.06],
'C08':[None,None,.30,.10,None,None,None,None,None,None,None,None]}
T={
'C01':[330,330,315,330,345,350,355,355,345,335,325,320],
'C03':[35,35,35,35,55,65,70,75,75,60,50,45],
'C04':[220,225,230,230,225,220,215,210,220,225,235,240],
'C11':[None,None,None,None,110,115,120,125,125,120,115,110],
'C14':[None,None,None,None,None,None,None,None,280,275,280,285],
'C15':[None,None,None,None,None,None,None,None,None,None,325,330],
'C16':[None,None,None,None,None,None,None,None,None,None,None,45],
'C08':[None,None,305,315,None,None,None,None,None,None,None,None]}
# narratives are mechanism claims of the hypothetical mapping, not facts proven
shape_hypotheses=[
'Uneven baseline footprint: global/input authorization and local/input work coexist; no baseline direction.',
'Broader maintained footprint; capacity links governing criteria with processing, not necessarily rank.',
'Upper global/input lobe grows as senatorial pressure enters; lower local sector can narrow.',
'Upper input lobe contracts while the lower apparatus remains; this is a selective rebound, not reset.',
'Output/local protrusion appears alongside global/output authorization: differentiated policy-to-practice shear.',
'Output-side bulge grows as separate cases are represented by one composite practice; no program-count inference.',
'Upper authorization and lower interventions widen in unequal sectors, a meaning-bearing slant rather than rigid spin.',
'Output-weighted bulge persists as maintained operations and information flows reproduce the configured state.',
'Input-sector lobe broadens while whole gap falls; the FBI file and press disclosure are distinct cells.',
'Output/local lobe contracts under a hypothetical reduction of covert action; the cell remains present.',
'Input/global review increases against shrinking output; personnel succession alone does not entail this configuration.',
'New high global/output oversight and rule cells coexist with a smaller but nonzero operational footprint.'
]
notes=[
('Maintained loyalty references connect authority to existing file checks and employment review.','Mostly global-input normative layer; local-input file work and local-output decisions persist.'),
('Repeated case checks and employment determinations supply routine lower-layer capacity to implement the upper duty.','More local/input and local/output reach without assuming any change in national consensus.'),
('Senatorial accusations raise the competing duty claim; simulated officials pass political pressure into reporting rather than mechanically changing every cell.','Upper global/input extends and turns; field-input responds less strongly.'),
('Senate censure restricts one claimant while the capacity and files that translate security claims into cases remain.','Upper incoming pressure contracts and rotates; operational base is relatively persistent.'),
('Headquarters authorizes a new formal covert channel; field-gathered vulnerabilities supply the interventions.','A local/output lower extension appears while global/output authorization also expands.'),
('Distinct target programs multiply routes between intelligence, authorizations and action; the scenario treats each combined practice as one representative cell.','Output spreads while incoming field information stays a distinct sector; program count is not cell population.'),
('FBI mission claims identify broad movement targets; informant work and approved interventions affect association and livelihoods.','Upper global/output and lower local/output extend unevenly: a slanted policy-to-practice shear.'),
('The same machinery reproduces itself through files, proposals, secrecy, and review; trace is a transition hypothesis.','Persistent middle and lower extensions; no purge or elite-overproduction assumption.'),
('Disclosure makes internal records usable by press and future oversight. C07 remains records; C14 is a separate disclosed-information practice.','New input-facing mid-layer C14; disruption and mission extensions need not disappear.'),
('The formal program exits but C11 persists at lower illustrative departure because the Committee identified later similar acts.','Lower output contracts in the scenario, while input-facing review persists; no categorical end to covert action.'),
('New FBI directors and congressional investigators reinterpret security and bring files into review.','Input/global scrutiny and oversight are added while lower investigation and some possible disruption continue.'),
('Levi rules create prospective review constraints; agency routines and affected relationships persist.','High global/output rule gains a representative cell; a hypothetical contraction in some older practices is conditional on implementation.')]

def profile(places,nz=48,nphi=144,nmu=40):
    # Union of one-cell shadows conv(C ∪ {p}), not hull bridging cells.
    z=(np.arange(nz)+.5)/nz; phi=(np.arange(nphi)+.5)*2*math.pi/nphi
    r0=1-z; rho=np.broadcast_to(r0[:,None],(nz,nphi)).copy()
    cphi=np.cos(phi); sphi=np.sin(phi)
    for p in places:
        h,t,d=p['h'],math.radians(p['theta_deg']),p['d']; rad=1-h+d
        px,py=rad*math.cos(t),rad*math.sin(t); dot=px*cphi+py*sphi
        lm=np.minimum(1.,(1-z)/(1-h))
        if h>0: lm=np.minimum(lm,z/h)
        lm=np.clip(lm,0,1)
        mu=np.linspace(0,1,nmu)[None,:]*lm[:,None]
        rr=r0[:,None]-mu*(1-h)
        disc=rr[:,:,None]**2-(mu[:,:,None]**2)*(rad*rad-dot[None,None,:]**2)
        extent=mu[:,:,None]*dot[None,None,:]+np.sqrt(np.maximum(0,disc))
        extent=np.where((disc>=0)&(rr[:,:,None]>=0),extent,-np.inf)
        rho=np.maximum(rho,np.max(extent,axis=1))
    # Polar-cell Riemann estimate, subtract cone at the same grid (no invented exact volume).
    contribution=.5*(rho*rho-r0[:,None]**2)*(2*math.pi/nphi)/nz
    names=['global','output','local','input']
    sector_idx=((np.floor((phi+math.pi/4)/(math.pi/2)).astype(int))%4)
    band_idx=np.where(z<1/3,0,np.where(z<2/3,1,2))
    return {'total':float(contribution.sum()),
            'bands':{name:float(contribution[band_idx==i,:].sum()) for i,name in enumerate(['lower','middle','upper'])},
            'sectors':{name:float(contribution[:,sector_idx==i].sum()) for i,name in enumerate(names)}}

def sign(v,tol=1e-5):
    return 'up' if v>tol else 'down' if v<-tol else 'same_within_numerical_tolerance'

allm=[]
for i,m in enumerate(work['moments']):
    points=[]
    for c in work['cells']:
        cid=c['id']
        if i<first.get(cid,0) or i>last.get(cid,11): continue
        h,th,d=base[cid]
        if cid in D: d=D[cid][i]
        if cid in T: th=T[cid][i]
        assert d is not None and th is not None and 0<=h<1 and 0<=th<360 and d>=0
        r=1-h+d
        points.append({'id':cid,'h':h,'theta_deg':th,'d':d,'x':r*math.cos(math.radians(th)), 'z':r*math.sin(math.radians(th))})
    coarse=profile(points,48,144,40); fine=profile(points,72,216,60)
    if i:
        prev=allm[-1]['shadow_estimate']
        direction=sign(fine['total']-prev['total'])
        bands={k:sign(fine['bands'][k]-prev['bands'][k]) for k in fine['bands']}
        sectors={k:sign(fine['sectors'][k]-prev['sectors'][k]) for k in fine['sectors']}
        rival='Other semantically plausible assignments, missing cells, births/exits, or another candidate drawing can reverse this sign; it is not a historical gap estimate.'
    else:
        direction='baseline_no_prior'; bands={k:'baseline_no_prior' for k in fine['bands']}; sectors={k:'baseline_no_prior' for k in fine['sectors']}; rival='No pre-baseline volume or direction is specified.'
    allm.append({'id':m['id'],'title':m['title'],'date_or_stage':m['date_or_stage'],'prior_moment':None if i==0 else work['moments'][i-1]['id'],
      'evidential_status':'Historical events: cited in REPORT. Coordinates, tent morphology and sign: illustrative scenario, not observed or validated.',
      'story_premise':notes[i][0],'population_placement_change':notes[i][1],
      'angular_redistribution':notes[i][1], 'shape_interpretation':shape_hypotheses[i], 'representative_cells':points,
      'band_gap_tendencies':bands,'sector_gap_tendencies':sectors,'whole_gap_expectation':direction,
      'whole_gap_conditions': 'Only this fixed 20-label illustrative configuration, presences, coordinate choices and union-of-tents shadow rule. A is hypothesized fixed. Grid is numerical, not exact.',
      'rival_possibilities':rival,'shadow_estimate':fine,'coarse_shadow_estimate':coarse,
      'fine_coarse_total_abs_difference':abs(fine['total']-coarse['total'])})

# Consistency of computed sign under two resolutions; report failure, never silently adjust.
resolution_sign_checks=[]
for i in range(1,len(allm)):
    a,b=allm[i-1],allm[i]
    fine=sign(b['shadow_estimate']['total']-a['shadow_estimate']['total'])
    coarse=sign(b['coarse_shadow_estimate']['total']-a['coarse_shadow_estimate']['total'])
    resolution_sign_checks.append({'transition':a['id']+'->'+b['id'],'fine':fine,'coarse':coarse,'same':fine==coarse})

# A concrete rival: disclosure enters but every earlier cell stays put.
m07=allm[7]; m08=allm[8]
disclosure=next(p for p in m08['representative_cells'] if p['id']=='C14')
rival08=profile(m07['representative_cells']+[disclosure],72,216,60)

obj={'system':work['system'],'boundary':work['boundary'],'candidate_A':work['candidate_A'],
'invocations':[{'id':'I0','A':work['candidate_A'],'moments':'M00–M11','operativity':'historically unknown; hypothesized for this illustration; no historical V reading'}],
'coordinate_convention':{'axes':'(x,h,z); global=0°, output=90°, local=180°, input=270°','formula':'r=1-h+d; x=r*cos(theta); z=r*sin(theta); 0<=h<1, d>=0','meaning':'h material to constitutive; theta role relative to FBI-centered boundary; d departure from A, conditional on being placeable; assigned scenario values, not measured'},
'drawing':{'rule':'shadow/tent working default','definition':'union of reference cone and separate convex hulls of each cell with the cone, no cell-to-cell hull bridges','numerics':'polar-slice radial integration: 72 heights x 216 azimuths x 60 lambda fractions; coarse comparison 48 x 144 x 40; no formal error bound', 'height_bands':'lower [0,1/3), middle [1/3,2/3), upper [2/3,1]', 'sectors':'four 90-degree windows centered on each global/output/local/input axis'},
'cells':work['cells'], 'background_assumption':'All cells not listed in first/last arrays are included in all modeled snapshots at their fixed base h/theta/d; this includes representative background tasks and rights claims, not historical evidence of their exact existence at every date. Birth/exit only denotes inclusion in this scenario, not historical beginning/end.',
'scenario_presence':{'first_moment':{'C08':'M02','C11':'M04','C14':'M08','C15':'M10','C16':'M11'},'last_moment':{'C08':'M03'}},
'activation':{'historical_L2':None,'interpretation':'unknown, not opposition, attention or event counts'},'moments':allm,
'counterfactuals':[{'id':'M08-alt','premise':'Hold every M07 cell at its M07 coordinate; add the same C14 disclosure cell used in M08. Illustrative rival only, not a second historical outcome.', 'prior_moment':'M07','whole_gap_estimate':rival08['total'],'whole_gap_direction':sign(rival08['total']-m07['shadow_estimate']['total']),'band_estimates':rival08['bands'],'sector_estimates':rival08['sectors']}],
'comparison_limits':'Whole-gap signs are outputs of this deliberately complete finite illustrative configuration, not the historical FBI. Reconcile representative labels and all numeric choices with bottom-up map before merging; no assertion of identical quantitative placements.',
'checks':{'all_coordinates_valid':True,'resolution_sign_comparison':resolution_sign_checks}}
(HERE/'MAP.json').write_text(json.dumps(obj,indent=2,ensure_ascii=False)+'\n')
print('shadow scenario (fine; signed numerical prediction):')
for m in allm: print(m['id'],round(m['shadow_estimate']['total'],6),m['whole_gap_expectation'], m['band_gap_tendencies'],m['sector_gap_tendencies'],'grid-diff',round(m['fine_coarse_total_abs_difference'],7))
print('resolution sign agreement',sum(c['same'] for c in resolution_sign_checks),'/',len(resolution_sign_checks))
