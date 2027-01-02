"""Record all primary inputs. Only digests and filenames leave the source directory."""
from pathlib import Path
from hashlib import sha256
import sys,tarfile,subprocess
home=Path(sys.argv[1])
rows=['source\tpart\tbytes\tsha256']
def mark(i,part,b):
    rows.append(f'{i}\t{part}\t{len(b)}\t{sha256(b).hexdigest()}')
for key,n in [('51052',57),('50749',288),('47540',6)]:
    i='2612.'+key+'v1'
    pdf=home/(key+'.pdf')
    src=home/(key+'.src')
    mark(i,'pdf',pdf.read_bytes())
    mark(i,'src',src.read_bytes())
    with tarfile.open(src)as t:
        for m in t:
            if m.isfile() and m.name.endswith(('.tex','.bbl','.bib')):
                mark(i,m.name,t.extractfile(m).read())
    pages=subprocess.check_output(['pdftotext','-layout',str(pdf),'-']).split(b'\f')
    assert len(pages)==n+1 and not pages[-1]
    for j,b in enumerate(pages[:-1],1):
        mark(i,f'page-{j}',b)
for key,v in [('1004.3791',2),('1301.7355',3),('2002.04703',2)]:
    mark(key+'v'+str(v),'pdf',(home/(key+'.prior')).read_bytes())
s='\n'.join(rows)+'\n'
p=Path(__file__).with_name('papers.tsv')
if '--write'in sys.argv:p.write_text(s)
if '--bytes-only'in sys.argv:
    def artifacts(t):return [r for r in t.splitlines() if '\tpage-' not in r]
    assert artifacts(p.read_text())==artifacts(s)
else:assert p.read_text()==s
print('PASS 351 pages processed, three primary source archives, three prior PDFs')
