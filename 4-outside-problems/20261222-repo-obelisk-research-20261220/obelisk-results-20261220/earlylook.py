from pathlib import Path
import csv,collections,re,sys
r=list(csv.DictReader(open('studies.csv',encoding='utf-8-sig')))
def show(s,regex,excl=r'$^',lim=100):
 out=[(i,x['path'],x['title']) for i,x in enumerate(r) if re.search(s,x['path'],re.I) and re.search(regex,x['title']+' '+x['path'].split('/')[-1],re.I) and not re.search(excl,x['path'],re.I)]
 print(len(out))
 for i,p,t in out[:lim]:print(i,p.split('/obelisk-v')[-1][-57:],t.removeprefix('# ')[:74])
if __name__=='__main__': show(*sys.argv[1:])
def txt(i):
 p=r[i]['path']
 if '!' in p:
  import zipfile
  a,b=p.split('!',1)
  return zipfile.ZipFile(a).read(b).decode(errors='replace')
 return Path(p).read_text(errors='replace')
def showtext(ids,limit=750):
 for i in ids:print(i,txt(i)[:limit])
