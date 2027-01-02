import subprocess,json,os,sys,re
O=sys.argv[1]; D=sys.argv[2]; tot=bad=0
for f in sorted(os.listdir(D)):
    if not f.endswith('.obl'): continue
    t=open(f'{D}/{f}').read(); fl=re.sub(r'^(prove|refute) ',lambda m:('refute ' if m[1]=='prove' else 'prove '),t,flags=re.M); p='<scratch>/obl/flip.obl'; open(p,'w').write(fl)
    r=subprocess.run([O,'run',p],capture_output=True,text=True); J=json.loads(r.stdout)['result']['judgments']; tot+=len(J); bad+=sum(j['satisfied'] for j in J)
print('flipped claims',tot,'still accepted',bad)
