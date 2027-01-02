"""Print the paper. Companion to the executable experiments."""
from pathlib import Path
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
    tex=(w/'book.tex').read_text().replace(r'\real{0.5000}',r'\real{0.1350}',1).replace(r'\real{0.5000}',r'\real{0.8650}',1)
    (w/'book.tex').write_text(tex)
    for i in range(2):
        subprocess.run(['xelatex','-halt-on-error','-interaction=batchmode','book.tex'],cwd=w,stdout=subprocess.DEVNULL,check=True)
    log=(w/'book.log').read_text()
    assert "Overfull" not in log and "Missing character" not in log, [x for x in log.splitlines()if "Overfull" in x or "Missing character" in x]
    with fitz.open(w/'book.pdf')as b:
        assert len(b)==13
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
            (root/'plates/Proof.pdf').write_bytes((w/'book.pdf').read_bytes())
