"""Print the paper. All links pin the source research checkpoint."""
from pathlib import Path
import fitz,subprocess,re,urllib.parse,tempfile,sys
assert __debug__
root=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2af2ad8fcc4ace73d0f42ae1496ec07e64535c3/new/cold-start/'
s=(root/'Proof.md').read_text()
s=re.sub(r'\]\(([^):]+)\)',lambda m:']('+urllib.parse.urljoin(base,m[1])+')',s)
with tempfile.TemporaryDirectory()as work:
    w=Path(work)
    (w/'book.md').write_text(s)
    subprocess.run(['pandoc','-s','book.md','-H',str(root/'proof-header.tex'),
        '-V','fontsize=11pt','-V','geometry=a4paper,top=24mm,bottom=24mm,left=23mm,right=23mm',
        '-V','colorlinks=true','--pdf-engine=xelatex','-o','book.tex'],cwd=w,check=True)
    tex=(w/'book.tex').read_text().replace(r'\real{0.5000}',r'\real{0.1600}',1).replace(r'\real{0.5000}',r'\real{0.8400}',1)
    tex=tex.replace('the entire observable future from a silent',r'the entire observable future\\ from a silent')
    (w/'book.tex').write_text(tex)
    for i in range(2):
        subprocess.run(['xelatex','-halt-on-error','-interaction=batchmode','book.tex'],cwd=w,stdout=subprocess.DEVNULL,check=True)
    log=(w/'book.log').read_text()
    assert 'Overfull' not in log and 'Missing character' not in log
    with fitz.open(w/'book.pdf')as b:
        assert len(b)>=7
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
