#!/usr/bin/env python3
"""Build an illustrative, discrete representative-cell map; no empirical fitting."""
import json, math, hashlib
from pathlib import Path
P=Path(__file__).resolve().parent
W=P.parent/'pair-input'/'WORKING-STORY.json'
wbytes=W.read_bytes()
sha=hashlib.sha256(wbytes).hexdigest()
assert sha=='c52a27cbb5d527ec36cdf23c7844fd5256dd926855aca95f06064e27c9769044'
w=json.loads(wbytes)
corrections=[
 {'id':'M03','was':'18 August 2025','now':'19 August 2025','reason':'The company’s own “All the More” launch is dated 19 August; AP described an 18 August release. Use the dated primary release and flag discrepancy, not rewrite the frozen file. [1][6]'},
 {'id':'M08','was':'subsequent operation, details unknown','now':'By 17 September 2025 the company reported pausing remodels while emphasizing food and guest experience.','reason':'This materially corrects the original suggestion that the broader program may simply continue. [9]'},
 {'id':'M09','was':'unspecified bounded logo aftermath','now':'Fiscal 2026 annual report says modern test-store remodels were discontinued during its first quarter; 655 stores remained in September 2026.','reason':'Later observed follow-through, with fiscal-year qualification; this does not prove every remodeling or maintenance project stopped. [10]'},
 {'id':'M12','was':'generic transition, 2024','now':'UK new Jaguar sales stopped in the week of 13 November 2024; remaining dealership cars were to be sold used.','reason':'Partner identified the material firebreak; source specifies UK, not worldwide. [13]'},
 {'id':'M17','was':'7 October 2026 Type 01 reveal','now':'6 October New York premiere / JLR announcement dated 7 October 2026.','reason':'Partner supplied the local-event date, confirmed by Jaguar’s US release; JLR’s checked UK release is dated 7 October. These publication dates alone do not prove a time-zone conversion. [5][14]'},
 {'id':'M14','was':'public argument without differentiated critics','now':'Retain distinct incumbent-owner heritage expectations and public critics’ claims, not a single audience.','reason':'Partner’s cell distinction prevents attributing outside critics’ interpretation to all Jaguar owners. [11][12]'},
 {'id':'M18','was':'industrial translation without distinguishing product artifact','now':'Separate revealed Type 01 from Type 00, engineering preparation, and potential customer recruitment.','reason':'Partner’s production-witness distinction preserves concept versus announced car versus actual delivery. [4][5]'}]
changes={
'M03':('All the More campaign and simplified mark','19 August 2025','The company launched All the More, linking new dishes, remodeling and visual identity to both existing and prospective guests while claiming continuity with country hospitality; the simplified mark omitted the Old Timer.[1][2][6]'),
'M04':('Guests and public object','19–24 August 2025','Guests and outside critics gave different reasons for objection, including perceived loss of heritage and a generic look; some political voices amplified the dispute. The critics are not a census of diners.[1][2]'),
'M05':('Assurance without initial reversal','25 August 2025','Management acknowledged poor communication and reiterated that the Old Timer, porch chairs and other familiar features would remain in other settings; its initial explanation did not yet withdraw the new logo.[2]'),
'M06':('Logo reversal','26 August 2025','After guest criticism and the president’s intervention, the company said the new logo was going away and the Old Timer would remain. It publicly acknowledged guest voices; exact causal weights are unknown.[1][8]'),
'M07':('Implementation and residue','late August–early September 2025','The brand reaffirmed the old mark, but the actual pace of replacements and responses in individual outlets are not established. A specific logo decision did not itself settle the larger transformation.[1][8]'),
'M08':('Remodel pause and practical adjustment','by 17 September 2025','The company later reported a return to the Old Timer, a pause on remodels, and stronger emphasis on the kitchen and guest experience. It said its future capital plan included no spending on new remodels, not a stop to all restaurant investment.[9]'),
'M09':('Bounded aftermath and continuing operations','fiscal 2026 through September 2026','Its 2026 annual report says it discontinued modern test-store remodels during the first fiscal quarter and reports 655 operating stores in September 2026. The logo and test-remodel responses are bounded decisions; commercial recovery and each guest’s response remain open.[10]'),
'M12':('Repositioning and UK sales firebreak','2024, including November','The company pursued an upmarket electric future. In the week of 13 November it stopped new Jaguar sales in the UK; remaining stock was to be sold as used. This practical firebreak did not mean that all markets or existing-owner service stopped.[12][13]'),
'M13':('Reimagined identity','19 November 2024','Jaguar announced new marks and creative language around originality and an electric future; a teaser lacking a car drew attention to the gap between announcement and product.[4][7][12]'),
'M14':('Public argument and differentiated audiences','late November 2024','Critics and defenders argued over the campaign and heritage. Some criticism addressed the absence of cars and some included intolerance; managers defended the strategy. Observers cannot infer an owner exodus, buyer shares, or L2 from the reactions.[11][12]'),
'M15':('Type 00 design concept','2–3 December 2024','At Miami Art Week Jaguar unveiled Type 00 as a design concept, not a customer production car, and projected a late-2025 reveal of its future GT.[4]'),
'M16':('Engineering and commercial wait','2025–2026','A proposed strategic program required engineering, investment and industrial preparation, while established owners still needed service; evidence here does not establish the scale of service continuity or completion of new vehicles.[4][5]'),
'M17':('Type 01 revealed','6–7 October 2026','The four-door electric Type 01 was unveiled in New York, and JLR’s 7 October statement specified orders and production for 2027. A reveal is not evidence of customer deliveries or a successful commercial result.[5][14]'),
'M18':('Industrial and audience translation','October 2026','JLR described a British production footprint, worker retraining, an initial UK price and an ambition to recruit new clients. These are company statements or future plans; Type 01, Type 00, industrial preparation and actual purchases are different entities.[5]'),
'M19':('Open commercial endpoint','as of 31 October 2026','The company has announced 2027 orders and production, but the available record does not establish completed orders, deliveries, owner migration or commercial viability. The strategy persists at the cutoff; success or failure is open.[5]')}
geom_corrections={
 'M03':'A chain-wide output mark changes alongside menu and remodel claims; different represented identities need different placements.',
 'M08':'The reported remodel pause redirects management and resource commitments toward guest experience while local premises remain materially present; no whole-gap sign follows.',
 'M09':'Discontinuation of modern test-store remodels changes one local premise practice, while stores and other forms of investment persist.',
 'M12':'The UK new-legacy-car sales channel is absent in the modeled interval while existing-owner service remains a separately uncertain practical need.',
 'M14':'Public critics and incumbent-owner expectations are distinct constitutive interpretations; criticism does not quantify activation or departure.',
 'M17':'A revealed Type 01 design is an output witness distinct from concept, engineering, actual orders and deliveries.',
 'M18':'Strategic exclusivity is connected to skill recruitment, UK production planning, capital and customer access without inferring d from price.'}
mom=[]
for item in w['moments']:
 m=dict(item)
 if m['id'] in changes:
  m['title'],m['date_or_stage'],m['story']=changes[m['id']]
 if m['id'] in geom_corrections: m['geometry_meaning']=geom_corrections[m['id']]
 mom.append(m)
unresolved=[
 'Both proposed apexes are broad, not founder-approved, and their operativity across full windows is unmeasured; if genuinely replaced, use a new invocation.',
 'Partner has not reviewed or signed this reconciliation; this agreement is the bottom worker’s assessment only.',
 'Legacy/new logos may coexist on signs and menus; physical replacement and individual outlet outcomes are not observed in full.',
 'A population census, actual defection, recruitment, durable owner service and 2027 production/deliveries remain unmeasured.',
 'Coordinates, departures, transitions and birth/exit schedules are illustrative scenario choices, not empirical estimations; historical L2, gaps, L3 and V remain unknown.',
 'Outside drawing, normalization, empirically justified placeability and a tested historical mapping are unselected; morphology is not volume measurement.',
 'The source dates differ: Jaguar’s US release is dated 6 October and JLR’s UK release is dated 7 October; the exact event timestamp and time-zone conversion are not established.',
]
ag={'working_story_sha256':sha,'status':'agree_with_corrections','moments':[{'id':m['id'],'title':m['title'],'story':m['story']} for m in mom],'corrections':corrections,'unresolved':unresolved}
(P/'STORY-AGREEMENT.json').write_text(json.dumps(ag,indent=2,ensure_ascii=False)+'\n')
# Each cell is a labelled semantic identity. Tuples are (h, azimuth degrees, d).
# Date boundaries are observation windows, not claims of literal birth/death of historical things.
cells=[
('CB01','Chain-wide country-hospitality norm','norm','C',0,9,(.82,10,.08),'High because this sets the promised order; near global because chain-wide; modest d assumes a broad hospitality apex.',{}),
('CB02','Renewal-for-viability strategic claim','norm','C',0,9,(.68,320,.13),'Relatively high strategic ought; global/input because it converts market and capital signals into a network rule; illustrative d allows tension.',{1:(.78,315,.17),5:(.76,340,.14),8:(.73,350,.12)}),
('CB03','Management brand decision and response process','institution','C',0,9,(.62,350,.12),'High-mid because policy and interpretation drive action; global/input mixture reflects network feedback into governance; d is a proposed modest tension.',{4:(.70,325,.18),5:(.73,300,.16),6:(.74,280,.11)}),
('CB04','Legacy Old Timer logo use across brand outputs','output practice','C',0,9,(.48,60,.09),'Middle because a symbolic carrier also directs recognition; global/output blend; low d stipulates broad compatibility, not empirical affection.',{3:(.47,75,.13),6:(.52,60,.08),8:(.50,65,.08)}),
('CB05','Simplified 2025 logo use as an output practice','output practice','C',3,6,(.47,75,.22),'Middle branded-output carrier, nearer output than global; positive d models a possible conflict with continuity, not the mere fact of controversy.',{5:(.50,80,.20),6:(.48,78,.19)}),
('CB06','Local restaurant food preparation and serving','material practice','C',0,9,(.18,135,.10),'Low because a meal is practical provision; local/output mixture; low positive d assumes ordinary imperfections under A.',{2:(.21,125,.14),8:(.20,135,.10)}),
('CB07','Restaurant interiors, porch and remodel practice','material practice','C',0,9,(.25,170,.09),'Low practical setting with local emphasis; d reflects illustrative tension with recognizable hospitality, not a measured design judgment.',{2:(.27,150,.18),5:(.29,155,.16),8:(.25,175,.11),9:(.25,175,.10)}),
('CB08','Incumbent guest heritage-expectation claims','interpretive norm','C',0,9,(.63,175,.10),'Relatively high because the cell states what hospitality ought to retain; locally grounded, not a count of customers; modest d stipulates it fits broad A.',{4:(.78,115,.15),5:(.76,125,.14),6:(.72,145,.10)}),
('CB09','Guest and employee feedback channel','institutional input practice','C',0,9,(.43,225,.13),'Mid-level channel between encounters and policy; local/input direction; d is an assumed friction in making feedback usable.',{4:(.55,250,.18),5:(.61,270,.14),6:(.58,285,.10)}),
('CB10','Capital, labor and supplier provisioning','resource practice','C',0,9,(.25,285,.12),'Low because it concerns actual provisioning; global/input mix; d is stipulated resource mismatch, not expenditures themselves.',{1:(.32,300,.15),2:(.30,285,.16),8:(.28,275,.13)}),
('CB11','Public critic heritage interpretation','interpretive norm','C',4,9,(.76,65,.19),'High as a claim about what brand should mean; global/output because publicly generalized; d is illustrative and does not represent a uniform public.',{5:(.78,55,.17),6:(.75,65,.12),8:(.72,85,.13)}),
('JG01','Brand-wide distinctive Jaguar motoring norm','norm','J',0,9,(.82,5,.09),'High order-defining identity, globally scoped; modest d is a scenario judgment under the chosen broad A.',{}),
('JG02','All-electric luxury repositioning policy','strategic norm','J',1,9,(.78,325,.16),'High strategic rule; global/input because it organizes capital and technical capability system-wide; d models a contestable continuity tension, not EV-ness.',{2:(.82,315,.19),3:(.84,345,.22),7:(.81,5,.17),8:(.80,350,.16)}),
('JG03','Design governance and heritage interpretation','institution','J',0,9,(.69,350,.12),'Upper-mid design authority defines order; global/input blend reflects incoming heritage and engineering constraints; illustrative d is modest.',{1:(.73,325,.16),3:(.80,20,.20),5:(.77,45,.17),7:(.76,35,.15)}),
('JG04','Existing owner maintenance and service','material practice','J',0,9,(.20,195,.10),'Low material service in local/input relation to owners and vehicles; small d assumes service fits A, not that all service access is observed.',{2:(.21,205,.14),6:(.22,210,.15),8:(.22,205,.14)}),
('JG05','Incumbent-owner continuity expectations','interpretive norm','J',0,9,(.64,170,.10),'Upper-mid heritage claim about what ownership should retain; local/global blend centered on ownership; d is stipulated, not rejection.',{3:(.70,155,.15),4:(.76,120,.20),7:(.74,130,.18)}),
('JG06','New visual identity and campaign','output practice','J',3,9,(.58,55,.22),'Mid-level symbolic output carrying a declared creative rule; global/output direction; d is hypothetical heritage tension, not reaction volume.',{4:(.60,70,.23),5:(.56,65,.20),7:(.54,70,.17)}),
('JG07','Type 00 concept as a continuing design reference','material-design witness','J',5,9,(.32,85,.18),'Low-mid because a tangible concept instantiates a design proposal; output-oriented; d posits remaining gap to broad A, not empirical assessment.',{6:(.35,75,.17),7:(.32,85,.16)}),
('JG08','Production-vehicle engineering and industrial preparation','material/resource practice','J',0,9,(.24,290,.14),'Low-mid embodied technical work; input/global from resources to enterprise; d is scenario assumption about provision under A.',{1:(.31,300,.19),2:(.30,285,.22),6:(.28,280,.20),7:(.25,295,.16),8:(.23,290,.15)}),
('JG09','Luxury retail and prospective-client recruitment','institution/practice','J',0,9,(.44,140,.12),'Mid because recruitment organizes relationships and purchase access; local/output orientation; d is illustrative, not inferred from wealth.',{2:(.50,100,.17),3:(.52,75,.19),7:(.49,100,.17),8:(.48,120,.16)}),
('JG10','Investment and supplier capability allocation','resource practice','J',0,9,(.24,300,.12),'Low practical allocation; global/input direction; d represents assumed fit of resources to A, not pounds spent.',{1:(.29,310,.17),2:(.28,295,.20),6:(.27,285,.18),8:(.25,290,.16)}),
('JG11','Type 01 revealed production-model design','product design witness','J',7,9,(.30,90,.17),'Low material product design, output pole; d is an illustrative test of realization, not a claim that vehicles were delivered.',{8:(.29,95,.16)}),
('JG12','Public critic heritage interpretation','interpretive norm','J',4,9,(.77,55,.22),'High constitutive critique of brand identity, global/output as public claim; d represents one candidate assessment, not an average audience or moral judgment.',{5:(.75,65,.21),7:(.73,75,.19)}),
('JG13','UK new legacy-model sales channel','material/institutional practice','J',0,1,(.26,145,.12),'Low actual vehicle provision; local/output due to bounded UK sales; low d is an explicit assumption. Exit models the reported UK new-sale pause, not global absence.',{})
]
assert len(cells)==24 and len({c[0] for c in cells})==24
cellobjs=[]
for ident,meaning,kind,lane,birth,death,base,rationale,kf in cells:
 cellobjs.append({'id':ident,'meaning':meaning,'kind':kind,'lane':lane,'present_moments':[('M%02d'% (i+(0 if lane=='C' else 10))) for i in range(birth,death+1)],'birth':'M%02d'%(birth+(0 if lane=='C' else 10)),'last_present':'M%02d'%(death+(0 if lane=='C' else 10)),'after_last':'absent' if death<9 else 'beyond_window_unknown','birth_exit_status':'Illustrative observation-window schedule; where supported, see narrative; not proof of literal historic birth/death','axis_rationale':rationale,'base_h_theta_d':list(base),'keyframe_overrides':{'M%02d'%(i+(0 if lane=='C' else 10)):list(v) for i,v in kf.items()}})
points=[]
for idx,m in enumerate(mom):
 lane='C' if idx<10 else 'J'; t=idx if lane=='C' else idx-10
 states=[]
 for ident,meaning,kind,clane,birth,death,base,rationale,kf in cells:
  if clane!=lane or not birth<=t<=death: continue
  prior=[k for k in kf if k<=t]
  key=max(prior) if prior else birth
  h,ang,d=kf[key] if prior else base
  r=1-h+d; theta=math.radians(ang)
  states.append({'cell_id':ident,'h':h,'theta_deg':ang,'d':d,'x':round(r*math.cos(theta),9),'z':round(r*math.sin(theta),9),'coordinate_status':'illustrative assumption, not measurement','carried_from':'M%02d'%(key+(0 if lane=='C' else 10)),'axis_rationale':{'h':'See cell rationale for why this identity is material versus order-defining; at this keyframe '+mom[key+(0 if lane=='C' else 10)]['geometry_meaning'],'theta':'See cell rationale for the chosen input/output and global/local mixture; keyframe context: '+mom[key+(0 if lane=='C' else 10)]['geometry_meaning'],'d':'Stipulated compatibility degree relative to this lane’s A, not inferred from sentiment or event size; cell-specific rationale: '+rationale}})
 points.append({'id':m['id'],'lane_id':m['lane_id'],'title':m['title'],'date_or_stage':m['date_or_stage'],'story':m['story'],'historical_status':'observed episode with named uncertainties; coordinates stipulated','previous_moment':None if t==0 else 'M%02d'%(idx-1),'activation_L2':None,'activation_status':'unknown; not estimated from controversy','coordinates':states})
mp={'system':w['system'],'boundary':w['boundary'],'candidate_A':w['candidate_A'],'invocations':[{'id':'C','A':w['candidate_A']['Cracker Barrel'],'moments':['M%02d'%i for i in range(10)],'L1':'unknown; scenario assumes A fixed, not proven operative','L2':None},{'id':'J','A':w['candidate_A']['Jaguar'],'moments':['M%02d'%i for i in range(10,20)],'L1':'unknown; scenario assumes A fixed, not proven operative','L2':None}], 'coordinate_convention':{'display_order':['x','h','z'],'r':'1-h+d','x':'r*cos(theta)','z':'r*sin(theta)','theta_degrees':{'global':0,'output':90,'local':180,'input':270},'occupant_domain':'0 <= h < 1; d >= 0; 0 <= theta < 360','d_meaning':'departure from the reference surface, conditional on placeability relative to this candidate A'},'timing_rule':'Discrete snapshots only; carry each last explicit keyframe forward within its presence interval; no interpolation between events or claims about continuous historical trajectories.','cell_vocabulary':cellobjs,'moments':points,'unresolved':unresolved,'sources_checked':{'1':'https://apnews.com/article/cracker-barrel-new-logo-why-ceo-stock-c64a8ae259cc1bcaa27aae89df56c961','2':'https://www.cnbc.com/2025/08/25/cracker-barrel-cbrl-backlash-logo-rebranding.html','4':'https://media.jaguar.com/news/2024/12/jaguar-unveils-type-00-unmistakable-unexpected-dramatic','5':'https://media.jlr.com/news/2026/10/designed-engineered-and-manufactured-britain-jlr-unveils-new-jaguar-type-01','6':'https://www.crackerbarrel.com/newsroom/news-releases/cracker-barrel-teams-up-with-country-music-star-jordan-davis','8':'https://www.cnbc.com/2025/08/26/trump-cracker-barrel-rebranding-logo.html','9':'https://www.crackerbarrel.com/newsroom/news-releases/4qfy25-earnings','10':'https://investor.crackerbarrel.com/static-files/f3ec9aeb-ffab-4ddf-8a6c-946349bcbde7','11':'https://www.theguardian.com/business/2024/nov/23/jaguar-boss-defends-new-ad-and-rebrand-amid-vile-hatred-online','12':'https://www.bbc.com/news/articles/cd60v8zj678o','13':'https://www.bbc.com/news/articles/c7v3m826njno'}}
# Embed the report's explicitly conditional per-moment shape cross-check.
shape_rows={}
for line in (P/'REPORT.md').read_text().splitlines():
 if line.startswith('| M'):
  fields=[x.strip() for x in line.strip().strip('|').split('|')]
  if len(fields)==6 and fields[0].startswith('M') and fields[0][1:].isdigit():
   shape_rows[fields[0]]={'upper':fields[1],'middle':fields[2],'lower':fields[3],'sector_and_conditional_morphology':fields[4],'whole_gap_direction':fields[5],'status':'scenario-conditioned cross-check, not computed historical volume'}
assert set(shape_rows)=={m['id'] for m in points}
evidence={'M00':[1],'M01':[1],'M02':[1],'M03':[1,2,6],'M04':[1,2],'M05':[2],'M06':[1,8],'M07':[1,8],'M08':[9],'M09':[10],'M10':[12],'M11':[5,12],'M12':[12,13],'M13':[7,12],'M14':[11,12],'M15':[4],'M16':[4,5],'M17':[5,14],'M18':[5],'M19':[5,14]}
for m in points:
 m['conditional_shape']=shape_rows[m['id']]
 m['evidence_source_ids']=evidence[m['id']]
 m['uncertainty']='Narrative episode is source-backed to the degree specified in REPORT; representative coordinates, carry assumptions, actual gap, activation and complete system configuration remain unmeasured.'
mp['sources_checked']['7']='https://www.bbc.com/news/articles/cgr0pw00n7qo'
mp['sources_checked']['14']='https://www.jaguar.com/en-us/press-release.html'
(P/'MAP.json').write_text(json.dumps(mp,indent=2,ensure_ascii=False)+'\n')
# The validator executes separately against the artifact, not these in-memory objects.
print('Built MAP.json and STORY-AGREEMENT.json:',len(mom),'moments,',len(cells),'cells,',sum(len(m['coordinates']) for m in points),'coordinate observations')
