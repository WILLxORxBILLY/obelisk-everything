"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/216e248c980468ff67fcca8c8f1d36382f9543c8/new/paper-frontier/24/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 24 | What survives a common record?}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 24}
\fancyhead[R]{\footnotesize\sffamily\color{teal}2 JANUARY 2027}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''Delayed.md}{Exact scores and evidence}}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 24}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries What survives a common record?}\par
\vspace{2mm}
{\large Sharp memory, sign acquisition, closed comparisons and cyclic transport}\par\vspace{2mm}
{\centering\fontsize{19}{23}\selectfont\bfseries\color{teal}
$255\ \mathrm{dimensions}\qquad 159\le m_{\rm A}\le169$\par}
\vspace{2mm}
Twelve stable forward calls suffice for the grade. When a singleton sign test is specified later, the best possible error is $1/65026$ with quantum storage and $1/510$ with an immediate classical report. A separate word problem now has a lower bound of 159 calls.\par
\includegraphics[width=\linewidth]{loops.png}
{\small Two binary pair loops in three slots. The gold edges show the second step. The phase-invariant quantity is the product of the two corner scalars. See the reconstruction proof below.}\par
\includegraphics[width=\linewidth]{map.pdf}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['matrix','loop','delay','mass','sensor','guard','map']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'loops.png').write_bytes((here/'loops.png').read_bytes())
    (p/'history.png').write_bytes((here/'history.png').read_bytes())
    src=header
    for name,layout in {
      'Transport':[(2,'history'),(2,''),(2,''),(1,'guard'),(1,'')],
      'Next':[(3,'')],
      'Delayed':[(1,''),(1,'delay'),(1,''),(1,'')],
      'Menus':[(1,''),(1,''),(2,'')],
      'Charge':[(2,''),(1,''),(1,''),(1,'mass'),(1,'sensor')],
      'Tower':[(1,'matrix'),(1,''),(1,'loop'),(2,'')],
      'Sources':[(2,'')]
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
            if fig=='history':
                body+=r'\par\includegraphics[width=.88\linewidth]{history.png}\par{\small Eleven guards through 155 calls. Time advances to the gold plane. The orange endpoints are errors outside the five projected columns.}'
            elif fig:body+=r'\par{\centering\includegraphics[width=.99\linewidth]{'+fig+r'.pdf}\par}'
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
