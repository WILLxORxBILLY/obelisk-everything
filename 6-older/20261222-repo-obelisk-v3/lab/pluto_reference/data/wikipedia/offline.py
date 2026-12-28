#!/usr/bin/env python3
"""Verify/rebuild the Wikipedia-only handoff from already saved files. Python 3.9+; no HTTP.
Default: compare all five derived byte streams with the published ones. --emit takes a NEW directory.
The shared activity.csv and passages.jsonl are never modified. No Trends input files are opened.
"""
import argparse
from collections import Counter, defaultdict
import csv
from datetime import datetime
import gzip
import hashlib
import html
import io
import json
from pathlib import Path
import re
import sys
from urllib.parse import parse_qs, urlsplit
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
DATA = HERE.parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(DATA))
from passages_source import make_passages  # existing curator's local, pure span definitions
from review import CODES, EXTRA, reviewed_selectors

PACK = 'raw/original.zip'
SHA = 'ae2d64d0e6f22760627fca8a458157ac6a95ce040ce27f16f5577fa6c5c7cb7b'
API = 'https://en.wikipedia.org/w/api.php'
A = 'Pluto is the ninth planet.'
W = {'vote': ('2006-08-14T00:00:00Z', '2006-09-04T00:00:00Z'), 'flyby': ('2015-07-10T00:00:00Z','2015-07-19T00:00:00Z')}
CTRL = {96479788,390276146,390308721,390323300,96479865,390325340,209557067}
CONTEXT = re.compile(r'^\| \[([^]]+)\]\((https://en\.wikipedia\.org/w/index\.php\?oldid=(\d+))\) \| (\S+) \| “(.+?)” \| .+ \|$')
ORDER_FIELDS = ('component','speech_act','voice','proposition_time','ordinal','as_bare_current_A','theme','reason')


def ck(ok, note):
    if not ok:
        raise ValueError(note)


def sha(b): return hashlib.sha256(b).hexdigest()
def uhash(s): return sha(s.encode('utf-8'))
def info(b): return dict(bytes=len(b),sha256=sha(b))
def jb(o): return (json.dumps(o,ensure_ascii=False,indent=2,sort_keys=True)+'\n').encode()
def jl(rows): return ''.join(json.dumps(r,ensure_ascii=False,separators=(',',':'))+'\n' for r in rows).encode()
def jc(b): return [json.loads(s) for s in b.decode().splitlines()]
def csvrows(b): return list(csv.DictReader(io.StringIO(b.decode(),newline='')))
def utc(s):
    ck(re.fullmatch(r'\d{4}-\d\d-\d\dT\d\d:\d\d:\d\dZ',s),f'not UTC to seconds: {s}')
    return datetime.strptime(s,'%Y-%m-%dT%H:%M:%SZ')
def oldurl(i): return f'https://en.wikipedia.org/w/index.php?oldid={i}'
def inputs_text(s):
    s=re.sub(r'<!--.*?-->', '', s,flags=re.S)
    s=re.sub(r'<ref\b[^>]*?/>|<ref\b[^>]*>.*?</ref>', '',s,flags=re.S|re.I)
    s=re.sub(r'\[\[(?:[^\[\]|]+\|)?([^\[\]]+)\]\]',r'\1',s)
    return ' '.join(html.unescape(s.replace("'''",'').replace("''",'')).split())
def legacy_paragraph(t):
    # Independent transcription of the original collector, not the reading aid above.
    m=re.search(r"^.*?'''Pluto'''[^\n]*",t,re.M)
    if not m:
        ck(len(t)<100,'legacy Pluto lead cannot be located'); return t.strip()
    s=t[m.start():].split('\n\n',1)[0]
    s=re.sub(r'<ref\b[^>]*?/>|<ref\b[^>]*>.*?</ref>', '',s,flags=re.S|re.I)
    s=re.sub(r'\[\[(?:[^\[\]|]+\|)?([^\[\]]+)\]\]',r'\1',s)
    return ' '.join(s.replace("'''",'').replace("''",'').split())
def span(t,a,b,where,whole_end=False):
    lo=0 if a is None else t.index(a)
    if a is not None: ck(t.count(a)==1,f'ambiguous start: {where}: {a}')
    hi=(len(t) if whole_end else lo+len(a)) if b is None else t.index(b,lo)+len(b)
    ck(0<=lo<hi<=len(t),f'bad interval: {where}'); return lo,hi
def tally(xs): return dict(sorted(Counter(xs).items()))
def bounds(times):
    a=list(times); return dict(count=len(a),first_utc=min(a) if a else None,last_utc=max(a) if a else None)
def gz_csv(rows):
    out=io.StringIO(newline=''); w=csv.DictWriter(out,fieldnames=list(rows[0]),lineterminator='\n');w.writeheader();w.writerows(rows)
    b=io.BytesIO()
    with gzip.GzipFile(filename='',fileobj=b,mode='wb',mtime=0) as f: f.write(out.getvalue().encode())
    return b.getvalue()


def derive():
    inputs={}
    def read(rel):
        b=(DATA/rel).read_bytes(); inputs[rel]=info(b); return b
    pack=read(PACK); ck(len(pack)==170660 and sha(pack)==SHA,'unrecognized source ZIP')
    with ZipFile(io.BytesIO(pack)) as z:
        ck(len(z.namelist())==len(set(z.namelist()))==13 and z.testzip() is None,'ZIP inventory or CRC')
        # Hash opaque members for inventory only. No extraction to disk; non-Wikipedia materials never parsed.
        member_hash={n:info(z.read(n)) for n in z.namelist()}
        m={n:z.read(n) for n in ['activity.csv','coverage.json','daily.csv','wiki/revisions.json','wiki/revisions.csv','context-evidence.md']}
    activity=csvrows(m['activity.csv']); ck(m['activity.csv']==read('activity.csv'),'staged activity differs from original bytes')
    legacy=json.loads(m['wiki/revisions.json']); csv_leads=csvrows(m['wiki/revisions.csv']); context={}
    for no,line in enumerate(m['context-evidence.md'].decode().splitlines(),1):
        hit=CONTEXT.fullmatch(line)
        if hit:
            page,url,rid,ts,q=hit.groups();rid=int(rid); ck(rid not in context,'repeat context key')
            context[rid]=dict(page=page,url=url,timestamp=ts,text=q,line=no,field_sha256=uhash(q))
    ck(len(legacy)==len(csv_leads)==20 and len(context)==9,'original pin counts')
    ck(all({k:str(v) for k,v in r.items()}==c for r,c in zip(legacy,csv_leads)),'JSON and CSV lead mirror differ')
    receipts=jc(read('raw/http/requests.jsonl')); aux=json.loads(read('raw/ordinal-parents.receipt.json'))
    ck(len(receipts)==31 and len({r['file'] for r in receipts})==31,'receipt inventory')
    full={}; meta={}; requests={}; main_bodies=set(); pair_bodies=set(); pulls=[]
    for e,rel in [(r,'raw/http/'+r['file']) for r in receipts]+[(aux,aux['file'])]:
        ck(e['requested_url'].split('?')[0]==API and e['requested_url']==e['final_url'] and e['http_status']==200 and 'application/json' in e['content_type'],'receipt is not a successful Wikimedia API response: '+rel)
        ck(rel==aux['file'] or rel.startswith('raw/http/wiki/'),'unexpected non-Wikipedia receipt')
        payload=gzip.decompress(read(rel)); ck(info(payload)=={'bytes':e['bytes'],'sha256':e['sha256_uncompressed']},'response bytes/hash: '+rel)
        q={k:v[0] for k,v in parse_qs(urlsplit(e['requested_url']).query).items()}; js=json.loads(payload)
        ck('error' not in js and 'query' in js, 'invalid response: '+rel)
        requests[rel]=(q,js); ids=set(); isfull='revids' in q
        for pi,p in enumerate(js['query']['pages']):
            for ri,r in enumerate(p.get('revisions',[])):
                i=r['revid']; ck(i not in ids,'duplicate response id'); ids.add(i); utc(r['timestamp'])
                d=dict(oldid=i,title=p['title'],pageid=p['pageid'],ns=p['ns'],timestamp=r['timestamp'],parentid=r['parentid'],sha1=r['sha1'],file=rel,pointer=f'/query/pages/{pi}/revisions/{ri}')
                if isfull:
                    t=r['slots']['main']['content']; ck(r['slots']['main']['contentmodel']=='wikitext' and hashlib.sha1(t.encode()).hexdigest()==r['sha1'],f'revision body SHA-1: {i}')
                    ck(i not in full,'duplicate body'); d['text']=t; full[i]=d
                    (pair_bodies if rel==aux['file'] else main_bodies).add(i)
                else:
                    ck(i not in meta,'duplicate metadata'); meta[i]=d
        if isfull:
            ck(ids==set(map(int,q['revids'].split('|'))) and js.get('batchcomplete') is True and 'continue' not in js,'incomplete body receipt')
        pulls.append(dict(file=rel,received_utc=e['retrieved_at_utc'],sha256_uncompressed=sha(payload),records=len(ids),use='paired parent body' if rel==aux['file'] else 'body' if isfull else 'metadata'))
    ck((len(main_bodies),len(pair_bodies),len(meta))==(43,3,4361),'body/metadata coverage')
    stored={}; group=defaultdict(list); seen_hash=defaultdict(set); counts_day=defaultdict(lambda:[0,0]); meta_row={}
    for line,r in enumerate(activity,2):
        i=int(r['oldid']); key=(r['window'],r['current_title']); ts=r['timestamp']; a=meta[i]; utc(ts)
        ck(i not in stored and (a['title'],a['pageid'],a['timestamp'],a['parentid'],a['sha1'])==(r['current_title'],int(r['pageid']),ts,int(r['parentid']),r['sha1']),f'activity identity: {i}')
        ck(W[key[0]][0]<=ts<W[key[0]][1] and r['content_seen_earlier_in_window']==str(int(a['sha1'] in seen_hash[key])),f'window or repeat: {i}')
        seen_hash[key].add(a['sha1']); group[key].append(i); stored[i]=r;meta_row[i]=line
        day=counts_day[key+(ts[:10],)]; day[0]+=1; day[1]+=int(r['content_seen_earlier_in_window'])
    ck(set(stored)==set(meta),'metadata sets differ')
    ck({(w,p):len(v) for (w,p),v in group.items()}=={(w,p):n for p,w,n,_ in json.loads(m['coverage.json'])},'coverage.json counts')
    ck(counts_day=={(r['window'],r['current_title'],r['date_utc']):[int(r['revisions']),int(r['hash_seen_before_in_window'])] for r in csvrows(m['daily.csv'])},'daily table')
    windows=[]
    for (w,p),ids in group.items():
        pid=meta[ids[0]]['pageid']; returned=[]; continuation={}; batches=0
        while True:
            batches+=1; q,js=requests[f'raw/http/wiki/meta-{pid}-{w}-{batches:02}.json.gz']
            start,end=W[w]; exp=dict(action='query',format='json',formatversion='2',prop='revisions',pageids=str(pid),rvprop='ids|timestamp|sha1',rvstart=start,rvend=end,rvdir='newer',rvlimit='500',maxlag='5',**continuation)
            ck(q==exp,'metadata request/continuation mismatch'); page,=js['query']['pages']; ck((page['title'],page['pageid'])==(p,pid),'page identity')
            returned.extend(r['revid'] for r in page.get('revisions',[]) if r['timestamp']<end)
            if 'continue' not in js:
                ck(js.get('batchcomplete') is True,'incomplete last metadata batch'); break
            continuation=js['continue']
        ck(ids==returned,'ordered public window enumeration')
        windows.append(dict(window=w,current_title=p,pageid=pid,requested_start_utc=start,requested_end_exclusive_utc=end,batches=batches,**bounds(stored[i]['timestamp'] for i in ids)))
    for i in full.keys()&meta.keys():
        ck(all(full[i][k]==meta[i][k] for k in ['oldid','pageid','ns','title','timestamp','parentid','sha1']),f'metadata–body join: {i}')
    chosen={}; ctxt_map={}; lead_idx={r['revid']:j for j,r in enumerate(legacy)}
    for r in legacy:
        i=r['revid'];d=full[i]; p=legacy_paragraph(d['text']); snippet=p.split('. ',1)[0]+('.' if '. ' in p else '')
        exact=bool(re.search(r'(?:^|(?<=[.!?]) )Pluto is the ninth planet\.(?: |$)',p))
        ck(snippet[:360]==r['lead_excerpt'] and not exact and r['exact_standalone_in_lead']==exact,f'original extracted lead or literal flag: {i}')
        ck(d['title']=='Pluto' and all(d[k]==r[k] for k in ('sha1','timestamp','parentid')) and oldurl(i)==r['old_url'] and r['adjacent_diff']==f'https://en.wikipedia.org/w/index.php?oldid={d["parentid"]}&diff={i}',f'original lead identity: {i}')
    shared=jc(read('passages.jsonl')); rebuilt=make_passages({i:full[i] for i in main_bodies},legacy)
    ck(jl(rebuilt)==(DATA/'passages.jsonl').read_bytes(),'shared passage ledger no longer rebuilds byte-for-byte')
    for row in shared:
        key=row['id'];i=row['oldid']; d=full[i]; loc=row['locator']; lo,hi=loc['start'],loc['end']; raw=d['text'][lo:hi]
        ck(key not in chosen and raw==row['raw_quote'] and uhash(raw)==loc['raw_span_sha256'] and inputs_text(raw)==row['quote'],'shared quote round-trip: '+key)
        ck((row['pageid'],row['page'],row['ns'],row['timestamp'],row['parentid'],row['source_url'],loc['fixture'],loc['revision_sha1'])==(d['pageid'],d['title'],d['ns'],d['timestamp'],d['parentid'],oldurl(i),d['file'],d['sha1']),'shared identity: '+key)
        ck(not row['admission']['eligible'] or (row['annotation']['scope']=='full' and not row['repetition']['quote_seen'] and row['annotation']['candidates']), 'ineligible shared category: '+key)
        archive=None
        if key==f'wiki-{i}-lead':
            j=lead_idx[i];q=legacy[j]['lead_excerpt'];ck(q==row['quote'],'archive lead mirror')
            archive=dict(member='wiki/revisions.json',pointer=f'/{j}/lead_excerpt',field_sha256=uhash(q),relation='exact match to reading aid over shared raw span')
        if row['selection']=='original context witness':
            c=context[i];q=c['text'];ck((c['page'],c['timestamp'],c['url'])==(d['title'],d['timestamp'],oldurl(i)) and q in row['quote'],'packager context fails body join')
            archive=dict(member='context-evidence.md',line=c['line'],field='Excerpt (not packager interpretation)',quote=q,field_sha256=c['field_sha256'],relation='verbatim substring of raw span' if q in raw else 'exact substring of reading aid after link markup removal')
            ctxt_map[i]=key
        chosen[key]=(i,lo,hi,row,archive)
    ck(len(chosen)==47 and set(ctxt_map)==set(context) and len({r['oldid'] for r in shared})==39,'curated parent span coverage')
    for key,(i,a,b) in EXTRA.items():
        ck(key not in chosen,'extra span collides with shared ID'); lo,hi=span(full[i]['text'],a,b,key);chosen[key]=(i,lo,hi,None,None)
    clauses=[]; echoes={}; paired_rows=jc(read('flyby_parent_checks.jsonl'))
    for e in paired_rows:
        i=e['child_oldid']; p=e['parent_oldid']; rd=full[p]; ck(p==full[i]['parentid'] and p in pair_bodies,'paired identity')
        q=e['identical_raw_quote'];ck(rd['text'][e['parent_start']:e['parent_end']]==q==full[i]['text'][e['child_start']:e['child_end']] and uhash(q)==e['raw_quote_sha256'],'paired-parent raw clause')
        ck(rd['timestamp']==e['parent_utc'] and full[i]['timestamp']==e['child_utc'] and uhash(rd['text'])==e['parent_page_sha256'] and rd['sha1']==e['parent_page_sha1'],'paired parent hash/UTC')
    scope_order=sorted(chosen,key=lambda k:(full[chosen[k][0]]['timestamp'],chosen[k][0],chosen[k][1],k))
    for k in scope_order:
        i,lo,hi,shared_row,archive=chosen[k];d=full[i];t=d['text']; raw=t[lo:hi]; codes=reviewed_selectors(k,shared_row['annotation']['code'] if shared_row else None,raw);prev_end=-1
        for j,(code,a,b) in enumerate(codes,1):
            ll,hh=span(raw,a,b,k,whole_end=True);ck(ll>=prev_end,'overlapping clauses: '+k);prev_end=hh
            q=raw[ll:hh]; key=f'{k}/c{j:02}'; globlo,globhi=lo+ll,lo+hh
            ck(q==t[globlo:globhi] and not re.search(r'<!--|-->',q),'not a verbatim visible-text span: '+key)
            rd=inputs_text(q);judgment=dict(zip(ORDER_FIELDS,CODES[code])); alltext=(d['pageid'],q);prev=echoes.get(alltext)
            parent=full.get(d['parentid']); same=(q in parent['text']) if parent else None
            loc=dict(file=d['file'],json_pointer=d['pointer']+'/slots/main/content',start=globlo,end=globhi,unit='Unicode code points; half-open; decoded main-slot wikitext',line=t.count('\n',0,globlo)+1,raw_span_sha256=uhash(q),revision_sha1=d['sha1'])
            c=dict(clause_id=key,passage_id=k,in_shared_passages=shared_row is not None,revision_group=f'enwiki:{i}',source_family='en.wikipedia.org',page=d['title'],pageid=d['pageid'],ns=d['ns'],oldid=i,parentid=d['parentid'],timestamp=d['timestamp'],source_url=oldurl(i),source_url_basis='oldid URL checked against ZIP' if archive else 'constructed from verified oldid',locator=loc,raw_quote=q,reading_aid=rd,passage_span=[lo,hi],archive_passage_locator=archive,activity_csv_line_1_based=meta_row.get(i),judgment=dict(code=code,**judgment),selection=shared_row['selection'] if shared_row else 'supplement: targeted rank/negation/attribution contrast in already pinned wikitext',repeat_exact_raw_clause_on_page_previous_id=prev,quote_found_anywhere_in_immediate_parent=same,shared_passage_admission=shared_row['admission']['state'] if shared_row else None,additional_model_write=False,nonwrite_reason='Explanation of an existing passage; do not add its clauses as additional observations.' if shared_row else 'Supplemental source contrast; no change to the shared passage admission rule or the model.')
            clauses.append(c);echoes[alltext]=key
    # The audit never turns an uninspected body or an absence of admissible wording into a numeric value.
    revsets=defaultdict(list);eligible=set()
    for r in shared:
        revsets[r['oldid']].append(r['id'])
        if r['admission']['eligible']: eligible.add(r['oldid'])
    activity_links=[]
    for r in activity:
        i=int(r['oldid']); d=meta[i]; cids=revsets[i]; b=full.get(i)
        if not b: status='metadata_only_no_body';reason='No saved body: missing semantic evidence; not neutral, opposition, or a measured zero.'
        elif i in pair_bodies: status='paired_parent_only';reason='Only a parent-side persistence check; not a separately admitted observation.'
        elif i in eligible: status='reviewed_shared_context_candidate';reason='Use the specified passage, not the activity row; contextual observation is not necessarily a present assertion.'
        else: status='reviewed_no_admissible_shared_write';reason='Selected passage(s) reviewed with no admissible new contextual write; not a claim about all text in this revision.'
        ck(bool(cids)==(b is not None and i not in pair_bodies),'activity body/passages accounting')
        activity_links.append(dict(oldid=i,activity_csv_line=meta_row[i],metadata_fixture=d['file'],metadata_json_pointer=d['pointer'],source_url=oldurl(i),text_status=status,passage_ids=';'.join(cids),activity_row_model_write='false',reason=reason))
    ck(len(activity_links)==4361 and len(set(lead_idx)&set(meta))==18 and len(set(context)&set(meta))==0,'activity joins')
    for c in clauses:
        j=c['judgment']; code=j['code']
        ck(c['additional_model_write'] is False and (j['ordinal']!='explicit not ninth' or (code in {'denial-alt','denial-rule'} and c['ns']==1 and j['as_bare_current_A']=='conditional denial only')),'conditional denial/write contract')
        ck(code!='explicit-talk' or c['ns']==1,'talk assertion assigned to article'); ck(code!='traditional' or c['page']=='Pluto','traditional rank assigned off Pluto lead')
        if code in {'class','denies-membership','withdrawal','ought-list','ought','count','result-count','reclass-iau'}: ck(j['ordinal']=='no ordinal','ordinal inferred from class/count/ought')
    ck({c['oldid'] for c in clauses if c['judgment']['ordinal']=='explicit not ninth'}=={390323300,390325340},'both genuine conditional denials required')
    ck(all(x in {c['judgment']['code'] for c in clauses if c['oldid']==71593165} for x in ['traditional','withdrawal']),'mixed lead lost a clause')
    ck({c['judgment']['code'] for c in clauses if c['passage_id']=='wiki-73105778-lead'}=={'class','past','reclass-iau'},'historical/present conflation')
    mainids={r['oldid'] for r in shared}; selectedids={c['oldid'] for c in clauses}; needle=A[:-1]
    ck(not any(needle.casefold() in full[i]['text'].casefold() for i in CTRL),'raw literal talk control')
    literal={i:full[i]['text'].count(needle) for i in full if needle in full[i]['text']};ck(literal=={468784369:1},'raw literal example')
    edges=[]
    for i in lead_idx:
        p=full[i]['parentid']
        if p in lead_idx: edges.append([p,i,legacy[lead_idx[p]]['lead_excerpt']!=legacy[lead_idx[i]]['lead_excerpt']])
    ck(len(edges)==12 and full[71594435]['text']==full[71594049]['text'] and full[71594321]['text']=='PLUTO: JUST A ROCK' and (utc(full[71594435]['timestamp'])-utc(full[71594321]['timestamp'])).total_seconds()==45,'observable adjacent changes')
    published_edges=jc(read('adjacent_edits.jsonl'))
    ck([[e['parent_oldid'],e['child_oldid'],e['quote_changed']] for e in published_edges]==edges,'shared adjacent-edit ledger')
    for e in published_edges:
        p=full[e['parent_oldid']]; c=full[e['child_oldid']]
        ck(c['parentid']==p['oldid'] and (p['timestamp'],c['timestamp'])==(e['parent_utc'],e['child_utc']) and (c['text']!=p['text'])==e['wikitext_changed'],'adjacent bodies or time')
    inv=jc(read('revisions.jsonl')); ck({r['oldid'] for r in inv}==main_bodies,'shared body inventory')
    for r in inv:
        d=full[r['oldid']];ck(all(r[k]==d[k] for k in ['oldid','pageid','title','ns','parentid','timestamp','sha1','file']) and uhash(d['text'])==r['wikitext_sha256'] and len(d['text'].encode())==r['wikitext_utf8_bytes'],'shared body manifest row')
    # Coordinates of every source are in the per-row pointers; the following groups overlap, not a tally of events.
    contrast_ids=mainids-set(lead_idx)-set(context)
    source_sets={'original_leads':set(lead_idx),'original_context_quotations':set(context),'seven_talk_literal_controls':CTRL,'date_selected_contrast_oldids':contrast_ids,'main_content_cache':main_bodies,'paired_parents_only':pair_bodies,'all_saved_bodies':set(full),'common_passage_oldids':mainids,'supplemental_span_oldids':{i for i,_,_ in EXTRA.values()},'all_clause_oldids':selectedids}
    ck(main_bodies==set(lead_idx)|set(context)|CTRL|contrast_ids and len(contrast_ids)==10,'sample provenance union')
    def scoped(ids):
        return dict(**bounds(full[i]['timestamp'] for i in ids),joined_to_activity=len(set(ids)&set(meta)),page_ids=len({full[i]['pageid'] for i in ids}),by_page={p:bounds(full[i]['timestamp'] for i in ids if full[i]['title']==p) for p in sorted({full[i]['title'] for i in ids})})
    read('passages_source.py');read('wikipedia/review.py');read('wikipedia/offline.py')
    raw_clauses=jl(clauses); links=gz_csv(activity_links); counts=lambda field:tally(r['judgment'][field] for r in clauses)
    manifest=dict(schema='pluto-wikipedia-offline/1',fixed_proposition=A,scope='Observed English Wikipedia text, recorded public revision metadata, and separately labeled editorial judgments; no population estimates, numeric polarity or model writes.',timestamp_unit='UTC seconds; revision save, not a comment or event time',archive=dict(local_original='~/Downloads/obelisk-pluto-A-research.zip',staged=PACK,**info(pack),members=member_hash),inputs=inputs,local_response_receipts=pulls,activity_windows=windows,activity_by_window=tally(r['window'] for r in activity),activity_rows_by_text_status=tally(r['text_status'] for r in activity_links),activity_sha1_repeat_flags=tally(r['content_seen_earlier_in_window'] for r in activity),archive_positive_day_groups=len(counts_day),text_source_sets={k:scoped(v) for k,v in source_sets.items()},lead_activity_exceptions={str(i):full[i]['timestamp'] for i in sorted(set(lead_idx)-set(meta))},context_activity_join='All 9 are outside the windows; oldid is not filled by a nearest-date match.',context_quote_check=dict(raw_verbatim=sum('verbatim' in archive['relation'] for _,_,_,_,archive in chosen.values() if archive and 'line' in archive),remaining_link_normalization=2),common_passages=dict(count=len(shared),admission=tally(r['admission']['state'] for r in shared),roles=tally(r['annotation']['role'] for r in shared),scope=tally(r['annotation']['scope'] for r in shared),selection=tally(r['selection'].split(':')[0] for r in shared)),clause_review=dict(passages=len(chosen),shared_passages=len(shared),supplemental_passages=len(EXTRA),clauses=len(clauses),codes=counts('code'),ordinal=counts('ordinal'),voice=counts('voice'),as_bare_current_A=counts('as_bare_current_A'),raw_clause_repeats=sum(c['repeat_exact_raw_clause_on_page_previous_id'] is not None for c in clauses),theme_groups=counts('theme'),additional_model_writes=0,conditional_denial_oldids=sorted({c['oldid'] for c in clauses if c['judgment']['ordinal']=='explicit not ninth'})),adjacent_lead_pairs=edges,direct_pair_tuple='parent oldid, child oldid, saved lead sentence changed',original_lead_exact_standalone_true=0,raw_case_sensitive_literal_without_final_period=literal,seven_controls_casefold_contiguous_hits=0,local_external_source_retrieval='No Wikimedia or Trends request by this checker; evidence outside the local fixtures not verified.',outputs={'../activity.csv':info(m['activity.csv']),'../passages.jsonl':info(jl(rebuilt)),'clauses.jsonl':info(raw_clauses),'activity_links.csv.gz':info(links)})
    manifest['context_quote_check']['remaining_link_normalization']=len(context)-manifest['context_quote_check']['raw_verbatim']
    manifest['body_fields']={str(i):dict(title=d['title'],timestamp=d['timestamp'],file=d['file'],pointer=d['pointer']+'/slots/main/content',sha256_utf8=uhash(d['text']),revision_sha1=d['sha1']) for i,d in full.items()}
    return {'activity.csv':m['activity.csv'],'passages.jsonl':jl(rebuilt),'wikipedia/clauses.jsonl':raw_clauses,'wikipedia/activity_links.csv.gz':links,'wikipedia/manifest.json':jb(manifest)}


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--emit',type=Path,help='write a reproduction under a NEW directory, never the shared input directory');args=ap.parse_args()
    made=derive()
    if args.emit is None:
        for rel,b in made.items(): ck((DATA/rel).read_bytes()==b,'derived byte mismatch: '+rel)
    else:
        args.emit.mkdir(parents=True,exist_ok=False)
        for rel,b in made.items():
            p=args.emit/rel;p.parent.mkdir(parents=True,exist_ok=True)
            with p.open('xb') as f:f.write(b)
    print(json.dumps({'result':'verified' if args.emit is None else 'rebuilt','outputs':{k:info(v) for k,v in made.items()}},sort_keys=True))

if __name__=='__main__': main()
