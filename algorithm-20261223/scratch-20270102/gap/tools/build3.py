import json, subprocess, sys, os
ROOT='/home/user/obelisk-everything'
S='/tmp/claude-0/s/756915953289/scratchpad/gap'
recs=json.load(open(sys.argv[1]))
out=open(S+'/index3.jsonl','a')
bad=[]
for r in recs:
    f=r['file']; vf=r.get('verify_file') or os.path.join(ROOT,f)
    key=r['quote'][:40]
    p=subprocess.run(['grep','-nF','--',key,vf],capture_output=True,text=True)
    if p.returncode!=0:
        bad.append((r['folder'],key)); continue
    ln=p.stdout.split(':',1)[0]
    where=r.get('where_override') or f"{f}:{ln}"
    rec={k:r[k] for k in ['folder','date','kind','claim','quote']}
    rec['where']=where; rec['part']=r['part']; rec['flags']=r['flags']
    out.write(json.dumps(rec,ensure_ascii=False)+'\n')
    print('OK',r['folder'],where)
for b in bad: print('BAD',b)
