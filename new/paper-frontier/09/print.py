"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/d50bdf21ded502ed33f216afba8695e2a2a22127/new/paper-frontier/09/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 09 | Three columns suffice}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 09}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 09}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries Three columns suffice}\par
\vspace{2mm}
{\large The exact global cost of a marked row under Nguyen's permanent bound}\par\vspace{4mm}
\includegraphics[width=\linewidth]{price.pdf}
\subsection{The order-three witness is optimal}
\textbf{Price.} With $(3,3,1)$ marked, one identical partner and a polar completion force the price shown above. No combination of larger ordinary rows or overlapping marks can raise it. One norm simultaneously realizes the sharp prices for a band of nearby triples.\par
\textbf{Reduction.} Remove a mark and replace its three columns by two. The hard condition is that each surviving row has to use the same output against every possible partner and in every exterior. A finite table of rational inequalities and an optimizer comparison make this possible. Equality forces the optimal mixed blocks to separate.\par
\textbf{Composition.} A joint entropy identity separates the cost of enforcing the matching constraint from the cost of representing an assignment law by edge weights. A signed coefficient family has perfect cubic slices and arbitrarily small entropy cost, yet needs at least $n+\binom{n-2}{2}$ rows in any border determinant.\par
\subsection{Reading guide}
Pages 2--5 give the induction and the two-column certificate. Pages 6--8 prove the exterior and mixed-pair inequalities. Pages 9--10 characterize equality and quantify the loss on unpaired supports. Page 11 prices the distance to disjoint pairs. Pages 12--15 connect the entropy cost to signed determinants and test continuation in the native language.\par
\smallskip
{\small\color{teal}Written proofs for review. Lean checks the finite certificates and selected algebra. Source links point to the evidence ledger, native readings and reproducible controls. No publication priority is claimed.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['price','graph','table','outside','gap','repair']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    breaks={'Global':[('Eliminating a single','graph'),('The transport certificate','table'),('Other marked rows',None)],
        'Context':[('Why the lower two','outside')],'Pair':[],'Equality':[('Rigidity at a repeated support',None)],
        'Repair':[],'Closure':[('Disjoint squares measure',None),('A finite-strength',None),('A fixed-margin','gap')]}
    for name,subs in breaks.items():
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        for sub,fig in subs:
            start=body.index(sub)
            i=body.index('\n\n',start)
            if fig:
                body=body[:i]+r'\par\includegraphics[width=.94\linewidth]{'+fig+'.pdf}'+body[i:]
            cut=body.rfind(r'\hypertarget',0,start)
            if cut<0 or start-cut>250:cut=max(body.rfind(r'\subsection',0,start),body.rfind(r'\subsubsection',0,start))
            if cut>0:body=body[:cut]+r'\clearpage'+'\n'+body[cut:]
        if name=='Equality':
            body+=r"""
\subsection{When two locally optimal pairs overlap}
\includegraphics[width=.82\linewidth]{repair.pdf}\par
A and B share column 2. The ratio uses all nine original rows. The bound holds even if the gray rows are reoptimized.
"""
        if name=='Closure':
            t=body.index(r'\clearpage',body.index("A finite-strength"))
            body=body[:t]+r"""
\subsection{Exact checks of the sharp coefficient}
Take the squared score with both lists equal to $1,\ldots,n$. Centering can instead use $0,\ldots,n-1$ since the two linear scores differ by a constant, so their squares differ by an edge sum. Every disjoint square fails. The last two columns verify $W=32V/(n(n-3))$.\par
\begin{center}
\begin{tabular}{rrrrr}
\toprule
$n$ & Cubic slices & Ordered squares & $V$ & $W$\\\midrule
4 & 16 & 144 & $338/9$ & $2704/9$\\
5 & 200 & 3,600 & $4805/9$ & $15376/9$\\
6 & 2400 & 64,800 & $3969$ & $7056$\\
7 & 29400 & 1,058,400 & $4612664/225$ & $5271616/225$\\\bottomrule
\end{tabular}
\end{center}
Each square is counted with its base matching and both orders of its two swaps. The code projects out edge sums using single-row conditional means and checks all residual conditional means exactly.
"""+body[t:]
        size=r'\fontsize{9.6}{11.4}\selectfont'
        src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
