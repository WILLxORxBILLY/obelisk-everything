"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/76f5ade87307bee8fc3bea254b9c1f350fa0a613/new/paper-frontier/15/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 15 | What does a square remember?}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 15}
\fancyhead[R]{\footnotesize\sffamily\color{teal}1 JANUARY 2027}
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
{\fontsize{30}{34}\selectfont\bfseries What does a square remember?}\par
\vspace{2mm}
{\large An exact obstruction and a reusable signed controller}\par\vspace{4mm}
\includegraphics[width=\linewidth]{Controller.pdf}
\subsection{Reading guide}

\textbf{A\quad Nine returns.} The fourth-root repair fails on six letters. Two internal index bits recover all 378 negative returns on nine letters. Arbitrary prescribed signs reduce to a minimum alternating rank problem.\par
\textbf{B\quad One permanent record.} At nine letters, 188 independent bit readings suffice. Four probes per answer are sometimes necessary, including with nonlinear encoders.\par
\textbf{C\quad Five possible completions.} The first bank detects its missing direction. When the direction arrives the old triangle has to give way to a star. We compute the exact price of retaining evidence before this choice.\par
\smallskip
{\small\color{teal}Written proofs and finite certificates. The drawing shows the corrected nine-letter rule on the rank-eight chart centred at 55. The readout is a formal specification. No source authentication or measured phase is assumed.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Controller','Switch','Record','Scaling','Repair']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name in ['Closure','Memory','Completions']:
        md=(here/(name+'.md')).read_text()
        if name=='Completions':
            md=md.replace('Rich charts literally containing the face','Group').replace('Independent additions','Count')
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('⅔',r'$2/3$').replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Memory':
            body=body.replace(r'\subsection{Theorem 4',r'\par\medskip\includegraphics[width=\linewidth]{Record.pdf}\clearpage\subsection{Theorem 4')
        if name=='Completions':
            body=body.replace(r'\subsection{Theorem 5',r'\par\medskip\includegraphics[width=\linewidth]{Switch.pdf}\clearpage\subsection{Theorem 5')
        if name=='Closure':
            body+=r'\par\bigskip\includegraphics[width=\linewidth]{Scaling.pdf}\par{\small\color{teal}The bars bound the maximum of the minimum number of internal index bits. Six letters are exact by enumeration. From seven onward the lower endpoint counts alternating forms and the upper endpoint uses full dimension. Dots give feasible uniform-minus costs, proved optimal through nine.}'
        if name=='Memory':
            body+=r'\par\bigskip\includegraphics[width=\linewidth]{Repair.pdf}\par{\small\color{teal}Each extra letter in the first position completes triangle 12, the second completes triangle 34. Together the two triangles form a nine-face torus. These are repairs of the full binary scalar table. For known affine shifts first subtract the commutator.}'
        if name=='Completions':
            body+=r'''\bigskip\subsection{Evidence and limits}
\textbf{Grade test.} The two fixtures construct the reversed passes and compare both turn orders on the nine faces in E and U. They also check all 15 or 36 named edge grades of the completed charts. No physical sign is read.\par
\textbf{Force and deletion.} On 256 supplied rows the ninth scalar answer equals the XOR of the other eight. Deleting coordinate $j$ gives least twins $0,2^j$. The compressed answer loses the first input on cases 0 and 3. On all 45 and 378 faces the corrected shift comparison is forced true. Without the correction, least false and true cases are 0 and 30 or 0 and 168.\par
\textbf{Replay.} The Rust interpreter uses the published stand-in core. The independent evaluator confirms 34 judgments. Native replay also inverts every judgment separately. Lean checks 236 generated statements after removing one unresolved unused import, StandardComplexity. The seven standalone lemmas check local identities and arithmetic, including the matching allocation. The all-size structural theorems are written proofs.\par
\textbf{Physical limit.} Any system permitting the complete accessible apparatus to be replaced by an equal copy preserves every internal reply. Independently, central reversal of a single route can be invisible to all grade and conjugation readings. An internally consistent sign controller alone resolves neither ambiguity.\par
\smallskip\href{'''+base+r'''README.md}{Pinned proof ledger, source files and exact replay instructions}'''
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
