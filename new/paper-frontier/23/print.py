"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/5b95721c2e7cffb845300186a20dad809df84d9f/new/paper-frontier/23/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 23 | The missing twenty-eight}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 23}
\fancyhead[R]{\footnotesize\sffamily\color{teal}2 JANUARY 2027}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''Price.md}{Exact scores and evidence}}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 23}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries The missing twenty-eight}\par
\vspace{2mm}
{\large Collision geometry, simultaneous readout and the cost of transport}\par\vspace{2mm}
{\centering\fontsize{19}{23}\selectfont\bfseries\color{teal}
$12\ \mathrm{grade}\qquad 13\ \mathrm{signed}\qquad 151\le m_{\rm A}\le169$\par}
\vspace{2mm}
The 28 pairs that a calibrated panel cannot separate on individual charged objects give an orthogonal basis for the exact obstruction to learning every sign in twelve forward calls. The assumption is one stable real bank with coherent access.\par
\includegraphics[width=\linewidth]{roots.png}
{\small Projected roots of $E_8$. Gold and coral mark the two lines over 2 and 146. Their exterior product is one of the missing directions. The displayed angles are projected.}\par
\includegraphics[width=\linewidth]{map.pdf}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['curve','gram','steps','growth','map','layers','gaps']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'roots.png').write_bytes((here/'roots.png').read_bytes())
    src=header
    for name,layout in {
      'Frontier':[(1,''),(2,''),(2,'')],
      'Collision':[(1,''),(1,''),(1,'gram'),(1,''),(1,'')],
      'Price':[(1,'curve'),(1,'steps'),(1,''),(1,'growth'),(1,'')],
      'Transport':[(2,''),(1,'gaps'),(1,'layers')]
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
