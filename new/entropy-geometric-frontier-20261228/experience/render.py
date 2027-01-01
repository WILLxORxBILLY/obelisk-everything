"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, hashlib
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([(12,13,13,17,14,15,16),(13,10,15,12,12,12,26),(21,18,24,37)])
header=report.header.replace("What a second crossing can still distinguish",
    "38. What a history can hide").replace("DECEMBER 21","DECEMBER 21 FORK")
header=header.replace("28 DEC 2026","01 JAN 2027   •   REPORT 38")
header=r"\usepackage{longtable,pdfpages}"+header
header+=r"""
\renewcommand{\headrulewidth}{0.25pt}
\titleformat{\section}{\sffamily\bfseries\LARGE\raggedright\color{ink}}{\thesection}{0.7em}{}
\titleformat{\subsection}{\sffamily\bfseries\Large\color{ink}}{\thesubsection}{0.7em}{}
\titleformat{\subsubsection}{\sffamily\bfseries\Large\raggedright\color{lagoon}}{\thesubsubsection}{0.7em}{}
"""

def main():
    os.chdir(here)
    os.environ.setdefault('SOURCE_DATE_EPOCH','1798761600')
    source=report.chapter("experience/README.md")
    source=re.sub(r'^\[Reading copy\].*? · ', '', source, flags=re.M)
    source=re.sub(r'\n(###? )(?!(?:1\. The))',r'\n\n\\clearpage\n\n\1',source)
    source=r'\fontsize{13.1}{16.4}\selectfont'+'\n\n'+source
    pages=source.split(r'\clearpage')
    assert len(pages)==6
    for i,n in enumerate((7,3,4,10,9,11)):
        width='.88' if i==0 else '.94'
        pages[i]+='\n\n'+r'\vfill\centerline{\includegraphics[page='+str(n)+',width='+width+r'\linewidth]{atlas/Plates.pdf}}'+'\n\n'
    source=r'\clearpage'.join(pages)
    for tag,name in zip("ABCDEFGHI",["Participation","Threshold","Cuts","Coherence","Geometry","Axes","lean/Lean","native/Native","fixtures/Fixtures"]):
        sub=report.chapter(f"experience/{name}.md")
        sub=sub.replace('# ', '# Appendix '+tag+' • ',1)
        size=dict(C=".95",F="1.06",I=".985",A="1.12",H="1.12",G="1.17",E="1.13").get(tag,"1.05")
        sub=r'\normalsize\setstretch{'+size+'}'+'\n\n'+sub
        source+='\n\n\\clearpage\n\n'+sub

    with tempfile.TemporaryDirectory(dir=os.getenv('WORKDIR')) as td:
        t=Path(td)
        from cover import cover
        cover(t/"cover.pdf")
        source=r"\includepdf[pages=1]{"+str(t/"cover.pdf")+"}"+ "\n\n" + source
        hdr=t/'header.tex'
        hdr.write_text(header)
        args=['pandoc','-f','markdown+tex_math_single_backslash+tex_math_dollars-implicit_figures-smart','-t','latex','-s',
              '--wrap=none','-H',hdr,'-V','papersize=a4','-V','geometry:margin=22mm',
              '-V','fontsize=12pt','-V','mainfont=Liberation Serif','-V','sansfont=Liberation Sans',
              '-V','monofont=DejaVu Sans Mono','-V','monofontoptions=Scale=0.79',
              '-V','colorlinks=true','-V','linestretch=1.18']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        pieces=tex.split(r'\clearpage')
        pieces[-1]=pieces[-1].split(r'\end{document}')[0]
        tex=r'\clearpage'.join(pieces)+r'\includepdf[pages=-,fitpaper=true]{atlas/Plates.pdf}\end{document}'
        if os.getenv('PROOFS'): (Path(os.environ['PROOFS'])/'study.tex').write_text(tex)
        file=t/'study.tex'
        file.write_text(tex)
        for _ in range(2):
            run=subprocess.run(['xelatex','-interaction=nonstopmode','-halt-on-error','-output-directory='+str(t),file],
                               stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if run.returncode:
                print(run.stdout[-1100:])
                run.check_returncode()
        log=(t/'study.log').read_text()
        for match in re.finditer(r'Overfull .+|Missing character:.+|LaTeX Warning:.+',log):
            print(match[0])
        # Only the automatically generated file IDs vary with the scratch path.
        # Replace them with a content ID of the same length, keeping offsets.
        pdf=(t/'study.pdf').read_bytes()
        tag=re.compile(rb'/ID\[<[0-9a-f]{32}><[0-9a-f]{32}>\]')
        def ids(b):return b'/ID[<'+b+b'><'+b+b'>]'
        blank,n=tag.subn(ids(b'0'*32),pdf)
        assert n==1 and len(blank)==len(pdf)
        content_id=hashlib.sha256(blank).hexdigest()[:32].encode()
        Path('Report.pdf').write_bytes(tag.sub(ids(content_id),blank))

if __name__=='__main__':
    main()
