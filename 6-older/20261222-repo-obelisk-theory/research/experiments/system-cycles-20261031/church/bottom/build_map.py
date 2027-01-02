#!/usr/bin/env python3
"""Reproduce the church scenario's discrete cell placements and validate them.

This is a scenario encoder and checker, not a simulation or an empirical instrument.
Run from any directory: python3 /absolute/path/to/build_map.py
"""
from __future__ import annotations
import hashlib
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent
working_path = ROOT.parent / 'pair-input' / 'WORKING-STORY.json'
raw = working_path.read_bytes()
sha = hashlib.sha256(raw).hexdigest()
assert sha == '3655ef9d02c27029dabbc4df0b08c328fa6f05dd003ac373ac1676f232fb1014'
working = json.loads(raw)

# h, degrees, departure, and distinct reasons for each of the three dimensions.
def k(m, h, theta, d, hwhy, twhy, dwhy):
    return {'moment': f'M{m:02d}', 'h': h, 'theta_deg': theta, 'd': d,
            'rationale': {'h': hwhy, 'theta': twhy, 'd': dwhy},
            'basis': 'stipulated fiction and proposed application judgment; not measured'}

# b = (id, label, kind, entry, end-exclusive, keyframes).
# The output maps sparse explicit keyframes to every discrete observation by holding
# each cell's most recent keyframe. End-exclusive 12 means it remains at M11.
b = [
('C00','Shared gospel obligation','norm',0,12,[
 k(0,.88,5,.08,'General gospel obligation defines the church order.','Universal gospel claims dominate, with a little output orientation.','Small stipulated departure: ordinary worship and service broadly enact the reference.')]),
('C01','Congregational discernment authority','norm',0,12,[
 k(0,.83,165,.09,'A rule for valid decisions is strongly constitutive.','Authority attaches to this congregation, with some output through decisions.','Shared governance is close to the specified accountability reference.'),
 k(5,.91,150,.14,'Authority becomes explicitly constitutive when the binding process is contested.','The local governance claim increasingly produces concrete rulings.','Some implementation strain is stipulated during the contested process.'),
 k(10,.87,160,.07,'A written mandate embeds the rule while leaving it highly constitutive.','Attention returns toward the continuing congregation itself.','Revised oversight is stipulated as closer to accountability, without a moral verdict.')]),
('C02','Pastoral mandate as institutional office','institution',0,12,[
 k(0,.72,135,.10,'An authorized role defines who may teach and propose programs.','The office serves local governance and produces teaching.','Its inherited terms are mostly compatible with accountable discernment.'),
 k(2,.75,130,.12,'The new call explicitly specifies role authority.','The office gives added emphasis to program delivery.','Ambiguity in the call creates a small stipulated accountability strain.'),
 k(5,.85,115,.23,'Mandate interpretation becomes a dispute over binding authority.','Authority is asserted in order to direct ministry output.','A unilateral reading strains the stated accountability reference.'),
 k(8,.88,110,.38,'Refusal makes the office claim a direct order-defining assertion.','The claim prioritizes output and action within the local church.','The claimed override is stipulated placeable but substantially less compatible.'),
 k(9,.70,145,.16,'The institutional office survives the removal with interim responsibilities.','Its interim work returns toward local governance and service.','The removal leaves unsettled terms but not an automatic new A.'),
 k(10,.76,155,.07,'The revised mandate explicitly determines future responsibilities.','New terms emphasize accountability to the continuing local congregation.','Written member oversight is stipulated to fit the candidate A more closely.')]),
('C03','Elders budget oversight','institutional practice',0,12,[
 k(0,.63,165,.12,'Budget authority binds allocation but remains operational.','Oversight concerns resources for this congregation with some output.','Ordinary accountable allocations fit the reference reasonably well.'),
 k(6,.70,135,.24,'Board authorization makes the allocation rule more consequential.','The oversight actively produces an outreach decision.','Authorizing a disputed pilot creates stipulated accountability strain.'),
 k(10,.68,155,.13,'Interim oversight explicitly implements the revised mandate.','Oversight returns toward local priorities and limited outputs.','The member-approved budget is stipulated to reduce procedural strain.')]),
('C04','Sermons and teaching','practice',0,12,[
 k(0,.55,55,.12,'Teaching expresses norms through a recurring practice.','It outputs doctrine tied to universal gospel.','Baseline teaching is stipulated broadly aligned with shared governance.'),
 k(3,.70,40,.17,'Sermons now articulate which mission should guide the whole church.','Their global gospel meaning increases relative to immediate local services.','They remain broadly placeable but partially strain the service interpretation.'),
 k(8,.78,35,.31,'Teaching now advances a binding mandate overriding a member restriction.','A universal gospel appeal dominates the offered message.','The override has a stipulated larger departure from accountable discernment.'),
 k(9,.56,65,.13,'Interim teaching returns from an overriding claim to ordinary instruction.','It produces practical teaching while retaining global gospel content.','Interim teaching no longer asserts the contested override.')]),
('C05','Worship and liturgy','practice',0,12,[
 k(0,.48,75,.08,'Ritual enacts shared faith rather than defining decision rules.','Worship is an output informed by universal belief.','Stipulated continuity makes it close to the shared reference.'),
 k(11,.45,85,.10,'The reduced schedule places emphasis on continued practical worship.','The performed service is the main output orientation.','Some disruption remains, without treating lower activity as moral failure.')]),
('C06','Pantry service','output practice',0,12,[
 k(0,.20,135,.09,'Preparing and distributing food is materially embodied.','The output addresses concrete local needs.','The service is stipulated to express the shared faith and care obligation.'),
 k(6,.20,145,.21,'Actual food distribution remains a material practice.','Scarcity makes the particular local service more salient.','Reduced provision creates a stipulated tension with the care commitment.'),
 k(7,.23,135,.15,'The protected minimum adds a governance commitment to provision.','The practice remains local delivery as well as output.','The budget floor partially addresses, but does not remove, the tension.'),
 k(10,.21,140,.19,'Rebuilding food distribution remains practical work.','The smaller pantry continues local output.','Lost staff constrain the enacted care commitment despite approved budgeting.'),
 k(11,.20,140,.16,'A stable but reduced service is materially maintained.','The service stays a local output.','Some staffing recovery modestly reduces the stipulated provision tension.')]),
('C07','Congregational outreach initiative','output practice',6,12,[
 k(6,.31,80,.15,'A pilot has actual activities and an articulated mission.','It is an outward church output with a small universal-mission component.','The mission is compatible in principle, while disputed authorization creates strain.'),
 k(7,.35,85,.13,'The limited pilot becomes part of an explicit compromise.','The activity remains a church output.','The compromise partially addresses authorization strain.'),
 k(10,.30,100,.09,'A smaller outreach operates under the revised mandate.','It remains an output with more attention to local circumstances.','Member authorization brings its practice closer to the reference.')]),
('C08','Annual budget allocation','resource practice',0,12,[
 k(0,.41,190,.11,'Allocation translates governing norms into specific resource decisions.','The budget primarily concerns local obligations and resource intake.','Baseline budget procedures are stipulated largely accountable.'),
 k(4,.48,220,.17,'A proposed budget rule brings principles to bear on resource choices.','Its orientation turns toward how volunteer and financial inputs are allocated.','The proposal creates potential rather than completed procedural strain.'),
 k(6,.52,235,.25,'The board actually implements a pilot allocation under contested authority.','Volunteer and funding inputs are redirected toward outreach.','The contested process and loss of provision create stipulated reference strain.'),
 k(7,.55,195,.15,'The protected floor and approval rule partially constitutionalize budgeting.','The budget returns toward local protection while still handling inputs.','The valid compromise reduces but does not settle the contested implementation.'),
 k(10,.47,220,.20,'Interim leaders implement a revised but resource-constrained budget.','Financial and volunteer inputs dominate the allocation problem.','Resource shortage leaves service strain even with accountable procedure.')]),
('C09','Volunteer recruitment and deployment','input practice',0,12,[
 k(0,.25,260,.13,'Recruiting and assigning volunteers is practical organization.','The emphasis is on receiving human labor.','Normal shortages modestly constrain delivery of the reference.'),
 k(1,.25,275,.20,'Finding people remains practical recruitment.','The effort turns more directly toward obtaining needed volunteers.','The thin volunteer bench makes delivery less compatible with intended service.'),
 k(6,.32,250,.25,'Recruitment and assignment now follow an explicit disputed pilot policy.','Input is still dominant but more locally allocated.','Conflicting allocation and finite labor strain both accountable service aims.'),
 k(10,.28,280,.31,'Replacing lost volunteers remains practical despite new hiring priorities.','The dominant problem is receiving replacement labor.','Departures leave a stipulated greater gap between intended and available service.'),
 k(11,.27,275,.25,'Replacement work becomes routine again.','Recruitment remains input-oriented.','Partial replacement reduces but does not erase the service constraint.')]),
('C10','Building maintenance','material practice',0,12,[
 k(0,.12,195,.12,'Repairs and upkeep are physical work.','They concern the particular local building and resource needs.','Routine maintenance has a modest resource constraint.'),
 k(1,.12,210,.21,'Repairs remain materially embodied.','The shift reflects greater local demand for repair inputs.','Repairs compete for resources needed to sustain the congregation.'),
 k(11,.12,205,.22,'Maintenance remains practical rather than a doctrinal office.','It still mixes local building needs and resource inputs.','The smaller post-split budget leaves unresolved upkeep strain.')]),
('C11','Youth ministry and curriculum','practice',0,12,[
 k(0,.34,90,.11,'Teaching young people combines practical activity and doctrine.','It is an educational output of the church.','The established curriculum is stipulated broadly compatible.'),
 k(6,.47,65,.23,'Teacher appointments make curriculum content and authority more binding.','Teaching emphasizes universal mission while remaining an output.','Exclusion from posts and disputed approval strain shared discernment.'),
 k(10,.38,95,.15,'The continuing church resumes practical curriculum under new oversight.','Education is primarily a local church output.','Revised oversight reduces procedural strain without restoring lost teachers.')]),
('C12','External scripture and training intake','input practice',0,12,[
 k(0,.52,315,.09,'Received instruction connects material study to doctrinal formation.','It mixes received input with universal scripture.','Scriptural intake is stipulated broadly supportive of the reference.'),
 k(3,.58,330,.13,'Scriptural interpretation becomes more central to mission claims.','Universal gospel orientation increases within received teaching.','Different interpretations create a small stipulated fit strain, not automatic opposition.')]),
('C13','Congregational voting and bylaw procedures','institutional practice',0,12,[
 k(0,.69,160,.08,'Bylaws set procedures for valid institutional decisions.','The procedures govern this congregation and produce decisions.','Member decision rules fit the specified accountability reference.'),
 k(5,.80,145,.18,'Procedure becomes a direct constitutional dispute.','Members seek local decisions with enforceable outputs.','The dispute exposes uncertainty in applying an otherwise compatible rule.'),
 k(7,.84,140,.11,'The valid compromise explicitly binds major transfers.','The congregation issues a local decision with practical consequences.','The adopted review rule partially resolves procedural strain.'),
 k(9,.81,150,.13,'The removal vote applies the standing institutional process.','The decisive local vote is an institutional output.','After refusal, the process remains valid but still produces disruption.'),
 k(10,.75,155,.07,'Revised procedures define future rather than emergency action.','They primarily govern the continuing local church.','The clarified process is stipulated to fit the reference closely.')]),
('C14','Coordinator role-removal sanction','institutional action',6,9,[
 k(6,.63,130,.35,'An appointment sanction enforces an authority interpretation.','The action produces a specific consequence in local ministry.','Removing a dissenter over a disputed procedure creates high stipulated accountability strain.'),
 k(8,.68,125,.39,'The sanction remains part of the authority conflict after the refusal.','The enforced consequence still affects local service output.','The unresolved sanction is increasingly strained against shared discernment.')]),
('C15','Member pastoral-care networks','practice',0,12,[
 k(0,.28,150,.10,'Care for families is a practical, recurring ministry.','Its output is directed to particular local relationships.','Care is stipulated to embody shared congregational life.'),
 k(9,.28,165,.20,'Care work continues but must handle damaged personal ties.','The emphasis turns to particular local relationships.','Strained relationships complicate the enactment of shared life.'),
 k(11,.27,155,.16,'Ongoing support becomes routine but remains constrained.','Care still combines local relationships and service.','Cross-split cooperation partially eases the stipulated tension.')]),
('C16','Gifts and giving commitments','resource practice',0,12,[
 k(0,.20,280,.11,'Regular gifts are materially embodied resource provision.','They are incoming funds with a universal-mission component.','Routine giving supports the common work with modest strain.'),
 k(9,.20,265,.28,'Remaining giving is still a material resource practice.','The church focuses on replacing lost incoming funds.','Lost gifts constrain the stipulated capacity to sustain shared services.'),
 k(11,.20,265,.24,'Regular giving continues at a smaller scale.','The orientation remains financial input.','Partial stabilization leaves a smaller but real resource constraint.')]),
('C17','Written mandate revision and succession process','institutional practice',10,12,[
 k(10,.77,155,.08,'The revision sets binding responsibilities for future pastors.','It centers the continuing congregation and its output decisions.','Explicit shared oversight is stipulated close to the candidate reference.')]),
('C18','Petition for congregational review','advocacy practice',5,8,[
 k(5,.65,150,.12,'The petition seeks an enforceable rule for review.','Its local addressee and decision output jointly matter.','Seeking member oversight is stipulated consistent with accountability.'),
 k(7,.70,135,.09,'The petition feeds into the binding member decision.','It produces a concrete procedural output for the congregation.','The approved review process more closely fits the stated reference.')]),
('C19','Pastor proposed override interpretation','norm',5,9,[
 k(5,.84,65,.25,'The claim says who can bind ministry on gospel grounds.','It joins a universal mission with the output of decisions.','The claim remains placeable on the explicit accountability-through-call interpretation, but strains member oversight.'),
 k(8,.92,40,.48,'The claim invokes overriding authority over an adopted member restriction.','Universal gospel justification dominates the decision-output orientation.','This stipulated interpretation is highly departed from A but not automatically unplaceable.')]),
('C20','Local-service stewardship interpretation','norm',0,12,[
 k(0,.72,155,.08,'The duty to care defines an obligation, not merely a pantry shift.','It stresses duties to this congregation and outputs of care.','It is stipulated strongly consistent with shared faithful life.'),
 k(5,.83,145,.12,'The duty is invoked to contest the proposed binding allocation.','The norm links local need to a practical output decision.','The norm remains compatible although its implementation is disputed.'),
 k(10,.76,155,.13,'The duty guides rebuilding a smaller service.','It again emphasizes the continuing local community.','Reduced capacity leaves some gap between obligation and implementation.')]),
('C21','Pastor-aligned organized study and recruitment','advocacy practice',5,9,[
 k(5,.49,335,.18,'Study and organizing are practices with a substantive mission claim.','Received study content and universal gospel share the orientation.','The group appeals to the reference but its asserted procedure creates some strain.'),
 k(8,.57,20,.34,'The organized group now defends the overriding mandate.','A global gospel claim dominates while its work feeds ministry output.','Its specific defense is stipulated more strained under congregational accountability.')]),
('C22','Joint review committee','institutional practice',7,9,[
 k(7,.65,165,.10,'Facilitated review organizes decision-making without itself being A.','The committee addresses this congregation with decisions as outputs.','Joint review is stipulated compatible with accountable discernment.'),
 k(8,.66,150,.20,'The committee remains but cannot secure implementation of the restriction.','Its review aims at local and output governance.','Failure to implement the agreed process produces stated procedural strain.')]),
('C23','Teacher nomination and approval process','institutional practice',0,12,[
 k(0,.58,110,.10,'Approving teachers translates rules into actual instructional roles.','The process produces teaching for the local congregation.','Routine selection is stipulated mostly accountable.'),
 k(6,.75,95,.29,'Confirmation of aligned teachers makes a scarce appointment rule binding.','The output of approved teaching is central.','Contested appointments restrict shared oversight and strain the reference.'),
 k(10,.68,120,.14,'Interim nominations follow the revised mandate.','The process produces instruction while attending to the local church.','The revised approval rule reduces but does not erase lost-capacity strain.')]),
]

stories = [
'Before the vacancy, members sustain worship, food pantry, youth work, budget and building through shared gospel commitments and routine congregational oversight.',
'Retirement, repairs and a thin volunteer bench constrain choices; the search promises renewal but leaves pastoral discretion over priorities and appointments ambiguous.',
'The congregation installs a new pastor authorized to propose programs while major decisions remain with members; the institutional office and reference persist.',
'The pastor emphasizes outward evangelism and unified leadership; elders and pantry volunteers emphasize local care and deliberation, each claiming faithful service.',
'The pastor proposes shifting pantry money and volunteer time to outreach and curriculum; opponents fear lost aid, but no transfer has yet occurred.',
'The pastor and elders contest whether the call authorizes the shift; volunteers petition for review while pastor-aligned members organize study and recruitment.',
'The board authorizes a small pilot and actual resource transfer, confirms aligned teachers, and the pastor removes a dissenting coordinator from the role, not membership; the reduced pantry remains open.',
'A facilitated joint committee reviews the dispute and members pass a compromise protecting minimum pantry funding, permitting a limited pilot and requiring approval for major transfers; the pastor accepts only part.',
'The pastor refuses the member restriction, invoking a higher gospel mandate while claiming accountability through the call and spiritual responsibility; members dispute that interpretation.',
'After a valid removal vote the pastor and a minority depart to found a fellowship, taking voluntary labor and gifts but no church property; some outreach supporters remain.',
'Interim leaders clarify the future pastoral mandate, recruit replacements, rebuild staffing for the still-operating smaller pantry and approve modest outreach.',
'A year after exit the church maintains a reduced schedule with thinner finances and fewer volunteers; strained ties remain, though some families cooperate on a town meal.'
]
assert len(b) == 24
assert len(stories) == len(working['moments']) == 12
cells=[]
for cid, name, kind, start, end, keys in b:
    assert start < end
    cells.append({'id':cid,'identity':name,'kind':kind,
                  'presence':{'first_moment':f'M{start:02d}',
                              'last_moment':f'M{end-1:02d}',
                              'first_absent_after':f'M{end:02d}' if end < 12 else None,
                              'entry':'present at baseline' if start==0 else 'born / becomes present at first_moment',
                              'exit':'explicit cessation or exit at first_absent_after' if end<12 else 'present through observation end'},
                  'keyframes':keys})

moments=[]
for i, (wm, story) in enumerate(zip(working['moments'],stories)):
    placements=[]
    for cell in cells:
        first=int(cell['presence']['first_moment'][1:]); last=int(cell['presence']['last_moment'][1:])
        if not first<=i<=last:
            continue
        key=[q for q in cell['keyframes'] if int(q['moment'][1:])<=i][-1]
        h,t,d=key['h'],key['theta_deg'],key['d']
        r=1-h+d
        placements.append({'cell_id':cell['id'],'h':h,'theta_deg':t,'d':d,'r':r,
                           'x':r*math.cos(math.radians(t)), 'z':r*math.sin(math.radians(t)),
                           'held_from_keyframe':key['moment']})
    moments.append({'id':wm['id'],'title':wm['title'],'date_or_stage':wm['date_or_stage'],
                    'status':'stipulated fictional observation','story':story,'placements':placements})

corrections=[
'Top proposed pastor retention and dissenters leaving at M08–M09; this bottom reconciliation instead retains the provisional working-spine removal and pastor-aligned exit, explicitly pending partner response.',
'Include partner-suggested succession ambiguity, aligned study and petition, joint review, limited teacher slots, and cross-split town meal at matching working-story moments.',
'No actual transfer at M04; at M06 the board authorizes and implements a small pilot and the pantry remains open at reduced capacity.',
'M07 joint committee review precedes a valid compromise vote; M10 rebuilds pantry staffing rather than reopening a closed pantry.',
'M08 pastor appeals to a higher gospel mandate while claiming accountability through the call; placeability under the fixed A is an explicitly stipulated and contestable judgment.'
]
unresolved=[
'Partner has not confirmed the mutually exclusive pastor-retained versus pastor-removed endpoint; smallest fix is explicit partner acceptance or a joint replacement of M07–M10.',
'Whether the M08 override interpretation remains placeable under this precise A; if it rejects all congregational accountability, a separately defined invocation or exclusion is required.',
'No drawing rule or gap normalization is selected; total gap, L3 and V are not calculated.',
'Illustrative numeric semantic placements and the separately stipulated activation are not empirical measurements.'
]
agreement={'working_story_sha256':sha,'status':'agree_with_corrections',
           'moments':[{'id':m['id'],'title':m['title'],'story':m['story']} for m in moments],
           'corrections':corrections,'unresolved':unresolved}

activation={'kind':'stipulated fully observed fictional window input, not measurement',
            'meaning':'Actors across the system recognize A as existential and consequential and a guiding reference for co-actors; opposition is not apathy.',
            'windows':[{'start':f'M{i:02d}','end':f'M{i+1:02d}','L1':1,'L2':0.80,
                        'L2_basis':'scenario stipulation, not inferred from attendance, votes, sentiment, resources, or coordinates'} for i in range(11)]}
map_obj={
 'title':'Church: bottom-up illustrative cell-era specification',
 'evidence_status':'synthetic narrative; proposed coordinate mapping; not empirically measured or founder-approved',
 'system':working['system'],'boundary':working['boundary'],'candidate_A':working['candidate_A'],
 'invocations':[{'id':'I01','A':working['candidate_A'],'start':'M00','end':'M11','L1':1,
                 'status':'fixed candidate A and operative L1 are stipulations; no automatic detection',
                 'placeability_assumption':'The pastor asserts accountability through call and spiritual responsibility even while refusing a particular vote. This is treated as strained but placeable. If all congregation-accountable discernment is rejected, exclude the claim or define a separate invocation.'}],
 'coordinate_convention':{'axis_order':['x','h','z'],'apex':[0,1,0],
    'r':'1 - h + d','x':'r*cos(theta_deg*pi/180)','z':'r*sin(theta_deg*pi/180)',
    'domain':'0 <= h < 1; 0 <= theta_deg < 360; d >= 0; r >= 1-h',
    'azimuth_poles_deg':{'global':0,'output':90,'local':180,'input':270},
    'meaning':'Height material to constitutive. Local/global and input/output are relative to the defined congregation. d is departure from the reference surface, not generic conflict.'},
 'trajectory_rule':'At each discrete moment, a present cell has its latest keyframe at or before the moment; hold that value until its next keyframe. No interpolation or unobserved intervening motion is specified. Absence is not a zero position.',
 'cells':cells,'moments':moments,'activation':activation,
 'gap':{'drawing':'not selected; tent/shadow is a working candidate, not adopted',
        'normalization':'not selected','endpoint_gaps':None,'L3':None,'V':None,
        'explanation':'No volume or reading is fabricated; L3 is normalized signed endpoint decrease and V requires State Law conditions.'},
 'agents':'No agent is identified with a cell or actor. Target-directed governance may act as an agent if a target and action are specified; no dynamics is claimed.',
 'source_references':['../../COMMON.md','../CASE.md','../../inputs/theory/CURRENT-POSITION.md',
                      '../../inputs/records/runs/20261030-head-handover/HANDOVER.md',
                      'STORY-SEED.md','../top/STORY-SEED.md','../pair-input/WORKING-STORY.json'],
 'unresolved':unresolved
}

def write(name,obj):
    (ROOT/name).write_text(json.dumps(obj,indent=2,ensure_ascii=False,allow_nan=False)+'\n')
write('STORY-AGREEMENT.json',agreement)
write('MAP.json',map_obj)

# Validate actual serialized files, not merely the in-memory input objects.
actual=json.loads((ROOT/'MAP.json').read_text())
ag=json.loads((ROOT/'STORY-AGREEMENT.json').read_text())
issues=[]
def check(ok,msg):
    if not ok: issues.append(msg)
expected_mids=[f'M{i:02d}' for i in range(12)]
expected_cids=[f'C{i:02d}' for i in range(24)]
check([m['id'] for m in actual['moments']]==expected_mids,'moment IDs/order')
check([c['id'] for c in actual['cells']]==expected_cids,'cell IDs/order')
check([m['id'] for m in ag['moments']]==expected_mids,'agreement moment IDs/order')
check(ag['working_story_sha256']==sha,'agreement working source hash')
check(all(a['story']==m['story'] and a['title']==m['title'] for a,m in zip(ag['moments'],actual['moments'])),'agreement and map narrative mismatch')
checks={'keyframes':0,'expanded_positions':0,'present_cell_moments':0,'transitions':0,'births':0,'cessations':0}
by_id={c['id']:c for c in actual['cells']}
for c in actual['cells']:
    first=int(c['presence']['first_moment'][1:]); last=int(c['presence']['last_moment'][1:]); keys=c['keyframes']
    idx=[int(kf['moment'][1:]) for kf in keys]
    check(idx==sorted(set(idx)),c['id']+' duplicate/out-of-order keyframes')
    check(idx[0]==first and all(first<=j<=last for j in idx),c['id']+' keyframe outside life')
    checks['births']+=int(first>0); checks['cessations']+=int(last<11)
    for kf in keys:
        checks['keyframes']+=1
        check(0<=kf['h']<1 and 0<=kf['theta_deg']<360 and kf['d']>=0,c['id']+' keyframe domain')
        check(all(isinstance(kf['rationale'].get(a),str) and kf['rationale'][a].strip() for a in ('h','theta','d')),c['id']+' missing axis rationale')
        check(all(math.isfinite(kf[a]) for a in ('h','theta_deg','d')),c['id']+' nonfinite keyframe')
for i,m in enumerate(actual['moments']):
    pos=m['placements']; ids=[p['cell_id'] for p in pos]
    expected=[c['id'] for c in actual['cells'] if int(c['presence']['first_moment'][1:])<=i<=int(c['presence']['last_moment'][1:])]
    check(ids==expected,m['id']+' lifecycle or duplicate mismatch')
    checks['present_cell_moments']+=len(expected)
    for p in pos:
        checks['expanded_positions']+=1
        c=by_id[p['cell_id']]; kf=[k for k in c['keyframes'] if int(k['moment'][1:])<=i][-1]
        h,t,d,r=p['h'],p['theta_deg'],p['d'],p['r']
        check(all(math.isfinite(p[v]) for v in ('h','theta_deg','d','r','x','z')),m['id']+' nonfinite')
        check(0<=h<1 and 0<=t<360 and d>=0,m['id']+' position domain')
        check(math.isclose(r,1-h+d,abs_tol=1e-12) and r>=1-h-1e-12,m['id']+' cone surface/interior violation')
        check(math.isclose(p['x'],r*math.cos(math.radians(t)),abs_tol=1e-12),m['id']+' x convention')
        check(math.isclose(p['z'],r*math.sin(math.radians(t)),abs_tol=1e-12),m['id']+' z convention')
        check(p['held_from_keyframe']==kf['moment'] and all(p[a]==kf[a] for a in ('h','theta_deg','d')),m['id']+' keyframe hold mismatch')
    if i:
        checks['transitions']+=1
        prev={p['cell_id'] for p in actual['moments'][i-1]['placements']}
        born=set(ids)-prev; gone=prev-set(ids)
        expected_born={c['id'] for c in actual['cells'] if c['presence']['first_moment']==m['id']}
        expected_gone={c['id'] for c in actual['cells'] if c['presence']['first_absent_after']==m['id']}
        check(born==expected_born and gone==expected_gone,m['id']+' birth/exit transition mismatch')
poles=actual['coordinate_convention']['azimuth_poles_deg']
check(poles=={'global':0,'output':90,'local':180,'input':270},'angular convention poles')
for pole,angle in poles.items():
    x=math.cos(math.radians(angle)); z=math.sin(math.radians(angle))
    expected={'global':(1,0),'output':(0,1),'local':(-1,0),'input':(0,-1)}[pole]
    check(math.isclose(x,expected[0],abs_tol=1e-12) and math.isclose(z,expected[1],abs_tol=1e-12),'pole axes '+pole)
check(len(actual['activation']['windows'])==11,'activation windows count')
for i,w in enumerate(actual['activation']['windows']):
    check(w['start']==expected_mids[i] and w['end']==expected_mids[i+1] and w['L1']==1 and 0<w['L2']<=1,'activation window consistency')
result={'status':'pass' if not issues else 'fail','checked_at_utc':__import__('datetime').datetime.now(__import__('datetime').timezone.utc).isoformat(),
        'working_story_sha256':sha,'map_sha256':hashlib.sha256((ROOT/'MAP.json').read_bytes()).hexdigest(),
        'agreement_sha256':hashlib.sha256((ROOT/'STORY-AGREEMENT.json').read_bytes()).hexdigest(),
        'checks_performed':['all keyframe domains and rationales','all expanded coordinates and cone surface/interior exclusion','x/z and r equations','four angular poles','IDs and ordering','keyframe-held trajectories','presence, births, cessation, and all 11 transitions','L1/L2 window domain and coverage','story equality between map and agreement','working story SHA-256'],
        'counts':checks,'errors':issues,'not_checked':['semantic correctness by external evidence','pair acceptance','empirical validity','drawing, gap volume, L3, V','dynamical law']}
write('VALIDATION.json',result)
print(json.dumps(result,indent=2))
if issues: raise SystemExit(1)
