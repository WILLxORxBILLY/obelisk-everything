"""Offline regeneration. Default checks; --emit writes only missing deterministic fixtures."""
import sys,hashlib,gzip,json,re,collections
from bs4 import BeautifulSoup
from extract import blocks,read_raw,D
from leakage import rows,screen

def sha(data):return hashlib.sha256(data).hexdigest()
def lines(seq):return ''.join(json.dumps(r,ensure_ascii=False,separators=(',',':'))+'\n' for r in seq).encode()
def artifact(name,data):
    f=D/name
    if '--emit' in sys.argv and not f.exists():f.write_bytes(data)
    assert f.read_bytes()==data,name

def main():
    rec=rows(D/'receipts.jsonl');assert len(rec)==len(set(r['file'] for r in rec))==len(list((D/'raw').glob('*')))
    for r in rec:
        data=gzip.decompress((D/r['file']).read_bytes());assert len(data)==r['raw_bytes'] and sha(data)==r['raw_sha256'],r['file']
    sels=json.loads((D/'selection.json').read_text());groups=sorted({s['page_index'] for s in sels});pgids=set();entries=[];packet=[];prov=[];last={}; plan=json.loads((D/'acquisition-plan.json').read_text()); membership=[]
    for g,i in enumerate(groups,1):
        mp=read_raw(f'meta{i:02}')['query']['pages'][0];r=mp['revisions'][0];raw=read_raw(f'html{i:02}')['parse'];assert (mp['pageid'],mp['title'],r['revid'])==(raw['pageid'],raw['title'],raw['revid']);assert mp['pageid'] not in pgids and mp['title']==plan[i-1]['title'];pgids.add(mp['pageid']);assert r['timestamp']<=plan[i-1]['cutoff']
        soup=BeautifulSoup(raw['text'],'html.parser');
        for e in soup.select('sup.reference, .mw-editsection, table, nav, style, script, figure, .reflist, .references, .navbox, .metadata'):e.decompose()
        text=re.sub(r'\s+',' ',soup.get_text()).strip();bs=blocks(i);group=f'G{g:02}';ids=[];sects=set()
        for order,s in enumerate([s for s in sels if s['page_index']==i],1):
            a,b=s['target'];assert a>=last.get(i,0) and 0<=a<b<=len(text);last[i]=b
            t=text[a:b];assert t in bs[s['block']]; c=''
            if s['context']:
                lo,hi=s['context'];assert 0<=lo<hi<=len(text) and (hi<=a or lo>=b);c=text[lo:hi]
            if mp['ns']==1:
                nodes=[e for e in soup.select('p,dd,li') if t[:28] in re.sub(r'\s+',' ',e.get_text())];heading=nodes[-1].find_previous('h2').get_text();sects.add(heading)
            rid=f'P{len(packet)+1:03}';ids.append(rid);packet.append(dict(id=rid,group=group,order=order,text=t,context=c));entries.append((i,t,c));prov.append(dict(id=rid,group=group,**s,title=mp['title'],pageid=mp['pageid'],ns=mp['ns'],revision_id=r['revid'],revision_utc=r['timestamp'],revision_sha1=r['sha1'],source_url=f"https://en.wikipedia.org/w/index.php?oldid={r['revid']}",render_capture=f'raw/html{i:02}.json.gz',flat_utf8_sha256=sha(text.encode()),target_utf8_sha256=sha(t.encode()),context_utf8_sha256=sha(c.encode())))
        assert len(sects)<=1;membership.append(dict(group=group,member_ids=ids,pageid=mp['pageid'],title=mp['title'],thread=next(iter(sects),None),revision_id=r['revid'],revision_utc=r['timestamp'],count=len(ids)))
    issues,info=screen(entries);assert not issues,issues
    priorids={i for i,t in info['excluded_pages']};priortitles={t.casefold() for i,t in info['excluded_pages']}; assert not pgids & priorids and not {r['title'].casefold() for r in membership}&priortitles
    assert 24<=len(packet)<=48 and len(groups)>=8;assert len({r['id'] for r in packet})==len(packet)
    artifact('packet.jsonl',lines(packet));artifact('provenance.jsonl',lines(prov));artifact('groups.jsonl',lines(membership)); report=dict(packet_sha256=sha(lines(packet)),rows=len(packet),groups=len(groups),multi_row_groups=sum(r['count']>1 for r in membership),article_groups=sum(r['thread'] is None for r in membership),thread_groups=sum(r['thread'] is not None for r in membership),captures_verified=len(rec),rows_with_context=sum(bool(r['context']) for r in packet),remaining_leakage_flags=len(issues),**info)
    artifact('audit.json',(json.dumps(report,indent=2,ensure_ascii=False)+'\n').encode()); print(json.dumps({k:v for k,v in report.items() if k!='excluded_pages'}))
if __name__=='__main__':main()
