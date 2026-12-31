"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/db711836fc790f5cbff3dd90dc759a7237c0a145/new/paper-frontier/06/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 06 | What does near equality force?}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 06}
\fancyhead[R]{\footnotesize\sffamily\color{teal}31 DECEMBER 2026}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''README.md}{Evidence and reproducible artifacts}}
\titleformat{\section}{\raggedright\fontsize{18}{21}\selectfont\bfseries\sffamily\color{ink}}{}{0pt}{}
\titleformat{\subsection}{\large\bfseries\sffamily\color{teal}}{}{0pt}{}
\titleformat{\subsubsection}{\bfseries\sffamily\color{red}}{}{0pt}{}
\setlength{\parindent}{0pt}\setlength{\parskip}{4pt plus 1pt minus 1pt}
\setlength{\emergencystretch}{2em}
\setlength{\headheight}{14pt}
\linespread{1.035}\sloppy
\setcounter{secnumdepth}{0}
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
\newcommand{\tightmath}{\small}\widowpenalty=10000\clubpenalty=10000
\raggedbottom
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 15--20}\par\vspace{6mm}
{\fontsize{33}{36}\selectfont\bfseries What does near equality force?}\par
\vspace{2mm}
{\large Six papers on entropy, symmetry and the scope of a mathematical certificate.}\par\vspace{4mm}
\includegraphics[width=\linewidth]{stable.pdf}
\subsection{Reading guide}
\textbf{I\quad The permanent.} A few tilted blocks force the fifth-root rate. Capping entries changes it to a square root. Two reveal orders give a strictly smaller row factor on every nonuniform support of size at least three. These are proposed solutions to Nguyen’s questions 4 and 5.\par
\textbf{II\quad The fold.} An ordered coupling counts legal endpoint matches. The area of a swept annulus gives a sharp lower bound on information gain. A residual disk bounds prediction for a parity flip.\par
\textbf{III\quad Limits and realization.} The free rotation derivative has a sharp dimension-free bound. Coordinate reversal can obstruct sequential colimits. Local integrability repairs a boundary uniqueness test.\par
\smallskip
{\small\color{teal}The results are written derivations. Formal and computational checks have the limited scope recorded in the linked evidence. No claim of priority or physical implementation.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['stable','disk','triple','pool','pack']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,fig in [('Nguyen',None),('Stability',None),('Cap',None),('Row','triple'),('Clones',None),('Cheng','pool'),('Area','disk'),('Gauge','pack'),('Ricci',None),('Dagger',None),('Boundary',None)]:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if fig:
            i=body.find('\n\n',body.find(r'\section{'))
            if name=="Area": i=body.index("\n\n",body.index("A complementary constraint"))
            body=body[:i]+r'\par\includegraphics[width=.98\linewidth]{'+fig+'.pdf}'+body[i:]
        breaks={'Stability':'Why the sets', 'Cheng':'Exact correction', 'Gauge':'Simultaneous sharpness','Ricci':'Removing the dimension','Area':'A complementary constraint'}
        if name in breaks:
            start=body.index(breaks[name])
            cut=body.rfind(r'\hypertarget',0,start)
            if cut<0 or start-cut>250:
                cut=body.rfind(r'\subsection',0,start)
            if cut>0:
                body=body[:cut]+r'\clearpage'+'\n'+body[cut:]
        size=r'\fontsize{9.35}{10.9}\selectfont' if name in ['Row','Boundary','Dagger'] else ''
        src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
