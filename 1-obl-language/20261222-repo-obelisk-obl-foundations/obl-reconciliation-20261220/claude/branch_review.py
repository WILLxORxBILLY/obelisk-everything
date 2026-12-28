from pathlib import Path
from collections import defaultdict
import csv, hashlib, json
from code_audit import text, fake, SENSITIVE

HOME=Path('/Users/will')
ARCHIVE=Path('/Volumes/Mini-Dump/CLAUDE-EXPORT-20261207/conversations/conversations.json')
PROJECTS=HOME/'.claude/projects'
NOV='032cd83c-539a-41ea-96ac-75eff00f78d4'
PARENT='ca8e5032-b7b6-4664-a7f4-8c495a1cc694'
EARLY_BRANCH='1d1d205c-9975-4bb7-87d6-c11cac268087'
CHILD='160b1245-e79c-4fc8-ba95-f9f904491b49'
LATE='06a87615-1be2-4a35-b6ea-1ba040c2836d'
LANGUAGE='02f4f4b5-6e1e-4507-9311-0518fef47df6'
LAYOUT='75f38321-8be2-4a1e-b2be-dd877115f779'
WEB='e8e260ff-f8e4-494b-9cfd-32e8efba37b9'

def tsv(path, headings, rows):
    with open(path,'w') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(headings.split());w.writerows(rows)

def root(sid):
    return next(PROJECTS.rglob(sid+'.jsonl'))

def read(path):
    events={}; ordered=[]; parents=set(); docs={}
    with open(path) as f:
        for i,line in enumerate(f,1):
            if not line.strip():
                continue
            obj=json.loads(line)
            u=str(obj.get('uuid','')); p=str(obj.get('parentUuid') or '')
            if p:parents.add(p)
            if u:
                d=hashlib.sha256(line.encode()).hexdigest()
                events[u]=(d,obj.get('timestamp',''),i)
            m=obj.get('message') or {}; role=m.get('role',''); body=text(m)
            if role in ('user','assistant') and body.strip() and not SENSITIVE.search(body):
                ordered.append((i,obj,body))
                if u and not fake(body,obj):
                    docs[u]=(role, hashlib.sha256(body.encode()).hexdigest())
    return events,ordered,parents,docs

def same_prefix(bigger,small):
    with open(bigger,'rb') as s, open(small,'rb') as d:
        while True:
            x=d.read(1024*1024)
            if not x:
                return True
            if s.read(len(x))!=x:
                return False

def compare(paths, ref, allset, label):
    out=[]; a=allset[ref]
    for p in paths:
        b=allset[p]; shared=a[0].keys() & b[0].keys(); overlap=[u for u in shared if a[0][u][0]==b[0][u][0]]; exact_doc=[u for u in a[3].keys() & b[3].keys() if a[3][u]==b[3][u]]
        delta=b[0].keys()-a[0].keys(); missing=a[0].keys()-b[0].keys(); ext=b[2]-b[0].keys()
        times=[v[1] for v in b[0].values() if v[1]]
        delta_user=[u for u in delta if b[3].get(u,('',))[0]=='user']
        out.append([label,str(ref),str(p),p.stat().st_size,len(b[0]),len(shared),len(overlap),len(exact_doc),len(delta),len(missing),len(delta_user),len(ext),len(ext & a[0].keys()),len(ext & set().union(*(v[0].keys() for v in allset.values()))),same_prefix(ref,p),min(times,default=''),max(times,default='')])
    return out

root_paths={k:root(k) for k in (NOV,PARENT,EARLY_BRANCH,CHILD,LATE,LANGUAGE,LAYOUT)}
with open('code-session-joins.tsv') as f:
    ledger={x['cli_id_if_relevant']:x for x in csv.DictReader(f,delimiter='\t')}
nov=[Path(p) for p in ledger[NOV]['root_locators_if_relevant'].split(' ; ')]
late=[root_paths[x] for x in (LATE,'962cdd00-5885-4026-a7e6-6b792ee1dbc8','ee49df42-b07b-470f-aa43-bbe2d70e1300','9d88c4d7-5354-4e59-967b-013dad6f15c0') if x in root_paths]
for sid in ('962cdd00-5885-4026-a7e6-6b792ee1dbc8','ee49df42-b07b-470f-aa43-bbe2d70e1300','9d88c4d7-5354-4e59-967b-013dad6f15c0'):
    late.append(root(sid))
combined={p:read(p) for p in set(nov+late+list(root_paths.values()))}
comparisons=compare(nov,root_paths[NOV],combined,'November root editions')
comparisons+=compare([root_paths[x] for x in (PARENT,EARLY_BRANCH,CHILD)],root_paths[PARENT],combined,'December positional family')
comparisons+=compare(late,root_paths[LATE],combined,'December review family')
tsv('branch-comparison.tsv','family reference compared bytes event_uuids shared_uuids exact_shared_event_records exact_shared_role_and_body new_event_uuids missing_reference_uuids new_user_text_uuids parent_uuids_outside_file outside_parents_in_reference outside_parents_in_all_compared byte_prefix_of_reference earliest latest',comparisons)

curated={NOV:{4522:'Historical refusal to import v3 terms into v4',4615:'Assent to tag eligibility condition',4648:'Assistant records gate and opens encounter outcome',4652:'Two persist and may mutate',4673:'Assent to origin-free crossing and asks for Markov model',4694:'State depends on unit, substrate and activation',4707:'Exact local step and present-only question',4711:'Explicit assent to local step question',4727:'Assistant records assent and asks about executor',4731:'Executor unsettled',4753:'Tentative independently graded shared target',4764:'Tentative human direction of grading',4786:'Presume several sources of determinism according to level',5139:'Rejects previous research recommendations',5915:'Requests end-to-end resynthesis'},PARENT:{8:'Frames lane as exploratory ideation',180:'Expression equals an LLM session; context compaction and merge proposed',199:'Asks how influence works; wiring is a question',236:'Asks about probe ingress and egress',277:'Wary of shared repo as milieu',289:'V6 substrate and origin-stripped proposal in quoted context',363:'Suggests position as signal',394:'States positional shared field reading, asks about Markov probing',434:'UUID-less replay of original positional statement',457:'Questions about turn, compaction and geometric games',467:'Assistant proposes probe per externally crossing turn',472:'Challenges the proposed internal thinking rule',491:'Request to launch nested metricless branch',528:'Assistant reports child Desktop identifier',674:'Hard pivot to fresh build repository',771:'Reopens whether Rust and Lean are optimal',987:'Requires model agnosticism in builder/orchestration',1102:'Obelisk-v6 foundation reflected in build/app repository',1313:'Assistant proposes practical compile-time dependency',1318:'Authorizes dispatch of architecture note',1741:'Suggests separate theorem foundation and computational source checked against it',1748:'Assistant misreads core placement',1759:'Authorizes dispatch of note',1776:'Corrects number-free core as runnable core logic',1789:'Assistant acknowledges reversed placement and corrects',1797:'Assistant reports correction and leaves checking-statement location open',1821:'Assistant reports other session received and applied correction',1857:'Authorizes updating two records',1972:'Names app repository Canonicle',2450:'Rejects treating invariants and desirable end state as settled',2458:'Assistant admits missing authorization on kernel and reply interpretation',2463:'Requests decision audit and says end-state manifesto is being drafted'},EARLY_BRANCH:{282:'Independent branch challenges meaning of commit'},CHILD:{914:'Rejects cut analogy and redirects to boundary probing',931:'Requests metricless composable boundary primitive',1060:'Requests actual invariants of metricless theory',1227:'Challenges attribution of wiring and cut',1235:'Assistant admits wiring source is agent-written floor',1239:'Orders item 2 removed and restarted',1312:'Assistant records removed consequences, including turn-as-probe'} ,LATE:{8:'Requests cross-provider retrospective survey',13470:'Requests nested plain-English review session',14682:'Limits this session to observation of active work',15615:'Requests cross-provider coverage',17038:'Reasserts observer-only guardrail'}}
rows=[]
curated[LANGUAGE]={10:'Parent-agent launch background identifies the supplied design note',1053:'Assistant reports correction to composition and shared-port claims',1090:'Direct request to compare the synthesis export',1187:'Direct delivery of the full Markdown export',1256:'Assistant reports Lean diagnostics for embedded source',1343:'Assistant records four separate module commits',1384:'Direct request to integrate findings with other sessions',2035:'Assistant reports six modules on main and remaining branch documentation'}
curated[LAYOUT]={4390:'Misread executable layer recommendation, received from another assistant in user envelope',4476:'Sending assistant withdraws its misreading in user envelope'}
for sid,index in curated.items():
    path=root_paths[sid]
    for i,obj,body in combined[path][1]:
        if i in index:
            rows.append(['JSONL physical line',str(path),sid,i,obj.get('uuid') or '',obj.get('parentUuid') or '',obj.get('timestamp') or '',obj['message']['role'],index[i]])
conv=next(x for x in json.loads(ARCHIVE.read_bytes()) if x['uuid']==WEB)
for i,point in [(104,'Requests recovering trajectory and evidence'),(106,'Requests consulting Claude Perplexity predecessor'),(108,'Asks whether geometry could be realized in other ways'),(109,'Assistant distinguishes several preservation relations'),(253,'Asks to keep the rest of the work available'),(257,'Human challenges completeness of synthesis')]:
    m=conv['chat_messages'][i]
    rows.append(['JSON zero-based message index',str(ARCHIVE),WEB,i,m['uuid'],m.get('parent_message_uuid') or '',m['created_at'],m['sender'],point])
tsv('original-turns.tsv','locator_kind source session_or_conversation locator event_id parent_id timestamp role reading',rows)
expected=sum(len(v) for v in curated.values())+6
print('curated',len(rows),'expected',expected)
print('missing',[(s,k) for s, idx in curated.items() for k in idx if not any(r[2]==s and r[3]==k for r in rows)])
