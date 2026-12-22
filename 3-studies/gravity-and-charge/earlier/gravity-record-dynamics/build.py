"""Build the PDF with Tectonic, reportlab and pypdf."""
from pathlib import Path
import io
import subprocess
from pypdf import PdfReader, PdfWriter
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
root=Path(__file__).resolve().parent
tmp=root/'tmp/pdfs'
out=root/'output/pdf'
tmp.mkdir(exist_ok=True,parents=True)
out.mkdir(exist_ok=True,parents=True)
subprocess.run(['tectonic','--keep-logs','-o',str(tmp),str(root/'charge.tex')],check=True)
if "Overfull" in (tmp/'charge.log').read_text():
    raise RuntimeError('Check typesetting')
source=PdfReader(tmp/'charge.pdf')
titles=['Results','Two ports','The experiment','Field and flux','One metric','Rigidity','Rising charge','Beyond spheres','From phase to memory','Optimal probe','Compression proof','Area and capacity','Unknown settings','Optimal coupling','Spin transport','Numerical test','From readings','Measuring the coupling','Evidence']
if len(source.pages)!=len(titles):
    raise RuntimeError('Check pagination')
pdf=PdfWriter()
pdf.add_metadata({'/Title':'Charge and otherness','/Subject':'Two-port transport, charged pulses and the memory law'})
for i,(page,title) in enumerate(zip(source.pages,titles),1):
    f=io.BytesIO()
    w,h=map(float,(page.mediabox.width,page.mediabox.height))
    m=72*.91
    c=Canvas(f,pagesize=(w,h),invariant=True)
    c.setStrokeColor(HexColor('#A0BEAF'))
    c.setLineWidth(.6)
    c.line(m,h-49,w-m,h-49)
    c.line(m,49,w-m,49)
    c.setFillColor(HexColor('#006753'))
    c.setFont("Helvetica-Bold",8.5)
    c.drawString(m,h-39,"OBELISK     /     CHARGE AND GRAVITY")
    c.drawRightString(w-m,h-39,title.upper())
    c.setFillColor(HexColor('#496079'))
    c.setFont("Helvetica",8.5)
    c.drawString(m,33,"Research note     /     11 December 2026")
    c.setFont("Helvetica-Bold",8.5)
    c.drawRightString(w-m,33,"%02d     /     %02d"%(i,len(titles)))
    c.showPage()
    c.save()
    page.merge_page(PdfReader(f).pages[0])
    pdf.add_page(page)
    pdf.add_outline_item(title,i-1)
with (out/'charge.pdf').open('wb') as stream:
    pdf.write(stream)
