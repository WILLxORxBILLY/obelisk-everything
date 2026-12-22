from sweep import *
for k,url in json.load(open('work/urltable.json')).items():
 p=Path('work/'+k+'.html')
 if p.exists():continue
 t,status=get(url)
 if status=='200':p.write_text(t)
 print(k,status,len(t),flush=True)
