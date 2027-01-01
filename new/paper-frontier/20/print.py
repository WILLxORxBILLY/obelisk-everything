"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f07c256df434571a9b9dbd48447eb6edd57ca72/new/paper-frontier/20/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 20 | The price of closure}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 20}
\fancyhead[R]{\footnotesize\sffamily\color{teal}1 JANUARY 2027}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''README.md}{Evidence and reproducible artifacts}}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 20}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries The price of closure}\par
\vspace{2mm}
{\large Moving flags, finite transport trees and the cost of completing a sign experiment}\par\vspace{2mm}
{\centering\fontsize{19}{23}\selectfont\bfseries\color{teal}
$2d^2-O(d^{3/2})\le B(d)\le 2d^2+O(d)$\par}
\vspace{3mm}
\includegraphics[width=\linewidth]{word.png}\par
{\small\color{ink}Five register trajectories through the 111-call witness at dimension twelve. Amber marks the first boundary and call 55. Each crossing is an adjacent exchange.}\par
\vspace{2mm}
\includegraphics[width=\linewidth]{map.pdf}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','graph','life','ledger','codes','history','arch','sparse','tensor','edits','short']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'word.png').write_bytes((here/'word.png').read_bytes())
    src=header
    for name,layout in {
      'Windows':[(1,''),(1,'ledger'),(1,'history'),(1,'life'),(1,'short'),(1,''),(1,'graph')],
      'Twelve':[(2,'tensor'),(1,'arch'),(1,''),(2,'sparse')],
      'Rotations':[(1,'edits'),(1,''),(1,''),(1,'codes')]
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
            if fig=='life':body+=r'\par{\small Dimension 16 at start 31. Green ends at first exit, blue begins at final entry. The vertical band shows one internal residence. Rows are ordered by first exit.}\par'
            if fig=='history':body+=r'\par{\small The ticks show the four payment types. Gold rules mark a change of test basis. The cursor marks call 55 at dimension 16.}\par'
            if fig=='short':body+=r'\par{\small Dimension 24, start 659. Blue shows the window budget. Green shows the required distance. Each label counts short departures.}\par'
            if fig=='arch':body+=r'\par{\small Noncrossing parse of the 111-call path witness. Orange highlights the shared transports on the way to leaf four.}\par'
            if fig=='tensor':body+=r'\par{\small Eleven actors at dimension twelve. The seven squares add to the target over the binary field. Color indicates one.}\par'
            if fig=='codes':body+=r'\par{\small Each filled circle is a negative reading. Columns are labeled by the initial guard in decimal.}\par'
            if fig:body+=r'\par{\centering\includegraphics[width=.99\linewidth]{'+fig+r'.pdf}\par}'
            size=(r'\fontsize{10.95}{13.1}\selectfont' if fig else r'\fontsize{11.55}{14.1}\selectfont')
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
