#!/usr/bin/env python3
"""Build the illustrative Waco map, then independently validate it.

Run in this directory with Python 3.  The explicit anchors below are analyst
stipulations, not historical measurements. No external services are contacted.
"""
import json, math, pathlib, hashlib

ROOT = pathlib.Path(__file__).resolve().parent
spine = json.loads((ROOT / '../pair-input/WORKING-STORY.json').read_text())
agreement = json.loads((ROOT / 'STORY-AGREEMENT.json').read_text())
# id: meaning, kind, base h/theta/d, h reason, angle reason, d reason
# Existing C labels from bottom seed retained; additions C18-C21 reflect partner.
C = [
('C00','Scriptural discernment norm','norm',(0.85,0,.04),'Order-defining criterion for recognizing revelation','system-wide orientation toward an overarching order','stipulated close reference fit; the breadth of A permits discernment without entailing an interpretation'),
('C01','Exclusive interpretive authority claim','claim',(0.84,20,.12),'Allocates authority to resolve binding religious interpretations','global order with an output-facing promulgation component','stipulated limited departure: exclusivity is one contestable way to implement A, not equivalent to it'),
('C02','Collective prophetic teaching','practice',(0.72,45,.09),'Teaching transmits constitutive claims but also has practical enactment','mixed overarching order and outward doctrinal output','stipulated compatible implementation, not a claim that the teaching is historically correct'),
('C03','Internal interpretive disagreement','claim',None,'Would concern binding interpretation if evidenced','direction unknown until a specific disagreement is defined','no coordinate: disagreement alone is neither incompatibility nor proof of placeability'),
('C04','Household and relationship rules','norm',(0.62,170,.14),'Rules allocate local roles rather than simply record material work','primarily particular household arrangements with limited output orientation','stipulated departure because particular role rules need not follow from the broad A'),
('C05','Child care and family protection','practice',(0.25,205,.10),'Embodied protective and caregiving work','local arrangements with a received-care/input component','stipulated placeable as a practical response to shared community life, not a moral rating'),
('C06','Food and water provisioning','resource practice',(0.12,250,.12),'Material procurement and distribution','local/input mixture as households receive supplies','stipulated compatible but not entailed by A; deprivation does not itself determine departure'),
('C07','Community work and income','resource practice',(0.18,115,.13),'Embodied labor and earning','output/local mixture: work produces resources while sustaining specific households','stipulated bounded departure, not an earnings or productivity score'),
('C08','Mount Carmel building upkeep and shelter','resource practice',(0.12,175,.09),'Physical shelter and maintenance','particular site arrangements rather than geography as the meaning of local','stipulated practical compatibility, not measured building condition'),
('C09','Contact and exchange with Waco','practice',(0.30,255,.16),'Concrete exchange mediates material needs and social arrangements','input/local mixture represents exchange received in the community','stipulated limited compatibility; external contacts do not imply being outside A'),
('C10','Outward teaching and broadcast','practice',(0.58,70,.10),'Religious message production mixes constitutive claims with communication','output with overarching doctrinal orientation','stipulated close but not identical fit; output is not measured by audience count'),
('C11','Defense and weapons practice','practice',(0.28,155,.22),'Material defense with a rule-governed component','local preparedness with output toward action','stipulated departure captures contestable relation to A, not weapon legality, blame or extremism'),
('C12','Medical care and injury response','practice',(0.16,210,.11),'Direct embodied care','local/input care delivered to particular people','stipulated as compatible care, not severity of illness'),
('C13','Community communication with negotiators','practice',None,'Mediates material safety through statements and negotiation','mixed output and input across the community boundary','stipulated relative to A as a possible way to act while interpreting obligations'),
('C14','Proposed exit and safe-passage coordination','practice',None,'Organizes practical movement and protection under a proposed decision','output/local mixture: community members leaving and arrangements governing them','stipulated placeable under broad A; exit alone does not establish opposition'),
('C15','Mutual worship and study','practice',(0.52,185,.08),'Repeated enactment of teachings between household work and high-level authority','local practice within the community with a small input-facing reading component','stipulated close compatibility, not a claim of unanimous belief'),
('C16','Survivor testimony and remembrance','practice',None,'Retelling and commemorating can carry constitutive meanings as well as practical grief','outward communication coupled to overarching shared memory','post-fire placeability conditional; stipulated degree is not a judgment on any testimony'),
('C17','Community legal representation and defense','practice',None,'Practical representation of members in formal proceedings','predominantly output toward legal forums, with incoming legal advice','stipulated placeable as community protection; not a claim that courts share A'),
('C18','Recruitment and incoming-member ties','practice',(0.43,280,.13),'An institutional practice connecting admission to shared order','primarily input, plus system-wide identification of new members','stipulated compatibility rather than membership count'),
('C19','Koresh-aligned survivor memorial observance','practice',None,'Observed survivor commemoration may instantiate continued religious order','particular local memorial with system-wide theological orientation','post-fire placeability conditional; possible persistence does not prove operative A'),
('C20','Reproductive and sexual obligations claim','norm',(0.73,165,.23),'A purported binding rule assigning intimate and family roles','local household ordering with a limited output-facing rule component','stipulated contested relationship to broad A; never a severity or morality score'),
('C21','Internal rule enforcement','practice',(0.63,175,.18),'Enforcement implements order-defining norms in specific cases','primarily local implementation of community-wide claims','stipulated departure reflects one contestable implementation, not a measure of coercion')]
# Each entry is (moment, status, h/theta/d or None, explanation).
# At each named moment hold the latest preceding anchor.  M09 is an after-fire
# snapshot, not the moment nine people escaped. 'unknown' is NOT zero/absence.
K={
'C00':[(0,'present',(.85,0,.04),'Baseline discernment norm.'),(1,'present',(.87,355,.05),'Interpretive authority foregrounded; a modest rotation toward received revelation.'),(8,'present',(.88,345,.06),'Writing plan places discernment and received instruction in more explicit relation.'),(9,'unknown',None,'Cannot infer whether the norm remains operative after deaths and dispersal.')],
'C01':[(0,'present',(.84,20,.12),'Koresh-era authority is the representative claim, not the person.'),(1,'present',(.90,15,.15),'Consolidation foregrounds binding interpretive authority; the departure change is stipulated, not more coercion.'),(5,'present',(.91,345,.16),'The reported instruction to wait emphasizes received revelation rather than external broadcast.'),(8,'present',(.90,30,.16),'Writing links the claim to doctrinal output, while its disputed exclusivity persists.'),(9,'unknown',None,'Do not equate death of claimant to falsification or cessation of all authority claims.')],
'C02':[(0,'present',(.72,45,.09),'Baseline teaching links order and transmission.'),(5,'present',(.78,75,.10),'Broadcast makes teaching outward-facing and explicitly order-defining.'),(8,'present',(.81,65,.10),'Manuscript proposal emphasizes elaborated prophetic output.'),(9,'unknown',None,'Teaching continuity after fire is not established by this snapshot.')],
'C03':[(0,'unknown',None,'No bounded, individually evidenced disagreement selected; intentionally unplaced.')],
'C04':[(0,'present',(.62,170,.14),'Representative household rules.'),(1,'present',(.69,170,.18),'Role prescriptions bind particular households; exact enforcement and degree are uncertain.'),(9,'unknown',None,'Do not assume post-fire household rules ceased uniformly.')],
'C05':[(0,'present',(.25,205,.10),'Representative family-care practice.'),(4,'present',(.32,135,.13),'Release decisions link care to outward passage and particular households; family separation is not a score.'),(6,'present',(.27,225,.15),'Milk and sleep pressure re-emphasize internal care and incoming supplies.'),(9,'unknown',None,'Family care continues for some survivors, but same-cell identity here is not established.')],
'C06':[(0,'present',(.12,250,.12),'Baseline supplies and distribution.'),(4,'present',(.17,265,.15),'Restricted access increases the role of available incoming supplies; this is not an empirical dose.'),(6,'present',(.19,275,.17),'The disputed milk supply emphasizes input and an organizing decision.'),(9,'unknown',None,'Site-wide provisioning cannot be assumed to persist; survivor provisioning is not tracked as the same practice.')],
'C07':[(0,'present',(.18,115,.13),'Baseline work and income.'),(3,'unknown',None,'Raid makes ordinary work continuity unobserved, not proven zero.')],
'C08':[(0,'present',(.12,175,.09),'Site shelter and upkeep.'),(3,'present',(.14,180,.12),'Damaged shelter assumes a more concentrated local practical role; degree is illustrative.'),(9,'ended',None,'The original building burned; this site-specific shelter practice has ceased.')],
'C09':[(0,'present',(.30,255,.16),'Baseline external local exchange.'),(3,'unknown',None,'Ordinary exchange is disrupted; no replacement with negotiator communication without an identity change.')],
'C10':[(0,'present',(.58,70,.10),'Ordinary outward teaching.'),(5,'present',(.68,88,.12),'The religious broadcast is a strongly outward teaching event, with constitutive content.'),(8,'present',(.72,65,.12),'Seven Seals manuscript proposal directs teaching toward a durable message.'),(9,'unknown',None,'Continuity of this group-level teaching practice is unobserved.')],
'C11':[(0,'present',(.28,155,.22),'Representative defensive practice, not a person or stockpile count.'),(2,'present',(.34,165,.25),'Preparedness is understood as more explicitly tied to local organization; the difference in departure is a modelling stipulation.'),(3,'present',(.31,170,.25),'After the raid local defensive decisions dominate this snapshot; not an assertion that all residents fought.'),(9,'unknown',None,'Do not infer the post-fire fate of every defense practice.')],
'C12':[(0,'present',(.16,210,.11),'Ordinary care.'),(3,'present',(.22,225,.14),'Injury response and negotiated access to medical help heighten incoming/local care.'),(9,'unknown',None,'Care for survivors may continue but same-cell continuity is unresolved.')],
'C13':[(0,'not_present',None,'Siege-specific negotiation is not yet born.'),(3,'present',(.43,55,.19),'Ceasefire and negotiations make outbound messages and incoming demands a named interface.'),(4,'present',(.46,45,.18),'Restricted channels centralize contact and emphasize overall terms.'),(6,'present',(.50,40,.19),'Scripture and material demands become intertwined in talks.'),(8,'present',(.53,65,.20),'Manuscript and legal communications create another outward-facing negotiating proposal.'),(9,'ended',None,'Site-specific siege negotiation ended with destruction; later legal defense is a different cell.')],
'C14':[(0,'not_present',None,'Siege-specific safe-passage coordination is not yet born.'),(3,'present',(.32,120,.14),'Early releases connect exit to particular arrangements.'),(4,'present',(.38,105,.15),'Children leave; direction emphasizes practical outward movement.'),(5,'present',(.48,95,.18),'Broadcast-linked wider exit is proposed then deferred under an asserted instruction.'),(7,'present',(.36,120,.18),'Differentiated exits and reported expulsion are not one chosen motive.'),(9,'ended',None,'The siege-specific arrangement ended after the fire; people escaping during the fire are not collapsed into this endpoint.')],
'C15':[(0,'present',(.52,185,.08),'Baseline communal worship and study.'),(6,'present',(.56,195,.10),'Continued scriptural discussion receives greater salience under siege, hypothetically.'),(9,'unknown',None,'Original collective practice cannot be inferred from a survivor count.')],
'C16':[(0,'not_present',None,'The specified post-fire testimony and remembrance practice is not yet born.'),(9,'unknown',None,'Immediate aftermath not observed finely enough to assign an endpoint coordinate.'),(10,'present_conditional',(.48,55,.16),'Survivor remembrance is documented; same-A placeability and L1 remain conditional.')],
'C17':[(0,'unknown',None,'No baseline representation episode has been specified.'),(2,'present',(.32,80,.17),'Legal representation as a community-facing protective practice is modeled provisionally.'),(8,'present',(.38,75,.18),'Lawyers and the Seven Seals proposal connect legal and religious communication.'),(9,'unknown',None,'The continuity of this aggregate legal practice immediately post-fire is not assigned.'),(10,'present_conditional',(.32,80,.20),'Survivor legal defense is documented but identity with the earlier cell and same-A placeability are conditional.')],
'C18':[(0,'present',(.43,280,.13),'Recruitment is distinct from outward teaching.'),(3,'unknown',None,'Post-raid recruitment continuity is unobserved rather than assumed to stop.'),(9,'unknown',None,'Survivor and other communities cannot be equated with original recruitment.')],
'C19':[(0,'not_present',None,'A specifically post-fire memorial observance is not yet born.'),(9,'not_present',None,'The 1995 memorial practice is not placed at the immediate after-fire snapshot.'),(10,'present_conditional',(.57,165,.13),'Doyle-led memorial in 1995 is observed; inclusion in this fixed-A invocation remains conditional.')],
'C20':[(0,'present',(.73,165,.23),'Reported reproductive arrangement is represented as a claim, not allegations treated as a proven aggregate.'),(1,'present',(.80,170,.26),'Prophetic justification gives the rule a higher order-defining role; d remains a stipulated relation to broad A, not abuse severity.'),(9,'unknown',None,'Its status after the fire is not inferred from the leader\'s death.')],
'C21':[(0,'present',(.63,175,.18),'Representative enforcement practice; no individual sanctions are thereby asserted.'),(1,'present',(.69,175,.21),'As a hypothesis, claims could impose duties on local households; actual breadth needs evidence.'),(7,'present',(.68,145,.24),'Reported forced departure gives a concrete, non-universal example of enforcement and outward sorting.'),(9,'unknown',None,'Continuity of internal enforcement is not observed.')]
}
refs={
'S1':{'url':'https://en.wikisource.org/wiki/Report_to_the_Deputy_Attorney_General_on_the_Events_at_Waco,_Texas/Chronology:_February_28_to_April_19,_1993','scope':'DOJ chronology transcription, opening and early March only; government perspective'},
'S2':{'url':'https://corescholar.libraries.wright.edu/etd_all/1733/','scope':'Pedrotti 2017 thesis abstract only, on local integration'},
'S4':{'url':'https://wacohistory.org/items/show/177','scope':'Waco History siege and survivor memorial account; allegations and disputed causes attributed'},
'S5':{'url':'https://ccat.sas.upenn.edu/gopher/text/religion/koresh/Koresh%20Log','scope':'Tabor interpretive chronology, especially April 14–19; involved scholar, explicit viewpoint'},
'S6':{'url':'https://web.archive.org/web/20110530025532/www.justice.gov/05publications/waco/wacofour.html','scope':'DOJ expert chapter, including April 14 letter and Miron assessment'}}
evidence={
'C00':(['S1','S4'],'Scripture and prophetic claims documented; a fixed group norm is an interpretive abstraction.'),
'C01':(['S1','S4'],'Koresh made interpretive claims; degree of exclusivity and durable enforcement require care.'),
'C02':(['S1','S4'],'Teaching and interpretation are documented; one aggregate practice is a modeling choice.'),
'C03':(['S4'],'Leadership rivalry and later divergent interpretation exist, but this specific within-A disagreement is not defined or placed.'),
'C04':(['S4'],'Reported family prescriptions; individual household experiences differ and allegations are not findings.'),
'C05':(['S1','S4'],'Child release and care disputes are documented; motives and quality of care vary.'),
'C06':(['S1'],'Milk discussion and electrical cutoff documented; full provisioning before and after are not measured.'),
'C07':(['S2'],'Thesis abstract reports members working and relaxing locally; collective income identity is proposed.'),
'C08':(['S4'],'Building existence and fire documented; ongoing upkeep is an illustrative practice.'),
'C09':(['S2'],'Thesis abstract reports local work and leisure; precise exchanges and amounts not reconstructed.'),
'C10':(['S1','S5'],'March broadcast and later manuscript proposal documented; common-cell continuity is proposed.'),
'C11':(['S4'],'Weapons accumulation and raid documented; individual participation and motives are not established.'),
'C12':(['S1'],'DOJ chronology reports wounds and care conversations; baseline care is illustrative.'),
'C13':(['S1','S5'],'Siege communication documented; uniform group intentions are not established.'),
'C14':(['S1','S4'],'Early releases and later reported forced departures documented; consent is not assumed.'),
'C15':(['S1','S4'],'Scriptural teaching documented; routine collective-worship placement is illustrative.'),
'C16':(['S4'],'Doyle memorial is documented; identifying all survivor testimony with one earlier A is conditional.'),
'C17':(['S4','S5'],'Proceedings and communication with lawyers documented; continuity of the aggregate practice is uncertain.'),
'C18':([], 'Recruitment as a distinct pre-siege practice is a scenario hypothesis; no checked source here supports its timing or intensity.'),
'C19':(['S4'],'1995 memorial and continuing Koresh-aligned belief documented; continuation under A is conditional.'),
'C20':(['S4'],'Reproductive claims and child-abuse allegations reported; allegations are not treated as settled findings.'),
'C21':(['S4'],'A forced group departure is reported; a stable enforcement practice and its reach are interpretive hypotheses.')}
by_moment=[['S2','S4'],['S1','S4'],['S4'],['S1','S4'],['S1'],['S1'],['S1','S4'],['S4','S5'],['S5','S6'],['S4'],['S4']]
cells=[]
for cid,name,kind,base,hwhy,twhy,dwhy in C:
    source_ids, evidence_note=evidence[cid]
    cells.append({'id':cid,'meaning':name,'kind':kind,'height_rationale':hwhy,'theta_rationale':twhy,'departure_rationale':dwhy,'evidence_source_ids':source_ids,'evidence':evidence_note, 'uncertainty':'Identity, presence and exact coordinate are analyst interpretations; no numerical measurement.'})

moments=[]
for ix, (src, rec) in enumerate(zip(spine['moments'],agreement['moments'])):
    assert src['id']==rec['id']==f'M{ix:02d}'
    records=[]
    for cid,*_ in C:
        anchor=[x for x in K[cid] if x[0]<=ix][-1]
        t,status,vals,reason=anchor
        item={'cell_id':cid,'status':status,'anchor_moment':f'M{t:02d}','anchor_reason':reason}
        if vals:
            h,theta,d=vals
            r=1-h+d; x=r*math.cos(math.radians(theta)); z=r*math.sin(math.radians(theta))
            item.update({'h':h,'theta_degrees':theta,'d':d,'r':round(r,12),'x':round(x,12),'z':round(z,12), 'rationale_h': 'Cell-level height rationale plus anchor event: '+reason, 'rationale_theta':'Cell-level direction rationale plus anchor event: '+reason, 'rationale_d':'Cell-level compatibility rationale; its number is stipulated. '+reason})
        records.append(item)
    moments.append({'id':src['id'],'title':src['title'],'date_or_stage':src['date_or_stage'],'historical_status':'qualitative episode; numeric coordinates illustrative' if ix<9 else 'after-fire; conditional or unknown original-A operativity','story':rec['story'],'evidence_source_ids':by_moment[ix], 'invocation':'I1' if ix<9 else 'I1_continuation_conditional','L1':'assumed_for_scenario_not_measured' if ix<9 else 'unknown','L2':None,'L2_status':'unknown, no empirical instrument','gap':None,'gap_status':'not calculated; drawing unselected','cells':records})
obj={'schema':'obelisk-waco-bottom-map-v1','working_story_sha256':agreement['working_story_sha256'],'system':spine['system'],'boundary':spine['boundary'],'candidate_A':spine['candidate_A'],'invocations':[{'id':'I1','moments':'M00–M08','A':spine['candidate_A'],'status':'fixed A modeled on assumption of operativity, not empirically established'}, {'id':'I1_continuation_conditional','moments':'M09–M10','A':spine['candidate_A'],'status':'same A hypothetically only; L1 unknown; not a proven historical continuation and no State Law reading'}], 'axis_convention':{'h':'0 material toward 1 constitutive; occupants strictly less than 1','theta_degrees':'global=0, output=90, local=180, input=270; degrees increase toward output','r':'1-h+d','cartesian':'(x,h,z)=(r cos(theta),h,r sin(theta))','d':'nonnegative departure from cone surface at current height; a stipulated compatibility degree with A, not generic wrongdoing','placeability':'A cell is included only under the explicitly proposed A; d is a degree after placeability, not a test of placeability'}, 'keyframe_rule':'For each labeled cell at each moment choose the last declared keyframe at or before the moment, carrying its exact status and coordinates forward. Stepwise hold only; there is no unobserved continuous interpolation. Unobserved and not-present cells receive no coordinates; post-fire conditional cells are marked and are not factual invocations.', 'evidence_sources':refs,'cells':cells,'keyframes':{cid:[{'moment':f'M{i:02d}','status':s,'h_theta_d':list(v) if v else None,'rationale':why} for i,s,v,why in anchors] for cid,anchors in K.items()},'moments':moments,'warning':'Fixed cell vocabulary is a representative scenario, not population, empirical social measurement, agent dynamics or gap computation. Tragedy, deletion and mortality are not positive progress.'}
(ROOT/'MAP.json').write_text(json.dumps(obj,indent=2,ensure_ascii=False)+'\n')
print('Wrote MAP.json:',len(cells),'cells,',len(moments),'moments,',sum(len(m['cells']) for m in moments),'cell states')
