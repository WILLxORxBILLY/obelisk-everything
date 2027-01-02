"""Generate the portable reading edition from the pinned research notes."""
import json,re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/080f03890f9110de0051aafa06ed2a64c49b309a/new/paper-frontier/19/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 19 | Exterior rigidity and signed returns}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 19}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad A--D}\par\vspace{6mm}
{\fontsize{29}{33}\selectfont\bfseries Exterior rigidity and signed returns}\par
{\large What the six charts force in four dimensions, and what it costs to learn the maps}\par\vspace{5mm}
\includegraphics[width=\linewidth]{Returns.pdf}
\subsection{How to read the experiment}
Every listed walk begins and ends in a fixed frame. The three-step walks at grade 2 reveal only 63 of the 65 independent sign choices on charge one. In the final walk pictured here, the third step measures the last missing sign. A second instrument at grade 3 can replace this walk with a triangle if the frames have been aligned.\par
\textbf{A\quad Geometry.} Any real four-dimensional solution on the active charge-zero graph must preserve a complex structure up to sign. For 5,888 product signatures one quaternion factor can be rounded throughout the graph.\par
\textbf{B--C\quad Experiments.} Across both charges, 127 signed returns are necessary and sufficient to reconstruct all 4,473 active maps in tree coordinates. The two fixed stations require 384 transitions together.\par
\textbf{D\quad Source test.} The signed grade group loses the orientation reversal on every closed walk under the direct actor labeling.\par
{\small\color{teal}Four versus eight real dimensions remains open. The observation theorem presumes exact signed return maps. No physical reference is inferred.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Ties','Recovery','Returns']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name in ['Axis','Price','Loops','Sources']:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Axis':
            body+=r'\par\bigskip\includegraphics[width=\linewidth]{Ties.pdf}'
        if name=='Loops':
            body+=r'''\clearpage\subsection{Reading the recovery experiment}
The following plate traces the last independent sign at grade 2. It is invisible on every triangle at that root. All other free signs are held fixed.\par
\includegraphics[width=\linewidth]{Recovery.pdf}
\subsubsection{An exact pair of indistinguishable records}
Use the eight-index program of checkpoint 17 as a baseline. Reverse just the last chord sign among the measured inputs. Keep every tree edge fixed. When a face determines its fourth edge, take the XOR of the changes on the three known edges. Repeat in wave order until every edge has a value. The complete assignment changes 460 edges. It preserves all 7,170 commissioned squares of this charge and all 64 other return observations.\par
This is a pair of valid connections despite the size of the difference. Simply changing the measured chord and leaving all other edges untouched would violate a square. The closed record at grade 3 detects the propagated change, so moving one read suffices when that frame is aligned.\par
\subsubsection{Distinguishing noise from a changed sign}
The colored cells show exact parity. The height of a column counts newly determined edges. Neither gives a noise variance. The error control in the offline lab instead sums absolute coefficients along this decoding order, allowing the same input error to occur more than once. The resulting upper bound is conservative even for coherent perturbations.'''
        if name=='Sources':
            body=body.replace('What transfers from the signed bank','D · What transfers from the signed bank')
            body+=r'''\subsection{Proof status}
Lean checks 600 binary identities and four elementary lemmas. The geometric and optimality proofs use exact graph computations and written arguments. The native run uses supplied binary records and the published core stand-in. Its 171 generated statements were checked after removing one unused unresolved import.\par
\href{'''+base+r'''README.md}{Open the verification ledger and code.}'''
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
