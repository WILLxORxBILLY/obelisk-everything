#!/usr/bin/env python3
"""Build and validate a conditional FBI cell-era scenario, not an estimator."""
import json, math, hashlib
from pathlib import Path
from datetime import datetime, timezone
P = Path(__file__).resolve().parent
WORKING = P.parent / 'pair-input' / 'WORKING-STORY.json'
SHA = 'b673b1b7ce6a4dd741b703787cd82fadd5c75dfc0ae49ebdcab02f562d9a1196'
assert hashlib.sha256(WORKING.read_bytes()).hexdigest() == SHA
working = json.loads(WORKING.read_text())
agreement = json.loads((P / 'STORY-AGREEMENT.json').read_text())

# Cell tuple: id, explicit referent and type, first/last represented moment,
# h/theta/d, independent semantic grounds, sources.  These coordinates are
# deliberately stipulated placements; citations support only the historical
# practices, not the numbers or a measured universal scale.
cells = [
 ('C00','Constitutional security constraint as publicly articulated norm, narrower than A','norm',0,11,(.89,0,.04),('Order-defining formulation rather than a case act','System-wide standard, global pole','Small stipulated departure because this stated constraint closely fits the proposed reference, not because it proves compliance'),[1,3]),
 ('C01','Security-primacy mission interpretation','norm',0,11,(.84,15,.30),('Claim about governing priority is highly constitutive','System-wide claim mixed toward output','A reading that can subordinate rights has hypothesized nonzero departure; not all security advocacy does'),[3,5]),
 ('C02','Executive employee-loyalty framework as an evolving rule family, not the unchanged 1947 order','institutional rule',0,11,(.78,45,.20),('General rule allocating review authority is constitutive, not the individuals applying it','System-wide rule creates operational outputs','A loyalty scheme with association-sensitive standards may depart from the proposed rights constraint; not every application is unjustified'),[1,2]),
 ('C03','FBI headquarters authorization and target-selection practice','institutional practice',0,11,(.67,55,.19),('Authorizing practices interpret higher rules and govern cases','Policy-level authorization mixed toward action output','Baseline assumption of uncertain procedural limits; hypothetical not a measured rate of abuses'),[3,5]),
 ('C04','Field intelligence collection','action',0,11,(.27,245,.18),('Collection and handling are practical work','Case-local sources feed incoming intelligence','Some collection may be lawful; proposed intermediate departure concerns possible unbounded collection, not information gathering as such'),[3,5]),
 ('C05','Informant recruitment and handling','resource practice',0,11,(.25,250,.20),('Acquiring and managing sources is enacted resource work','Sources are local and provide input','A risk-weighted illustrative compatibility judgment; actual informant relationships vary'),[5]),
 ('C06','Personnel-loyalty screening','action',0,11,(.30,115,.19),('Screening is concrete operational work','System output is a case assessment mixed with particular decisions','Association-based screening may conflict with the proposed rights constraint, but every case cannot be treated as wrongful'),[1]),
 ('C07','Investigative file assembly and retention','resource practice',0,11,(.20,270,.16),('Files are a material investigative resource','Information enters and is preserved for use','Retention may be legitimate or overbroad; low-to-moderate illustrative departure does not assert each record is improper'),[1,3]),
 ('C08','McCarthy committee accusations directed at federal security','political action interface',2,3,(.72,300,.38),('Public claims about governing security standards have an ordering function','Incoming political pressure with system-wide reach','Nonzero departure represents hypothesized reckless accusation, not proof of every individual allegation or a numerical guilt score'),[4]),
 ('C09','Senate procedural scrutiny and censure practice','institutional action',0,11,(.70,315,.12),('Constitutional and procedural supervision helps set institutional rules','External scrutiny is input mixed with system-wide implications','Review is relatively compatible with accountability but its limited scope does not make it perfect'),[4,6]),
 ('C10','DOJ supervisory review of the FBI','institutional practice',0,11,(.72,330,.15),('Executive interpretation and supervisory authority are highly constitutive','Top-level oversight enters the FBI-centered system','Nearer candidate reference is a stipulation about the norm of review, not proof of actual control'),[3,5]),
 ('C11','Formal COINTELPRO-captioned covert disruption','action',4,8,(.32,105,.52),('Covert interference is performed through particular operations','Acts are outward interventions with local effects','Targeted disruption of lawful association is stipulated as strongly discordant with candidate A; variation across acts is not captured'),[3]),
 ('C12','Organizing practice at the FBI-target interface; representative abstraction across distinct groups, not a single historical actor','interface action',0,11,(.37,175,.08),('Association is a practical ongoing activity with some collective ordering','Local interface with case-specific community action','Political association alone is not incompatible; this illustrative practice excludes violent acts and does not impute common aims to targets'),[3,5]),
 ('C13','Affected persons’ legal defense and rights claims','interface action',0,11,(.57,285,.06),('Defense combines concrete legal advocacy with normative rights claims','Claims and evidence challenge the system as input','This representative rights-based defense is near the selected reference, not a moral ranking of all targets'),[1,3]),
 ('C14','Independent disclosure of FBI documents to the public','interface action',8,11,(.48,280,.12),('Publication and litigation are practical acts with some normative accountability function','Disclosed information becomes input to the FBI-centered oversight circuit','Nonzero illustrative departure reflects unresolved legal and source-handling questions; publication is not automatically equivalent to the burglary'),[3]),
 ('C15','Church Committee intelligence inquiry and public hearings','institutional practice',10,11,(.80,315,.07),('Investigation of system-level authorization and limits is highly constitutive','Inquiry is externally supplied scrutiny with system-wide significance','Inquiry aims at accountability, while one cannot infer flawless conduct or implementation'),[3,6]),
 ('C16','Levi domestic-security guidelines and review process','institutional rule',11,11,(.83,35,.08),('Guidelines prescribe how investigations should be authorized','System-wide rule oriented toward practical output','Written constraints are close to A in this scenario, without assuming field compliance'),[5]),
 ('C17','Unjustified employment or reputational exclusion at the interface','material consequence',1,11,(.10,160,.35),('Loss of access to work and social standing is materially embodied','Consequences fall on particular affected cases','Departure concerns the explicitly unjustified exclusion, not unemployment as such; do not equate magnitude with suffering'),[1,3]),
 ('C18','FBI field staffing and investigative capacity','resource practice',0,11,(.15,235,.10),('Staff and working capacity are materially provisioned','Local offices receive resources and supply investigative work','Capacity itself is neither an abuse nor an achievement; slight departure is a scenario choice about allocation'),[3,5]),
 ('C19','Secret handling of domestic-intelligence information','resource practice',0,11,(.37,275,.24),('Operating procedures combine concrete handling with rules of access','Secret records enter and circulate as internal inputs','Secrecy can protect sources or impede accountability; baseline incompatibility is conditional, not a claim secrecy is inherently illicit'),[3,5]),
 ('C20','Post-termination exceptional case-by-case authorization pathway','institutional practice',9,11,(.64,60,.33),('Exception procedure encodes a rule governing possible acts','Headquarters authorization combines system-wide direction with output','Potential continuation of covert action raises compatibility concern; pathway existence is not proof every proposal was executed'),[3]),
]

# Each change supplies a full coordinate and three change rationales. Between
# listed snapshots the preceding anchor is HELD, not interpolated. A keyframe
# can change a subset of the axes; unchanged axes say why they are held.
K = {
 'C01': [(4,(.86,30,.42),('Formal disruption expresses a more directive security interpretation','Mission interpretation is more explicitly directed toward output','Rights-constraining candidate reference conflicts more with using disruption against association')),
         (10,(.82,330,.33),('Reform dispute remains constitutive, with a slightly less commanding framing','Competing mission claim responds to incoming oversight','Illustrative partial narrowing is a hypothesis, not proof that security primacy disappeared'))],
 'C03': [(4,(.72,60,.36),('Formal action raises the rule-making component of authorization','Headquarters authorizes outbound interventions','The conditional model treats systematic disruptive authorization as farther from law-governed rights protection')),
         (9,(.68,40,.25),('Termination changes the rule-governing authorization process','Policy points more toward system-wide revision than direct interventions','Ending formal programs reduces this practice’s stipulated departure but does not prove compliance')),
         (11,(.73,30,.19),('External guidelines put explicit rule interpretation back into authorization','National policy dominates the authorization mix','Illustrative decrease assumes some guideline uptake; actual implementation unknown'))],
 'C04': [(6,(.27,235,.27),('Field collection remains practical','Case-local intelligence becomes more salient in expanded movement coverage','Broader surveillance without adequate cause is hypothesized to depart further; not every field case is alike')),
         (11,(.29,255,.22),('Field work remains concrete with more rule-sensitive processing in the scenario','Collection remains input with less local emphasis','Illustrative adjustment assumes some review, not empirical proof'))],
 'C05': [(5,(.25,240,.30),('Recruitment and handling remain materially practical','The concrete informant relationship at a local site is emphasized','Rowe example demonstrates possible conflict between information and violence; it is not a universal informant estimate')),
         (11,(.28,260,.24),('Hypothesized guidelines add some rule-sensitive handling','Information-supply function remains dominant','Reduced incompatibility is conditional on actually implemented constraints'))],
 'C07': [(8,(.20,250,.19),('File retention remains practical','Some released records are local documentary inputs into the circuit','Existing secrecy and retention may constrain accountability; disclosed records are not a different cell identity')),
         (10,(.22,265,.17),('Records stay resources with a modest role in documented review','Files return as inputs to inquiry','External review may limit impropriety but does not establish every file was properly kept'))],
 'C08': [(3,(.72,310,.38),('Accusations retain their ordering content even as the claimant loses status','Same incoming claims are more strongly framed as system-wide rather than local case intervention','No departure reduction is inferred merely from censure'))],
 'C09': [(3,(.76,335,.10),('Censure expresses an institutional rule about conduct of a senator','Senate action has system-wide effects while supplying pressure to the circuit','A procedural constraint is compatible with the candidate reference, but does not resolve broader anti-communism')),
         (10,(.79,315,.08),('Oversight has a more explicitly system-ordering role','Legislative scrutiny remains incoming and systemic','Scrutiny is stipulated relatively close to A, not a measure of effective compliance'))],
 'C10': [(10,(.77,315,.13),('DOJ review gains an explicit institutional-law framing','External oversight and systemic standards jointly guide the FBI','Closer review is hypothetical, conditional on genuine supervision')),
         (11,(.82,345,.10),('Guideline issuance is a constitutive executive function','A system-wide rule with an input-supervision component','Formal constraints are modeled nearer A; actual implementation remains unsettled'))],
 'C11': [(6,(.32,125,.65),('Disruption remains practical action, not an elevated leader','Interventions more strongly affect particular local relationships','Applying covert interference to protected associations is modeled as less compatible with the proposed reference'))],
 'C12': [(6,(.43,175,.08),('Civil-rights organizing can express collective norms while remaining practical','It remains the local organizational interface','Association is not treated as an abuse or as agreement with FBI leadership'))],
 'C13': [(10,(.64,305,.06),('Rights defense increasingly engages system-wide institutional interpretation in the scenario','Claims enter oversight as well as particular litigation','Advocacy remains close to the proposed reference without assuming the outcome'))],
 'C14': [(10,(.53,300,.10),('Reporting and litigation now connect to system-wide inquiry','Disclosure feeds external scrutiny of the whole circuit','Some accountability-enhancing use is hypothesized, while source-handling issues remain'))],
 'C17': [(6,(.10,155,.43),('Consequences remain material, not a quantification of suffering','Harm is experienced in specific local lives and organizations','Hypothesized wrongful exclusion under broader targeting conflicts more with the rights constraint')),
         (11,(.10,160,.32),('Past consequences remain material and are not erased by new rules','Exclusion is still local and case-specific','A lower departure describes the selected ongoing practice under assumed review, not a recovery of past harm'))],
 'C19': [(4,(.42,285,.37),('Secrecy becomes more explicitly a rule for a formal covert program','Information remains input with some system-wide policy mix','Secrecy shielding disruptive acts is hypothesized less compatible with accountable law')),
         (10,(.42,290,.29),('Rules for secrecy remain procedural and operative','Information handling still concerns input and oversight','Disclosure and review may constrain secrecy; the assumption does not establish all records became public'))],
 'C20': [(11,(.72,45,.26),('Guideline framework puts the exception under more explicit rules in this scenario','System-wide review is somewhat more prominent than outbound action','Possible reduction assumes effective limits, not simply existence of written guidelines'))],
}

sources = {
 '1': 'https://www.trumanlibrary.gov/library/executive-orders/9835/executive-order-9835',
 '2': 'https://www.archives.gov/research/investigations/fbi/classifications/121-employee-loyalty.html',
 '3': 'https://www.aarclibrary.org/publib/church/reports/book3/pdf/ChurchB3_1_COINTELPRO.pdf',
 '4': 'https://www.senate.gov/about/powers-procedures/censure/133Joseph%5FMcCarthy.htm',
 '5': 'https://oig.justice.gov/sites/default/files/archive/special/0509/chapter2.htm',
 '6': 'https://www.senate.gov/about/powers-procedures/investigations/church-committee.htm',
 '7': 'https://www.fbi.gov/history/directors/j-edgar-hoover',
}
lookup = {row[0]:row for row in cells}
assert len(lookup) == len(cells) == 21
assert [m['id'] for m in working['moments']] == [f'M{i:02}' for i in range(12)]
assert [m['id'] for m in agreement['moments']] == [m['id'] for m in working['moments']]
byid = {m['id']: m for m in agreement['moments']}
cell_records=[]
for cid, meaning, kind, start, end, coord, reasons, refs in cells:
    keys=[{'moment':f'M{start:02}','h':coord[0],'theta_deg':coord[1],'d':coord[2],
           'rationale':dict(zip(('h','theta','d'),reasons)), 'kind':'initial representative anchor'}]
    for index, pos, why in K.get(cid,[]):
        keys.append({'moment':f'M{index:02}','h':pos[0],'theta_deg':pos[1],'d':pos[2],
                     'rationale':dict(zip(('h','theta','d'),why)), 'kind':'changed anchor'})
    assert all(start <= int(k['moment'][1:]) <= end for k in keys)
    assert len(set(k['moment'] for k in keys)) == len(keys)
    cell_records.append({'id':cid,'meaning':meaning,'type':kind,'first_represented':f'M{start:02}',
       'last_represented':f'M{end:02}', 'absence_interpretation':'not represented outside this interval, not necessarily historically nonexistent',
       'source_ids':refs,'keyframes':keys,'uncertainty':'semantic placement stipulated; evidence supports the referenced practice, not a numerical coordinate'})

moments=[]
for i,w in enumerate(working['moments']):
    points=[]; absent=[]; transitions=[]
    for cell in cell_records:
        start=int(cell['first_represented'][1:]); end=int(cell['last_represented'][1:]); cid=cell['id']
        if not start <= i <= end:
            absent.append(cid)
            if i == end + 1: transitions.append({'cell_id':cid,'event':'representation_exit','why':'Defined modeled presence interval ends; not evidence that analogous practices cease.'})
            continue
        eligible=[k for k in cell['keyframes'] if int(k['moment'][1:]) <= i]
        k=eligible[-1]; h=k['h']; theta=k['theta_deg']; d=k['d']; r=1-h+d
        point={'cell_id':cid,'h':h,'theta_deg':theta,'d':d,'r':r,
               'x':r*math.cos(math.radians(theta)),'z':r*math.sin(math.radians(theta)),
               'anchor_moment':k['moment'],'axis_rationale':k['rationale'],
               'placement_status':'illustrative; not historically measured'}
        points.append(point)
        if i==start:
            transitions.append({'cell_id':cid,'event':'representation_birth','why':'First represented in this bounded scenario; not necessarily first historical occurrence.'})
        elif k['moment']==f'M{i:02}':
            transitions.append({'cell_id':cid,'event':'keyframe_change','why':k['rationale']})
    moments.append({'id':w['id'],'title':w['title'],'date_or_stage':w['date_or_stage'],
      'date_status':'named historical interval; placements illustrative', 'story':byid[w['id']]['story'],
      'points':points,'not_represented':absent,'transitions':transitions,
      'activation_L2':None,'activation_status':'unknown: no historical activation instrument or system-level value established',
      'gap':None,'L3':None,'V':None})

result={'system':working['system'],'boundary':working['boundary'],'candidate_A':working['candidate_A'],
 'working_story_sha256':SHA,'invocations':[{'id':'I0','moments':[m['id'] for m in moments],
 'A':working['candidate_A'],'status':'conditional scenario only; historical L1/operativity unknown',
 'L1':None,'L2':None,'L3':None,'V':None,'rule':'If A becomes inoperative, cut the window. A different operative axiom needs another invocation; no successor A asserted.'}],
 'axis_convention':{'height':'0 material/practical, 1 constitutive A only; occupant h < 1',
 'azimuth_deg':{'global':0,'output':90,'local':180,'input':270},
 'interpretation':'global/local and input/output are relative to the stated FBI-centered system; adjacent mixtures are meaningful',
 'departure':'d >= 0 is surface-offset compatibility degree relative to proposed A, distinct from placeability',
 'formula':'r=1-h+d; x=r*cos(theta); z=r*sin(theta); stored plotting position=(x,h,z)',
 'A_cartesian':[0,1,0]},
 'mapping_rule':'At each listed moment use most recent keyframe at or before it while inside the stated representation interval; hold between listed moments. No unobserved inter-moment curve is specified.',
 'source_references':sources, 'cell_vocabulary':cell_records,'moments':moments,
 'historical_qualification':'No number is a measurement or calibration. Specific stable-cell abstractions are representative, not a full census. L1, L2, gap, L3 and V are unknown.',
 'drawing':'No drawing selected. Tent/shadow is a working default; sector, Minkowski and fin remain candidates. No hull bridge is used.',
 'fictional_activation_example':{'description':'Fully observed stipulated fictional security board: all relevant co-actors recognize the fixed fictional A as consequential to their mutual work; an externally stipulated single window value is supplied. It is not a count, support rate or historical estimate.',
 'L1':1,'L2':0.70,'L3':None,'V':None,'why_no_reading':'No endpoint gap measurement or normalization specified.'}}
(P/'MAP.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
print('Wrote MAP.json:',len(cells),'cells;',sum(len(m['points']) for m in moments),'materialized coordinates')
