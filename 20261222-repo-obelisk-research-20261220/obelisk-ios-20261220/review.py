from pypdf import PdfReader
import re,glob,collections
for file in sorted(glob.glob('output/pdf/*.pdf')):
 r=PdfReader(file); pages=[]; actions=[]; cnt=collections.Counter()
 for i,p in enumerate(r.pages):
  s=p.extract_text()
  pages.append(s)
  for x in p.get('/Annots',[]):
   o=x.get_object()
   if '/Dest' in o:cnt['dest']+=1
   elif '/A' in o:
    a=o['/A']; cnt[a['/S']]+=1
    if '/URI' in a:actions.append(str(a['/URI']))
 print(file,len(pages),cnt,len(r.outline),'local URIs',[v for v in actions if not v.startswith('http')][:3],flush=True)
 print('short',[(i+1,len(v),v[34:70]) for i,v in enumerate(pages) if len(v)<180][:13],flush=True)
 print('paths',sum('/Users/' in s for s in pages),'raw',sum('](' in s for s in pages),'blank chars',sum('�' in s for s in pages),flush=True)
 open('tmp/'+file.split('-')[-1].split('.')[0]+'.txt','w').write('\f'.join(pages))
