import re,sys,os,glob,json
# Checks every quoted string of 20+ characters in FRAMEWORK.md against the collection's text files.
# Optional argument: a folder holding the unzipped overnight recovery files (z/...), whose quotes
# otherwise show as misses. Drive quotes have no local copy and always show as misses.
S=sys.argv[1] if len(sys.argv)>1 else '/nonexistent'
doc=open('framework-20261223/FRAMEWORK.md').read()
parts=doc.split('"'); quotes=[q for q in parts[1::2] if len(q)>=20]
files=[]
roots=['1-obl-language/20261222-repo-obelisk-obl-foundations','2-core-and-proofs/20261222-repo-obelisk-v6','3-studies','4-outside-problems/20261222-repo-obelisk-research-20261220/conversation','deep-pass-20261222','CLAUDE.md']
for r in roots:
    if os.path.isfile(r): files.append(r); continue
    for p in glob.glob(r+'/**/*',recursive=True):
        if p.endswith(('.md','.lean','.jsonl','.tex','.log','.yaml','.txt','.swift')) and os.path.isfile(p) and os.path.getsize(p)<8e6: files.append(p)
files+=['4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv']  # cited by name in FRAMEWORK.md (F22, O22.1)
files+=glob.glob(S+'/z/**/*.md',recursive=True)+[f for f in [S+'/wf.txt'] if os.path.isfile(f)]
def norm(s): return re.sub(r'\s+',' ',s.replace('**','').replace('`','').replace('’',"'").replace('‘',"'").replace('\\',' ').replace('_','')).strip()
corpus=' '.join(norm(open(f,errors='ignore').read()) for f in files)
miss=[q for q in quotes if norm(q) not in corpus]
print(len(quotes),'quotes;',len(miss),'not found')
for m in miss: print('MISS:',m[:160])
