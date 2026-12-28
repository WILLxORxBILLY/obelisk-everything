"""Read-only audit of the collection's Lean files (Dec 25, mine). Comments are stripped, then each file is scanned for
`sorry`, `admit`, `native_decide` and declared `axiom`s. Nothing is compiled or run. Usage: python3 -I lean_audit.py"""
import os, re, sys, hashlib, collections
HERE=os.path.dirname(os.path.abspath(__file__)); REPO=os.path.dirname(os.path.dirname(HERE)); os.chdir(REPO)
def strip(t):
    t=re.sub(r'/-.*?-/','',t,flags=re.S)
    return re.sub(r'--[^\n]*','',t)
seen={}; stats=collections.Counter(); files_with=collections.defaultdict(list)
for root in ('1-obl-language','2-core-and-proofs','3-studies'):
    for r,_,fs in os.walk(root):
        if 'NOT-AUTHORITATIVE' in r or '.lake' in r: continue
        for f in fs:
            if not f.endswith('.lean'): continue
            p=os.path.join(r,f); raw=open(p,errors='ignore').read(); h=hashlib.sha256(raw.encode()).hexdigest()
            if h in seen: continue
            seen[h]=p; t=strip(raw); stats['unique Lean files']+=1
            stats['theorems and lemmas']+=len(re.findall(r'^\s*(?:private\s+|protected\s+)?(?:theorem|lemma)\s',t,re.M))
            for tok,pat in (('sorry',r'\bsorry\b'),('admit',r'\badmit\b'),('native_decide',r'\bnative_decide\b'),('axiom',r'^\s*axiom\s')):
                n=len(re.findall(pat,t,re.M))
                if n: stats['files with '+tok]+=1; files_with[tok].append((p,n))
# files kept in git but not checked out (skip-worktree, large certificates): read them from git objects
import subprocess
skipped=[l[2:] for l in subprocess.run(['git','ls-files','-v'],capture_output=True,text=True).stdout.split('\n') if l.startswith('S ')]
for p in skipped:
    if not p.endswith('.lean') or 'NOT-AUTHORITATIVE' in p: continue
    if not p.startswith(('1-obl-language','2-core-and-proofs','3-studies')): continue
    raw=subprocess.run(['git','cat-file','blob','HEAD:'+p],capture_output=True).stdout.decode('utf-8','ignore')
    h=hashlib.sha256(raw.encode()).hexdigest()
    if h in seen: continue
    seen[h]=p+' (from git; not checked out)'; t=strip(raw); stats['unique Lean files']+=1; stats['of them read from git (skip-worktree)']+=1
    stats['theorems and lemmas']+=len(re.findall(r'^\s*(?:private\s+|protected\s+)?(?:theorem|lemma)\s',t,re.M))
    for tok,pat in (('sorry',r'\bsorry\b'),('admit',r'\badmit\b'),('native_decide',r'\bnative_decide\b'),('axiom',r'^\s*axiom\s')):
        n=len(re.findall(pat,t,re.M))
        if n: stats['files with '+tok]+=1; files_with[tok].append((seen[h],n))
print(dict(stats))
for tok in ('sorry','admit','axiom','native_decide'):
    print(f"{tok}: {len(files_with[tok])} files"); 
    for p,n in sorted(files_with[tok],key=lambda x:-x[1])[:12]: print(f"   {n:4d}  {p}")
key={'recovery_iff_constant_on_fibres':None,'deriveFormula_sound_complete':None,'zero_record_reversible_iff':None,
     'state_exists_iff_active_two_ends':None,'need_edge':None,'forced_reuse':None,'twoEnough':None,'relativeIff':None,
     'factorIff':None,'a_no_lift':None,'commring_witness_shared_port_discriminant':None}
print("files of the cited theorems:")
for h,p in seen.items():
    t=strip(open(p,errors='ignore').read())
    for k in key:
        if re.search(r'(theorem|lemma)\s+'+k+r'\b',t):
            flags=[tok for tok,pat in (('sorry',r'\bsorry\b'),('admit',r'\badmit\b'),('axiom',r'^\s*axiom\s'),('native_decide',r'\bnative_decide\b')) if re.search(pat,t,re.M)]
            print(f"   {k:42s} {p}   {'clean' if not flags else 'contains '+', '.join(flags)}")
