"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/cf16d237fab630ff44011073c04a4ecd760169f7/new/paper-frontier/08/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 08 | Mixed permanent prices}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 08}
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
\allowdisplaybreaks
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 08}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries Mixed permanent prices}\par
\vspace{2mm}
{\large How far can one three-entry row be discounted if every other price stays below a fixed ceiling?}\par\vspace{4mm}
\includegraphics[width=\linewidth]{pair.pdf}
\subsection{The answer and its limits}
\textbf{All dimensions.} A nonnegative series in three entries gives the exact least price under Nguyen's ceiling. Each term uses integer counts and radicals. It yields a finite witness to any strict violation. Its error can be bounded at fixed matrix size. The tail in the dimension remains uncontrolled.\par
\textbf{Mixed rows.} A block leaving one vacancy compresses to a single column. Its price against every ordinary completion is the polar norm of its cofactor vector. The aligned pair $(3,3,1)$ forces a price above $4.42077862$, against an unrestricted minimum of $\sqrt{19}$.\par
\textbf{Finite closure.} The witness is sharp through order four. An improvement would require a larger configuration surviving both elimination rules. The numerical search found none.\par
\smallskip
{\small\color{teal}Written proofs for review. The evidence index separates Lean theorems, integer certificates, native readings and numerical probes. No publication priority is claimed.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['pair','count','slice']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,fig in [('Series','count'),('Cuts',None),('Fixture','slice')]:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        breaks={'Series':['Why the cap','Computation and limitations'], 'Cuts':['Exact elimination'], 'Fixture':['Exact finite upper']}
        for sub in breaks[name]:
            start=body.index(sub)
            cut=body.rfind(r'\hypertarget',0,start)
            if cut<0 or start-cut>250:cut=body.rfind(r'\subsection',0,start)
            if cut>0:body=body[:cut]+r'\clearpage'+'\n'+body[cut:]
        if fig:
            pos=body.index('Computation and limitations' if name=='Series' else 'Two marks on three')
            i=body.index('\n\n',pos)
            body=body[:i]+r'\par\includegraphics[width=.92\linewidth]{'+fig+'.pdf}'+body[i:]
        size=r'\fontsize{9.6}{11.4}\selectfont'
        if name=='Fixture':
            body=body.replace(r'width=.92\linewidth',r'width=.80\linewidth')
            size=r'\fontsize{9.1}{10.6}\selectfont'
        src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
