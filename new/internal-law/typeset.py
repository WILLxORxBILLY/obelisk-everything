"""Print the paper. Companion to the executable experiments."""
from pathlib import Path
import io
from reportlab.pdfgen import canvas
from reportlab.lib.utils import ImageReader
from pypdf import PdfReader,PdfWriter
import fitz,subprocess,tempfile,sys
assert __debug__
root=Path(__file__).resolve().parent
s=(root/'Proof.md').read_text()
with tempfile.TemporaryDirectory()as work:
    w=Path(work)
    (w/'book.md').write_text(s)
    subprocess.run(['pandoc','-s','book.md','-H',str(root/'proof-header.tex'),
        '-V','fontsize=12pt','-V','geometry=a4paper,top=24mm,bottom=24mm,left=23mm,right=23mm',
        '-V','colorlinks=true','--pdf-engine=xelatex','-o','book.tex'],cwd=w,check=True)
    for i in range(2):
        subprocess.run(['xelatex','-halt-on-error','-interaction=batchmode','book.tex'],cwd=w,stdout=subprocess.DEVNULL,check=True)
    log=(w/'book.log').read_text()
    assert "Overfull" not in log and "Missing character" not in log, [x for x in log.splitlines()if "Overfull" in x or "Missing character" in x]
    # Keep the math pages vector-based. Append three wide plates as a tagged reading sequence.
    c=canvas.Canvas(str(w/'plates.pdf'),pagesize=(900,540),invariant=1)
    for i in range(1,4):
        with fitz.open(root/'plates'/f'{i}.svg')as plate:
            png=plate[0].get_pixmap(matrix=fitz.Matrix(2,2)).tobytes('png')
        c.setFillColorRGB(1,254/255,250/255)
        c.rect(0,0,900,540,stroke=0,fill=1)
        c.drawImage(ImageReader(io.BytesIO(png)),0,37,width=900,height=478.5)
        c.setFillColorRGB(.10,.23,.28)
        c.setFont('Helvetica-Bold',10)
        c.drawString(20,19,'OBELISK    /    COMPARISON DYNAMICS                                     MATHEMATICAL PLATES')
        c.drawRightString(880,19,'FIGURE  %s    /    3'%i)
        c.showPage()
    c.save()
    out=PdfWriter()
    titles=['State and law','Two internal ends','Cycle covers','Smallest ambiguity','Native terms','Predictive quotient','Storage','Turn cost','Dissemination','Two laws','Local memory','Resource bounds']
    for source in ('book','plates'):
        for page in PdfReader(w/(source+'.pdf')).pages:
            out.add_page(page)
    assert len(out.pages)==12
    for i,name in enumerate(titles):out.add_outline_item(name,i)
    out.add_metadata({'/Title':'What does an expression need to continue?','/Author':'Obelisk | Review Codex Sessions'})
    out.write(str(w/'full.pdf'))
    with fitz.open(w/'full.pdf')as b:
        assert len(b)==12
        for pg in b:
            assert all(pg.rect.contains(fitz.Rect(*v[:4]))for v in pg.get_text('words'))
        print('Proof pages',len(b),'links',sum(len(p.get_links())for p in b))
        if sys.argv[1:]==['--check']:
            with fitz.open(root/'plates/Proof.pdf')as a:
                assert len(a)==len(b)
                for x,y in zip(a,b):
                    assert x.get_text()==y.get_text()
                    assert x.get_pixmap().samples==y.get_pixmap().samples
        else:
            (root/'plates/Proof.pdf').write_bytes((w/'full.pdf').read_bytes())
