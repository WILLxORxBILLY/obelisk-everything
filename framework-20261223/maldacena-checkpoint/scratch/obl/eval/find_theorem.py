#!/usr/bin/env python3
"""Agent-written, 2026-12-25. Look here before you prove anything. There are about 50,000 theorem names in this collection.

    python3 -I obl-20261223/find_theorem.py WORD [WORD ...]     names, statements or comments that have all the words
    python3 -I obl-20261223/find_theorem.py --name WORD ...     names only
Copies of one theorem are shown one time. A word can be a regular expression.
"""
import os,re,subprocess,sys
R=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); a=sys.argv[1:]; only='--name' in a; a=[x for x in a if x!='--name']
if not a: sys.exit(__doc__)
o=subprocess.run(['grep','-rnE','-B2','-A3','--include=*.lean','--exclude-dir=.git',r'^\s*(@\[[^]]*\]\s*)?(private |protected |noncomputable )*(theorem|lemma) ',R],capture_output=True,text=True,errors='ignore').stdout
seen={}
for b in o.split('\n--\n'):
    for m in re.finditer(r'^(.*?\.lean):(\d+):\s*(?:@\[[^\]]*\]\s*)?(?:private |protected |noncomputable )*(?:theorem|lemma) +(\S+)(.*)$',b,re.M):
        text=m[3] if only else re.sub(r'^.*?\.lean[:-]\d+[:-]','',b,flags=re.M)
        if all(re.search(w,text,re.I) for w in a):
            p=os.path.relpath(m[1],R); k=('NOT-AUTH' in p,'earlier' in p or p.startswith('6-older'),len(p))
            t=' '.join(m[4].split())[:140]
            if (m[3],t) not in seen or k<seen[m[3],t][0]: seen[m[3],t]=(k,p,m[2],t)
for (n,_),(k,p,l,t) in sorted(seen.items(),key=lambda x:x[1][0])[:80]: print(f'{n}  {t}\n    {p}:{l}')
print(len(seen),'names'+(', first 80 shown' if len(seen)>80 else ''))
