from pathlib import Path as P
import os,re,hashlib,csv
roots=[P.home()/x for x in ['Documents','Downloads','Developer','ArkenOS','Desktop','.gemini/antigravity/brain']]+[P('/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z/exports'),P('/Volumes/Canonicle-Eval-Backup/exports')]
h='4c85ae3995c104df3c0d9b796cfb1b5f4fc9b75926986de961b5ae6251bbcfcd'
s={x['priorSHA'] for x in csv.DictReader(open('../frontier-second-pass-20261220/Historical.csv',encoding='utf-8-sig')) if x['was_failure']=='1'}
for root in roots:
 count=leans=0
 for d,subs,fs in os.walk(root):
  subs[:]=[p for p in subs if p not in {'node_modules','.lake','.git','.venv','venv','site-packages','Caches','.cache','.npm','__pycache__','.rustup','.cargo','.elan','DerivedData'}]
  for f in fs:
   if not (f.endswith(('.lean','.md','.txt','.json','.md.bak','.md.gz')) or 'reconciliation-20261013' in f or f.startswith(h)):continue
   p=P(d)/f
   try:
    if p.is_symlink() or not p.is_file():continue
    if f.endswith('.lean'):leans+=1
    elif p.stat().st_size==12479:count+=1
    elif f.startswith(h) or 'reconciliation-20261013' in f:print('path',p,flush=True);continue
    else:continue
    y=hashlib.sha256(p.read_bytes()).hexdigest()
    if y in s or y==h:print('match',y,p,flush=True)
   except OSError:pass
 print('root',root,count,leans,flush=True)
