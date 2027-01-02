"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, hashlib
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([(45,55)])
header=report.header.replace("What a second crossing can still distinguish",
    "52. Who updated the monitor?").replace("DECEMBER 21","DECEMBER 21 FORK")
header=header.replace("28 DEC 2026","02 JAN 2027   •   REPORT 52")
header=r"\usepackage{longtable,pdfpages}"+header
header+=r"""
\usepackage{amsmath,amssymb}
\renewcommand{\headrulewidth}{0.25pt}
\titleformat{\section}{\sffamily\bfseries\LARGE\raggedright\color{ink}}{\thesection}{0.7em}{}
\titleformat{\subsection}{\sffamily\bfseries\Large\color{ink}}{\thesubsection}{0.7em}{}
\titleformat{\subsubsection}{\sffamily\bfseries\Large\raggedright\color{lagoon}}{\thesubsubsection}{0.7em}{}
"""

def main():
    os.chdir(here)
    os.environ.setdefault('SOURCE_DATE_EPOCH','1798761600')
    source=report.chapter("attach52/README.md")
    source=re.sub(r'^\[Reading copy\].*? · ', '', source, flags=re.M)
    source=re.sub(r'\n(###? )(?!(?:1\. What))',r'\n\n\\clearpage\n\n\1',source)
    source=r'\fontsize{14}{19.2}\selectfont'+'\n\n'+source
    pages=source.split(r'\clearpage')
    assert len(pages)==4
    for i,n in enumerate((1,2,3,4)):
        width='.975'
        pages[i]+='\n\n'+r'\vfill\centerline{\includegraphics[page='+str(n)+',width='+width+r'\linewidth]{atlas/Plates.pdf}}'+'\n\n'
    source=r'\clearpage'.join(pages)
    for tag,name in zip("ABCDEFGHIJK",["Map","Meeting","Flux","Probe","Repair","Corner","Seal","Twins","Geometry","Replay","Handoff"],strict=True):
        sub=report.chapter(f"attach52/{name}.md")
        sub=sub.replace('# ', '# Appendix '+tag+' • ',1)
        size=dict(A="1.14",B="1.10",C="1.26",D="1.12",E="1.17",F="1.0",G="1.15",H="1.12",I="1.24",J="1.07",K="1.10",L="1.18",M="1.28",N="1.24",O="1.1")[tag]
        sub=r'\normalsize\setstretch{'+size+'}'+'\n\n'+sub
        if tag in "ABCDEFJK": sub=sub.replace(r"\normalsize",r"\small",1).replace(r"\setstretch{"+size+"}",r"\setstretch{"+dict(A="1.12",B="1.10",C="1.03",D="0.99",E="1.00",F="1.00",J="0.94",K="1.04")[tag]+"}",1)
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
