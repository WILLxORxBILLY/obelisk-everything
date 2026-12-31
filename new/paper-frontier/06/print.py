"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/f4d0950e60bb1c06838deeb66e348c0086cbc27b/new/paper-frontier/06/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 06 | Beyond the degree threshold}}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad X7--X11}\par\vspace{6mm}
{\fontsize{33}{36}\selectfont\bfseries Beyond the degree threshold}\par
\vspace{2mm}
{\large Repeated labels, endpoint histories and the cost of phase sampling.}\par\vspace{4mm}
\includegraphics[width=\linewidth]{walk.pdf}
\subsection{Reading guide}
\textbf{X7 and X8\quad Circuit tests.} At the interior saddle the joint minor map pays $\exp((0.55225434\ldots+o(1))N)$ in RMS norm. An exact slot filter has a sharp movement bound. Both results delimit methods. The unrestricted circuit threshold remains open.\par
\textbf{X9\quad The sealed walk.} Every invisible pairing difference on $n$ bins becomes visible to endpoint profiles within $n-2$ ticks. The first tick separates the original two preparations. The second ties them again.\par
\textbf{X10\quad A positive law.} One complex observable recovers all matching orders at one coupling. On typical critical inputs this estimator has exponential second moment even with optimized coupling.\par
\textbf{X11\quad Accuracy.} Directed finite bounds separate the tie in exponential rates from equality of the two masses. Gaussian entry noise has a different precision scale from amplitude calibration.\par
\smallskip
{\small\color{teal}The results are written derivations. Formal and computational checks have the limited scope recorded in the linked evidence. No claim of priority or physical implementation.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['cost','walk','noisePlot','wilson']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,fig in [('Transfer','cost'),('Slots',None),('Walk',None),('Wilson','wilson'),('Precision','noisePlot')]:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if fig=='wilson':
            tag=r'\subsection{Example used in the plate}'
            assert tag in body
            body=body.replace(tag,r'\clearpage'+tag+r'\par\includegraphics[width=.98\linewidth]{wilson.pdf}')
            body+=r'''
\subsection{Which resource is being priced?}
\textbf{Cell masses.} A real signed difference can be supplied by two positive preparations. The common mass price is half the entrywise absolute sum. With mass one and no gain, the normalized response is uniformly close to one.\par
\textbf{Sealed evolution.} To distinguish the two half-mass preparations in the cover example, read a vertical cut after six ticks. The maximum first gap is $10/4096$. A history of cuts through tick eight suffices for every pair on those ten bins.\par
\textbf{Phase instrument.} The square example here has a direct exact formula. The matching polynomial of each block is $1+2a^2N^2 z^2$ since the signed linear term cancels. Multiply over $N/2$ blocks and divide each order-$j$ coefficient by $(2N)_j$ before summing. This gives an inexpensive independent reference even when the phase estimator is costly.\par
\textbf{Arithmetic circuits.} The Xu experiment instead tests one polynomial on a specified Gaussian input law. It does not assign unit cost to sampling the phase law, a permanent derivative, or an unbounded computation on a measured history.
'''
        elif fig:
            i=body.find('\n\n',body.find(r'\section{'))
            body=body[:i]+r'\par\includegraphics[width=.98\linewidth]{'+fig+'.pdf}'+body[i:]
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
