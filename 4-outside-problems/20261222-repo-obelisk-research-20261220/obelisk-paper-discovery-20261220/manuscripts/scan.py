from __future__ import annotations
import concurrent.futures, csv, hashlib, logging, os, re, subprocess, warnings, zipfile
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

BASE=Path('/Users/will')
OUT=Path(__file__).parent
PREV=BASE/'Developer/obelisk-v6-wt/obelisk-results-20261220'
with (PREV/'register.csv').open(encoding='utf-8-sig') as stream:
    registered={str(x[k]) for x in csv.DictReader(stream) for k in ('source','companion') if x[k]}
with (PREV/'typeset.tsv').open() as stream:
    hashes={x[2] for line in stream if len(x:=line.rstrip('\n').split('\t'))==4}
with (PREV/'typeset.tsv').open() as stream:
    typed={x[3] for line in stream if len(x:=line.rstrip('\n').split('\t'))==4}

# Narrow application-data traversal to research-bearing paths and indexed leads.
roots=[BASE,Path('/private/tmp')]
for parent in ('Developer','Documents','Desktop','Downloads','ArkenOS','Claude','oblsk','oblskv3prjct','quantum-obelisk','researchpass','Zotero','open-probs','turn-master','YES','Public','corpus-backups','.agents','.claude-server-commander','.codex','.claude','.hermes','.local','.config','.new-western','Library'):
    root=BASE/parent
    if root.exists(): roots.append(root)
for parent in ('Mobile Documents','CloudStorage','Autosave Information','Application Support/Obsidian','Application Support/Zotero'):
    root=BASE/'Library'/parent
    if root.exists(): roots.append(root)
for parent in ('/Users/Shared','/opt'):
    root=Path(parent)
    if root.exists(): roots.append(root)

EXT=set('.tex .latex .ltx .bib .md .markdown .qmd .rmd .mdx .rst .adoc .wikitext .txt .text .html .htm .xhtml .org .typ .typst .lyx .mmd .paper .pdf .ps .djvu .doc .docx .odt .rtf .rtfd .pages .epub .ipynb .xml'.split())
BINARY=set('.pdf .ps .djvu .doc .docx .odt .rtf .rtfd .pages .epub'.split())
PRUNE={'node_modules','.git','.hg','.svn','.lake','_build','.next','.venv','venv','__pycache__','.mypy_cache','.pytest_cache','.ruff_cache','.cache','.npm','.nvm','pgdata','corpus-pg','site-packages','vendor','Pods','.pnpm','playwright-report','Cache','Caches','.Trash','archived_sessions','sessions','session_logs','session-logs','obelisk-session-logs','shell_snapshots','turn-diff-snapshots','plugins','vendor_imports','logs','memories','obelisk-paper-discovery-20261220','obelisk-results-20261220','mathlib4','proofwidgets','lean4','fonts','.turbo'}
CONTEXT=re.compile(r'obelisk|oblsk|palomar|helix|clifford|24.?cell|holonomy|borromean|harper|pauli|gaug|reconstruction|measurement|contextual|conditional.?participation|walsh|sibson|pebbl|wyner|bell.?rigid|axiom|fermionic|tomograph|spectator|saturation|seam|quotient|canonicle|reverse.?inv|coupling|entrop|quartic|memory|operator|witness|exchange',re.I)
OBELISK=re.compile(r'\bobelisk\b|\boblsk\b|port axiom|signed encounter|reciprocal comparison|conditional participation|exchange-and-reconstruction|finite visibility|bare exchange',re.I)
NAME=re.compile(r'(?:^|[/_\-. ])(?:[^/]*?[-_])?(?:paper|manuscript|monograph|preprint|writeup|write-up|article|submission|arxiv|draft|technical[-_ ]note)(?:s|es)?(?:$|[/_\-. ])',re.I)
ABSTRACT=re.compile(r'(?:\\begin\{abstract\}|^\s*#{1,6}\s+Abstract\b|^\s*\*\*Abstract[:. ]|^\s*abstract\s*[.:]?(?:\s|$)|<[^>]*class=[^>]*abstract|^\s*=+\s*Abstract\b)',re.I|re.M)
FORM=re.compile(r'(?:^\s*#{1,6}\s+|^\s*=+\s*|\\(?:sub)?section\*?\{)(Abstract|Introduction|Background|Preliminaries|Related Work|Main [^\n]{2,35}|Results|Discussion|Conclusion|References|Bibliography|Methods|Proof of)\b',re.I|re.M)
TITLE=re.compile(r'\\title(?:\[[^\]]*\])?\s*\{',re.S)
ABLAT=re.compile(r'\\begin\{abstract\}\s*(.*?)\s*\\end\{abstract\}',re.S)
COMMENT=re.compile(r'^\s*%')
HOME_PRUNE={'Library','Applications','Movies','Music','Pictures','Public','bin','agent-tools','corpus-backups'}
LOCAL_PRUNE={'browser','cache','computer-use','computer_history','node_repl','pet','storage','recordings','hooks','sandbox','assets','generated','models','.worktrees-meta'}
RISK=re.compile(r'cryptanalys|\b(?:ecdlp|ffdhe|discrete.logarithm|mill(er|s)[ -]rabin|sha[ -]?256 attack|rsa factor|ml-kem|key recovery|cryptographic attack)\b',re.I)


def title_of(path,text):
    match=TITLE.search(text)
    if match:
        depth=1; end=match.end()
        while end<len(text) and depth:
            depth+=(text[end]=='{')-(text[end]=='}'); end+=1
        return text[match.end():end-1],text.count('\n',0,match.start())+1
    for rx in [r'^\s*title:\s*["\']?([^\n]{3,250})',r'<h1\b[^>]*>(.*?)</h1>',r'^\s*#\s+([^\n]+)',r'^\s*=\s+([^\n]+)',r'<title[^>]*>(.*?)</title>',r'^([^\n]{4,180})\n(?:=+|-+)\s*$']:
        match=re.search(rx,text,re.I|re.M)
        if match:return re.sub('<[^>]+>','',match.group(1)).strip(' "\''),text.count('\n',0,match.start())+1
    return next(((x.strip(),i) for i,x in enumerate(text.splitlines()[:16],1) if len(x.strip())>=5 and re.match(r'[A-Z0-9]',x.strip())),(path.stem,1))


def digest(file):
    sha=hashlib.sha256()
    with file.open('rb') as stream:
        for block in iter(lambda: stream.read(512*1024), b''):
            sha.update(block)
    return sha.hexdigest()


def squeeze(text,n):return re.sub(r'\s+',' ',text).strip()[:n]


def text_analyze(p,sized,pre):
    text=pre.decode('utf-8','replace').lstrip('\ufeff')
    if '\x00' in text[:1000]:return None
    ext=p.suffix.lower(); name=bool(NAME.search(str(p))); related=bool(CONTEXT.search(str(p))); direct=OBELISK.search(text[:200000]); marker=ABSTRACT.search(text[:160000]); sections=FORM.findall(text[:240000]); own=bool(TITLE.search(text[:160000]));
    selected=False
    if ext in {'.tex','.latex','.ltx','.typ','.typst','.lyx','.qmd','.rmd'}:
        selected=own or marker or name or related
    elif ext not in {'.bib','.xml','.ipynb'}:
        selected=(marker and (related or direct or name)) or (name and (related or direct or len(set(sections))>=2)) or ((related or direct) and len(set(sections))>=2) or bool(own and (related or direct))
    if not selected:return None
    title,line=title_of(p,text)
    abs_match=ABLAT.search(text[:240000]); abstract=abs_match.group(1) if abs_match else ''
    if not abstract and marker:
        abstract=re.split(r'\n\s*\n[ \t]*[#=*\\]|\n\s*#{1,6}\s+',text[marker.end():marker.end()+2000],1)[0].strip()
    if not abstract:
        prelim=text.splitlines()[line:line+34]; abstract=' '.join(x.strip() for x in prelim if not x.startswith(('#','\\','```','|')) and len(x.strip())>30)[:585]
    if RISK.search(title+' '+abstract):return None
    cls='title-marker' if own or marker else ('paper-path' if name else 'article-sections')
    return [cls,title,line,squeeze(abstract,870),' / '.join(dict.fromkeys(sections)),int(bool(direct)),int(related)]


def word_text(p):
    with zipfile.ZipFile(p) as archive:
        name='word/document.xml' if p.suffix.lower()=='.docx' else 'content.xml'
        data=archive.read(name)
    doc=ElementTree.fromstring(data)
    return '\n'.join(''.join(node.itertext()) for node in doc.iter() if node.tag.rsplit('}',1)[-1]=='p')


def pdf_text(p):
    from pypdf import PdfReader
    reader=PdfReader(p,strict=False)
    info=reader.metadata or {}
    first=reader.pages[0].extract_text() if reader.pages else ''
    return (getattr(info,'title','') or '').strip(), first


def binary_analyze(p,sized):
    path=str(p); ext=p.suffix.lower(); direct=False; related=bool(CONTEXT.search(path)); name=bool(NAME.search(path)); text=''; metatitle=''
    if ext=='.pdf' and sized<60_000_000:
        try:metatitle,text=pdf_text(p)
        except Exception as e:
            if not related and not name:return None
            return ['binary-unreadable',p.stem,1,type(e).__name__,'',0,int(related)]
    elif ext in {'.docx','.odt'} and sized<25_000_000:
        try:text=word_text(p)
        except Exception:return None
    elif ext in {'.doc','.rtf','.rtfd'} and sized<25_000_000:
        try:text=subprocess.run(['/usr/bin/textutil','-convert','txt','-stdout',path],capture_output=True,encoding='utf8',errors='replace',timeout=3).stdout
        except Exception:return None
    elif ext=='.pages' and sized<25_000_000:
        try:
            with zipfile.ZipFile(p) as archive:
                for f in ('preview.pdf','QuickLook/Preview.pdf'):
                    if f in archive.namelist():
                        from io import BytesIO
                        from pypdf import PdfReader
                        pages=PdfReader(BytesIO(archive.read(f)),strict=False).pages
                        text=pages[0].extract_text() if pages else ''
                        break
        except Exception:pass
    marker=ABSTRACT.search(text); direct=bool(OBELISK.search(text+' '+metatitle)); mathematical=bool(CONTEXT.search(text+' '+metatitle));
    if not (related or direct or (name and mathematical) or path in registered or path in typed):return None
    title,line=title_of(p,text)
    if metatitle and len(metatitle)>6 and not metatitle.startswith(('Microsoft Word','untitled')):title=metatitle
    if RISK.search(title+' '+text[:1000]):return None
    if ext=='.pdf':line=1
    abstract=text[marker.end():] if marker else text
    return ['binary-first-page' if text else 'binary-path-only',squeeze(title,260),line,squeeze(abstract,870),'',int(direct),int(related)]


def inspect(info):
    p,sized=info; ext=p.suffix.lower()
    try:
        if ext in BINARY:
            checked=binary_analyze(p,sized)
        else:
            with p.open('rb') as f: pre=f.read(256000)
            checked=text_analyze(p,sized,pre)
        if checked:
            hashed=digest(p)
            return [str(p),ext,sized,hashed,int(str(p) in registered),int(str(p) in typed),int(hashed in hashes),*checked]
    except (FileNotFoundError,PermissionError,OSError) as e:
        return ('error',type(e).__name__)
    return None


def enumerate_files():
    for root in roots:
        dirs=set(str(r) for r in roots if r!=root)
        for here,sub,files in os.walk(root,onerror=lambda e: errors.append((str(e.filename),e.strerror))):
            scanned['directories']+=1
            sub[:]=[x for x in sub if x not in PRUNE and str(Path(here)/x) not in dirs and not (Path(here)==BASE and (x in HOME_PRUNE or x.startswith('.'))) and not (Path(here)==BASE/'Library') and not (x in LOCAL_PRUNE and not (Path(here)==BASE/'.codex' and x in ('tmp','.tmp'))) and not (Path(here)==Path('/opt') and x in ('homebrew','local')) and not (x.endswith(('.app','.photoslibrary')) or x.startswith(('com.apple.', 'TemporaryItems')))]
            if Path(here)==BASE:sub.clear()
            for filename in files:
                path=Path(here)/filename
                ext=path.suffix.lower()
                if ext not in EXT:
                    if ext or not NAME.search(filename):continue
                if filename.startswith('._') or path.is_symlink():continue
                try:sized=path.stat().st_size
                except OSError as e:errors.append((str(path),e.strerror));continue
                if sized<70:continue
                scanned[ext or '(extensionless)']+=1
                yield path,sized


logging.getLogger('pypdf').setLevel(logging.CRITICAL)
warnings.filterwarnings('ignore')
scanned=Counter(); errors=[]; selected=Counter()
items=list(enumerate_files())
print(f'Enumerated {len(items):,} files',flush=True)
items.sort(key=lambda item: item[0].suffix.lower() in BINARY)
with (OUT/'inventory.csv').open('w',encoding='utf-8',newline='') as f:
    writer=csv.writer(f)
    writer.writerow(('source','extension','bytes','sha256','register_path','typeset_path','typeset_hash','signal','title','line','excerpt','sections','direct_match','research_path'))
    with concurrent.futures.ThreadPoolExecutor(max_workers=10) as ex:
        for found in ex.map(inspect,items):
            if found and found[0]=='error':selected[found[1]]+=1
            elif found:
                writer.writerow(found);selected[found[7]]+=1
    f.flush()
with (OUT/'scan-trace.md').open('w') as f:
    f.write('# Direct file discovery trace\n\n## Roots\n\n')
    f.writelines(f'- `{p}`\n' for p in roots)
    f.write('\n## Candidate files by extension\n\n')
    f.writelines(f'- `{k}` {val:,}\n' for k,val in scanned.most_common())
    f.write('\n## Signals and errors on candidate reads\n\n')
    f.writelines(f'- {k} {val:,}\n' for k,val in selected.most_common())
    f.write(f'\n## Traversal errors\n\n{len(errors):,} recorded.\n\n')
    f.writelines(f'- `{p}` {msg}\n' for p,msg in errors[:80])
print(len(items),scanned,selected,len(errors))
