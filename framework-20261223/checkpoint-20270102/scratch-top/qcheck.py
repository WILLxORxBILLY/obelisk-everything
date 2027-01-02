import re,sys,os,glob,json
S='/tmp/claude-0/s/264500764425/scratchpad'
doc=open('framework-20261223/FRAMEWORK.md').read()
quotes=[q for q in re.findall(r'"([^"]{25,}?)"',doc)]
files=[]
roots=['1-obl-language/20261222-repo-obelisk-obl-foundations','2-core-and-proofs/20261222-repo-obelisk-v6','3-studies','4-outside-problems/20261222-repo-obelisk-research-20261220/conversation','deep-pass-20261222','CLAUDE.md']
for r in roots:
    if os.path.isfile(r): files.append(r); continue
    for p in glob.glob(r+'/**/*',recursive=True):
        if p.endswith(('.md','.lean','.jsonl','.tex','.log','.yaml','.txt','.swift')) and os.path.isfile(p) and os.path.getsize(p)<8e6: files.append(p)
files+=glob.glob(S+'/z/**/*.md',recursive=True)+[S+'/wf.txt']
def norm(s): return re.sub(r'\s+',' ',s.replace('\\"','"').replace('**','').replace('`','')).strip()
corpus=' '.join(norm(open(f,errors='ignore').read()) for f in files)
miss=[q for q in quotes if norm(q) not in corpus]
print(len(quotes),'quotes;',len(miss),'not found')
for m in miss: print('MISS:',m[:160])
