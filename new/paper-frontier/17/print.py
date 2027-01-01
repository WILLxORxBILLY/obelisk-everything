"""Generate the portable reading edition from the pinned research notes."""
import json,re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/e095464c745b125f340ee3d53cbda4a309972d0b/new/paper-frontier/17/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 17 | One controller for every target}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 17}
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
{\fontsize{30}{34}\selectfont\bfseries One controller for every target}\par
\vspace{2mm}
{\large Sharp reversible state cost on six rank-eight charts}\par\vspace{4mm}
\includegraphics[width=\linewidth]{Exchange.pdf}
\subsection{The result}
\textbf{Eight indices plus sign are necessary and sufficient.} A common table takes the transition grades and current state alone. Removing the chart costs exactly one additional index bit relative to the best controller on each fixed chart. The union contains 19,120 distinct exchange squares.\par
\textbf{Why six cannot work.} On 29 squares the 57 alternating edge sums vanish over the integers. The total weight is three. The resulting contradiction forces even the dimension of a real orthogonal realization to be divisible by four.\par
\textbf{Why four cannot work.} Anticommuting triples restrict the possible changes of frame. The only surviving nontrivial binary twist fails at grade 6. The remaining affine tags fail all 1,240 normalized cases.\par
{\small\color{teal}A computer-assisted theorem for signed exchange. No physical phase readout is assumed. The diagram shows one computed example.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Exchange','Witness','Exclusion']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name in ['Construction','Dimension','Four']:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Construction':
            d=json.loads((here/'upper.json').read_text())
            cells=[str(a)+' & '+str(x)+' & '+str(y)+' & '+str(f)+' & '+str(d['anchors'][a])for a,(x,y,f)in d['table'].items()]
            body+=r'''\subsection{The entire program}
The columns in each block are actor, index shift, incoming character, grade mask and equivalent comparison anchor. Each integer encodes a binary mask with the low bit first. The blank entries have no meaning.\par
\vspace{2mm}
{\small\ttfamily\setlength{\tabcolsep}{4pt}\renewcommand{\arraystretch}{1.16}\centering
\begin{tabular}{rrrrr@{\hspace{6mm}}rrrrr@{\hspace{6mm}}rrrrr}
\toprule
$a$ & $x$ & $y$ & $f$ & $h$ & $a$ & $x$ & $y$ & $f$ & $h$ & $a$ & $x$ & $y$ & $f$ & $h$ \\
\midrule
'''
            body+='\n'.join(' & '.join((cells+[' & & & & ']*2)[i::24])+r' \\' for i in range(24))
            body+=r'''\bottomrule\end{tabular}\par}'''
        if name=='Dimension':
            body=body.replace(r'\subsubsection{The integer',r'\clearpage\includegraphics[width=\linewidth]{Witness.pdf}\par\subsubsection{The integer')
        if name=='Four':
            body+=r'''\par\medskip\includegraphics[width=\linewidth]{Exclusion.pdf}
\subsection{Proof status}
The Python replay checks every finite reduction. Lean verifies the instantiated sign equations, grouped integer sums and local identities. A native circuit using supplied settings passes the nine judgments on the fixture. The interpreter uses the published core stand-in and the generated Lean certificate is checked after removal of one unused unresolved import. The full lower bound is a written proof with executable checks.\par
\href{'''+base+r'''README.md}{Open the pinned source and verification ledger.}'''
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
