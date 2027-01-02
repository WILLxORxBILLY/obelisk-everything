"""Generate the portable reading edition from the pinned research notes."""
import json,re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/f61f8e0e7a9a966a8df2fb3e609923cdf7733369/new/paper-frontier/20/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 20 | The rank-two obstruction}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 20}
\fancyhead[R]{\footnotesize\sffamily\color{teal}2 JANUARY 2027}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad A--C}\par\vspace{6mm}
{\fontsize{29}{33}\selectfont\bfseries The rank-two obstruction}\par
{\large A necessary condition for real four-dimensional transport on the six charts}\par\vspace{5mm}
\includegraphics[width=\linewidth]{Projection.pdf}
\subsection{A cross table has only one address}
Choose one triangle in each of two five-letter cells. The two orders of their returns differ by a minus sign. In four dimensions that sign splits across two quaternion factors. Can the choice of factor depend on both triangles?\par
\textbf{A\quad Transport.} Sliding a triangle through actual signed squares turns a possible rotation into a system of exact angular equations. An integer combination of these equations can eliminate every angle while retaining an odd sign.\par
\textbf{B\quad Exclusion.} All 5,888 ordered rank-two records fail extension. Each passed the earlier product and cube tests. The remaining 254 possibilities give constant rows or constant columns. Whether any extends to the whole system is open.\par
\textbf{C\quad Experiment.} Under the product promise eight adaptive binary queries suffice to identify the full record. A fixed experiment needs thirteen. Both require access to the separate spin signs. The original combined sign carries no information about the choice.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Projection','Cylinder','Stripe']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name in ['Cylinder','Exclusion','Stripe']:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Cylinder':
            body+=r'''\par\bigskip\includegraphics[width=\linewidth]{Cylinder.pdf}
\subsection{A short integer witness}
In this instance a signed sum of 73 squares cancels all 135 angle columns touched by those squares. The right side at the baseline sums to one. Each of the twenty possible binary changes has even total coefficient, so all $2^{20}$ choices under this guard fail together. The plate shows one witness. The full exhaustion uses additional guards.\par
\href{'''+base+r'''witness.py}{Inspect the direct integer check.}'''
        if name=='Stripe':
            body+=r'''\par\bigskip\includegraphics[width=\linewidth]{Stripe.pdf}
\subsection{Verification}
Lean checks the local formula, the integer witness arithmetic and the sorted code gaps. The translation from actual geometry, integer elimination and SAT exhaustion remain in the trusted computational argument. Both configurations of CaDiCaL close 82 cases. The native program tests fourteen judgments on supplied data with the published core stand-in. One unused unresolved import was removed before checking its 170 generated statements.\par
\href{'''+base+r'''README.md}{Open the proof ledger and replay instructions.}'''
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
