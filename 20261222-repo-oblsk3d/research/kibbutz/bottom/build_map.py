#!/usr/bin/env python3
"""Generate an illustrative cell-era keyframe specification, not a dynamics simulator."""
import json, math, hashlib
from pathlib import Path
P = Path(__file__).resolve().parent
ROOT = P.parent
working = ROOT / 'pair-input/WORKING-STORY.json'
spine = json.loads(working.read_text())
agreement = json.loads((P/'STORY-AGREEMENT.json').read_text())
sha = hashlib.sha256(working.read_bytes()).hexdigest()
assert sha == agreement['working_story_sha256']
# Each tuple: id, label, kind, h interpretation, theta interpretation, d interpretation,
# ordered (moment index, h, angle degrees, departure, event explaining the anchor).
D = [
('C00','Equal-sharing norm','norm','A binding condition of membership, not a headcount','Local rule, also expressed in general equality language','Small early deviation from broad shared care; after differential pay, insistence on equality creates a stipulated tension with other means of provision',[(0,.82,155,.07,'Routine egalitarian expectation'),(5,.88,170,.18,'Equal shares defended as a membership condition'),(7,.88,180,.26,'Norm persists in tension with the adopted differentiated-pay rule'),(10,.84,170,.22,'Retained critique among hybrid members')]),
('C01','Mutual-responsibility norm','norm','Constitutive shared duty','Mostly local community duty with some wider principle','Low departure is stipulated because shared guarantee closely interprets this A, not because its advocates are morally right',[(0,.90,155,.03,'Common care in baseline'),(5,.91,160,.06,'Rival interpretations expose ambiguity'),(9,.93,170,.04,'Guarantee and responsibility reasserted in revised safeguards'),(10,.91,165,.04,'Duty survives in competing interpretations')]),
('C02','Market-linked pay justification','norm','A proposed rule about how contributions should be rewarded','Wider market valuation and productive outputs mix','Departure reflects unresolved tension with shared obligation, not market pay or disagreement by definition',[(1,.64,35,.22,'Early outside-pay argument appears'),(4,.74,35,.28,'Retention advocates frame reward as a community problem'),(6,.86,40,.24,'Differentiated pay becomes an adopted rule'),(9,.87,45,.20,'Incentive claim tied to a funded safety net'),(10,.85,45,.20,'Market justification persists')]),
('C03','Social-minimum entitlement norm','norm','Constitutive claim to a minimum, not the transfer itself','Local entitlement with some output toward protected members','Low but nonzero departure assumes a guarantee can support A while its adequacy is disputed',[(5,.78,150,.08,'Care advocates articulate protected floor'),(6,.85,160,.07,'Assembly includes minimum entitlement'),(9,.89,170,.04,'Eligibility renegotiated'),(10,.88,170,.05,'Guarantee retained without settling adequacy')]),
('C04','Democratic assembly authority','institution','Decision procedure and authority rather than its attendees','Predominantly local institutional ordering','Departure reflects possible exclusion or procedural failure, not how many vote',[(0,.76,175,.06,'Assembly oversees common order'),(3,.80,180,.12,'Scrutiny of emergency restrictions'),(6,.83,180,.13,'Vote authorizes reform amid dissent'),(9,.80,175,.08,'Assembly revisits guarantees'),(10,.78,175,.09,'Common governance maintained')]),
('C05','Manager and finance authority role','role','Rule-interpreting delegated authority, distinct from clerical calculation','Mix of local mandates and incoming financial constraint','Departure reflects risk that emergency authority neglects shared provision, not officeholder power',[(0,.52,210,.10,'Ordinary delegated management'),(3,.67,240,.22,'Credit negotiation and proposed restrictions concentrate discretion'),(4,.70,225,.25,'Specialist bottleneck gives rule-translators leverage'),(7,.66,205,.20,'Managers administer differential budgets'),(10,.60,205,.14,'Hybrid administration institutionalized')]),
('C06','Worker assignment practice','practice','Specific decisions organizing work rather than the founding norm','Internal allocation oriented toward community output','Departure reflects unresolved friction over recognition and allocation',[(0,.32,150,.07,'Collective work assignment'),(4,.37,160,.16,'Scarce skills and care recognition strain assignment'),(7,.31,125,.19,'Assignments become more sensitive to compensated roles'),(10,.29,130,.15,'Remaining collective assignment')]),
('C07','Common earnings pool','resource practice','The practical pooling and allocation of member income','Incoming earnings are directed into a local pool','Departure increases as an overstretched pool cannot meet commitments; this is an illustrative compatibility judgment',[(0,.20,230,.05,'Earnings pooled for collective use'),(2,.20,250,.19,'Debt and credit squeeze the pool'),(4,.23,235,.24,'Pool struggles under exits and obligations'),(6,.22,225,.25,'Last moment before pooling ceases')]),
('C08','Household retention of differentiated earnings','resource practice','Practical household retention rather than its justification','Income received by households from economic work; local/input mix','Departure reflects stipulated tension if personal retention reduces resources for mutual provision, not wage difference by itself',[(7,.16,245,.24,'Differentiated retention starts'),(8,.16,250,.23,'Households adapt to different budgets'),(10,.17,245,.18,'Retention coexists with an administered levy')]),
('C09','Community levy practice','resource practice','Actual collection, separate from the entitlement norm','Incoming resources are collected into a local collective fund','Departure reflects unresolved compliance and funding sufficiency, not the value of the contribution',[(7,.25,235,.16,'Levy implemented'),(8,.28,230,.19,'Collection and burden contested'),(9,.30,220,.11,'Contribution rules adjusted'),(10,.28,220,.10,'Levy maintained')]),
('C10','Safety-net disbursement practice','resource practice','Concrete transfers and service access, not guarantee as an abstract promise','Collective output to members mixed with local obligation','Departure represents uncertainty that transfers meet actual needs under the broad A',[(7,.22,120,.22,'First minimum payments and access tested'),(8,.23,130,.24,'Low-income members challenge adequacy'),(9,.26,135,.13,'Eligibility and care recognition revised'),(10,.25,135,.12,'Minimum remains in routine')]),
('C11','Communal meal provision','practice','Actual production and distribution of meals','Collective output for local members','Departure reflects risk of loss of accessible shared meals, not private pricing as a moral verdict',[(0,.16,125,.04,'Meals routinely supplied'),(2,.16,130,.14,'Common provisioning squeezed'),(7,.18,105,.24,'Some meal access becomes charged'),(9,.18,115,.18,'Some shared provision retained'),(10,.17,120,.17,'Meal practice remains but is not the original regime')]),
('C12','Care-work recognition norm','norm','A claim that care work counts in membership and provision','Local care commitment expressed as a general fairness claim','Departure records the stipulated mismatch between care recognition and actual resource decisions',[(0,.70,150,.09,'Care is recognized unevenly'),(4,.80,165,.20,'Care representatives contest fiscal priorities'),(5,.85,170,.21,'Recognition becomes a constitutional issue'),(9,.85,165,.13,'Rules adjusted to recognize care'),(10,.83,165,.13,'The unresolved claim persists')]),
('C13','Credit and debt servicing practice','resource practice','Payments and negotiation of material debt','Credit and external financing enter at input pole','Departure increases when debt service competes with promised provision, not because indebtedness is inherently incompatible',[(0,.18,270,.09,'Ordinary credit servicing'),(2,.24,275,.28,'Debt shock reduces room for care'),(3,.28,275,.33,'Emergency debt negotiations'),(6,.25,270,.27,'Restructuring remains costly'),(10,.22,265,.15,'Debt servicing continues under hybrid')]),
('C14','External employment income interface','resource flow','Member earnings entering from outside employment','Input of wages, with a global-market component','Departure reflects the stipulated allocation tension between household receipts and collective commitments',[(0,.16,285,.08,'Outside earnings enter common pool'),(1,.18,290,.13,'Outside careers become more salient'),(4,.19,295,.20,'External offers influence retention'),(7,.18,285,.24,'Earnings enter household budgets first'),(10,.18,285,.18,'External income coexists with collective levy')]),
('C15','Membership admission and exit practice','practice','Actual boundary rules and procedures, not every departing person','Incoming members and local membership obligations mix','Departure represents recruitment and exit practices that may weaken provision, not the moral character of leavers',[(0,.40,205,.07,'Admissions and departures handled routinely'),(3,.44,220,.17,'First departures after shock'),(4,.48,230,.20,'Recruitment and exit become contested'),(8,.50,235,.21,'Additional departures and returns'),(10,.43,220,.15,'Hybrid membership procedure persists')]),
('C16','Enterprise production and sales practice','practice','Production and sale as material activity','Outputs sold into wider markets, a global/output mix','Departure reflects possible conflict between enterprise resource claims and members\' guaranteed needs',[(0,.18,65,.09,'Enterprise produces and sells'),(2,.20,55,.20,'Debt and market pressures constrain enterprise'),(4,.23,60,.24,'Specialist bottlenecks affect production'),(7,.24,70,.22,'Enterprise adapts to differentiated pay'),(10,.22,70,.16,'Enterprise supports hybrid provision')]),
('C17','Reform oversight and appeals procedure','institution','Authorized review of administration and enforcement','Local due-process institution tied to provision of remedy','Departure reflects possible exclusion or ineffective remedy, not the volume of appeals',[(7,.65,165,.18,'Appeal channel created for charges and guarantees'),(8,.70,170,.20,'Members challenge uneven effects'),(9,.73,175,.12,'Reviews feed into adjusted rules'),(10,.70,170,.10,'Appeal procedure maintained')]),
('C18','Recruitment and retention practice','practice','Concrete recruitment and negotiated retention, not a population count','Input of prospective members and skills, with local membership duties','Departure reflects possible mismatch between recruitment incentives and collective obligations',[(0,.35,235,.08,'Routine membership recruitment'),(1,.39,250,.15,'Younger members weigh external opportunities'),(4,.48,255,.24,'Specialist shortages become a bottleneck'),(6,.50,250,.22,'Incentives are included in reform package'),(8,.45,245,.18,'Some specialists stay or return'),(10,.42,240,.15,'Recruitment into hybrid continues')]),
('C19','Household payment for services','resource practice','Actual payment for services, distinct from the rule governing it','Incoming household payments toward local services','Departure reflects stipulated barriers to access for low-income households, not charging by itself',[(7,.18,235,.24,'Charges begin for some services'),(8,.20,235,.28,'Affordability challenged'),(9,.20,225,.19,'Safeguards adjust eligibility'),(10,.19,225,.18,'Charges and shared provision coexist')]),
('C20','Egalitarian common-ownership norm','norm','Claim about who should own collective productive assets','Local collective ownership framed as a general principle','Departure represents an unresolved tension with a hybrid organization; no ownership transfer is assumed',[(0,.81,150,.06,'Collective ownership norm in maintained order'),(5,.85,155,.12,'Ownership concerns surface in debate'),(8,.86,160,.18,'Members contest ownership alongside income reform'),(10,.84,160,.16,'Ownership question persists without a stipulated asset sale')])
]

def kframe(t,h,theta,d,event,hs,ts,ds):
    return {'moment':f'M{t:02d}', 'h':h,'theta_degrees':theta,'d':d,
            'h_rationale':hs+'; '+event+'.',
            'theta_rationale':ts+'; '+event+'.',
            'd_rationale':ds+'; '+event+'.',
            'evidence_status':'scenario stipulation; not empirically measured'}

def interpolate(keys,t):
    for a,b in zip(keys,keys[1:]):
        if a[0] <= t <= b[0]:
            q=(t-a[0])/(b[0]-a[0])
            angular_delta=((b[2]-a[2]+180)%360)-180
            return (a[1]+q*(b[1]-a[1]),(a[2]+q*angular_delta)%360,a[3]+q*(b[3]-a[3]))
    raise ValueError(t)

cells=[]
for cid,label,kind,hs,ts,ds,keys in D:
    assert len(keys)>=2 and all(keys[i][0]<keys[i+1][0] for i in range(len(keys)-1))
    cells.append({'id':cid,'identity':label,'kind':kind,
      'placeability':'stipulated placeable relative to broad A throughout presence; not a historical determination',
      'presence':{'first':f'M{keys[0][0]:02d}','last':f'M{keys[-1][0]:02d}',
                  'birth':'present at start' if keys[0][0]==0 else f'first appears M{keys[0][0]:02d}',
                  'exit':'present at end' if keys[-1][0]==10 else f'absent after M{keys[-1][0]:02d}'},
      'axis_basis':{'h':hs,'theta':ts,'d':ds},
      'keyframes':[kframe(*v,hs,ts,ds) for v in keys],
      'uncertainty':'illustrative ordinal placement and departure; not an empirical estimate'})

moments=[]
for i,common in enumerate(spine['moments']):
    pos=[]
    for cid,label,kind,hs,ts,ds,keys in D:
        if keys[0][0] <= i <= keys[-1][0]:
            h,theta,d=interpolate(keys,i); r=1-h+d
            pos.append({'cell_id':cid,'h':round(h,8),'theta_degrees':round(theta,8),
                        'd':round(d,8),'x':round(r*math.cos(math.radians(theta)),8),
                        'z':round(r*math.sin(math.radians(theta)),8),
                        'placement_status':'illustrative_stipulation'})
    moments.append({'id':common['id'],'title':agreement['moments'][i]['title'],
      'date_or_stage':common['date_or_stage'],'story':agreement['moments'][i]['story'],
      'status':'synthetic scenario, not an observed historical record',
      'coordinates':pos,'gap':None,'gap_reason':'no selected drawing or volume computation'})

m={
 'schema':'obelisk-bottom-up-map-v1', 'working_story_sha256':sha,
 'system':spine['system'], 'boundary':spine['boundary'],
 'candidate_A':spine['candidate_A'],
 'invocations':[{'id':'I00','moment_range':['M00','M10'],
  'A':'This community should sustain its members through shared responsibility for collective life.',
  'A_status':'candidate, not founder-approved; fixed for this illustration',
  'L1':'stipulated operative throughout the synthetic invocation, not historically established',
  'L2':{'value':0.70,'scope':'each window within I00',
   'status':'stipulated, not measured','meaning':'actors throughout the fictional system recognize A as existential and consequential as a guiding reference for co-actors; opposition is not apathy',
   'condition':'fully observed fictional stipulation, not inferred from votes, exits, income, counts or geometry'},
  'alternative':'A stricter equal-pooling and common-ownership A would need a separate invocation and independent placeability decisions; not computed here'}],
 'coordinate_convention':{'order':'(x,h,z)','height':'material/practical 0 to constitutive/ought 1, occupant h<1','azimuth':'global 0, output 90, local 180, input 270 degrees; adjacent mixtures',
  'departure':'d>=0, departure relative to THIS fixed A; broad placeability is a separate stipulated judgment',
  'formulas':['r=1-h+d','x=r*cos(theta)','z=r*sin(theta)'],
  'interpolation':'Within each continuous presence interval, linearly interpolate h and d by integer moment index; theta follows shortest angular arc, modulo 360. No extrapolation and no physical-time, measured trajectory, or dynamics claim.',
  'drawing':'tent/shadow working default only, not selected theory law; no envelope or volume calculated'},
 'cells':cells,'moments':moments,
 'partner_seed_cell_crosswalk':{
  'disclaimer':'The top seed uses a different C-ID namespace. These are proposed semantic correspondences, not asserted identity or bilateral agreement; combined top labels may map to multiple bottom labels.',
  'top_C00':['C00'],'top_C01':['C01'],'top_C02':['C02'],'top_C03':['C20'],
  'top_C04':['C04'],'top_C05':['C07'],'top_C06':['C11'],'top_C07':['C10','C12'],
  'top_C08':['C09'],'top_C09':['C13'],'top_C10':['C14'],'top_C11':['C16'],
  'top_C12':['C05'],'top_C13':['C18'],'top_C14':['C15'],'top_C15':['C17'],
  'top_C16':['C19'],'top_C17':['C06']},
 'source_context':[
  {'url':'https://link.springer.com/article/10.1007/s10644-007-9007-3','checked':'abstract and accessible notes; financial and demographic pressures, varied reform and safety net'},
  {'url':'https://ideas.repec.org/a/oup/qjecon/v123y2008i3p1111-1159..html','checked':'abstract; crisis, wealth, exit and ideology'},
  {'url':'https://www.nber.org/papers/w30186','checked':'abstract; differentiated wage reforms and attitudes to market mechanisms and mutual guarantee'},
  {'url':'https://www.nber.org/papers/w34049','checked':'abstract; crisis, debt relief and later labor-market liberalization'}],
 'fully_observed_L2_toy':{'scope':'separate toy, not a historical observation or a measurement of all Keshet actors',
  'A':'This community should sustain its members through shared responsibility for collective life.',
  'exhaustive_actor_population':['finance officer','care worker','young specialist','equal-sharing advocate'],
  'story':'The officer and carer support the hybrid, the specialist disputes pay, and the advocate contests equal-sharing reform; the scenario setter stipulates A remains consequential as a guide to their co-actors.',
  'L2':0.70,'status':'given system-level scalar, not calculated from these four roles, opinions or counts'},
 'limits':['All cells and coordinate anchors are illustrative stipulations, not measurements; rationales express semantic choices, not proof of historical compatibility.',
  'Gap, L3 and V remain uncomputed; a value of L2 alone does not satisfy the State Law.',
  'Same numeric C identifiers in the top seed have different meanings; labels must be reconciled semantically.',
  'The constrained three-dimensional plotting coordinates are a projection of richer relations, not literal social-space measurements.']}
(P/'MAP.json').write_text(json.dumps(m,indent=2,ensure_ascii=False)+'\n')
print('wrote MAP.json',len(cells),'cells',len(moments),'moments',sum(len(x['coordinates']) for x in moments),'placements')
