import pypdfium2 as pdf,sys
from pathlib import Path
d=pdf.PdfDocument('output/pdf/Observatory.pdf')
print('pages',len(d));rows=[]
for i,p in enumerate(d):
 t=p.get_textpage()
 s=t.get_text_bounded().replace('\r','').strip()
 b=[t.get_charbox(j)for j in range(t.count_chars())if t.get_text_range(j,1).strip()]
 bounds=(int(min(a[0]for a in b)),int(max(a[2]for a in b)))
 rows.append((i+1,len(s),bounds,s[:55].replace('\n',' ')))
 if str(i+1)in sys.argv[1:]:
  p.render(scale=1.15).to_pil().save('tmp/pdfs/final-%02d.png'%(i+1))
 t.close();p.close()
print('short or near edge',[r for r in rows if r[1]<280 or r[2][0]<38 or r[2][1]>560][:15])
Path('pass/pdfpages').write_text('\n'.join(map(str,rows)))
