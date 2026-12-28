"""Write NOT-READ.md: for every reading pack, whether its reader read all of it and what it skipped or skimmed.
Takes this from the workflow journals, or from the last section of the report for packs read outside a workflow.
usage: python3 -I not_read.py WORKFLOWS_DIR PACKS_DIR DEEP_PASS_DIR"""
import json,glob,os,re,sys
W,P,D=sys.argv[1:4]; got={}
for j in glob.glob(W+'/*/journal.jsonl'):
    for l in open(j):
        try: e=json.loads(l)
        except Exception: continue
        st=[e]
        while st:
            x=st.pop()
            if isinstance(x,dict):
                if isinstance(x.get('most_important'),str) and isinstance(x.get('pack'),str): got[x['pack']]=x; break
                st.extend(x.values())
            elif isinstance(x,list): st.extend(x)
rows=[]; n=full=0
for p in sorted(glob.glob(P+'/*.txt')):
    k=os.path.basename(p)[:-4]; r=got.get(k); rep=f'{D}/reports/{k}.md'
    if r: ok='yes' if r['read_all'] else 'no'; gap=r['not_read'].strip()
    elif os.path.exists(rep):
        t=open(rep,encoding='utf8').read(); s=re.split(r'(?m)^##+ ',t)[-1]; ok='see report'; gap=re.sub(r'\s+',' ',s.split('\n',1)[-1]).strip()
    else: ok='not read yet'; gap=''
    n+=1; full+=ok=='yes'
    rows.append(f"| `{k}` | {ok} | {re.sub(r'[|]',' ',gap)[:400]} |")
o=open(D+'/NOT-READ.md','w')
o.write('# What the readers did not read\n\nAgent-written, 2026-12-22. One row per reading pack. "Read all" is the reader\'s own answer. The last column is what the reader said it skipped or only skimmed. `PACK-CONTENTS.csv` says which files are in each pack.\n\nOther things that were not read are listed at the end of `WRITE-UP.md`.\n\n| Pack | Read all | What was skipped or skimmed |\n|---|---|---|\n'+'\n'.join(rows)+'\n')
print(n,'packs,',full,'read in full by the reader\'s own account')
