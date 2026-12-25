"""Check every quotation in ALGORITHM.md against the collection (Dec 25, mine). Read-only.
For each paragraph, list item or table row, every straight-quoted string of 20 or more characters is looked up:
 1. in the files the same block cites (backtick paths, zip!member paths, ids via SOURCES.md, drive: tags via the Drive
    copies in 5-conversations/20261223-drive-recovery-syntheses), then in what the same section cites;
 2. failing that, anywhere in the collection's text files, by ripgrep on a plain run of the quote.
Spaces are collapsed and ** and backticks removed before comparing. Prints counts and every quote found nowhere."""
import os, re, sys, json, zipfile, subprocess, unicodedata, collections
HERE=os.path.dirname(os.path.abspath(__file__)); REPO=os.path.dirname(os.path.dirname(HERE)); os.chdir(REPO)
DOC='algorithm-20261223/ALGORITHM.md'
DRIVE='5-conversations/20261223-drive-recovery-syntheses'
def norm(t): return re.sub(r'\s+',' ',unicodedata.normalize('NFC',t).replace('**','').replace('`','')).strip()
ids={}
for line in open('algorithm-20261223/SOURCES.md',encoding='utf-8'):
    m=re.match(r'\|\s*`([^`]+)`\s*\|\s*`([^`]+)`',line)
    if m: ids[m.group(1)]=m.group(2)
drive={f.split('.md')[0]:os.path.join(DRIVE,f) for f in os.listdir(DRIVE) if f.endswith('.md')}
cache={}
def text_of(ref):
    if ref in cache: return cache[ref]
    t=''
    try:
        if '!' in ref:
            z,mem=ref.split('!',1)
            if os.path.isfile(z):
                with zipfile.ZipFile(z) as zf:
                    for n in zf.namelist():
                        if n.endswith(mem) or mem.endswith(n): t=zf.read(n).decode('utf-8','ignore'); break
        elif os.path.isfile(ref): t=open(ref,encoding='utf-8',errors='ignore').read()
    except Exception: t=''
    cache[ref]=norm(t); return cache[ref]
def refs_in(block):
    out=[]
    for span in re.findall(r'`([^`]+)`',block):
        span=span.strip()
        if span in ids: out.append(ids[span])
        elif span.startswith('drive:'):
            key=span[6:]; out+=[p for k,p in drive.items() if k.startswith(key)]
        elif '/' in span or span.endswith(('.md','.obl','.lean','.json','.txt','.tex')):
            out.append(span.split(':')[0] if not re.search(r'\.zip!',span) else span)
    for m in re.findall(r'drive:([A-Z][A-Z-]*)',block): out+=[p for k,p in drive.items() if k.startswith(m)]
    return out
blocks=[]; section=None; sec_refs=collections.defaultdict(list); cur=[]
lines=open(DOC,encoding='utf-8').read().split('\n')
def flush():
    if cur: blocks.append((section,'\n'.join(cur))); sec_refs[section].extend(refs_in('\n'.join(cur)))
for line in lines:
    if line.startswith('#'): flush(); cur=[]; section=line.strip('# ').strip(); continue
    if not line.strip() or line.startswith(('- ','| ','1. ','2. ','3. ','4. ','5. ','6. ','7. ','8. ','9. ')) or re.match(r'\s*\d+\. ',line) or re.match(r'\s+- ',line):
        flush(); cur=[line] if line.strip() else []
    else: cur.append(line)
flush()
stats=collections.Counter(); missing=[]
def rg_find(q):
    runs=[r for r in re.split(r'[$\\*_|\[\]{}()^~<>`]',q) if len(r.strip())>=16]
    if not runs: return None
    run=max(runs,key=len).strip()[:60]
    r=subprocess.run(['rg','-lF','--max-count','1','-g','!*.zip','-g','!*.pdf','-g','!.git',run,'.'],capture_output=True,text=True)
    return r.stdout.split('\n')[0] or None
for sec,block in blocks:
    for q in re.findall(r'"([^"\n]{20,}?)"',block):
        nq=norm(q)
        if not nq or nq.startswith(('http',)): continue
        stats['quotes']+=1
        refs=refs_in(block)
        if any(nq in text_of(r) for r in refs): stats['found in cited file']+=1; continue
        if any(nq in text_of(r) for r in set(sec_refs[sec])): stats['found in a file the section cites']+=1; continue
        hit=rg_find(q.replace('**',''))
        if hit: stats['found elsewhere in the collection']+=1; continue
        stats['not found']+=1; missing.append((sec,q[:150]))
print(dict(stats))
print("quotes not found anywhere (my own words in quote marks, formulas, or errors to fix):")
for sec,q in missing: print(f"  [{sec[:40]}] \"{q}\"")
