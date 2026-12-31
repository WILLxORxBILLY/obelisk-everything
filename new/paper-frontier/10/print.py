"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/3caba460dcf97ec5ac9389b52478bcf0a961a4a8/new/paper-frontier/10/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 10 | The cost of common reuse}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 10}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 10}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries The cost of common reuse}\par
\vspace{2mm}
{\large From same-resident comparison to the sharp price of shared decisions}\par\vspace{4mm}
\includegraphics[width=\linewidth]{petals.pdf}
\subsection{Why must two connections disagree?}
Each vertex selects one neighbor. Agreement means that every choice is reciprocated. Each outer cycle contains an odd number of vertices, so the central switch would have to select all three bridges. The diagram shows an optimal compromise. The two short rust segments mark unreciprocated selections. Randomizing among three such configurations attains the prescribed probabilities at every endpoint.\par
\textbf{Inside a switch.} Six positive residents suffice for each reusable choice. A fourth product makes all three choices at once. It passes every basis reuse test, yet needs ten residents and fails on sums of inputs. Four return-path questions certify the wiring of this installation under a fixed-permutation promise.\par
\textbf{Across the network.} For arbitrary graphs of these switches, one weighted matching calculation prices both extra residents and broken comparisons. A common law also faces odd-set constraints. The final calculation distinguishes remembering one bit, choosing which bit to read later and releasing the entire answer.\par
\subsection{Scope}
Written proofs with finite Lean and native controls. These models require an anchored installation and a declared measurement interface. Computed replies cannot authenticate their physical source. The linked evidence ledger distinguishes peer results and new deductions. No priority claim.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['wire','product','cuts','petals','price','info','receipt']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    breaks={'Bank':[('Exact costs','product')],'Routing':[('Four positive launches',None)],
            'Panel':[('Sharpness and all','cuts')],'Network':[('An exact joint price','price')],
            'Information':[('Exact transfer','info')],'Receipt':[('Attainment and a reusable','receipt')]}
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
        if name=='Routing':
            body=body.replace(r'\clearpage',r'\par{\centering\includegraphics[width=.83\linewidth]{wire.pdf}\par}\clearpage',1)
        if name=='Network':
            body=body.replace(r'\clearpage',r"""
\subsection{Three graphs, two feasibility tests}
\begin{center}
\begin{tabular}{lrrr}
\toprule
Network & Odd edge sets & Perfect matchings & Minimum positive lanes\\ \midrule
Six-cycle & 2 & 2 & 36\\
Complete bipartite $K_{3,3}$ & 16 & 6 & 36\\
Three triangles and center & 8 & 0 & 64\\
\bottomrule
\end{tabular}
\end{center}
The first count follows by adding the binary cycle space to any odd solution. A spanning tree fixes the remaining bits once all non-tree bits are chosen. The last column permits basis-only reuse and enforces every wire equality. The triangle calculation is proved on page 10.
\clearpage""",1)
        size=r'\fontsize{9.6}{11.4}\selectfont'
        src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
