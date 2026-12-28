#!/usr/bin/env python3
"""Generate one self-contained local research index. Only public conversational
answers, public progress updates and scrubbed input excerpts enter the text layer.
Rebuild from the supplied TSV snapshot and the sanitized text packed in a prior Sourcebook.html, or pass --messages and --read-progress to use the local extraction sidecar and verify the public progress records in the original segments.
No network resources, logs, hidden channels, shell bodies or attachment payloads.
"""
from pathlib import Path
import argparse, base64, collections, csv, datetime, gzip, html, json, re
from functools import lru_cache

here=Path(__file__).resolve().parent
arg=argparse.ArgumentParser(description=__doc__)
arg.add_argument('--sources',type=Path,default=here/'sources' if (here/'sources').exists() else Path('/Users/will/Developer/obelisk-v6-wt/Obeliskal-Theory/sources'))
arg.add_argument('--supplements',type=Path,help='Directory containing supplemental-*.tsv. Defaults to the source directory or script directory.')
arg.add_argument('--read-progress',action='store_true',help='Read only the indexed public progress message lines, verify their hashes and scrub for display.')
arg.add_argument('--base',type=Path,help='Earlier HTML containing sanitized answers and excerpts. Also provides sanitized progress when available.')
arg.add_argument('--messages',type=Path,default=here/'work/messages.ndjson')
arg.add_argument('--output',type=Path,default=here/'Sourcebook.html')
args=arg.parse_args()
csv.field_size_limit(32*1024*1024)
S=args.sources
import bisect

BOUNDARY=re.compile(r'^#{1,5}\s+(?:\d+\s*(?:[·.:|-] )|20\d\d-\d\d-\d\d\s[\d:]+\s[A-Z]+ · )?(user|assistant|system|developer|reasoning|thoughts|tool|will|codex)\b',re.I)
BLOCKED=re.compile(r'(?i)(?:\bthoughts\b|\breasoning(?:_recap)?\b|\bmodel_editable_context\b|· code\b|· .*tool_call|· commentary|· analysis|· hidden|· system|· developer)')
LEGACY=re.compile(r'(?i)(?:transcript|/turns/turn_|/record/turn|/history/.*(?:turn|verbatim))')
REDACT=re.compile(r'(?i)(?:\b(?:em_(?=[a-z0-9]{26})|sk-(?:proj-)?|ghp_|github_pat_|AIza|xox[baprs]-|AKIA|eyJ[a-zA-Z0-9_-]{9,}\.)[a-zA-Z0-9_-]{14,}|(?:api[-_ ]?key|authorization|access[-_ ]?token|password|credential|secret)\s*[=:]\s*\S{5,}|-----BEGIN \w* ?PRIVATE|data:image/|<oai-mem-citation>|<\|im_start|(?<!\w)user-[a-zA-Z0-9]{17,}|\b[a-z0-9._-]{1,64}@[a-z0-9.-]+\.[a-z]{2,})')
ABUSE=re.compile(r'\b(?:motherfuck\w*|fuck\w*|nigg\w*|bullshit)\b',re.I)
def blocked_intervals(headings):
    boundaries=collections.defaultdict(list)
    sensitive=set()
    for source,n,h in headings:
        m=BOUNDARY.match(h)
        if not m:continue
        role=m[1].lower()
        is_private=role in ('reasoning','thoughts','system','developer','tool') or bool(BLOCKED.search(h))
        if is_private:
            sensitive.add(source)
        boundaries[source].append((int(n),is_private))
    return {s:sorted(seq) for s,seq in boundaries.items() if s in sensitive or LEGACY.search(s)}
def shield(interval,source,number,body):
    if source in interval:
        rows=interval[source]
        pos=bisect.bisect_right(rows,(int(number),True))-1
        if pos>=0 and rows[pos][1]:
            return '[Legacy internal section · location only]'
    if REDACT.search(body):return '[Sensitive line omitted]'
    return ABUSE.sub('…',body)


V6='/Users/will/Developer/obelisk-v6'
def read(name):
    with (S/(name+'.tsv')).open(encoding='utf-8-sig',newline='') as f:
        c=csv.reader(f,delimiter='\t')
        next(c)
        yield from c
def dump(v): return json.dumps(v,ensure_ascii=False,separators=(',',':'))
def pack(v): return base64.b64encode(gzip.compress(dump(v).encode(),compresslevel=5,mtime=0)).decode()
data={}
info=[]
def group(key,label,summary,columns,records):
    columns=['Title','Section','Text']+columns.split('|')
    rr=list(records)
    assert all(len(r)==len(columns) for r in rr), (key,len(columns),next(r for r in rr if len(r)!=len(columns)))
    encoded=dump(rr)
    if re.search(r'(?i)\b(?:em_[a-f0-9]{29}|sk-(?:proj-)?[a-z0-9_-]{18}|ghp_[a-z0-9]{14}|data:image/|-----BEGIN [A-Z ]*PRIVATE)',encoded):raise ValueError('Potential credential in '+key)
    data[key]=pack(rr)
    info.append([key,label,len(rr),summary,columns])
    print(key,len(rr), len(data[key]),flush=True)

secret=re.compile(r'(?i)(?:\b(?:em_(?=[a-z0-9]{26})|sk-(?:proj-)?|ghp_|github_pat_|AIza|xox[baprs]-|AKIA|eyJ[a-zA-Z0-9_-]{9,}\.)[a-zA-Z0-9_-]{14,}|(?:api[-_ ]?key|authorization|access[-_ ]?token|password|credential|secret)\s*[=:]\s*\S{5,}|-----BEGIN \w* ?PRIVATE|data:image/|<oai-mem-citation>|<\|im_start|(?<!\w)user-[a-zA-Z0-9]{17,}|\b[a-z0-9._-]{1,64}@[a-z0-9.-]+\.[a-z]{2,})')
danger=re.compile(r'(?i)(?:\b(?:secret|password|credential|authorization|api[_ -]?key|bearer|chain.of.thought|internal reasoning|private reasoning|analysis channel)\b|<system>|<developer>|<assistant>|<analysis>|<reasoning>|<environment_context>|[^a-z]token=|^.{0,12}\{".*":\s*".{160}|[A-Za-z0-9+/]{95,}={0,2}|\b(?:ssh-rsa|gh[pousr]_[0-9a-z]{22,})\b)')
abuse=re.compile(r'\b(?:motherfuck\w*|fuck\w*|nigg\w*|bullshit)\b',re.I)
invisible=re.compile('[\u200b-\u200f\u202a-\u202e\u2060-\u206f\ufeff]')
def safe(s):
    if danger.search(s) or secret.search(s): return '[Sensitive line omitted]'
    return invisible.sub('',s).replace('/Users/will/','~/')
def clipped(s,n=127):
    s=' '.join(s.split())
    return s if len(s)<=n else s[:n-1].rstrip()+'…'
@lru_cache(maxsize=65535)
def path(s): return safe(s)
def clean(body,user=False):
    body=body.split('<oai-mem-citation>')[0]
    if user:
        if '<response-annotations>' in body:
            try:
                values=json.loads(body.split('<response-annotations>')[1].split('</response-annotations>')[0])
                body='\n'.join('Annotation · '+r.get('annotation','') for r in values)+'\n'+body.split('## My request:')[-1]
            except (ValueError,TypeError,KeyError):body='Annotated a prior answer.'
        elif '<send_user_message_question_reply>' in body:
            try: body='\n'.join('Reply · '+r['answer'] for r in json.loads(body.split('>',1)[1].split('</')[0]))
            except (ValueError,TypeError,KeyError):body='Replied to a clarification.'
        elif '## My request:' in body:
            prompt=body.split('## My request:',1)[1].strip()
            if not prompt:
                title=re.search('## "([^"]{2,140})',body)
                prompt='Request in a pasted attachment.' + (' '+title[1] if title else '')
            body=prompt
        body=abuse.sub('…',body)
    body=re.sub(r'(?ms)^\s*~{3}.*?^~{3}\s*$|^\s*\x60{3}.*?^\x60{3}\s*$','\n[Code block omitted]\n',body)
    body=re.sub(r'(?m)^.*(?:codex-(?:annotation|file-citation)|::created-thread|visualize|<image name|</image>|<turn_aborted>|<permissions instructions>|^::browser-|^<response-annotations>).*$','',body)
    body=re.sub(r'\[@[^\]]{0,200}\]\(plugin://[^)]+\)','',body)
    body=re.sub(r'\]\((?:https?://|/Users/|codex://)[^)\n]+\)',']',body)
    body=re.sub(r'(?:https?|plugin|codex)://[^\s)<>]+','[link]',body)
    body=re.sub(r'(?m)/var/folders/.*$|/Users/will/\.codex/(?:sessions|memories|attachments|tmp)/[^\s)]*','[source]',body)
    body=re.sub(r'(?i)\[REDACTED\]','[omitted]',body).replace('&#x20;',' ')
    body='\n'.join(safe(x) for x in body.splitlines())
    body=re.sub(r'\n{3,}','\n\n',body).strip()
    if user: body=clipped(body,620)
    return body or 'See the source pointer for this record.'
def heading(s,fallback):
    for l in s.splitlines():
        t=l.strip('#*_ []\t').replace('**','')
        if len(t)>10 and not t.startswith(('source]', 'omitted]', 'Code block','Sensitive line','link]')):return clipped(t,113)
    return clipped(s or fallback,113)

threads={a:[safe(n),lane,parent,*counts] for a,n,lane,parent,*counts in read('threads')}
def title(uid):
    t=threads.get(uid,['','root',''])
    if t[1]=='root':return t[0] or uid[:8]
    return t[1].rsplit('/',1)[-1].replace('_',' ')+' · '+(threads.get(t[2],[''])[0] or t[2][:8])
def who(uid):return 'Main' if threads[uid][1]=='root' else 'Delegated'
def clock(z):
    return (datetime.datetime.fromisoformat(z.replace('Z','+00:00'))-datetime.timedelta(hours=6)).strftime('%d Dec %H:%M')
records=list(read('messages'))
byref={(r[4],str(r[5])):r for r in records}
import hashlib
flt=collections.defaultdict(dict)
for row in records:
    if row[3]=='commentary':flt[row[4]][int(row[5])]=row
markers=re.compile(r'(?i)\b(?:API[ _-]?key|passphrase|credentials?|password|secrets?|token(?:s)?|bearer|tokenization|client[_ -]?id|private key|cookie|signed URL|internal reasoning|hidden reasoning|system prompt|developer instructions|auth(?:orization)?|personal information|payment|private message|bank account|email|phone number|birthdate|mailing address|SSN|social security|raw logs?|tool (?:arguments?|inputs?|output|calls?)|computer history|memory files?|credit card|agent instructions|github_pat_|sk-proj-)\b|[/~](?:Users/|\.codex|tmp/|private/|var/)|<\w{2,}[\s>]|::[\w\-]+[{]|[\w.]+@[\w.]+\b|(?<!\w)[\w-]{34,}|^\s*(?:\x60\x60\x60|[{])')
project_text=re.compile(r'(?i)\b(?:browser activity|repo|branch|fields?|statement|derive|counts?|build lock|obelisk|quantum|otherness|qubits?|proof\w*|theorems?|lemmas?|papers?|manuscript|linear|parity|measurement|Pauli|binding|qubits?|fibonacci|composition|closure|carrier|Hamming|binary|phase|algebra\w*|operations?|probability|trajectory|petersen|gravity|memory|calculation|formula\w*|hypothes\w+|commut\w+|boundary|geometry|invariant|causal|corner|spectr\w*|unique|bound|qubit|family|graphs?|gates?|test\w*|search|lean|deleti\w*|finite|criterion|source\w*|inequalit\w*|sensor\w*|formal\w*|Hilbert|reduction|ran[kg]\w*|literature|counterexample|math\w*|admissib\w*|rigid\w*|cla[iy]\w*|polar\w*|recover\w*|compu\w*|encode\w*|questions?|verify|checks?|example|model\w*|read\w*|transition|extension|joint|entang\w*|outcome|feed\w*|cell\w*|distinguish\w*|code\w*|construct\w*|update\w*|identity|degener\w*|physical|observable|experiment\w*|artifacts?|notation|result\w*|evidence|proofs?|dimension\w*|scope|realiz\w*|space|operator\w*|Boolean|axioms?|signs?|symplectic|states?|triangle|equival\w*|roots?|entropy|dynamics|rank|bounds?|assumption\w*|divis\w*|structure\w*|history|ports?|matching|relational|distinction\w*|setpoint|order\w*|campaign|resource\w*|control\w*|witness\w*|answers?|chain\w*|falsif\w*|construct\w*|partition\w*|injectiv\w*|pair\w*|coordinates?|group\w*|information|examples?|recover\w*|sharing|dependency|classif\w*|prompt|exchange\w*|context\w*|theor\w*|thread\w*|corpus|supplement|review\w*|irreversib\w*|symmetr\w*|normal\w*|realiz\w*|books?|plate\w*|figure\w*|citation\w*|format\w*|PDF|references?|diagrams?|equation\w*|sections?|document\w*|chapter\w*|pages?|illustrat\w*|layout|paper\w*|visual\w*|tables?|atlas|notes?|sketch\w*|render\w*|HTML|word|typeset\w*|file\w*|appendi\w*|report\w*|verif\w*|search\w*|scan\w*|research|number\w*|reply|version\w*|edit\w*)\b')
location='[Location only · text withheld]'
def progress_text(s):
    if s.startswith('::browser-complete'):
        caption=re.search(r'title="([^"]{1,90})"',s)
        if not caption:return location
        s='Browser activity · '+caption[1]
    s=clean(s).strip()
    if s.startswith('See the source pointer') or markers.search(s) or danger.search(s) or secret.search(s) or '[Sensitive line' in s:return location
    if not project_text.search(s):return location
    return abuse.sub('…',s)
def read_progress():
    for uid,p,*_ in read('segments'):
        seg=Path(p).name
        if not flt.get(seg):continue
        with open(p,'rb') as f:
            for n,raw in enumerate(f,1):
                row=flt[seg].get(n)
                if row is None:continue
                j=json.loads(raw);b=j['payload']
                assert uid==row[1] and j['timestamp']==row[0] and j['type']=='response_item'
                assert b.get('type')=='message' and b.get('role')=='assistant' and b.get('phase')=='commentary'
                s='\n'.join(x.get('text','') for x in b.get('content',[]) if x.get('type') in ('input_text','output_text')).strip()
                assert hashlib.sha256(s.encode()).hexdigest()==row[8]
                yield (seg,str(n)),progress_text(s),s

public={}
old=args.base or next((p for p in [args.output,here/'Sourcebook-full.html',here/'Sourcebook.html',here.parent/'Sourcebook.html'] if p.is_file()),None)
if old:
    # Public subsets only. Never read an arbitrary embedded script as code.
    source=old.read_text(encoding='utf-8')
    for group_id in ['answers','questions','progress']:
        marker='id="d-'+group_id+'">'
        if marker not in source:continue
        packed=source.split(marker,1)[1].split('</script>',1)[0]
        for row in json.loads(gzip.decompress(base64.b64decode(packed))):
            ref=(row[7],row[8])
            pointer=byref[ref]
            assert pointer[8]==row[9] and pointer[1]==row[4], 'Mismatched prior edition'
            public[ref]=row[2]
    del source
if args.messages.is_file() and (not old or args.read_progress):
    with args.messages.open() as f:
        for line in f:
            utc,uid,lane,role,segment,number,turn,txt=json.loads(line)
            if role not in ('user','final_answer') or (role=='user' and lane): continue
            r=byref[(segment,str(number))]
            assert r[1]==uid and r[3]==role and r[0]==utc
            public[(segment,str(number))]=clean(txt,role=='user')
if args.read_progress:
    for ref,excerpt,_ in read_progress():
        public[ref]=excerpt
# All delegated input rows in this edition match a main message by exact
# SHA-256. Avoid rereading inputs or guessing their origin from their wording.
input_by_hash={r[8]:public[(r[4],r[5])] for r in records if r[3]=='user' and r[2]=='root'}
for r in records:
    if r[3]=='user' and r[2]!='root':
        public[(r[4],r[5])]=input_by_hash.get(r[8],location)
if set(public)!=set(byref):
    raise ValueError('Missing indexed records. Use --base pointing to the full edition, or supply the local sources and --read-progress.')
assert len(public)==len(records)
print('Linked message texts',len(public),'location only',sum(v==location for v in public.values()),flush=True)
def detail(row):
    utc,uid,lane,role,seg,no,turn,size,sha,tags=row
    return [title(uid),uid,utc,turn,seg,no,sha,tags,size]
msgcols='Conversation|Thread|UTC|Turn|Segment|Line|Message SHA-256|Tags|Original characters'
def messages(mode):
    for row in sorted(reversed(records),key=lambda row:row[2]!='root'):
        utc,uid,lane,role,seg,no,turn,size,sha,tags=row
        if mode=='questions' and (role!='user' or lane!='root'):continue
        if mode=='answers' and role!='final_answer':continue
        if mode=='progress' and role!='commentary':continue
        if mode=='inherited' and (role!='user' or lane=='root'):continue
        if mode=='messages':
            h=title(uid)
            k={'user':'Input','commentary':'Progress','final_answer':'Answer'}[role]
            body='Index pointer · '+k+' · '+lane+'\n\n'+(tags or 'No keyword tags')
        else:
            body=public[(seg,no)]
            h=heading(body,title(uid))
            k={'questions':'Researcher','inherited':'Inherited input','answers':'Answer','progress':'Progress'}[mode]
        yield [h,clock(utc)+' · '+who(uid)+' · '+k,body,*detail(row)]
group('answers','Answers','Sanitized final replies. Main sessions appear first, newest first within each group. Replies may have been superseded.',msgcols,messages('answers'))
group('questions','Researcher','Short sanitized excerpts of interactive user messages. Pasted earlier replies and annotations can occur here.',msgcols,messages('questions'))
group('inherited','Inherited inputs','Delegated copies of researcher inputs. All 264 have an exact message hash match in Researcher, across 60 distinct texts. Each reference preserves its own thread and line.',msgcols,messages('inherited'))
group('progress','Progress','Public updates from main and delegated threads. These can describe work still in progress. Four browser completion records retain their visible captions.',msgcols,messages('progress'))
def historical():
    register=S/'evening-register.csv'
    if not register.exists(): register=S.parent.parent/'tonight-theorems/Theorems.csv'
    for row in csv.DictReader(register.open(encoding='utf-8-sig',newline='')):
        def g(k):return safe(row[k])
        src=re.sub('#L[0-9]+$','',g('url')); line=re.search('#L(\\d+)$',g('url'))
        if not src.startswith('~/'):src=g('source')
        yield [g('id')+' · '+g('title'),g('section')+' · '+g('status'),g('claim'),'Scope · '+g('limit'),g('why'),g('novelty'),g('evidence'),g('window')+' · '+g('clock'),src,line[1] if line else '',g('source_sha256'),g('aliases')]
group('register','Earlier register','The 378-record evening register preserved with its own claim, limit and novelty fields. These verdicts are historical.','Limit|Context|Prior-art label|Evidence|Original period|Source|Line|Source SHA-256|Aliases',historical())
later=S.parent/'checks'/'Bisector'
if (later/'delta.tsv').exists():
    with (later/'commits.tsv').open() as file:
        group('later_commits','Later Git snapshot','These in-window commits reached the local Git references after the frozen conversation.','Commit|UTC',([subject,'Later snapshot',sha,sha,t] for sha,t,subject in csv.reader(file,delimiter='\t')))
    with (later/'delta.tsv').open() as file:
        rows=csv.reader(file,delimiter='\t')
        next(rows)
        group('later_wall','WALL additions','Fourteen additional theorem statements at bccd86d. The first 10,990 entries have the same statements and axiom labels.','Source|Line|Axioms|Commit',([key,'Bisector symmetry',statement,path(str(later/p)),line,ev,sha] for key,ev,statement,p,line,sha in rows))
hashes={p:h for _,p,h,*_ in read('artifacts')}
roles={row[4]+':'+row[5]:row for row in records}
blocked=blocked_intervals(read('headings'))
def passages(name):
    for src,num,s in read(name):
        v=safe(shield(blocked,src,num,s))
        if name=='headings':v=v.lstrip('# ')
        m=roles.get(src)
        if m:
            uid=m[1]
            if m[3]=='user':v=abuse.sub('…',v)
            label=who(uid)+' · '+title(uid)
            loc=['',num,m[4],m[5],uid,m[6],m[8]]
        else:
            label=Path(src).name
            loc=[path(src),num,'','','','',hashes.get(src,'')]
        yield [clipped(v,125),label,v,*loc]
for name,label,summ in [('formulas','Formulas','Lexical hits in the messages and referenced files. Line in text counts within a message for session hits. Duplicates and non-mathematical matches remain.'),('statements','Proof openings','Theorem, lemma, proof and definition openings extracted from referenced texts.'),('headings','Headings','Headings of versioned research notes, external histories, and older source texts. A heading is a pointer.')]:
    group(name,label,summ,'Source|Line in text|Segment|Message line|Thread|Turn|Source or message SHA-256',passages(name))
group('wall','WALL','Statements and printed evidence for the v6 WALL at commit b52ee00. A printed dependency list does not establish a physical interpretation.','Module|Source|Line|Printed evidence|Commit',([name,module,s,module,path(V6+'/WALL.md'),l,ev,'b52ee00427ee9f7ac1e694f1b616ac3aac4450c8'] for name,module,l,ev,s in read('wall')))
def decls():
    for cat,kind,name,p,no,oid,summary in read('lean-declarations'):
        yield [safe(name) or 'Anonymous '+kind,cat+' · '+kind,safe(summary),path(V6+'/'+p) if cat=='main' else path(p),no,oid]
group('lean','Lean declarations','Lexical declaration previews, deduplicated by Git blob across versions. A declaration here may be a definition, an axiom, or an example.','Source|Line|Blob SHA-1',decls())
group('paths','Lean files','Source locations for all indexed Lean blobs, including historical commits and references. Historical paths need their corresponding revision.','Source|Blob SHA-1|Commit or refs|Declarations',([Path(p).name,cat,'Location on this revision',path(V6+'/'+p) if cat=='main' else path(p),oid,ref,n] for oid,cat,p,ref,n in read('lean-files')))
group('artifacts','Artifacts','File locations at collection. The period labels use modification time. Older references and items saved later appear as separate groups.','Source|File SHA-256|Bytes|Modified UTC',([path(Path(p).name),period+' · '+area,path(p),path(p),sha,size,t] for area,p,sha,size,t,period in read('artifacts')))
group('members','Archive entries','Member metadata only. The source points to the containing archive.','Source|Member|Bytes|CRC32|Member SHA-256',([path(Path(item).name),Path(z).name,path(item),path(z),path(item),size,crc,sha] for z,item,size,crc,sha in read('members')))
group('messages','Message pointers','Pointers to all 3,333 indexed messages, with the corresponding sanitized text shown on selection. Search a turn ID to join across tables. Use the thread ID to isolate a branch.',msgcols,messages('messages'))
group('sessions','Sessions','Interactive and delegated v6 thread identifiers and message counts. Side shells with no substantive messages are retained.','Thread|Parent|Segments|Turns|Inputs|Progress|Answers',([title(uid),who(uid),t[1],uid,t[2],*t[3:8]] for uid,t in sorted(threads.items(),key=lambda e:(e[1][1]!='root',e[0]))))
group('turns','Turn starts','Every task start indexed by the session scan, including delegated work. Follow-up prompts may occur inside a turn.','Thread|Segment|Line|UTC|Turn',([title(uid),clock(utc)+' · '+who(uid),i,uid,seg,no,utc,i] for uid,seg,no,utc,i in read('turns')))
group('segments','Segments','SHA-256 covers in-window records after the segment header. No transcript files are embedded.','Thread|Segment|Records|First UTC|Last UTC|Segment SHA-256',([title(uid),who(uid),Path(p).name,uid,Path(p).name,n,first,last,sha] for uid,p,n,first,last,sha in read('segments')))
group('tools','Tool pointers','Event metadata only. Input, output and command text are excluded. Hashes refer to original event records.','Thread|Segment|Line|UTC|Turn|Approximate size|Event SHA-256',([name or kind,kind+' · '+who(uid),title(uid),uid,seg,no,utc,turn,size,sha] for uid,seg,no,utc,turn,kind,name,size,sha in read('tools')))
group('commits','Commits','Git commit subjects observed in the research window.','Commit|Date',([safe(c),t[:10],sha,sha,t] for sha,t,c in read('commits')))
group('refs','Git references','Branches and references in the source snapshot. Dates refer to their tips.','Commit|Date',([ref,t[:10],oid,oid,t] for ref,oid,t in read('lean-refs')))
group('images','Image pointers','Serialized image object hashes and message locators. No image contents.','Thread|Segment|Line|Object SHA-256',([title(uid),who(uid),'Image attachment',uid,seg,no,sha] for uid,seg,no,sha in read('images')))
if (S/'BM'/'members.tsv').exists():
    area=path(next(read('gaps'))[0])
    group('gaps','Initial exclusions','This path exceeded the first scan limit. The BM collections supply a separate read-only archive audit.','Source',([Path(p).name,'Resolved',why+' during the first pass. See BM reports, members, formulas and statements.',path(p)] for p,why in read('gaps')))
    group('bm_reports','BM reports','Nineteen checkpoints of an earlier handoff. Their recorded results have their own scope.','Source|Member|SHA-256|Formula hits|Statement hits',([phase+' · '+Path(m).name,phase,m,area,m,h,f,t] for phase,m,h,f,t in read('BM/reports')))
    group('bm_members','BM members','All direct members. The hash of each file covers its uncompressed bytes. Nested archives are counted as files.','Source|Member|Bytes|CRC32|SHA-256|Seal|Manifest|Earlier manifest|Formula hits|Statement hits',([Path(m).name,phase or scope,m,area,m,size,crc,h,seal,manifest,prior,f,t] for phase,m,size,crc,h,seal,manifest,prior,scope,f,t in read('BM/members')))
    group('bm_math','BM formulas','TeX occurrences and candidate algebra lines in the archived research notes. Locators only.','Source|Member|Line|Last line|Column|Member SHA-256',([Path(m).name+' · '+n,phase or 'BM handoff',k,area,m,n,last,col,h] for phase,m,n,last,col,k,h in read('BM/formulas')))
    group('bm_claims','BM statements','Statement and proof openings in the archived research notes. Locators only.','Source|Member|Line|Member SHA-256',([k+' · '+Path(m).name+' · '+n,phase or 'BM handoff',m,area,m,n,h] for phase,m,n,k,h in read('BM/statements')))
else:
    group('gaps','Exclusions','Explicitly recorded exclusions. No data from the excluded archive are embedded.','Source',([Path(p).name,'Excluded',why,path(p)] for p,why in read('gaps')))

supp_dir=args.supplements or next((p for p in [S,here,here.parent/'sources',here.parent,args.output.parent,args.output.parent/'sources'] if (p/'supplemental-artifacts.tsv').exists()),None)
if supp_dir:
    def supplement(name):
        with (supp_dir/('supplemental-'+name+'.tsv')).open(encoding='utf-8-sig',newline='') as f:
            rows=csv.reader(f,delimiter='\t')
            next(rows)
            yield from rows
    extra_hashes={p:h for p,h,*_ in supplement('artifacts')}
    group('outside','Linked files','Additional paths located outside the initial inventory. A reference may come from a listing. Hash matches identify exact copies.','Source|File SHA-256|Bytes|Modified UTC|Prior match|Reference type|References|Thread|Segment|Line',([path(Path(p).name),period+' · '+k,path(p),path(p),sha,size,t,k,kind,count,uid,seg,line] for p,sha,size,t,period,k,kind,count,uid,seg,line in supplement('artifacts')))
    group('outside_links','Link locations','Exact provenance of the supplemental paths. A tool result can be a directory listing. No commands or tool content included.','Source|Thread|Segment|Line|UTC|Event|File SHA-256',([path(Path(p).name),clock(t)+' · '+origin,path(p),path(p),uid,seg,line,t,k,extra_hashes[p]] for p,t,uid,origin,seg,line,k in supplement('links')))
    group('outside_members','Linked archives','Contents indexed by name and digest only. Hash matches refer to the initial inventory.','Source|Member|Bytes|CRC32|Member SHA-256|Prior match',([path(Path(m).name),path(Path(p).name),path(m),path(p),path(m),size,crc,sha,k] for p,m,size,crc,sha,k in supplement('members')))
    group('outside_math','Linked formulas','Delimited TeX from three earlier mathematical notes and native Word equation positions. Word locations are one-based paragraph and equation numbers in document.xml.','Source|Line|Locator|Paragraph / equation|Source SHA-256',([clipped(safe(body),124) if k=='TeX line' else 'Native Word equation · '+ref,path(Path(p).name),safe(body),path(p),ref if k=='TeX line' else '',k,ref if k!='TeX line' else '',extra_hashes[p]] for p,k,ref,body in supplement('formulas')))

template=r'''<!doctype html><html lang="en"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; connect-src 'none'; base-uri 'none'; form-action 'none'; object-src 'none'; img-src 'none'">
<title>Obelisk VI · Sourcebook</title>
<style>
:root{--paper:#f8f7f2;--navy:#112c35;--quiet:#5a6b6f;--rule:#d8dcd3;--teal:#116052;--gold:#ae5720;--serif:Georgia,'Times New Roman',serif;--mono:ui-monospace,SFMono-Regular,Consolas,monospace;color-scheme:light}
*{box-sizing:border-box}body{margin:0;background:var(--paper);color:var(--navy);font:14px/1.45 -apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif}button,input,select{font:inherit;color:inherit}button{cursor:pointer;border:0;background:none;padding:0;text-align:left}button:focus-visible,input:focus-visible,select:focus-visible,a:focus-visible{outline:3px solid #ad6d2c;outline-offset:-2px}a{color:var(--teal)}.muted{color:var(--quiet)}.num{font-family:var(--mono);font-size:11px;font-variant-numeric:tabular-nums}
main{display:grid;grid-template-columns:212px minmax(310px,28vw) minmax(0,1fr);grid-template-rows:auto 1fr;height:100dvh;overflow:hidden}
header{grid-column:2/4;display:flex;align-items:center;gap:16px;padding:16px 23px;background:white;border-bottom:1px solid var(--rule)}.search{display:flex;align-items:center;gap:13px;border:1px solid #b3c2bd;border-radius:5px;background:var(--paper);flex:1;padding:0 14px;min-width:0}.search svg{width:20px;flex:none}.search input{display:block;background:transparent;outline:none;border:0;min-width:0;width:100%;font-size:16px;line-height:43px}.search:focus-within{border-color:var(--teal);box-shadow:0 0 0 2px #ddebe4}kbd{border:1px solid var(--rule);border-radius:4px;background:white;padding:2px 7px;font-size:12px}.help{white-space:nowrap;color:var(--teal);font-weight:600}.selectWrap{display:none}
nav{grid-column:1;grid-row:1/3;background:var(--navy);color:#e7efea;min-height:0;display:flex;flex-direction:column}.mark{padding:23px 19px 19px;border-bottom:1px solid #365057}.mark small,.eyebrow{font-size:10px;letter-spacing:.18em;font-weight:700;text-transform:uppercase}.mark small{color:#eed1a1}.mark h1{font:normal 29px/1.1 var(--serif);margin:6px 0}.mark p{font-size:11px;margin:7px 0 0;color:#b9c9c8}#navlist{padding:11px 9px 22px;overflow-y:auto;flex:1}.navgroup{font-size:10px;padding:16px 8px 6px;letter-spacing:.12em;text-transform:uppercase;color:#95b2b0}#navlist button{display:flex;width:100%;align-items:center;justify-content:space-between;gap:4px;font-size:13px;line-height:1.35;padding:8px;border-radius:4px}#navlist button:hover{background:#21454e}#navlist button[aria-pressed=true]{background:#e2eee7;color:#123737;font-weight:650}#navlist .num{opacity:.84}nav footer{color:#bbceca;border-top:1px solid #365057;font-size:11px;padding:13px 18px}
#results,#reader{min-height:0;min-width:0;overflow-y:auto;scrollbar-width:thin}#results{background:#f0f2ec;border-right:1px solid var(--rule);display:flex;flex-direction:column}.bar{padding:18px 19px 12px;border-bottom:1px solid var(--rule)}.barTop{display:flex;align-items:baseline;gap:8px;justify-content:space-between}.bar h2{margin:0;font:normal 22px/1.2 var(--serif)}#progress{font:11px/1.5 var(--mono);color:var(--teal)}#caption{font-size:12px;color:var(--quiet);margin:8px 0 0}#examples{margin-top:9px;display:flex;flex-wrap:wrap;gap:5px}#examples button,.tag{padding:4px 8px;background:#e5eae2;color:var(--teal);border-radius:4px;font-size:11px;font-weight:600}#examples button:hover,.tag:hover{background:#d3e1d9}#cards{overflow:auto;flex:1}.card{border-bottom:1px solid var(--rule);padding:15px 19px 14px;display:block;width:100%;overflow-wrap:anywhere}.card:hover{background:#fff}.card[aria-current=true]{background:#fff;box-shadow:inset 4px 0 0 var(--gold)}.card small{font-size:11px;line-height:1.3;color:var(--quiet);display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin-bottom:6px}.card strong{display:-webkit-box;-webkit-line-clamp:3;-webkit-box-orient:vertical;overflow:hidden;line-height:1.35;font-weight:600}.card .snip{margin-top:6px;color:var(--quiet);display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;font-size:12px}.paging{display:flex;align-items:center;justify-content:space-between;gap:5px;padding:12px 18px;border-top:1px solid var(--rule);font-size:13px}.paging button{color:var(--teal);font-weight:600}.paging button:disabled{opacity:.35;cursor:default}
#reader{background:#fff;padding:27px clamp(21px,3.2vw,56px) 80px;overflow-wrap:anywhere}#article{max-width:930px;margin:auto}.trail{color:var(--gold);font-weight:600;font-size:12px}#reader h2{font:normal clamp(24px,2.1vw,36px)/1.15 var(--serif);letter-spacing:-.015em;margin:13px 0 17px}#reader h3{font-size:16px;margin:24px 0 6px}#reader .body{font:16px/1.68 var(--serif);white-space:pre-wrap;margin:22px 0 26px}.body.mono{font:13px/1.65 var(--mono)!important;padding:16px;background:var(--paper);border-radius:4px}.actions{display:flex;flex-wrap:wrap;align-items:center;gap:8px;padding:0 0 16px;border-bottom:1px solid var(--rule)}.actions button,.actions a,.back{font-size:12px;text-decoration:none;color:var(--teal);font-weight:600;border:1px solid #bccdc6;border-radius:4px;padding:7px 11px}.actions button:hover,.actions a:hover{background:var(--paper)}.anchor{font-size:12px;color:var(--quiet);margin:12px 0}dl{border-top:1px solid var(--rule);display:grid;grid-template-columns:minmax(92px,23%) minmax(0,1fr);margin-top:10px;font-size:13px}dt,dd{padding:10px 0;border-bottom:1px solid var(--rule)}dt{color:var(--quiet);padding-right:14px}dd{margin:0;white-space:pre-wrap;font-family:var(--mono);font-size:12px;line-height:1.55;overflow-wrap:anywhere}mark{background:#fce6ad;color:#533613;border-radius:2px}.empty{padding:23px;color:var(--quiet)}.back{display:none;margin:0 0 18px}.hints{font-size:14px;line-height:1.62}dialog{max-width:min(600px,93vw);padding:30px;border:1px solid var(--rule);border-radius:7px;color:var(--navy);max-height:87dvh;overflow:auto}dialog::backdrop{background:#112c3580}dialog h2{font:normal 29px/1.1 var(--serif);margin:0 0 18px}dialog button{font-weight:600;color:var(--teal);float:right}#originNote{margin-top:18px;font-size:12px;color:var(--quiet)}
@media(max-width:1040px){main{grid-template-columns:minmax(280px,35vw) minmax(0,1fr);grid-template-rows:auto 1fr}nav{display:none}header{grid-column:1/3;flex-wrap:wrap;gap:9px;padding:11px 15px}.selectWrap{display:block}select{font-size:13px;max-width:195px;padding:11px 5px;background:white;border:1px solid var(--rule);border-radius:4px}.search{padding:0 9px;gap:7px}.search input{font-size:15px}.help{font-size:13px}kbd{display:none}}
@media(max-width:700px){main{display:flex;flex-direction:column}header{gap:10px}.selectWrap{order:1;flex:1;display:flex;align-items:center;gap:5px}.selectWrap:before{content:'Obelisk VI';font:17px var(--serif);margin-right:3px}.search{order:3;flex-basis:100%}.help{order:2}select{padding:6px;max-width:175px}.search input{font-size:16px;line-height:39px}#results{flex:1;border:0}#reader{display:none;padding-top:18px;flex:1}.reading #reader{display:block}.reading #results{display:none}.back{display:inline-block}#reader .body{font-size:16px}.card{padding:14px 18px}.paging{padding:16px}.bar{padding:14px 18px}#reader h2{font-size:25px}}
.formula{display:block;overflow-x:auto;max-width:100%;white-space:normal;background:#f7f8f4;padding:18px 14px;margin:15px 0;text-align:center;border-left:2px solid #becfc4;font-size:20px}.formula math,.inline math{font-family:math}.formula annotation,.inline annotation{display:none}.body math{white-space:normal}#reader .body{line-height:1.62}.body .texFallback{white-space:pre-wrap;font:14px/1.5 var(--mono)}.selectWrap:before{white-space:nowrap}@media(max-width:415px){.selectWrap:before{display:none}select{max-width:224px}}
</style></head><body>
<main id="layout">
<nav><div class="mark"><small>Obelisk · VI</small><h1>Sourcebook</h1><p>10–12 December 2026 · CST</p></div><div id="navlist"></div><footer>Private copy · Works offline</footer></nav>
<header><label class="selectWrap"><select id="select" aria-label="Collection"></select></label>
<label class="search"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="#56716d" stroke-width="1.8"><circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/></svg><input id="q" placeholder="Search every collection" type="search" autocomplete="off" autocapitalize="none" spellcheck="false" aria-label="Search"><kbd>/</kbd></label>
<button class="help" id="guide">Reader’s guide</button></header>
<section id="results"><div class="bar"><div class="barTop"><h2 id="which">All sources</h2><span id="progress" role="status"></span></div><p id="caption"></p><div id="examples"></div></div>
<div id="cards"></div><div class="paging"><button id="prev">← Previous</button><span class="num" id="range"></span><button id="next">Next →</button></div></section>
<section id="reader" aria-label="Selected record"><button class="back" id="back">← Results</button><article id="article"></article></section>
</main>
<dialog id="manual"><button id="close">Close ×</button><h2>Reader’s guide</h2><div class="hints">
<p><b>Search a phrase</b> with quotation marks, or type several terms to require all of them on one record. Case and accents are ignored. TeX and Lean source are searchable as plain text. Press <kbd>/</kbd> to search and <kbd>Esc</kbd> to leave the field. On the results list, use the up and down keys to move through a page.</p>
<p><b>Start with Answers.</b> Main conversations come first. Delegated findings follow them. A later answer can change the status of an earlier one. Look up the same thread or turn to examine the sequence. “Researcher” contains short excerpts and can include earlier work pasted into a request. “Inherited inputs” preserves repeated copies in delegated threads. “Progress” shows interim updates. Select any message pointer to read its matching record, or use “Same text” to find exact hash matches.</p>
<p><b>Check a source.</b> Line numbers start at one. For a formula inside a message, the message line locates the original rollout record and the second line number locates text inside its extracted body. Message hashes apply to the original trimmed text, before sanitization. Git blob identifiers and file contents use different hash conventions. A file on disk can change after the snapshot.</p>
<p><b>Coverage.</b> The session window is 10 Dec 19:04:17.319 through 12 Dec 19:04:17.319 in Chicago, ending before the synthesis request. Supporting files, earlier registers and Git references extend beyond those dates. Each collection has its own unit. Repeated formulas, alternative revisions and derivative papers can overlap. The total counts index rows, not independent theorems.</p>
<p><b>Privacy.</b> Everything searchable is embedded here. Opening this document and using search require no network. External navigation occurs only when you choose a local file or Codex thread. Keep this file private. Raw logs, hidden reasoning and tool payloads are excluded. Legacy transcript sections marked internal retain locations only. Formulas render with bundled KaTeX where supported. The TeX source remains searchable. Message text is a sanitized reading copy. Links, code blocks and sensitive material may be omitted. The source metadata gives the location of the original.</p>
<p><b>Compatibility.</b> Use a current desktop browser with built-in gzip decompression. A large global search takes longer than a search inside one collection.</p>
</div></dialog>
__DATA__
<script>__RENDERER__</script>
<script>
"use strict";
const meta=__INDEX__, byId=Object.fromEntries(meta.map(m=>[m[0],m])), total=meta.reduce((s,m)=>s+m[2],0), $=id=>document.getElementById(id), fmt=n=>n.toLocaleString('en-US'), make=(tag,txt,cl)=>{const e=document.createElement(tag);if(txt!==undefined)e.textContent=txt;if(cl)e.className=cl;return e}, pause=()=>new Promise(resolve=>setTimeout(resolve,0));
const menu=[['all','All sources',total],...meta], sections={answers:'Conversations',formulas:'Mathematics',artifacts:'Files',messages:'Provenance',outside:'Supplement'};
const cache={},navButtons={},size=32;
let key='all',query='',terms=[],page=0,current=null,serial=0,timer,groups=[],hits=0,matcher;
function fold(s){return s.normalize('NFKD').replace(/[\u0300-\u036f]/g,'').toLowerCase()}
for(const [id,n,k] of menu){
 if(sections[id])$('navlist').append(make('div',sections[id],'navgroup'));
 const b=make('button',n);b.append(make('span',fmt(k),'num'));b.onclick=()=>activate(id);b.dataset.name=id;$('navlist').append(b);navButtons[id]=b;
 const o=make('option',n+' · '+fmt(k));o.value=id;$('select').append(o)
}
async function load(id){
 if(!cache[id])cache[id]=(async()=>{const raw=atob($('d-'+id).textContent);const bytes=new Uint8Array(raw.length);for(let i=0;i<raw.length;i++)bytes[i]=raw.charCodeAt(i);const flow=new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'));return await new Response(flow).json()})();
 return cache[id]
}
function highlight(e,s){
 if(!matcher||!s){e.textContent=s;return}
 matcher.lastIndex=0;let m,i=0,n=0;
 while((m=matcher.exec(s))&&n++<160){e.append(document.createTextNode(s.slice(i,m.index)),make('mark',m[0]));i=m.index+m[0].length}e.append(document.createTextNode(s.slice(i)))
}
const editorial={
'01a26b9b-1313':'How splitting a comparison forces commutativity',
'01a2673d-6294':'When does a new probe expand the ontology?',
'01a267af-4278':'The shared probe and the information that survives',
'01a26b9b-1232':'An alternating comparison yields a quadratic count',
'01a267b6-12416':'The limit of a total evaluator',
'01a267b6-11987':'Composition can break a pooled equivalence',
'01a267b6-11490':'A ten-exchange copier and its operational obstruction',
'01a26b9b-852':'Exchange and Reconstruction · The manuscript collection',
'01a267b6-11030':'An exchange acting on operations',
'01a267b6-10543':'A one-bit obstruction to exact subdivision',
'01a267b6-10011':'Single-qubit dynamics under signed exchange',
'01a267ee-8010':'What the completed algebra forgets about its origins'
};
function recordTitle(id,row){return id==='answers'?(editorial[row[4].slice(0,8)+'-'+row[8]]||row[0]):row[0]}
function mathPart(parent,tex,display,raw){
 const span=make(display?'div':'span',undefined,display?'formula':'inline');
 try{
   if(tex.length>2600)throw Error();
   katex.render(tex,span,{output:'mathml',displayMode:display,trust:false,strict:'error',throwOnError:true,maxExpand:250,maxSize:12});
   span.title=tex;
 }catch{span.replaceChildren();span.classList.add('texFallback');highlight(span,raw)}
 parent.append(span)
}
function rich(parent,txt){
 const pattern=/\\\[([\s\S]{1,2500}?)\\\]|\\\(([^\n]{1,1050}?)\\\)|\$\$([\s\S]{1,2450}?)\$\$|(?<![\\$])\$([^\n$]{1,480}?)\$(?!\$)/g;
 let k=0;
 function plain(v){if(v){const n=make('span');highlight(n,v);parent.append(n)}}
 for(const m of txt.matchAll(pattern)){
   plain(txt.slice(k,m.index));
   mathPart(parent,m[1]||m[2]||m[3]||m[4],!!(m[1]||m[3]),m[0]);k=m.index+m[0].length
 }
 plain(txt.slice(k))
}
function activate(id,q){
 clearTimeout(timer);key=id;if(q!==undefined)$('q').value=q;
 $('layout').classList.remove('reading');$('select').value=id;
 $('which').textContent=id==='all'?'All sources':byId[id][1];
 $('caption').textContent=id==='all'?'Search sessions, formulas, theorem records, files and proof metadata. Choose a collection to narrow the results.':byId[id][3];
 $('q').placeholder=id==='all'?'Search every collection':'Search '+byId[id][1].toLowerCase();
 for(const [c,n,k] of menu){navButtons[c].setAttribute('aria-pressed',String(c===id));navButtons[c].lastChild.textContent=fmt(k)}
 search().catch(e=>{$('progress').textContent='Load failed';$('cards').textContent='This file needs a current browser with gzip decompression. '+e.message;console.error(e)})
}
function tags(xs,el,go){for(const t of xs){const btn=make('button',t,'tag');btn.onclick=()=>go(t);el.append(btn)}}
async function search(){
 const token=++serial;query=$('q').value.trim();terms=Array.from(query.matchAll(/"([^"]+)"|(\S+)/g)).map(m=>(m[1]||m[2]).trim()).filter(Boolean).slice(0,12);
 matcher=terms.length?new RegExp(terms.map(s=>s.replace(/[.*+?^$(){}|[\]\\]/g,'\\$&')).join('|'),'gi'):null;
 terms=terms.map(fold);page=0;hits=0;current=null;groups=[];$('examples').replaceChildren();
 if(terms.length){tags(['Clear search'], $('examples'),()=>activate(key,''))}
 else if(key==='all'){tags(['"the dualities emerge"','Petersen','otherness','phototaxis','Klein'], $('examples'),t=>activate(key,t))}
 $('progress').textContent='Reading…';$('cards').replaceChildren();$('article').replaceChildren();
 $('range').textContent='';$('prev').disabled=true;$('next').disabled=true;
 const ids=key==='all'?meta.map(m=>m[0]):[key];let shown=false;
 for(const id of ids){
   let matches=null;
   if(terms.length){
     const a=await load(id);if(token!==serial)return;matches=[];
     for(let i=0;i<a.length;i++){
       const v=fold(a[i].join('\n'));if(terms.every(t=>v.includes(t)))matches.push(i);
       if(i%7000===6999){await pause();if(token!==serial)return}
     }
   }
   const count=matches?matches.length:byId[id][2];groups.push({id,matches,count});hits+=count;
   if(key==='all')navButtons[id].lastChild.textContent=fmt(count);
   if(!shown&&hits>=size){await showPage(false);shown=true}
   if(token!==serial)return;
   $('progress').textContent=fmt(hits)+(terms.length&&id!==ids[ids.length-1]?' +':'')
 }
 if(token!==serial)return;
 if(!shown)await showPage(false);else pagination();
 if(key==='all')navButtons.all.lastChild.textContent=fmt(hits);
 $('progress').textContent=fmt(hits)+' rows'
}
function getHit(n){
 for(const g of groups){if(n<g.count)return [g.id,g.matches?g.matches[n]:n];n-=g.count}
}
function pagination(){
 $('range').textContent=hits?fmt(page*size+1)+'–'+fmt(Math.min((page+1)*size,hits))+' of '+fmt(hits):'0 rows';
 $('prev').disabled=!page;$('next').disabled=(page+1)*size>=hits
}
async function showPage(focus){
 const token=serial,p=page;$('cards').replaceChildren();$('cards').scrollTop=0;pagination();
 if(!hits){$('cards').append(make('div','No matches. Try fewer words or switch to All sources.','empty'));return}
 for(let j=p*size;j<Math.min(hits,(p+1)*size);j++){
    const [id,i]=getHit(j);const r=(await load(id))[i];if(token!==serial||p!==page)return;
    const b=make('button',undefined,'card');b.append(make('small',(key==='all'?byId[id][1]+' · ':'')+r[1]));
    const head=make('strong');highlight(head,recordTitle(id,r));b.append(head);
    if(r[2]&&!['formulas','outside_math','headings','statements'].includes(id)){
      const sn=make('div',undefined,'snip');let line=r[2].replace(/\*\*/g,'').replace(/^#+\s*/,'').replace(/\s+/g,' ').trim();
      const k=terms.length?Math.max(0,fold(line).indexOf(terms[0])-40):0;
      if(k)line='…'+line.slice(k);else if(line.startsWith(recordTitle(id,r).slice(0,20)))line=line.slice(r[0].length).replace(/^\S*\s*/,'');
      highlight(sn,line.slice(0,165));b.append(sn)
    }
    b.onclick=()=>showRecord(id,i,r,b,true);$('cards').append(b);
    if(j===p*size){showRecord(id,i,r,b,false);if(focus)b.focus()}
 }
}
function bodySafe(row){return row[2].includes('location only')}
function isId(s){return /^[a-f0-9]{8}-[a-f0-9-]{27}$/i.test(s)}
function addButton(el,label,fn){const b=make('button',label);b.onclick=fn;el.append(b);return b}
function addLink(el,label,href){const a=make('a',label);a.href=href;a.target='_blank';a.rel='noopener noreferrer';el.append(a)}
function showRecord(id,i,row,b,reading){
 if(current)current.removeAttribute('aria-current');b.setAttribute('aria-current','true');current=b;
 if(reading)$('layout').classList.add('reading');$('reader').scrollTop=0;
 const a=$('article');a.replaceChildren();const fields=byId[id][4],r=Object.fromEntries(fields.map((f,j)=>[f,row[j]]));
 a.append(make('div',byId[id][1]+'   /   '+row[1],'trail'));const title=make('h2');const label=recordTitle(id,row);highlight(title,(id==='formulas'||id==='outside_math'&&r.Line)?'Formula · '+(r['Line in text']||r.Line||i+1):label.endsWith('…')&&id==='answers'?(r.Conversation||label):label);a.append(title);
 const opts=make('div',undefined,'actions');a.append(opts);
 const source=r.Source||'',line=r.Line||r['Line in text']||'';
 if(isId(r.Thread||'')){
    addLink(opts,'Open thread','codex://threads/'+r.Thread);
    if(r['Message SHA-256'])addButton(opts,'Same text',()=>activate('messages',r['Message SHA-256']));
    if(id!=='answers')addButton(opts,'Find replies',()=>activate('answers',r.Turn||r.Thread));
    addButton(opts,'Thread index',()=>activate('messages',r.Thread));
    if(isId(r.Turn||''))addButton(opts,'This turn',()=>activate('messages',r.Turn));
 }
 if(/^~\/(?:Developer\/|Downloads\/|\.codex\/(?:worktrees|visualizations|attachments)\/)/.test(source)&&!source.includes('..')&&!source.includes('!')&&/\.(pdf|md|tex|lean|csv|tsv|txt|docx|html|png|svg|jpg|jpeg|py|zip|json|rst)$/i.test(source)&&id!=='gaps'&&!source.includes('SymTFT_Quantum_Games_Thread')&&!/(?:transcript|\/turns\/turn_|\/record\/turn|\/history\/|\.log$)/i.test(source)&&!bodySafe(row)){
    const file='file:///Users/will/'+source.slice(2).split('/').map(encodeURIComponent).join('/')+(/^\d+$/.test(line)?'#L'+line:'');
    addLink(opts,'Open local source',file)
 }
 if(id.startsWith('outside')&&source){
   if(id!=='outside_links')addButton(opts,'File references',()=>activate('outside_links','"'+source+'"'));
   if(id!=='outside')addButton(opts,'Linked file',()=>activate('outside','"'+source+'"'));
   if(source.endsWith('.zip')&&id!=='outside_members')addButton(opts,'Archive entries',()=>activate('outside_members','"'+source+'"'));
   if(/(?:-theorems\.md|boundary-information\.md|Rigidity-Foundations\.docx)$/.test(source)&&id!=='outside_math')addButton(opts,'Linked formulas',()=>activate('outside_math','"'+source+'"'));
 }
 if(r['Blob SHA-1'])addButton(opts,id==='lean'?'File locations':'Declarations',()=>activate(id==='lean'?'paths':'lean',r['Blob SHA-1']));
 if(key==='all')addButton(opts,'Only '+byId[id][1],()=>activate(id));
 const ref=[byId[id][1]+' · '+row[0],...fields.slice(3).map(f=>r[f]?f+'  '+r[f]:'').filter(Boolean)].join('\n');
 let copy=addButton(opts,'Copy reference',async()=>{try{await navigator.clipboard.writeText(ref);copy.textContent='Copied'}catch{const t=make('textarea');t.value=ref;t.style.width='100%';t.rows=5;opts.after(t);t.select();copy.textContent='Reference selected'}});
 if(r.Conversation)a.append(make('div',r.Conversation+'   ·   L'+r.Line,'anchor'));
 let body=row[2];if(['answers','questions','inherited','progress'].includes(id)){
    body=body.replace(/^\s*#{1,5}\s*/gm,'').replace(/\*\*/g,'').replace(/\x60/g,'');
    if(body.startsWith(label)&&!label.endsWith('…'))body=body.slice(label.length).trimStart()
 }
 if((id==='formulas'||id==='outside_math')&&body&&!body.includes('location only'))mathPart(a,body,true,body);
 if(body&&(body!==row[0]||id==='formulas'||id==='outside_math')){
    let block=make('div',undefined,'body'+(['formulas','outside_math','wall','lean','paths','artifacts','members','tools'].includes(id)?' mono':''));if(id==='answers'||id==='register'||id==='progress'){rich(block,body);let raw=false;addButton(opts,'Show source text',e=>{raw=!raw;block.replaceChildren();if(raw)highlight(block,row[2]);else rich(block,body);e.currentTarget.textContent=raw?'Show equations':'Show source text'})}else highlight(block,body);a.append(block)
 }
 if(id==='messages'){
   const target=row[1].endsWith('Answer')?'answers':row[1].endsWith('Progress')?'progress':row[1].includes('Delegated')?'inherited':'questions';
   const panel=make('section');a.append(panel);
   panel.append(make('div',byId[target][1]+' · indexed text','eyebrow'));
   const block=make('div','Reading…','body');panel.append(block);
   load(target).then(rows=>{
      if(!panel.isConnected)return;
      const hit=rows.find(v=>v[7]===r.Segment&&v[8]===r.Line&&v[9]===r['Message SHA-256']);
      block.replaceChildren();
      if(!hit){block.textContent='Location only';return}
      rich(block,hit[2]);
   })
 }
 a.append(make('div','Source record','eyebrow'));const dl=make('dl');
 for(const f of fields.slice(3)){
    if(!r[f])continue;const v=make('dd');if(f==='Tags')tags(r[f].split(' ').filter(Boolean),v,t=>activate('all',t));else highlight(v,r[f]);
    dl.append(make('dt',f),v)
 }
 a.append(dl,make('div',byId[id][3],'muted'))
}
$('select').onchange=e=>activate(e.target.value);$('q').oninput=()=>{clearTimeout(timer);timer=setTimeout(()=>activate(key),180)};
$('prev').onclick=()=>{if(page>0){page--;showPage(false)}};$('next').onclick=()=>{if((page+1)*size<hits){page++;showPage(false)}};
$('back').onclick=()=>{$('layout').classList.remove('reading');current?.focus()};$('guide').onclick=()=>$('manual').showModal();$('close').onclick=()=>$('manual').close();
document.addEventListener('keydown',e=>{
 if($('manual').open)return;
 if(e.key==='/'&&e.target!==$('q')){e.preventDefault();$('q').focus();$('q').select()}
 if(e.target===$('q')){if(e.key==='Escape'){$('q').blur()}return}
 if(!e.target.classList.contains('card'))return;
 if(['ArrowUp','ArrowDown'].includes(e.key)){e.preventDefault();const n=e.key==='ArrowDown'?e.target.nextElementSibling:e.target.previousElementSibling;if(n){n.focus();if(innerWidth>700)n.click()}}
});
activate('all','');
</script></body></html>'''
blocks='\n'.join('<script type="application/octet-stream" id="d-'+key+'">'+v+'</script>' for key,v in data.items())
renderer=gzip.decompress(base64.b64decode(
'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'
'hTc9BAA='
)).decode()
template=template.replace('__RENDERER__',renderer)
doc=template.replace('__INDEX__',dump(info)).replace('__DATA__',blocks)
args.output.write_text(doc,encoding='utf-8')
args.output.chmod(0o600)
print('Rows',sum(v[2] for v in info),'Bytes',args.output.stat().st_size)
