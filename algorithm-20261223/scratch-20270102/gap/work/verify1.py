import json, subprocess, re, sys
sys.path.insert(0,'/tmp/claude-0/s/756915953289/scratchpad/gap/work')
from recs1 import R
folders=[l.rstrip('\n') for l in open('/tmp/claude-0/s/756915953289/scratchpad/gap/slice1.txt') if l.strip()]
got=[x['folder'] for x in R]
print('records',len(R),'folders',len(folders),'missing',[f for f in folders if f not in got],'extra',[g for g in got if g not in folders])
out=open('/tmp/claude-0/s/756915953289/scratchpad/gap/index1.jsonl','w')
bad=0
for x in R:
    q=x['quote']; f=x['file']; mode=x['mode']; f40=q[:40]
    where=None
    if mode=='pdf':
        t=subprocess.run(['pdftotext',f,'-'],capture_output=True,text=True).stdout
        ok=q in ' '.join(t.split())
        where=f+' (PDF page 1, no line numbers; checked with pdftotext)'
    elif mode=='docx':
        t=subprocess.run(['unzip','-p',f,'word/document.xml'],capture_output=True,text=True).stdout
        t=re.sub(r'<[^>]+>','',t)
        ok=q in t
        where=f+' (docx section 3 Background; no line numbers; checked via unzip of word/document.xml)'
    else:
        g=subprocess.run(['grep','-nF','--',f40,f],capture_output=True,text=True).stdout.strip().split('\n')
        g=[s for s in g if s]
        lines=open(f,encoding='utf-8').read().split('\n')
        if mode=='multiline':
            norm=' '.join(open(f,encoding='utf-8').read().split())
            ok=bool(g) and q in norm
            if ok:
                n=int(g[0].split(':')[0]); k=len(q.split()); # find end line
                acc='';end=n
                for j in range(n-1,len(lines)):
                    acc+=' '+lines[j]
                    if q in ' '.join(acc.split()): end=j+1;break
                where=f'{f}:{n}-{end}'
        else:
            ok=False
            for s in g:
                n=int(s.split(':')[0])
                if q in lines[n-1]:
                    ok=True; where=f'{f}:{n}'; break
    wc=len(q.split())
    if not ok:
        bad+=1; print('FAIL',x['folder'],repr(f40))
    if wc<15 or wc>60: print('LEN',wc,x['folder'])
    rec=dict(folder=x['folder'],date=x['date'],kind=x['kind'],claim=x['claim'],quote=q,where=where if ok else 'UNVERIFIED',part=x['part'],flags=x['flags'])
    out.write(json.dumps(rec,ensure_ascii=False)+'\n')
out.close(); print('bad',bad)
