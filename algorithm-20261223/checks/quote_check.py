"""Check every quotation in ALGORITHM.md against the collection (Dec 25, mine). Read-only.
For each paragraph, list item or table row, every straight-quoted string of 20 or more characters is looked up:
 1. in the files the same block cites (backtick paths, zip!member paths, ids via SOURCES.md, drive: tags via the Drive
    copies in 5-conversations/20261223-drive-recovery-syntheses), then in what the same section cites;
 2. failing that, anywhere in the collection's text files, by ripgrep on a plain run of the quote.
Spaces are collapsed and ** and backticks removed before comparing. My own folder, algorithm-20261223/, is never searched.
Prints counts, every quote found nowhere, and where each fallback quote was found.
With --full, zips kept only as git parts (the 1.4 GB master zip) are joined in a temporary folder and read too."""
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
# sibling branches, pinned (Jan 2, 2027) so that a later fetch cannot change this check: the language walkthrough at
# c0cf1a07 and the framework walkthrough at 53d64a57 (the heads read on Jan 2, 2027)
OBL_PIN='c0cf1a07b679f332ce1e0828200814c83dd1c16b'; FW_PIN=subprocess.run(['git','rev-parse','53d64a57d'],capture_output=True,text=True).stdout.strip() or '53d64a57d'
SIBLING={'obl-20261223/':OBL_PIN,'framework-20261223/':FW_PIN,'FRAMEWORK.md':FW_PIN}
def sibling_text(ref):
    for pre,br in SIBLING.items():
        if ref.startswith(pre) or ref==pre:
            path=ref if ref.startswith(pre) and pre.endswith('/') else 'framework-20261223/FRAMEWORK.md'
            r=subprocess.run(['git','show',br+':'+path],capture_output=True,text=True)
            return norm(r.stdout) if r.returncode==0 else ''
    return ''
_sib_all=None
def sibling_all():
    global _sib_all
    if _sib_all is None:
        _sib_all=[]
        for br,top in ((OBL_PIN,'obl-20261223'),(FW_PIN,'framework-20261223')):
            ls=subprocess.run(['git','ls-tree','-r','--name-only',br,top],capture_output=True,text=True).stdout.split()
            for f in ls:
                if f.endswith('.md'):
                    _sib_all.append((br+':'+f,norm(subprocess.run(['git','show',br+':'+f],capture_output=True,text=True).stdout)))
    return _sib_all
_zip_all=None
def drive_zip_all():
    global _zip_all
    if _zip_all is None:
        _zip_all=[]
        for f in sorted(os.listdir(DRIVE)):
            if f.endswith('.zip'):
                try:
                    with zipfile.ZipFile(os.path.join(DRIVE,f)) as zf:
                        for n in zf.namelist():
                            if n.endswith(('.md','.txt','.tex','.lean','.obl')): _zip_all.append((f+'!'+n,norm(zf.read(n).decode('utf-8','ignore'))))
                except Exception: pass
    return _zip_all
_dirs=None
def resolve_dir(name):
    # a study folder named by its last part, such as charge-bridge-29078: use it if exactly one folder has that name
    global _dirs
    if _dirs is None:
        _dirs=collections.defaultdict(list)
        for r,ds,fs in os.walk('.'):
            if '.git' in r or 'algorithm-20261223' in r: continue
            for d in ds: _dirs[d].append(os.path.join(r,d)[2:])
    return _dirs.get(name,[])[:40]
_files=None
def resolve_suffix(ref):
    # a short path such as sources/spec/D4/text.md, or a bare file name: every collection file that ends with it (up to 12)
    global _files
    if _files is None:
        _files=[os.path.join(r,f)[2:] for r,ds,fs in os.walk('.') if '.git' not in r and 'algorithm-20261223' not in r for f in fs]
    m=[f for f in _files if f.endswith('/'+ref.lstrip('./'))]
    return m[:12]
FULL='--full' in sys.argv
_rebuilt={}
def rebuilt_zip(z):
    # --full only: a zip stored as git parts that are not checked out is joined from git objects into a temporary folder
    # outside the repo, and its SHA-256 is checked against the stored SHA256 file. Nothing in the repo changes.
    if not FULL: return None
    if z in _rebuilt: return _rebuilt[z]
    import tempfile, hashlib
    parts=sorted(f for f in subprocess.run(['git','ls-files',z+'.parts'],capture_output=True,text=True).stdout.split() if '/part-' in f)
    if not parts: _rebuilt[z]=None; return None
    import atexit, shutil
    tmp=tempfile.mkdtemp(prefix='qc-zip-'); atexit.register(shutil.rmtree,tmp,True)   # removed when the run ends
    out=os.path.join(tmp,os.path.basename(z)); h=hashlib.sha256()
    with open(out,'wb') as fo:
        for f in parts:
            b=subprocess.run(['git','cat-file','blob','HEAD:'+f],capture_output=True).stdout; fo.write(b); h.update(b)
    want=subprocess.run(['git','cat-file','blob','HEAD:'+z+'.parts/SHA256'],capture_output=True,text=True).stdout.split()[:1]
    _rebuilt[z]=out if want and want[0]==h.hexdigest() else None
    print(f"(--full) rebuilt {z}: SHA-256 {'matches' if _rebuilt[z] else 'DOES NOT MATCH'}",file=sys.stderr)
    return _rebuilt[z]
cache={}
def text_of(ref):
    if ref in cache: return cache[ref]
    t=''
    try:
        if ref.startswith('DIR:') or os.path.isdir(ref):
            parts_=[]
            dirs_=resolve_dir(ref[4:]) if ref.startswith('DIR:') else [ref]
            for r,ds,fs in (w for d in dirs_ for w in os.walk(d)):
                for f in fs:
                    if f.endswith(('.md','.txt','.obl','.lean','.tex')) and os.path.getsize(os.path.join(r,f))<2_000_000:
                        try: parts_.append(open(os.path.join(r,f),encoding='utf-8',errors='ignore').read())
                        except Exception: pass
            t='\n'.join(parts_)
        elif '!' in ref:
            z,mem=ref.split('!',1)
            if not os.path.isfile(z) and rebuilt_zip(z): z=rebuilt_zip(z)
            if os.path.isfile(z):
                with zipfile.ZipFile(z) as zf:
                    for n in zf.namelist():
                        if n.endswith(mem) or mem.endswith(n): t=zf.read(n).decode('utf-8','ignore'); break
        elif os.path.isfile(ref): t=open(ref,encoding='utf-8',errors='ignore').read()
        elif subprocess.run(['git','cat-file','-e','HEAD:'+ref],capture_output=True).returncode==0:
            # in git but not checked out (skip-worktree): read it from git
            t=subprocess.run(['git','cat-file','blob','HEAD:'+ref],capture_output=True).stdout.decode('utf-8','ignore')
        elif ref.endswith(('.md','.obl','.lean','.json','.txt','.tex','.csv')):
            # a short path or a bare file name: read every copy (up to 12) that ends with it
            t='\n'.join(open(f,encoding='utf-8',errors='ignore').read() for f in resolve_suffix(ref))
    except Exception: t=''
    cache[ref]=norm(t) if t else sibling_text(ref); return cache[ref]
def refs_in(block):
    out=[]
    for span in re.findall(r'`([^`]+)`',block):
        span=span.strip()
        if span in ids:
            tgt=ids[span]
            if tgt.startswith('drive:'):   # an id mapped to a Drive file or a Drive zip member
                tgt=os.path.join(DRIVE,tgt[6:])
            out.append(tgt)
        elif span.startswith('drive:'):
            key=span[6:]; out+=[p for k,p in drive.items() if k.startswith(key)]
        elif '/' in span or span.endswith(('.md','.obl','.lean','.json','.txt','.tex','.csv')):
            out.append(span.split(':')[0] if not re.search(r'\.zip!',span) else span)
        elif re.fullmatch(r'[A-Za-z][\w.-]*-[\w.-]+',span):
            if resolve_dir(span): out.append('DIR:'+span)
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
AGENT=['deep-pass-20261222','inventory-20261222']   # agent-written folders in the collection tree
# Quotes whose source this script cannot read in a normal checkout (a PDF inside a zip, or the 1.4 GB master zip, whose
# parts are skip-worktree). Each was read by hand on Dec 25 from the named source, the master zip rebuilt from its git
# parts in a scratch folder outside the repo, SHA-256 7ccf5202...4eab1 as in its SHA256 file.
HAND={
 'permission to perform an action must itself count as observable':'1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!.../07_PRIMARY_UPLOADED_CORPUS/lang.pdf p.2 (pdftotext, across a line break)',
 'The geometry will never “establish” any “dynamics”':'MASTER-20261222.zip!01-previous/OCR-S09-all-registered.md lines 6259-6263 (OCR line breaks)',
 'Use obelisk algorithm and ground yourself in .obl. The geometry itself is emergent from combinatorics.':'MASTER-20261222.zip!01-previous/OCR-S09-all-registered.md lines 6260-6263',
 'The geometry itself is emergent from combinatorics.':'MASTER-20261222.zip!01-previous/OCR-S09-all-registered.md lines 6261-6263',
 'The earlier displayed 26403 and 26396.8':'MASTER-20261222.zip!01-previous/latex/Beal-arc.tex lines 1747-1748',
 'directly using the existing `Obelisk.recovery_iff_constant_on_fibres` theorem':'MASTER-20261222.zip!01-previous/Beal-arc.md (ov-beal-018)',
 'Let \\(P(h)\\) represent every answer':'Q107: Pass62/sessions/01a26759-....js, JSON-escaped there as \\\\(P(h)\\\\)',
 'Goal: Run the Obelisk algorithm':'pt-algorithm-016: Grand150/src/14 line 3, where the backticks are escaped as \\`',
 'For a specified experiment, the irreducible predictive object':'r3-asks-032: wave-function-01a288f9/.../Obelisk-Foundations.pdf p.1 (pdftotext)',
}
stats=collections.Counter(); missing=[]; elsewhere=[]; agent_only=[]
def rg_find(q):
    runs=[r for r in re.split(r'[$\\*_|\[\]{}()^~<>`]',q) if len(r.strip())>=16] or [r for r in re.split(r'[$\\*_|\[\]{}()^~<>`]',q) if len(r.strip())>=8]
    if not runs: return None
    run=max(runs,key=len).strip()[:60]
    # my own folder is never searched; agent-written folders are searched only after the primary collection
    # --sort path: ripgrep searches in parallel, so without it the first hit can differ between runs (fixed Jan 2, 2027)
    base=['rg','-lF','--sort','path','--max-count','1','-g','!*.zip','-g','!*.pdf','-g','!.git','-g','!algorithm-20261223/**']
    r=subprocess.run(base+['-g','!'+AGENT[0]+'/**','-g','!'+AGENT[1]+'/**',run,'.'],capture_output=True,text=True)
    if r.stdout.split('\n')[0]: return r.stdout.split('\n')[0]
    r=subprocess.run(base+[run]+AGENT,capture_output=True,text=True)
    return ('AGENT:'+r.stdout.split('\n')[0]) if r.stdout.split('\n')[0] else None
def quotes_in(block):
    # pair straight quote marks in order on each line (1st with 2nd, 3rd with 4th, ...), so short quotes do not shift pairs
    out=[]
    for line in block.split('\n'):
        pos=[i for i,c in enumerate(line) if c=='"']
        for a,b in zip(pos[0::2],pos[1::2]):
            q=line[a+1:b]
            if len(q)>=20: out.append(q)
    return out
def parts(nq):
    # a quote cut with ... or … must have every remaining piece (8+ characters) in the same file
    return [x.strip() for x in re.split(r'\.\.\.|…',nq) if len(x.strip())>=8]
def found_in(nq,text):
    ps=parts(nq)
    return bool(ps) and all(p in text for p in ps)
for sec,block in blocks:
    for q in quotes_in(block):
        nq=norm(q)
        if not nq or nq.startswith(('http',)): continue
        stats['quotes']+=1
        refs=refs_in(block)
        if any(found_in(nq,text_of(r)) for r in refs): stats['found in cited file']+=1; continue
        if any(found_in(nq,text_of(r)) for r in set(sec_refs[sec])): stats['found in a file the section cites']+=1; continue
        h=next((v for k,v in HAND.items() if norm(k) in nq or nq in norm(k)),None)
        if h: stats['checked by hand (source unreadable here)']+=1; elsewhere.append((sec,q[:90],'BY HAND: '+h)); continue
        raw_parts=[x for x in re.split(r'\.\.\.|…',q) if len(x.strip())>=8] or [q]
        hit=rg_find(max(raw_parts,key=len).replace('**',''))
        if hit and not hit.startswith('AGENT:'):
            cited=set(os.path.basename(r.split('!')[-1]) for r in refs+list(sec_refs[sec]))
            same=os.path.basename(hit) in cited
            stats['found elsewhere: a copy with a cited file name' if same else 'found elsewhere: a file not cited']+=1
            elsewhere.append((sec,q[:90],hit+('' if same else '   [NOT CITED]'))); continue
        z=next((n for n,t in drive_zip_all() if found_in(nq,t)),None)
        if z:
            unread=any('.zip!' in r and not os.path.isfile(r.split('!')[0]) for r in refs+list(sec_refs[sec]))
            stats['in a Drive zip member; the cited zip is not checked out' if unread else 'in a Drive zip member not cited']+=1
            elsewhere.append((sec,q[:90],z+('' if unread else '   [NOT CITED]'))); continue
        b=next((n for n,t in sibling_all() if found_in(nq,t)),None)
        if b: stats['found in a sibling walkthrough (agent-written)']+=1; elsewhere.append((sec,q[:90],b)); continue
        if hit: stats['found only in an agent-written folder']+=1; agent_only.append((sec,q[:150],hit[6:])); continue
        stats['not found']+=1; missing.append((sec,q[:150]))
print(dict(stats))
print("quotes not found anywhere (my own words in quote marks, formulas, or errors to fix):")
for sec,q in missing: print(f"  [{sec[:40]}] \"{q}\"")
print("quotes found only in an agent-written folder (to trace to a primary source):")
for sec,q,hit in agent_only: print(f"  [{sec[:40]}] \"{q}\" -> {hit}")
print("quotes found only outside the cited files (section, quote, first file found):")
for sec,q,hit in elsewhere: print(f"  [{sec[:40]}] \"{q}\" -> {hit}")
