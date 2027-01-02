"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/606010d7b0a2f047f36be2fa4e53d54670fec0a4/new/paper-frontier/25/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 25 | The last sign}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 25}
\fancyhead[R]{\footnotesize\sffamily\color{teal}2 JANUARY 2027}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''Transport.md}{Exact scores and evidence}}
\titleformat{\section}{\raggedright\fontsize{18}{21}\selectfont\bfseries\sffamily\color{ink}}{}{0pt}{}
\titleformat{\subsection}{\large\bfseries\sffamily\color{teal}}{}{0pt}{}
\titleformat{\subsubsection}{\bfseries\sffamily\color{red}}{}{0pt}{}
\setlength{\parindent}{0pt}\setlength{\parskip}{4pt plus 1pt minus 1pt}
\setlength{\emergencystretch}{2em}
\setlength{\headheight}{15pt}
\linespread{1.035}\sloppy
\setcounter{secnumdepth}{0}
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
\newcommand{\tightmath}{\small}\widowpenalty=10000\clubpenalty=10000
\raggedbottom
\allowdisplaybreaks
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 25}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries The last sign}\par
\vspace{2mm}
{\large Extremal return length, adaptive readout and quantum memory}\par\vspace{2mm}
{\centering\fontsize{19}{23}\selectfont\bfseries\color{teal}
$B(12)=m_{\rm A}=169$\par}
\vspace{2mm}
One eleven-actor graph forces 169 calls, even with unrestricted word order. Every other graph costs at most 163. The figure follows all guards of a false projected match. In a separate experiment a spectral bound gives the full optimal error curve for delayed singleton questions.\par
\includegraphics[width=\linewidth]{loops.png}
{\small Time runs across. Height is displaced Hamming weight and depth separates guards. The five mint trajectories match their targets. Orange tips mark failures on guards 6, 8 and 9.}\par
\includegraphics[width=\linewidth]{map.pdf}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['matrix','route','memory','layers','roc','cases','design','join','map']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'loops.png').write_bytes((here/'history.png').read_bytes())
    src=header
    for name,layout in {
      'Ceiling':[(1,''),(2,''),(1,''),(1,'')],
      'Transport':[(1,''),(1,'cases'),(1,'layers'),(1,'matrix')],
      'Remaining':[(2,''),(1,'')],
      'Join':[(1,''),(1,''),(1,'join')],
      'Reads':[(1,'route'),(1,'')],
      'Memory':[(1,'memory'),(1,''),(1,''),(1,''),(1,''),(2,'')],
      'ROC':[(1,'roc'),(1,'')],
      'Design':[(1,''),(1,'design')],
      'Rigidity':[(1,''),(2,'')]
    }.items():
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        parts=re.split(r'(?m)(?=^## )',md)
        title=parts.pop(0)
        parts[0]=title+parts[0]
        for num,fig in layout:
            text=''.join(parts[:num])
            parts=parts[num:]
            body=sp.check_output(['pandoc','--no-highlight','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=text.encode()).decode()
            if fig:body+=r'\par{\centering\includegraphics[width=.99\linewidth]{'+fig+r'.pdf}\par}'
            size=(r'\fontsize{10.55}{12.65}\selectfont' if fig else r'\fontsize{10.85}{13.2}\selectfont')
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
