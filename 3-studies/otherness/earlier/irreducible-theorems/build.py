"""Typeset the proofs and add the page furniture with ReportLab."""
import io
from pathlib import Path
from subprocess import run
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from pypdf import PdfReader, PdfWriter

root=Path(__file__).resolve().parent
work=root/'tmp'/'pdfs'
work.mkdir(parents=True, exist_ok=True)
out=root/'output'/'pdf'
out.mkdir(parents=True,exist_ok=True)
run(['tectonic','--keep-logs','-o',str(work),str(root/'proof.tex')],check=True)
log=(work/'proof.log').read_text()
assert all(s not in log for s in ('Overfull', 'Missing character'))
titles=['The combined theorem', 'The classification', 'State obstructions', 'Classical condition', 'Separator lemma',
        'Signed rank identity','Construction','Physical memory','Visible geometry','Examples and scope']
doc=PdfReader(work/'proof.pdf')
assert len(doc.pages)==len(titles)
pdf=PdfWriter()
pdf.add_metadata({'/Title':'What local observation leaves out',
                  '/Subject':'Finite binary word algebras, universal native extension and exact sharp memory'})
for idx,(p,t) in enumerate(zip(doc.pages,titles),1):
    buf=io.BytesIO()
    w,h=map(float,(p.mediabox.width,p.mediabox.height))
    c=Canvas(buf,pagesize=(w,h),invariant=1)
    l=69.12
    r=w-l
    c.setStrokeColor(HexColor('#B9CBCF'))
    c.setLineWidth(.7)
    c.line(l,h-49,r,h-49)
    c.line(l,46,r,46)
    c.setFillColor(HexColor('#00685D'))
    c.rect(l,h-40,4,8,stroke=0,fill=1)
    c.setFont('Helvetica-Bold',8.3)
    c.drawString(l+10,h-39,'OBELISK   /   COMPOSITION')
    c.drawRightString(r,h-39,t.upper())
    c.setFont('Helvetica',8.4)
    c.setFillColor(HexColor('#405774'))
    c.drawString(l,30,'Mathematical research note    /    11 December 2026')
    c.setFont('Helvetica-Bold',8.4)
    c.drawRightString(r,30,f'{idx:02}   /   {len(titles):02}')
    c.showPage()
    c.save()
    p.merge_page(PdfReader(buf).pages[0])
    pdf.add_page(p)
    pdf.add_outline_item(t,idx-1)
with open(out/'native-extension.pdf','wb') as stream:
    pdf.write(stream)
