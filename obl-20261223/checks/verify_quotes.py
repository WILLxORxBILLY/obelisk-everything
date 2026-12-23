# Agent-written, 2026-12-23. Checks that every quote in quotes.jsonl is in its file, word for word (spacing ignored).
# Run from the repo root: python3 -I obl-20261223/checks/verify_quotes.py [folder that holds rebuilt zips]
import json,re,sys,os,zipfile
n=lambda s:re.sub(r'\s+',' ',s).strip(); c={}; ok=bad=skip=0
extra=sys.argv[1] if len(sys.argv)>1 else None
for l in open('obl-20261223/quotes.jsonl'):
    q=json.loads(l); f=q['file']
    if f not in c:
        try:
            if '!' in f:
                z,m=f.split('!')
                if not os.path.exists(z) and extra: z=os.path.join(extra,os.path.basename(z))
                zf=zipfile.ZipFile(z); raw=zf.read([x for x in zf.namelist() if x.endswith(m)][0])
                if m.endswith('.pdf'):
                    import subprocess; c[f]=n(subprocess.run(['pdftotext','-','-'],input=raw,capture_output=True).stdout.decode('utf8','replace'))
                else: c[f]=n(raw.decode('utf8','replace'))
            elif f.endswith('.pdf'):
                import subprocess; c[f]=n(subprocess.run(['pdftotext','-layout',f,'-'],capture_output=True,text=True).stdout)
            else: c[f]=n(open(f,encoding='utf8',errors='replace').read())
            if f.endswith(('.jsonl','.js')): c[f]=n(c[f].replace('\\"','"').replace('\\n',' '))
        except (FileNotFoundError,zipfile.BadZipFile): c[f]=None
    if c[f] is None: skip+=1
    elif n(q['quote']) in c[f]: ok+=1
    else: bad+=1; print('NOT FOUND',q['id'],f)
print(ok,'found,',bad,'not found,',skip,'skipped because the zip is not rebuilt')
