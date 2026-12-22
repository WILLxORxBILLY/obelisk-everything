"""Source, not kernel, audit. Deduplicate by byte content and preserve all locations."""
from pathlib import Path
from collections import Counter, defaultdict
import csv, hashlib, json, os, re, subprocess, zipfile
here=Path(__file__).resolve().parent.parent
base=here.parent
repo=base.parent/'obelisk-v6'
data=here/'data'
def git(at,*args):
    return subprocess.check_output(['git','-C',str(at),*args],text=True).strip()
worktrees=[Path(line[9:]).resolve() for line in git(repo,'worktree','list','--porcelain').splitlines() if line.startswith('worktree ')]
def save(name,items,cols):
    with (data/name).open('w',newline='') as fh:
        w=csv.writer(fh);w.writerow(cols); w.writerows(items)
def sha(b):return hashlib.sha256(b).hexdigest()
exclude={'.git','.lake','node_modules','.venv','__pycache__','venv','.elan','.cache','vendor'}
blobs={}
locations=[]
rootstat=[]
def add(kind,root,rel,b):
    digest=sha(b)
    locations.append((digest,kind,root,rel,len(b)))
    if digest not in blobs:blobs[digest]=(kind,root,rel,b)
for root in worktrees+[base]:
    if not root.exists():raise FileNotFoundError(root)
    n0=len(locations)
    for d,ds,fs in os.walk(root):
        d=Path(d)
        ds[:]=sorted(k for k in ds if k not in exclude and not (d/k).is_symlink()
          and (d/k)!=here and (root!=base or (d/k) not in worktrees))
        for f in sorted(fs):
            if f.endswith('.lean'):
                rel=str((d/f).relative_to(root))
                if root==base:k='workspace'
                else:
                    zone='archive' if rel.startswith('archive/') else 'guards' if 'Guardrails' in rel else 'live'
                    k=('main' if root==repo else 'worktree')+'-'+zone
                add(k,str(root),rel,(d/f).read_bytes())
    rootstat.append([str(root),len(locations)-n0,git(root,'rev-parse','HEAD') if root!=base else '',git(root,'status','--porcelain','--','*.lean') if root!=base else ''])
for p in sorted((here/'control').glob('*.lean')):
    add('audit-proof',str(here),str(p.relative_to(here)),p.read_bytes())
for p in sorted(base.glob('*.zip')):
    if 'lean-walk' in p.name.lower(): continue
    with zipfile.ZipFile(p) as z:
        for f in z.infolist():
            if f.filename.endswith('.lean') and not (set(Path(f.filename).parts)&exclude):
                add('zip',str(p),f.filename,z.read(f))
save('paths.csv',locations,['sha256','class','root','relative_path','bytes'])
save('checkouts.csv',rootstat,['root','lean_files','commit','local_lean_differences'])
# Preserve indices and line positions. Nested block comments, line comments and strings.
token=re.compile(r'/-|--|"')
block=re.compile(r'/-|-/')
def erase(s):
    out=list(s)
    def blank(i,j):out[i:j]=['\n' if c=='\n' else ' ' for c in s[i:j]]
    i=0
    while (t:=token.search(s,i)):
        start=t.start()
        if t[0]=='--':
            end=s.find('\n',start)
            i=end if end>=0 else len(s)
        elif t[0]=='/-':
            dep=1;i=t.end()
            while dep:
                e=block.search(s,i)
                if not e: i=len(s); break
                dep+=1 if e[0]=='/-' else -1;i=e.end()
        else:
            i=t.end()
            while i<len(s):
                if s[i]=='"': i+=1;break
                i+=2 if s[i]=='\\' else 1
        blank(start,i)
    return ''.join(out)
pattern=re.compile(r"(?<![\w'])(?:sorryAx|sorry|admit|axiom|native_decide|unsafe|implemented_by|extern|skipKernelTC|run_tac|partial|opaque|#eval|#reduce|#guard_msgs|#check_failure|#assert_not_exists|#print|noncomputable|#exit|False|not|Not|false|nomatch|by_contra!?|contradiction)(?![\w'])|¬|≠|∉|∤|≮|≯|≰|≱|∄|⊈|⊉|!=|(?<![\w'!?])!(?!=)|\b(?:\w*_[nN]ot(?:_\w+)?|[nN]ot_\w+|no_\w+|\w*counterexample\w*|\w*impossible\w*|\w*obstruction\w*|\w*nonexist\w*|\w*_ne(?:_\w+)?|ne_\w*)\b")
risk={'sorry','sorryAx','admit','axiom','native_decide','unsafe','implemented_by','extern','skipKernelTC'}
aux={'#eval','#reduce','#guard_msgs','#check_failure','#assert_not_exists','#print','noncomputable','partial','opaque','run_tac','#exit'}
declaration=re.compile(r"^\s*(?:@\[.*?\]\s*)?(?:(?:private|noncomputable|protected|partial|unsafe|local|scoped)\s+)*(theorem|lemma|def|axiom|abbrev|structure|inductive|opaque|example|instance|class)\s+([^\s\[\(\{:=]+)")
count=Counter();byclass=Counter();seen=Counter()
with (data/'source.ndjson').open('w') as fout:
    for digest,(kind,root,rel,b) in blobs.items():
        s=b.decode('utf-8-sig')
        stripped=erase(s)
        prev='';last=0
        for n,(line,code) in enumerate(zip(s.split('\n'),stripped.split('\n')),1):
            if m:=declaration.match(code):prev=' '.join(m.groups());last=n
            if code.startswith(('end ','namespace ')):prev='';last=0
            matches=defaultdict(list)
            for m in pattern.finditer(line):
                term=m[0]; active=code[m.start():m.end()]==term
                if term in risk:group='trust token' if active else 'trust in text'
                elif term in aux:
                    if not active:continue
                    group='language feature'
                elif not active:
                    if term not in ('not','Not','¬','≠','False'):continue
                    group='negation in text'
                elif term in ('¬','≠','∉','∤','≮','≯','≰','≱','∄','⊈','⊉','Not','not','!=','!','False','false'):group='negation in code'
                else:group='negative name or tactic'
                matches[group].append([term,m.start()+1])
                count[group,term]+=1
            for group,tokens in matches.items():
                seen[group]+=1;byclass[group,kind]+=1
                record=[kind,rel,n,group,tokens,line.strip(),prev,last,digest]
                fout.write(json.dumps(record,ensure_ascii=False,separators=(',',':'))+'\n')
save('vocabulary.csv',[(k,s,n) for (k,s),n in sorted(count.items())],['class','token','hits'])
summary=dict(checkouts=len(worktrees),locations=len(locations),copies=dict(Counter(x[1] for x in locations)),unique=len(blobs),disjoint=dict(Counter(x[0] for x in blobs.values())),hits=dict(seen),marked={k:n for (g,k),n in count.items() if g=='trust token'},unbuilt_archives=sorted(set(x[1] for x in locations if x[1]=='zip')))
(data/'inventory.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps(summary,indent=2))
