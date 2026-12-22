#!/usr/bin/env python3
"""Generate and validate illustrative BLM bottom-up coordinates, not measurements."""
import json, math, hashlib
from pathlib import Path

D=Path(__file__).resolve().parent
W=D.parent/'pair-input'/'WORKING-STORY.json'
expected='a2c8b315ad1ecda80fdfb6a2c01fa15fd198c2da512d927ddd7fdeddb301fadc'
assert hashlib.sha256(W.read_bytes()).hexdigest()==expected
working=json.loads(W.read_text()); agreement=json.loads((D/'STORY-AGREEMENT.json').read_text())
# keyframes (index,h,theta,d,note). Coordinates are jointly stipulated illustrations.
# Cxx is retained from our frozen bottom seed; added C18/C19 preserve partner distinctions.
cells=[
('C00','Resident mutual-aid provisioning','resource practice','Low h: hands-on provision; theta local/input: receiving and circulating supplies; d: stipulated degree of fit to protecting life.',[(0,.18,205,.12,'Pre-existing practical neighborhood help.'),(2,.20,225,.08,'Emergency supply receipt is foregrounded.'),(4,.18,205,.10,'Neighborhood provision persists after immediate emergency.'),(9,.19,210,.10,'Continued modeled local care; scale unmeasured.')]),
('C01','Resident immediate emergency-response demand','situated claim','Mid-low h: a request for response, not the whole safety order; local/output: resident-origin demand; d: provisional fit with protection and accountability.',[(0,.32,145,.15,'Routine resident need.'),(2,.36,125,.20,'Publicly expressed emergency needs become more salient.'),(6,.34,145,.16,'Needs persist amid ballot dispute.'),(9,.33,155,.17,'Requests continue, specific prevalence unknown.')]),
('C02','Protest and memorial practice','action','Low-to-middle h: embodied public assembly plus its communicative purpose; local/output: locally produced appeal; d: stipulated compatibility, not crowd size or peacefulness.',[(0,.28,130,.14,'Earlier local accountability assemblies represented as same broad practice.'),(2,.34,105,.10,'Public accountability demands foregrounded in local action.'),(4,.36,110,.11,'Claims persist into policy contest.'),(9,.30,135,.13,'Residual commemorative and protest practice stipulated, not attendance measured.')]),
('C03','Local Black-led organizer accountability demand','normative claim','Upper-middle h: normative accountability standard, specifically articulated, not A itself; local/output: organizing claim; d: stipulated fit, no assumed movement unanimity.',[(0,.68,135,.12,'Existing accountability organizing.'),(2,.72,110,.10,'Specific accountability claims become public.'),(4,.80,100,.13,'Claims contend in institutional design.'),(7,.76,125,.15,'Implementation remains a concern.'),(9,.74,135,.15,'Claim persists; prominence unknown.')]),
('C04','Local non-police crisis-response service practice','service practice','Low h: actual response provision; local/input: meeting local calls; d: stipulated relation to safe and accountable response.',[(0,.20,205,.18,'Generic pre-existing non-police help, not the later city program.'),(4,.26,190,.15,'Service alternatives gain a policy-facing role, as modeling premise.'),(7,.30,205,.14,'The city behavioral crisis-response team launched in December 2021; it exemplifies the practice, not a claim the same program existed at M00.'),(9,.27,205,.14,'Practice persists in scenario, magnitude unknown.')]),
('C05','MPD street-response practice','institutional action','Low h: operational patrol and response; local/output: locally delivered service and enforcement; d: stipulated compatibility uncertainty given agency findings, not a blanket moral label for officers.',[(0,.20,150,.38,'Existing street response; alleged harm predates trigger.'),(2,.22,125,.48,'Emergency response and scrutiny foregrounded, not a numerical index of violence.'),(5,.24,150,.43,'Ongoing response under scrutiny.'),(8,.27,150,.36,'Scenario assumes some rule linkage after settlement, not proof of compliance.'),(9,.25,155,.37,'Practical response remains; actual fit unknown.')]),
('C06','Police-union job-protection position','organized claim','Upper-middle h: terms of institutional roles and obligations; local/output: articulated local employment claim; d: uncertain relation to A, not union membership as blame.',[(0,.58,125,.28,'Existing employment-protection position.'),(4,.67,105,.34,'Job and institutional role become policy-contested in scenario.'),(6,.65,125,.31,'Continued position after the ballot.'),(9,.60,130,.29,'Continuity stipulated; source on specific claims still needed.')]),
('C07','City executive safety mandate','institutional norm','High h: executive interpretation of the governing safety mandate; global/output mix: system-wide municipal framework made operational; d: illustrative fit, not authority or virtue.',[(0,.78,50,.28,'Existing citywide mandate.'),(3,.80,65,.30,'Executive rule output responds to state order and local crisis.'),(6,.79,55,.28,'Mandate persists after charter defeat.'),(8,.84,60,.22,'Settlement changes duties attached to citywide mandate in scenario.'),(9,.82,65,.23,'Implementation remains open.')]),
('C08','Council budget and charter-making practice','institutional action','Middle-high h: allocating authority and resources, rather than an officeholder; output/global: municipal rule production; d: assumed fit not determined by vote.',[(0,.64,75,.24,'Routine municipal rule-making.'),(4,.74,85,.27,'Budget and structural design foregrounded.'),(6,.76,80,.26,'Charter question reaches vote; this cell is not the vote itself.'),(8,.78,65,.22,'City adopts settlement terms; output remains distinct from compliance.'),(9,.72,75,.23,'Implementation and budget work continue.')]),
('C09','Replacement and reallocation proposal','constitutive proposal','High h: proposed governing architecture; local/output mix: local proposal for new safety order; d: stipulated relation to A, not a measure of ideological extremity.',[(0,.65,135,.20,'Pre-existing reform/alternative organizing mapped to this broad proposal with uncertain continuity.'),(4,.84,95,.16,'Replacement design becomes a municipal contest.'),(6,.82,115,.18,'Ballot route fails; proposal itself remains present.'),(9,.72,135,.20,'Proposal persists as a possibility; actual salience unknown.')]),
('C10','Reform-with-policing proposal','constitutive proposal','High h: design for accountable retained policing; global/output mix: municipal rule-making; d: provisional fit, not pro-police membership.',[(0,.69,70,.26,'Existing reform and retention position.'),(4,.78,65,.24,'Reform competes with replacement.'),(7,.81,55,.22,'State findings frame reform negotiation.'),(8,.84,65,.20,'Settlement adds formal duties to the scenario.'),(9,.80,70,.21,'Application rather than assumed success.')]),
('C11','Locally received oversight and investigation practice','institutional practice','Middle-high h: procedures judging conduct against rules; initially local/input, briefly global/input at M05, returning local/input: received state and federal scrutiny combined with local processing; d: stipulated fit, not judicial truth.',[(0,.54,235,.30,'Preexisting local oversight; no claim that 2020 state case existed already.'),(3,.64,260,.24,'State charge and temporary order enter locally.'),(5,.70,275,.22,'Federal investigation is newly received.'),(7,.76,260,.19,'State findings and settlement principles feed local process.'),(9,.76,255,.18,'Continued oversight modeled; effectiveness unmeasured.')]),
('C12','Locally received national solidarity and framing','input practice','Middle h: receipt and translation of national claims, not the entire national movement; initially local/input, global/input at M03 and M05, then local/input at M09; d: stipulated local fit.',[(0,.43,245,.20,'Prior national-to-local movement exchange.'),(3,.52,290,.17,'Outside framing enters local conversations.'),(5,.48,275,.20,'National and local agendas remain distinguishable.'),(9,.43,260,.21,'Continuing connection stipulated, strength not quantified.')]),
('C13','Locally received and allocated outside donations','resource practice','Low h: allocation rather than governing doctrine; input/local: resources enter and are routed locally; d: hypothetical compatibility, not dollar volume.',[(0,.18,225,.18,'Generic preexisting outside support, amount and recipients unknown.'),(3,.25,255,.17,'Incoming donations and local allocation foregrounded, details unverified.'),(7,.22,230,.20,'Assumed continued support; actual allocation unknown.'),(9,.20,225,.20,'Residual practice is a scenario, not funding data.')]),
('C14','Locally received national nonprofit racial-justice claims','normative input','Upper-middle h: interpretation of broader racial-justice norms, not a nonprofit as such or all BLM; global/input: national claim received locally; d: assumed relation to A.',[(0,.59,310,.16,'Pre-existing national framing received locally.'),(3,.67,300,.15,'Local reception is foregrounded.'),(6,.68,315,.19,'Local ballot debate and outside framing remain distinct.'),(9,.61,310,.19,'Continuity and local reception unmeasured.')]),
('C15','Local business recovery and provisioning','resource practice','Low h: supply, employment and neighborhood recovery; local/input: serving situated needs; d: hypothetical compatibility, not inferred from property damage.',[(0,.18,190,.18,'Routine local provisioning.'),(2,.20,205,.23,'Emergency and disruption affect the practice; no damage-to-d formula.'),(4,.22,185,.20,'Recovery supplies and services in scenario.'),(9,.20,190,.19,'Routine provisioning persists; individual businesses may differ.')]),
('C16','Opposition to restructuring proposal','organized claim','Upper-middle h: challenge to a proposed institutional arrangement, not necessarily A; mostly local/output, slightly global/output at M06: opposition expressed through local policy process; d: hypothetical and not determined by dissent.',[(0,.57,105,.26,'Existing retention concern represented as a broad claim, not all no voters.'),(4,.72,95,.29,'Specific replacement plans produce competing safety claims.'),(6,.76,85,.27,'Question 2 vote defeats one route; claim persists.'),(9,.64,105,.27,'Ongoing contest modeled without claiming uniform motivation.')]),
('C17','State settlement compliance duties received locally','institutional norm','High h: enforceable local obligations under the specific state agreement; global/input mix: court order received as system-wide legal authority and translated into city rules; d: provisional relation to A, not evidence of compliance.',[(8,.85,325,.14,'Specific 2023 state settlement order first exists in this model.'),(9,.83,330,.16,'Duties continue; implementation not assumed complete.')]),
('C18','Police crowd-response practice','institutional action','Low h: concrete crowd management, distinguished from patrol; local/output: local enforcement response; d: illustrative uncertain fit, no automatic equation from protest violence.',[(0,.20,145,.36,'General prior crowd-response capacity, not a 2020 event.'),(2,.24,115,.49,'Specific emergency response at demonstrations foregrounded.'),(4,.22,140,.41,'Return to broader crowd-response practice, not demonstrated improvement.'),(9,.20,150,.39,'Practice remains possible; usage and conduct not inferred.')]),
('C19','2021 Question 2 ballot vote','bounded action','Mid h: concrete democratic act implementing a specific charter route; output pole: public decision produced in Minneapolis, with no local/global tilt in this stipulation; d: neutral illustrative fit, not ballot result.',[(6,.48,90,.20,'2021 specific vote represented at its moment; preceding campaigning is not this cell and occurred earlier.')])
]

moments=working['moments']; ids=[m['id'] for m in moments]; assert ids==[f'M{i:02}' for i in range(10)]
coords_by_m={mid:[] for mid in ids}; outcells=[]
for cid,name,kind,rationale,keys in cells:
    assert len(keys)>0 and all(keys[i][0]<keys[i+1][0] for i in range(len(keys)-1))
    # Cell present from first to last anchor, inclusive. Only specific event C19 exits;
    # for all others endpoint anchors explicitly fix represented window.
    anchors=[]
    for i,h,t,d,note in keys:
        anchors.append({'moment_id':ids[i],'h':h,'theta_degrees':t,'d':d,'interpretation':note})
    record={'id':cid,'meaning':name,'kind':kind,'axis_rationale':rationale,'birth':ids[keys[0][0]],'last_present':ids[keys[-1][0]],'birth_exit_evidence':'Representation window, not necessarily historical origin or institutional extinction.' if cid!='C19' else 'This label names the 2021 ballot route at the sampled vote only; its subsequent absence is not disappearance of organizers or ideas.', 'keyframes':anchors,'coordinate_status':'illustrative_semantic_scenario_not_empirical_measurement'}
    outcells.append(record)
    for n in range(keys[0][0],keys[-1][0]+1):
        for a,b in zip(keys,keys[1:]):
            if a[0]<=n<=b[0]:
                frac=(n-a[0])/(b[0]-a[0]); h=a[1]+frac*(b[1]-a[1]); d=a[3]+frac*(b[3]-a[3]); delta=(b[2]-a[2]+180)%360-180; t=(a[2]+frac*delta)%360; break
        else: h,t,d=keys[0][1:4]
        r=1-h+d; x=r*math.cos(math.radians(t)); z=r*math.sin(math.radians(t))
        coords_by_m[ids[n]].append({'cell_id':cid,'h':round(h,9),'theta_degrees':round(t,9),'d':round(d,9),'x':round(x,9),'z':round(z,9),'status':'stipulated_interpolated' if n not in [k[0] for k in keys] else 'stipulated_keyframe'})

mp={'system_boundary':working['boundary']+' External institutions are not occupants: C12–C14 and C17 represent locally received claims, funding, or duties.',
'candidate_A':working['candidate_A'], 'invocations':[{'id':'I01','candidate_A':working['candidate_A'],'moments':ids,'L1':'unknown; scenario conditionally assumes one fixed reference for geometry, does not claim observed operativity','L2':'unknown in all historical windows','L3':'unknown; no envelope volume or normalization computed','reading_V':'not asserted; cannot assign a State Law verdict while L1 is unknown'}],
'coordinate_convention':{'axes':'(x,h,z); global=0°, output=90°, local=180°, input=270°','formula':'r=1-h+d; x=r*cos(theta); z=r*sin(theta); h in [0,1), d >= 0','mapping_status':'analyst-stipulated scenario, not empirical coordinates','interpolation':'Linear in h and d by ordinal moment index, and linear by shortest angular arc; endpoints included. These are discrete illustrative snapshots, not a model of historical time or dynamics. C19 exists at M06 only. No extrapolation outside each label’s stated sample interval.'},
'cells':outcells,'moments':[], 'sources':[{'id':'S1','url':'https://www.justice.gov/d9/2023-06/minneapolis_findings_report.pdf','scope':'DOJ 2023 executive summary and background: conviction, investigation, staffing'},{'id':'S2','url':'https://vote.minneapolismn.gov/results-data/election-results/2021/ballot-questions/','scope':'official 2021 ballot wording and result'},{'id':'S3','url':'https://www.minneapolismn.gov/resident-services/public-safety/police-public-safety/investigations-settlement-agreement/investigations/mdhr/','scope':'state charge, order, findings and settlement timeline'},{'id':'S4','url':'https://turtleroad.org/2020/07/07/minneapolis-uprising/','scope':'local testimony and mutual aid, situated participant perspective'},{'id':'S5','url':'https://www.mprnews.org/story/2021/08/31/the-yes-4-minneapolis-charter-amendment-explained','scope':'campaign coalitions and differing positions'},{'id':'S6','url':'https://www.minneapolismn.gov/media/-www-content-assets/documents/BCR-Infographic-2.2.22.pdf','scope':'city unarmed behavioral crisis-response program launch and operation'}],
'uncertainty':'All positions and interpolation are illustrative; factual sources do not validate h/theta/d, availability or direction. The cell vocabularies are composite representation choices, not group membership or measured prevalence. Historical L2 and all gap values are unknown.'}
for m in moments:
    mm={k:m[k] for k in ['id','title','date_or_stage']}; mm.update({'story':next(a['story'] for a in agreement['moments'] if a['id']==m['id']),'historical_status':'source-anchored event with interpretive and scenario elements; see report','activation_L2':None,'coordinates':coords_by_m[m['id']]}); mp['moments'].append(mm)
(D/'MAP.json').write_text(json.dumps(mp,indent=2,ensure_ascii=False)+'\n')

# Independently check each materialized coordinate and exact domain/axis rules.
errors=[]; count=0; seen=[]
if len(outcells)!=len({c['id'] for c in outcells}): errors.append('duplicate cell ID')
if [m['id'] for m in mp['moments']]!=ids: errors.append('moment mismatch')
if [m['id'] for m in agreement['moments']]!=ids: errors.append('agreement mismatch')
for m in mp['moments']:
    mid=m['id']; local=[]
    for c in m['coordinates']:
        count+=1; cid=c['cell_id']; local.append(cid); h,t,d,x,z=(c[k] for k in ('h','theta_degrees','d','x','z')); r=math.hypot(x,z)
        if not(0<=h<1): errors.append(f'{mid}/{cid}: invalid h')
        if not(0<=t<360): errors.append(f'{mid}/{cid}: invalid theta')
        if d<0: errors.append(f'{mid}/{cid}: negative departure')
        if r < 1-h-2e-9: errors.append(f'{mid}/{cid}: cone interior')
        if abs(r-(1-h+d))>2e-9: errors.append(f'{mid}/{cid}: radius')
        if abs(x-(1-h+d)*math.cos(math.radians(t)))>2e-9 or abs(z-(1-h+d)*math.sin(math.radians(t)))>2e-9: errors.append(f'{mid}/{cid}: angular/cartesian mismatch')
        if cid not in {o['id'] for o in outcells}: errors.append(f'{mid}/{cid}: unknown label')
    if len(local)!=len(set(local)): errors.append(f'{mid}: duplicate present ID')
    seen.append(set(local))
for c in outcells:
    present=[i for i,s in enumerate(seen) if c['id'] in s]
    expected_present=list(range(ids.index(c['birth']),ids.index(c['last_present'])+1))
    if present!=expected_present: errors.append(c['id']+': transition/birth/exit mismatch')
    for k in c['keyframes']:
        p=next(q for q in mp['moments'][ids.index(k['moment_id'])]['coordinates'] if q['cell_id']==c['id'])
        if any(abs(p[field]-k[field])>1e-8 for field in ('h','theta_degrees','d')): errors.append(c['id']+': keyframe mismatch')
cardinals={}
for name,t,x0,z0 in [('global',0,1,0),('output',90,0,1),('local',180,-1,0),('input',270,0,-1)]:
    x,z=math.cos(math.radians(t)),math.sin(math.radians(t)); cardinals[name]={'theta':t,'x':round(x,12),'z':round(z,12),'pass':abs(x-x0)<1e-12 and abs(z-z0)<1e-12}
    if not cardinals[name]['pass']: errors.append(name+': angular convention')
# Check the common misconception via real A-centered vectors for these actual cells at M06.
m6=mp['moments'][6]['coordinates']; a=next(x for x in m6 if x['cell_id']=='C09'); b=next(x for x in m6 if x['cell_id']=='C16')
dot=a['x']*b['x']+a['z']*b['z']+(1-a['h'])*(1-b['h'])
validation={'status':'pass' if not errors else 'fail','working_story_sha256':expected,'moments_checked':len(ids),'cell_labels_checked':len(outcells),'coordinates_checked':count,'keyframes_checked':sum(len(c['keyframes']) for c in outcells),'checks':['unique stable IDs','agreement/working moment correspondence','all coordinate domains and surface exclusion','every Cartesian coordinate and angle convention','all keyframe values','contiguous declared presence and transitions','cardinal azimuth directions'],'cardinals':cardinals,'dot_product_example':{'moment':'M06','cell_a':'C09','cell_b':'C16','A_centered_dot':round(dot,9),'interpretation':'Negative alone indicates formal geometric opposition; result not a verdict about political opponents.'},'errors':errors}
(D/'VALIDATION.json').write_text(json.dumps(validation,indent=2)+'\n')
print(json.dumps(validation,indent=2)); raise SystemExit(bool(errors))
