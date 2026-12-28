"""Source-only screen. No reading of any model output or judgment fields."""
import csv,gzip,hashlib,html,json,re,unicodedata,zipfile
from collections import defaultdict
from difflib import SequenceMatcher
from pathlib import Path
BASE=Path('lab/pluto_reference/data'); D=Path(__file__).resolve().parent
def rows(p): return [json.loads(x) for x in p.read_text().splitlines()]
def norm(s):
    s=re.sub(r'\[\[(?:[^\]|]+\|)?([^\]]+)\]\]',r'\1',s);s=html.unescape(re.sub(r'<[^>]+>',' ',s));s=unicodedata.normalize('NFKC',s).lower().replace('9th','ninth');return tuple(re.findall(r'[^\W_]+',s))
def inventory():
    pages=set(); practice=set(); bodies={}
    def add(s):
        for unit in [s,*re.split(r'(?<=[.!?])\s+|\n+',s)]:
            if len(n:=norm(unit))>=4:practice.add(n)
    for r in csv.DictReader((BASE/'activity.csv').open()): pages.add((int(r['pageid']),r['current_title']))
    for r in rows(BASE/'passages.jsonl')+rows(BASE/'wikipedia/clauses.jsonl'):
        pages.add((r['pageid'],r['page']));
        for k in ('quote','raw_quote','reading_aid'):
            if r.get(k):add(r[k])
    for r in json.loads((BASE/'calibration/manifest.json').read_text())['pages']:pages.add((r['pageid'],r['page']))
    for r in rows(BASE/'calibration/lines.jsonl'): add(r['text'])
    with zipfile.ZipFile(BASE/'raw/original.zip') as z:
        for r in json.load(z.open('wiki/revisions.json')):add(r['lead_excerpt'])
    files={BASE/r['file'] for r in rows(BASE/'revisions.jsonl')}|{BASE/'raw/ordinal-parents.json.gz'}
    for f in files:
        for p in json.load(gzip.open(f,'rt'))['query']['pages']:
            pages.add((p['pageid'],p['title']))
            for r in p['revisions']:
                s=r['slots']['main']['content']; bodies[r['revid']]=s
    return sorted(pages),sorted(practice),bodies

def compare(a,b):
    # Matched exact contained short passage, long contiguous reuse, near-copy by token sequence.
    if not (set(a)&set(b)):return None
    seq=SequenceMatcher(None,a,b,autojunk=False);run=seq.find_longest_match().size; short=min(len(a),len(b));ratio=seq.ratio()
    if (run==short and short>=7) or run>=12 or (ratio>=.72 and short>=6) or (run>=8 and run/short>=.70):return [run,round(ratio,3),short]
    return None

def screen(entries):
    pages,practice,bodies=inventory(); windows=defaultdict(set)
    for rev,s in bodies.items():
        words=norm(s)
        for k in range(len(words)-11):windows[words[k:k+12]].add(rev)
    issues=[];seen=[]
    for n,(i,txt,ctx) in enumerate(entries,1):
        for name,segment in [('target',txt),('context',ctx)]:
            if not segment:continue
            a=norm(segment)
            for b in practice:
                if flag:=compare(a,b): issues.append([n,name,'practice',flag,' '.join(b)[:150]])
            rs={r for k in range(len(a)-11) for r in windows.get(a[k:k+12],())}
            if rs: issues.append([n,name,'prior full body',sorted(rs)])
            for m,j,key,b in seen:
                if flag:=compare(a,b):issues.append([n,name,'held out',[m,key,'same group' if j==i else 'other group'],flag])
            seen.append((n,i,name,a))
    return issues,dict(excluded_pages=pages,unique_practice_strings=len(practice),prior_full_revision_bodies=len(bodies))
