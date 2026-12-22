import json, re, datetime, pathlib
p=pathlib.Path(__file__).parent
text=(p/'STORY-SEED.md').read_text()
pattern=r'- \*\*(M\d\d) / ([CJ]\d\d) — (.*?), (.*?)\.\*\* (.*?)(?=\n- \*\*M|\n\n## )'
moments=[]
for m in re.finditer(pattern,text,re.S):
    mid,lane,title,date,body=m.groups()
    body=' '.join(body.split())
    splits=re.split(r'(?<=\.) (?=(?:Geometry:|The upper|This is differentiated|Logo/output|Some are guests|This is an interpretive|This revises|A narrower|Later evidence|Lower product|High design|A practical|The upper/output|The commentary|A new material|The width|This is a real|Persistence of))',body,maxsplit=1)
    moments.append({'id':mid,'lane_id':lane,'title':title,'date_or_stage':date,'story':splits[0], 'geometry_meaning':splits[1] if len(splits)>1 else 'Placement and morphology require separate evidence; see full narrative.'})
geometry=[
'Lower local/output embodiment coexists with upper chain-wide norm; baseline spread is not assumed zero.',
'Upper global/input strategy gains salience as investment affects local material practices; departure unknown.',
'Differentiated local-sector remodel and menu placements; no uniform guest trajectory follows.',
'Changed output logo and campaign may move differently from high constitutive hospitality claims; not automatically greater departure.',
'Competing high heritage interpretations and public output contest emerge; activation and departure remain unknown.',
'Upper interpretive accommodation and retention of an artifact in other outputs may shift independently of the logo.',
'Logo-output reversal and managerial listening may narrow one sector conditionally while other practices continue to diverge.',
'Conditional narrowing in high/marketing sector; outlet-level and whole-gap effects unknown.',
'Logo outcome does not constrain other sectors or prove a return to baseline.',
'Lower product and local service cells coexist with higher global heritage interpretation.',
'High global portfolio/engineering claims connect to lower material investment; directional change is not necessarily departure.',
'Availability contracts while local service for existing owners persists; lower-sector trajectories differ.',
'High design identity appears before output product, suggesting possible vertical shear not a measured gap.',
'Competing interpretations differentiate higher claim sectors; publicity does not determine population or activation.',
'Concept artifact adds a material design witness but is not production delivery; upper/lower relationship remains conditional.',
'Engineering provision and legacy service continue along different lower trajectories; gap is unknown.',
'Product reveal gives a new output witness to upper claims; no customer-delivery placement can yet be asserted.',
'Unknown subsequent deliveries and reception leave the whole-gap direction and market acceptance underdetermined.'
]
for moment, meaning in zip(moments,geometry): moment['geometry_meaning']=meaning
assert len(moments)==18,[(x['id'],x['title']) for x in moments]
assert [x['id'] for x in moments]==[f'M{i:02}' for i in range(18)]
cs=['chain-wide country-hospitality norm','management relevance-and-viability strategy','legacy logo/Old Timer brand artifact','2025 simplified logo artifact','local dine-in service practice','menu and food provision','store interior/remodel practice','habitual-guest heritage interpretation','public critic heritage interpretation','management listening-and-response practice','labor and supplier provision']
js=['distinctive luxury-automobile norm','strategic electric-repositioning policy','inherited Jaguar heritage interpretation','campaign and mark artifact','Type 00 concept artifact','Type 01 product realization','legacy-owner service practice','engineering and manufacturing provision','prospective luxury-buyer interpretation','critical heritage interpretation','distribution, ordering and delivery practice']
cells=[{'id':f'{prefix}{i:02}', 'meaning':v} for prefix, values in [('C',cs),('J',js)] for i,v in enumerate(values)]
obj={'system':{'status':'proposal for pair reconciliation, not a predetermined result','lanes':{'C':'Cracker Barrel brand-practice network','J':'Jaguar brand enterprise and ownership network'},'id_namespace':'M## globally unique moment IDs; C##/J## lane aliases are distinct from C##/J## cell IDs'},'candidate_A':{'C':'Sustain recognizable country hospitality through a viable restaurant-and-store practice.','J':'Create a distinctive desirable Jaguar automobile experience through a viable luxury-car enterprise.'},'boundary':{'C':'US company brand-practice network: management, design, employees, guests and suppliers insofar as involved; contextual public figures when intervening. Local outlet/encounter versus global chain; inputs labor, capital, supplies, feedback and outputs meals, experiences, branded artifacts.','J':'Jaguar enterprise, actual/prospective users, design, workers, suppliers, distribution and aftercare; wider JLR and spectators contextual when relevant. Local owner/dealer/product encounter versus global enterprise; inputs engineering, capital, components, feedback and outputs cars, service and brand claims.'},'moments':moments,'cells':cells,'unresolved':['Exact A wording and whether each is operative across its window.','Post-reversal implementation and Jaguar delivery/market acceptance remain unverified or future.','Partner reconciliation of lane IDs, moments and cell identities.','Evidence for historical coordinate assignments, departures and activation.','Drawing-dependent morphology, whole-gap change, and whether a different A invocation is warranted.']}
(p/'STORY-SEED.json').write_text(json.dumps(obj,indent=2,ensure_ascii=False)+'\n')
now=datetime.datetime.now().astimezone()
start=datetime.datetime.fromisoformat('2026-10-31T03:07:42-05:00')
phase={'status':'phase1_complete_provisional','elapsed_seconds_since_first_clock_check':round((now-start).total_seconds()),'elapsed_start_basis':'first checked clock in this session; launch time was not recorded; total budget is not reset','completed_at':now.isoformat(timespec='seconds'),'role':'top','moment_count':len(moments),'cell_count':len(cells),'sources_checked':[{'id':i,'url':u} for i,u in [(1,'https://abcnews.com/GMA/Food/cracker-barrel-old-logo-redesign-controversy/story?id=124987405'),(2,'https://www.cnbc.com/2025/08/26/trump-cracker-barrel-rebranding-logo.html'),(3,'https://www.bbc.co.uk/news/articles/cgr0pw00n7qo'),(4,'https://www.jaguar.com/en-us/press-release.html'),(5,'https://www.crackerbarrel.com/newsroom/news-releases/cracker-barrel-teams-up-with-country-music-star-jordan-davis'),(6,'https://media.jlr.com/jaguar/news/2024/12/jaguar-unveils-type-00-unmistakable-unexpected-dramatic'),(7,'https://investor.crackerbarrel.com/news-releases/news-release-details/cracker-barrel-provides-update-strategic-transformation-plan-and')]],'frozen_sources_checked':['../../inputs/theory/CURRENT-POSITION.md','../../inputs/records/runs/20261030-head-handover/HANDOVER.md','../../COMMON.md','../CASE.md','BRIEF.md'],'outputs':['STORY-SEED.md','STORY-SEED.json','PHASE1.json','citations.json'],'phase2_started':False,'partner_read':False,'phase2_parent_steering':'Make concrete conditional shape commitments under declared illustrative coordinates/drawing assumptions; trace upper ought activity and lower practices in both directions; explain rotation/shear/sector migration semantically; resolve counterpart story differences and do not use conflicting outcomes under identical IDs.','unresolved':obj['unresolved']}
(p/'PHASE1.json').write_text(json.dumps(phase,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({'moments':len(moments),'cells':len(cells),'elapsed_seconds':phase['elapsed_seconds_since_first_clock_check'],'ids':[m['id'] for m in moments]},indent=2))
