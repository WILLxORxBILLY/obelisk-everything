#!/usr/bin/env python3
"""Offline source check. No network, external packages, model, viewer or Downloads required.
Default: verify all source hashes, reproduce derived bytes, compare with the published files.
--rebuild NEW_DIR: validate raw lineage, write the six derived tables to a NEW directory.
--show PASSAGE_ID: after verifying, print the exact observed span and surrounding wikitext.
"""
import argparse
from collections import Counter, defaultdict
import csv
from datetime import datetime
import gzip
from hashlib import sha1, sha256
import io
import json
from pathlib import Path
import re
from urllib.parse import parse_qs, urlsplit
from zipfile import ZipFile

from capture import CONTROLS, SOURCE_ZIP_SHA256, WIKI, WINDOWS, selected
from passages_source import A, make_passages, original_lead, readable

D = Path(__file__).resolve().parent
PACK = D/'raw/original.zip'
HTTP = D/'raw/http'

def check(test, why):
    if not test: raise ValueError(why)

def digest(b):
    return sha256(b).hexdigest()

def rows(b):
    return list(csv.DictReader(io.StringIO(b.decode())))

def jbytes(obj):
    return (json.dumps(obj,ensure_ascii=False,indent=2)+'\n').encode()

def lines(records):
    return ''.join(json.dumps(r,ensure_ascii=False,separators=(',',':'))+'\n' for r in records).encode()

def sec(t0,t1):
    return int((datetime.fromisoformat(t1.replace('Z','+00:00'))-datetime.fromisoformat(t0.replace('Z','+00:00'))).total_seconds())

def flyby_parent_checks(docs, byid, stored):
    # Follow-up direct-parent test, not a new replay input or a sweep of all flyby edits.
    receipt=json.loads((D/'raw/ordinal-parents.receipt.json').read_bytes())
    data=gzip.decompress((D/receipt['file']).read_bytes())
    check(receipt['http_status']==200 and receipt['requested_url']==receipt['final_url'] and digest(data)==receipt['sha256_uncompressed'] and len(data)==receipt['bytes'],'Flyby parent capture changed')
    response=json.loads(data); check(response.get('batchcomplete') and len(response['query']['pages'])==1,'Incomplete parent response')
    page=response['query']['pages'][0]; check((page['pageid'],page['title'])==(44469,'Pluto'),'Wrong flyby parent page')
    parents={r['revid']:r for r in page['revisions']}; children=(671327435,671465141,672057755)
    expected={docs[i]['parentid'] for i in children}
    check(expected==set(parents)==set(map(int,parse_qs(urlsplit(receipt['requested_url']).query)['revids'][0].split('|'))),'Incorrect direct parent IDs')
    result=[]
    for child in children:
        p=byid[f'wiki-{child}-ordinal']; i=docs[child]['parentid']; d=parents[i]; t=d['slots']['main']['content']; span=p['raw_quote']; at=t.index(span)
        check(sha1(t.encode()).hexdigest()==d['sha1'] and d['slots']['main']['contentmodel']=='wikitext','Flyby parent hash mismatch')
        check(stored[i][1:6]==(44469,'Pluto',d['timestamp'],d['parentid'],d['sha1']),'Parent mismatch against complete metadata')
        check(t.count(span)==docs[child]['text'].count(span)==1 and not p['admission']['eligible'],'Inherited clause not unique or mishandled')
        result.append(dict(child_id=p['id'],child_oldid=child,child_utc=p['timestamp'],parent_oldid=i,parent_utc=d['timestamp'],parent_source_url=f'https://en.wikipedia.org/w/index.php?oldid={i}',adjacent_diff=p['diff_url'],parent_fixture=receipt['file'],parent_start=at,parent_end=at+len(span),parent_page_sha1=d['sha1'],parent_page_sha256=digest(t.encode()),child_start=p['locator']['start'],child_end=p['locator']['end'],identical_raw_quote=span,raw_quote_sha256=digest(span.encode()),conclusion='Clause present verbatim in the immediate parent and child. This sampled save did not introduce it; no claim about other text or unsampled saves.'))
    return result

def sources():
    check(digest(PACK.read_bytes())==SOURCE_ZIP_SHA256,'Original archive SHA-256 changed')
    with ZipFile(PACK) as z:
        check(z.testzip() is None,'ZIP CRC failure')
        orig={name:z.read(name) for name in z.namelist()}
        archive_counts=json.loads(orig['coverage.json'])
        check(len(orig)==13,'Unexpected original ZIP inventory')
    meta,planned_ids,contrast=selected(PACK)
    originals=json.loads(orig['wiki/revisions.json'])
    # Verify exact request, status, payload size and SHA for each complete HTTP response.
    received={}; requests={}
    for e in map(json.loads,(HTTP/'requests.jsonl').read_text().splitlines()):
        name=e['file']; url=e['requested_url']; path=urlsplit(url)
        check(e['http_status']==200 and url==e['final_url'] and url.split('?')[0]==WIKI and 'application/json' in e['content_type'],'Bad wiki receipt '+name)
        check(name not in received and name.startswith('wiki/'),'Malformed/duplicated wiki capture '+name)
        data=gzip.decompress((HTTP/name).read_bytes()); check(len(data)==e['bytes'] and digest(data)==e['sha256_uncompressed'],'HTTP body mismatch '+name)
        received[name]=json.loads(data); requests[name]=parse_qs(path.query)
    check(set(received)=={f.relative_to(HTTP).as_posix() for f in (HTTP/'wiki').glob('*.gz')},'File/receipt inventory mismatch')
    docs={}; fetched_names=set()
    for name,o in received.items():
        if not name.startswith('wiki/content-'): continue
        q=requests[name]; fetched_names.add(name)
        check('error' not in o and o.get('batchcomplete') is True and 'continue' not in o,'Incomplete pinned response '+name)
        batch=[]
        for p in o['query']['pages']:
            for r in p['revisions']:
                i=r['revid']; slot=r['slots']['main']; t=slot['content']; batch.append(i)
                check(i not in docs and slot['contentmodel']=='wikitext' and sha1(t.encode()).hexdigest()==r['sha1'],'Duplicate or invalid main-slot text '+str(i))
                docs[i]={'pageid':p['pageid'],'title':p['title'],'ns':p['ns'],'oldid':i,'parentid':r['parentid'],'timestamp':r['timestamp'],'sha1':r['sha1'],'text':t,'file':'raw/http/'+name}
        check(set(batch)==set(map(int,q['revids'][0].split('|'))),'Content request/response ID mismatch')
    check(set(docs)==set(planned_ids),'Full-text selection mismatch')
    for r in originals:
        d=docs[r['revid']]; p,exact=original_lead(d['text'])
        check(d['title']=='Pluto' and all(d[k]==r[k] for k in ['parentid','timestamp','sha1']),'Original Pluto pin identity mismatch')
        check(p.startswith(r['lead_excerpt']) and exact==r['exact_standalone_in_lead'],'Original lead not reproducible '+str(r['revid']))
    original_context=[]
    for line in orig['context-evidence.md'].decode().splitlines():
        hit=re.match(r'^\| \[([^]]+)\]\(.*?oldid=(\d+)\) \| (.*?) \| “(.*?)” \|',line)
        if not hit: continue
        title,i,ts,excerpt=hit.groups(); i=int(i); d=docs[i]
        check((title,ts)==(d['title'],d['timestamp']) and excerpt in readable(d['text']),'Archive context/time mismatch '+str(i))
        original_context.append((i,excerpt))
    check(len(originals)==20 and len(original_context)==9,'Original sample structure changed')
    # Reassemble the two half-open windows using exactly the MediaWiki continuation tokens.
    stored={}; observed={}; totals=[]; daily=defaultdict(lambda:[0,0]); fullraw={}
    for r in meta:
        i=int(r['oldid']); check(i not in stored,'Duplicate original revision')
        stored[i]=(r['window'],int(r['pageid']),r['current_title'],r['timestamp'],int(r['parentid']),r['sha1'],r['content_seen_earlier_in_window'])
    pages=list(dict.fromkeys((int(r['pageid']),r['current_title']) for r in meta))
    for pid,title in pages:
        for win,(start,end) in WINDOWS.items():
            seen=set(); all_here=[]; qnext={}
            for k in range(1,51):
                name=f'wiki/meta-{pid}-{win}-{k:02}.json.gz'; o=received[name]; q=requests[name]; fetched_names.add(name)
                expected_q={'action':'query','prop':'revisions','format':'json','formatversion':'2','pageids':str(pid),'rvstart':start+'T00:00:00Z','rvend':end+'T00:00:00Z','rvdir':'newer','rvlimit':'500','rvprop':'ids|timestamp|sha1','maxlag':'5',**qnext}
                check(q=={key:[str(value)] for key,value in expected_q.items()},'Wrong request or continuation '+name)
                p=o['query']['pages'][0]; check(p['pageid']==pid and p['title']==title and not p.get('missing') and not p.get('redirect'),'Wrong page in '+name)
                for rev in p.get('revisions',[]):
                    ts=rev['timestamp']; i=rev['revid']; h=rev.get('sha1'); par=rev['parentid']
                    check(start+'T00:00:00Z'<=ts<=end+'T00:00:00Z','API time outside requested window')
                    if ts==end+'T00:00:00Z': continue
                    repeat=str(int(h in seen)) if h else ''; check(i not in observed,'Duplicate fetched metadata')
                    observed[i]=(win,pid,title,ts,par,h,repeat); fullraw[i]='raw/http/'+name; all_here.append(ts)
                    if h: seen.add(h)
                    day=daily[win,title,ts[:10]]; day[0]+=1; day[1]+=int(repeat or '0')
                if 'continue' not in o:
                    check(o.get('batchcomplete') is True,'Unfinished final page '+name); break
                qnext=o['continue']
            else: raise ValueError('Unterminated continuation chain')
            check(all_here==sorted(all_here),'History enumeration not chronological')
            totals.append(dict(pageid=pid,page=title,window=win,start_utc=start+'T00:00:00Z',end_exclusive_utc=end+'T00:00:00Z',public_revisions=len(all_here),batches=k,first_observed_utc=min(all_here) if all_here else None,last_observed_utc=max(all_here) if all_here else None))
    check(fetched_names==set(received),'Unaccounted Wikimedia response')
    check(stored==observed,'Saved activity rows differ from paged API (IDs, parents, page/title, UTC, SHA-1 or per-window repeat)')
    check({(r['page'],r['window']):r['public_revisions'] for r in totals}=={(a,b):n for a,b,n,_ in archive_counts},'Archive coverage tally mismatch')
    prior_daily={(r['window'],r['current_title'],r['date_utc']):[int(r['revisions']),int(r['hash_seen_before_in_window'])] for r in rows(orig['daily.csv'])}
    check(daily==prior_daily,'Archive daily values disagree with raw API')
    sample_leads={r['revid']:r for r in originals}; full_inventory=[]
    for i,d in sorted(docs.items(),key=lambda kv:(kv[1]['timestamp'],kv[0])):
        if i in stored:
            win,pid,title,ts,par,h,_=stored[i]
            check((d['pageid'],d['title'],d['timestamp'],d['parentid'],d['sha1'])==(pid,title,ts,par,h),'Main-slot/metadata mismatch')
        full_inventory.append(dict(**{k:d[k] for k in ('pageid','title','ns','oldid','parentid','timestamp','sha1','file')},wikitext_sha256=digest(d['text'].encode()),wikitext_utf8_bytes=len(d['text'].encode()),source_url=f'https://en.wikipedia.org/w/index.php?oldid={i}',metadata_window=stored[i][0] if i in stored else None,metadata_fixture=fullraw.get(i),purpose=[s for yes,s in [(i in sample_leads,'original lead'),(i in {j for j,_ in original_context},'original context pin'),(i in CONTROLS,'raw literal search control'),(i in {x['oldid'] for x in contrast},'date-selected contrast')] if yes]))
    passages=make_passages(docs,originals); byid={r['id']:r for r in passages}; check(len(byid)==len(passages),'Duplicate passage key')
    for r in passages:
        d=docs[r['oldid']]; loc=r['locator']; text=d['text'][loc['start']:loc['end']]
        check(text==r['raw_quote'] and digest(text.encode())==loc['raw_span_sha256'] and readable(text)==r['quote'],'Broken span '+r['id'])
        check(r['timestamp']==d['timestamp'] and r['source_url'].endswith('='+str(d['oldid'])) and r['parentid']==d['parentid'],'Broken provenance '+r['id'])
        a=r['admission']; check(not a['eligible'] or (r['annotation']['scope']=='full' and not r['repetition']['quote_seen']),'Unlicensed full-A admission '+r['id'])
        check(r['annotation']['candidates'] or not a['eligible'],'A missing candidate cannot authorize a write')
    for i,q in original_context:
        check(any(p['oldid']==i and q in p['quote'] for p in passages),'Original context not in curated quote '+str(i))
    # Tests of wording vs context; these assert the *declared coding*, not ground-truth semantic labels.
    for key in ('wiki-390325340-ought','wiki-390325340-ought-list','wiki-714156260-pallas','wiki-390308721-overall-order','wiki-71594321-lead','wiki-71594435-lead','wiki-71593165-lead','wiki-71703786-lead','wiki-672057755-size'):
        check(not byid[key]['admission']['eligible'],'Expected explicit abstention '+key)
    check(byid['wiki-468784369-reported-question']['admission']['state']=='question' and A in byid['wiki-468784369-reported-question']['quote'],'Embedded literal question misidentified')
    check(byid['wiki-390323300-quoted-teaching']['annotation']['role']=='quotation' and byid['wiki-71703786-historical']['annotation']['rank']=='explicit_ninth','Scope or reported quotation lost')
    # Comparison is direct only where the pinned oldid really is the parent, not the previous sample.
    edges=[]
    for r in originals:
        d=docs[r['revid']]; par=d['parentid']; i=d['oldid']
        if par not in sample_leads: continue
        a=byid[f'wiki-{par}-lead']; b=byid[f'wiki-{i}-lead']; base=docs[par]
        edges.append(dict(parent_oldid=par,child_oldid=i,parent_utc=base['timestamp'],child_utc=d['timestamp'],elapsed_seconds=sec(base['timestamp'],d['timestamp']),before_id=a['id'],after_id=b['id'],quote_changed=a['quote']!=b['quote'],wikitext_changed=base['text']!=d['text'],diff_url=b['diff_url']))
    a,b,c=[docs[i] for i in (71594049,71594321,71594435)]
    check(b['parentid']==a['oldid'] and c['parentid']==b['oldid'] and a['text']==c['text'] and b['text']=='PLUTO: JUST A ROCK' and sec(b['timestamp'],c['timestamp'])==45,'45 s page replacement not authenticated')
    exact_leads=[r['revid'] for r in originals if original_lead(docs[r['revid']]['text'])[1]]
    talk_hits={str(i):docs[i]['text'].casefold().count(A.casefold()) for i in CONTROLS}
    literal={str(i):d['text'].count(A) for i,d in docs.items() if A in d['text']}
    check(not exact_leads and not any(talk_hits.values()) and literal=={'468784369':1},'Scoped literal results changed')
    counts=Counter(r['window'] for r in meta)
    coverage=dict(schema='pluto-evidence-coverage/1',fixed_reference=A,provider='English Wikipedia public surviving revisions',metadata=dict(rows=len(stored),page_ids=len(pages),windows=dict(counts),agreement='all rows equal to independent re-enumeration including parent, SHA-1 and repeated-hash flags',page_windows=totals,positive_days_only=len(daily),repeat_hash_rows=sum(tup[-1]=='1' for tup in stored.values()),daily_zero_policy='Only dates with returned edits appear in the original daily table. No claim about exhaustive historic titles, suppressed edits, other pages or attention.'),text=dict(full_bodies=len(docs),full_body_page_ids=len({d['pageid'] for d in docs.values()}),pins_inside_metadata_windows=len(set(docs)&set(stored)),original_leads_checked=len(originals),original_context_pins_checked=len(original_context),raw_talk_literal_controls=len(CONTROLS),contrast_selections=contrast,passages=len(passages),passage_oldids=len({r['oldid'] for r in passages}),eligible_observation_candidates=sum(r['admission']['eligible'] for r in passages),not_eligible=sum(not r['admission']['eligible'] for r in passages),exact_standalone_in_original_20_lead_paragraphs=exact_leads,exact_case_sensitive_literal_raw_body_occurrences_nonzero=literal,case_insensitive_raw_contiguous_literal_in_seven_talk_archives=talk_hits,direct_parent_child_lead_edges=len(edges),replacement=dict(parent=a['oldid'],replacement=b['oldid'],restoration=c['oldid'],restored_wikitext_sha1=c['sha1'],duration_seconds=45)),limits=['Revision timestamps are document snapshot times, not first lifetime of quotes, signed comment times, or UTC event times.', 'Purposeful text sample, not a classification of the activity table, a complete account of July 2015, an opinion poll, a causal estimate or evidence of consensus.', 'Wikipedia quotes and explicit classifications are observations of wording. Roles/admission are single-curator candidates, not independently validated semantic truth. No physical coordinates or learned parameters are in this packet.'])
    flyby=flyby_parent_checks(docs,byid,stored)
    coverage['text'].update(supplementary_direct_parent_bodies=len(flyby),all_verified_full_wikitexts=len(docs)+len(flyby),flyby_ordinal_clauses_inherited_in_direct_pairs=len(flyby))
    # No GOOGLE network request: the recorded 429 cannot be mistaken for a series of zeros.
    prior=json.loads((D/'trends_prior.json').read_bytes()); e=prior['receipt']; rb=gzip.decompress((D/e['file']).read_bytes()); check(e['http_status']==429 and digest(rb)==e['sha256_uncompressed'] and len(rb)==e['bytes'] and b'429' in rb,'Prior Explore transport receipt failed')
    advertised=re.search(r'Prospective UI comparison, NOT acquired data: (https://\S+)',orig['trends/README.md'].decode())[1]
    check(parse_qs(urlsplit(prior['request']['url']).query)==parse_qs(urlsplit(advertised).query)==parse_qs(urlsplit(e['final_url']).query),'Google query settings mismatch')
    check(prior['series'] is None and prior['missing_is_zero'] is False and prior['package']['timeline_data_members']==[] and [n for n in orig if n.lower().endswith('.csv')]==['activity.csv','daily.csv','wiki/revisions.csv'],'Missing series was converted into data')
    out={'activity.csv':orig['activity.csv'],'passages.jsonl':lines(passages),'revisions.jsonl':lines(full_inventory),'adjacent_edits.jsonl':lines(edges),'flyby_parent_checks.jsonl':lines(flyby),'coverage.json':jbytes(coverage)}
    return out,docs,byid,coverage,orig

def verify_files():
    man=json.loads((D/'source_manifest.json').read_bytes())
    for path,entry in man['files'].items():
        b=(D/path).read_bytes(); check(len(b)==entry['bytes'] and digest(b)==entry['sha256'],'Manifest hash/size mismatch: '+path)
    exact={str(f.relative_to(D)) for f in (D/'raw').rglob('*') if f.is_file() and f.name!='.DS_Store'}
    check(exact=={path for path in man['files'] if path.startswith('raw/')},'Raw fixture inventory mismatch')
    return man

def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument('--rebuild',type=Path); ap.add_argument('--show'); args=ap.parse_args()
    derived,docs,byid,report,orig=sources()
    if args.rebuild:
        args.rebuild.mkdir(parents=True,exist_ok=False)
        for name,b in derived.items(): (args.rebuild/name).write_bytes(b)
    else:
        man=verify_files(); check(man['archive_members']=={n:{'bytes':len(b),'sha256':digest(b)} for n,b in orig.items()},'ZIP member inventory mismatch')
        for name,b in derived.items(): check((D/name).read_bytes()==b,'Deterministic reproduction failed: '+name)
    print(json.dumps({'result':'PASS','archive_sha256':SOURCE_ZIP_SHA256,'public_metadata_rows':report['metadata']['rows'],'metadata_page_windows':len(report['metadata']['page_windows']),'sampled_full_wikitexts':len(docs),'additional_flyby_parents':report['text']['supplementary_direct_parent_bodies'],'all_verified_wikitexts':report['text']['all_verified_full_wikitexts'],'original_leads_checked':20,'original_context_pins_checked':9,'passages':len(byid),'eligible_candidates':report['text']['eligible_observation_candidates'],'not_eligible':report['text']['not_eligible'],'direct_parent_child_lead_edges':report['text']['direct_parent_child_lead_edges'],'replacement_seconds':report['text']['replacement']['duration_seconds'],'prior_same_request_series':None,'offline':True},indent=2))
    if args.show:
        r=byid[args.show]; t=docs[r['oldid']]['text']; lo,hi=r['locator']['start'],r['locator']['end']
        print(json.dumps(r,indent=2,ensure_ascii=False)); print('\nSurrounding raw wikitext (not additional coded evidence):\n',t[max(0,lo-220):hi+220])

if __name__=='__main__': main()
