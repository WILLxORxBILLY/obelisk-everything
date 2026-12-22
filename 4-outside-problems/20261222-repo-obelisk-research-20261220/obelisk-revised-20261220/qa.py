from pathlib import Path as P
import subprocess,io,os,json,sys,re
from PIL import Image
bin=P.home()/'.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/bin'
pages=[]
for p in sorted(P('output/pdf').glob('*.pdf')):
 n=p.stem.split('-')[-1]
 txt=subprocess.check_output([bin/'pdftotext','-layout',p,'-']).decode()
 P('tmp/'+n+'.txt').write_text(txt)
 pg=txt.strip('\f').split('\f')
 bad=[(i+1,len(t),t[35:70])for i,t in enumerate(pg)if len(''.join(t.split()))<90]
 print(n,len(pg),'short',bad[:10],'paths',txt.count('/Users/'),'other',[(z,txt.count(z))for z in ['@@','undefined','Wave  ·','�','](','NaN'] if z in txt])
 ids=__import__('collections').defaultdict(int);ids.update(json.loads(P('tmp/'+p.stem+'.json').read_text()))
 select={'Foundations':[1,5,7,10,23,24,25,26,33,35],'Audit':[1,2,6,ids['pF08'],ids['pU1'],ids['pS3'],ids['pS11'],ids['p16c']],'Proofs':[1,4,20,70],'Register':[1,2,ids['g2r0'],ids['g3r0'],ids['g4r2']],'Coverage':[1,2,5]}[n]
 for i in select:
  subprocess.run(['pdftoppm','-singlefile','-scale-to','480','-png','-f',str(i),str(p),'tmp/pdfs/temp'],check=True,stderr=subprocess.DEVNULL)
  pages.append(Image.open('tmp/pdfs/temp.png').copy())
for j in range(0,len(pages),12):
 out=Image.new('RGB',(4*282,3*489),'#ccc')
 for i,img in enumerate(pages[j:j+12]):out.paste(img,(i%4*282,i//4*489))
 out.save(f'tmp/see{j//12}.png')
