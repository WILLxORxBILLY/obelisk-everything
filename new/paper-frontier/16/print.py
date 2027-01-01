"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a2a2f87b7cdb3eba883baf731a3cda4df7d51bc/new/paper-frontier/16/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 16 | The price of exchange}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 16}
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
{\fontsize{30}{34}\selectfont\bfseries The price of exchange}\par
\vspace{2mm}
{\large Optimal reversible control on the original grades and beyond}\par\vspace{4mm}
\includegraphics[width=\linewidth]{Junction.pdf}
\subsection{Reading guide}

\textbf{A\quad Two bits suffice for every pair chart.} Tracking an endpoint changes the asymptotic cost. For $k$ moving endpoints the stable minimum is $2^k$ indices except at four, where a signed correction reduces it to eight.\par
\textbf{B\quad One table, six charts.} Endpoint names disagree at grade 216. The construction passes all 16,800 signed input tests across the six panels. A separate result handles the complementary representatives in early U8.\par
\textbf{C\quad Hard prescriptions.} Changing the signs requested on the same squares can require quadratically many index bits. An ordered sequence of triangle loops gives an exact lower bound and a matching construction.\par
\smallskip
{\small\color{teal}The diagram contrasts the local contradiction with a signed return calculated by a shared table. These are reversible specifications. They supply neither a physical sign read nor historical authentication.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Routes','Junction','Triangles','Fold']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name in ['Size','Grades','Hard']:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('⅔',r'$2/3$').replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Size':
            body=body.replace(r'\subsection{Theorem 2',r'\par\medskip\includegraphics[width=\linewidth]{Routes.pdf}\par{\small\color{teal}Four occupied positions. In both orders the reduced index is 3. The sign differs. The rightmost mask bit is the first sorted slot.}\par\subsection{Theorem 2')
        if name=='Grades':
            body=body.replace(r'\subsection{Theorem 4',r'\par\bigskip\includegraphics[width=\linewidth]{Fold.pdf}\par{\small\color{teal}The failure is visible on a single two-move comparison with starting grade 1. Each row shows the resulting grade, the eight comparison bits, index and sign. At the common terminal grade 32 the uncorrected signs agree. The corrected signs disagree while the two corrected indices agree.}\clearpage\subsection{Theorem 4')
        if name=='Hard':
            body=body.replace(r'\subsubsection{A sharp schedule',r'\par\medskip\includegraphics[width=\linewidth]{Triangles.pdf}\par{\small\color{teal}Rows test the factors shown by columns. The first differing factor changes sign. All later factors commute with its test.}\subsubsection{A sharp schedule')
            body+=r'''\subsection{Evidence and scope}
The Rust interpreter and independent evaluator each verified 16 judgments on the two fixtures. Inverting any judgment individually caused rejection. Lean checked 218 generated statements after removal of the unresolved unused StandardComplexity import. The interpreter uses the published core stand-in. The signed registers and settings are declared inputs. The structural arguments in this report are written proofs. The four-slot permutation identities were checked by Lean reduction without axioms.\par
\href{'''+base+r'''README.md}{Open the pinned proof ledger and reproducible source.}'''
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
