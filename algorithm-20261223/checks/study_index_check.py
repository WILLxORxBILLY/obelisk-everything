"""Check every quote in STUDY-INDEX.md (data: study_index.json) against the file and line it names (Dec 25, mine).
Read-only. Spaces are collapsed and bold marks removed. A quote passes if it occurs in the named file; "on line" means it
starts on the stated line or within three lines after. Files kept in git but not checked out are read from git.
PDF and Word sources cannot be read here and are listed. Usage: python3 -I study_index_check.py"""
import os, re, json, subprocess, collections, unicodedata
HERE=os.path.dirname(os.path.abspath(__file__)); REPO=os.path.dirname(os.path.dirname(HERE)); os.chdir(REPO)
def norm(t): return re.sub(r'\s+',' ',unicodedata.normalize('NFC',t).replace('**','').replace('`','')).strip()
def read(path):
    if os.path.isfile(path): return open(path,encoding='utf-8',errors='ignore').read()
    r=subprocess.run(['git','cat-file','blob','HEAD:'+path],capture_output=True)
    return r.stdout.decode('utf-8','ignore') if r.returncode==0 else None
rows=json.load(open(os.path.join(HERE,'study_index.json')))
st=collections.Counter(); bad=[]
import shutil, tempfile, zipfile, atexit
def read_doc(path):
    # PDF via pdftotext, Word via its word/document.xml; files from git are copied to a temporary folder first
    src=path if os.path.isfile(path) else None
    if src is None:
        b=subprocess.run(['git','cat-file','blob','HEAD:'+path],capture_output=True)
        if b.returncode: return None
        tmp=tempfile.mkdtemp(prefix='si-'); atexit.register(shutil.rmtree,tmp,True)
        src=os.path.join(tmp,os.path.basename(path)); open(src,'wb').write(b.stdout)
    if path.lower().endswith('.pdf'):
        if not shutil.which('pdftotext'): return None
        return subprocess.run(['pdftotext',src,'-'],capture_output=True).stdout.decode('utf-8','ignore')
    with zipfile.ZipFile(src) as z: return re.sub(r'<[^>]+>',' ',z.read('word/document.xml').decode('utf-8','ignore'))
for r in rows:
    m=re.match(r'(.+?\.(?:pdf|docx))\b(.*)$',r['where'],re.I)
    if m:
        t=read_doc(m.group(1))
        q=re.split(r'\.\.\.|…',norm(r['quote']).rstrip('.…')[:200])[0].strip()
        if t is None: st['PDF or Word, no reader here']+=1; bad.append(('pdf',r['where'])); continue
        if q in norm(t): st['found in the named PDF or Word file']+=1
        else: st['quote not in the named PDF or Word file']+=1; bad.append(('pdf-notfound',r['where'][:90],q[:70]))
        continue
    path,_,line=r['where'].rpartition(':')
    if not path: path,line=r['where'],''
    t=read(path)
    if t is None: st['file missing']+=1; bad.append(('missing',r['where'])); continue
    q=norm(r['quote']).rstrip('.…')[:200]
    q=re.split(r'\.\.\.|…',q)[0].strip()
    if q not in norm(t): st['quote not in the named file']+=1; bad.append(('notfound',r['where'],q[:80])); continue
    st['found in the named file']+=1
    if line.isdigit():
        L=t.split('\n'); n=int(line)
        window=norm(' '.join(L[max(0,n-1):n+3]))
        if q[:40] in window or norm(L[n-1] if n-1<len(L) else '') in q: st['  and starts on the stated line (or within 3 after)']+=1
        else: st['  but not on the stated line']+=1; bad.append(('line',r['where'],q[:60]))
print(dict(st))
for b in bad: print('  ',*b)
