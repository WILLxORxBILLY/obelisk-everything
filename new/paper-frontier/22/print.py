"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/d17df55d4617c2b081f93a82d8fc6af2edd03f94/new/paper-frontier/22/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 22 | The price of a missing turn}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 22}
\fancyhead[R]{\footnotesize\sffamily\color{teal}2 JANUARY 2027}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''README.md}{Evidence and reproducible artifacts}}
\titleformat{\section}{\raggedright\fontsize{18}{21}\selectfont\bfseries\sffamily\color{ink}}{}{0pt}{}
\titleformat{\subsection}{\large\bfseries\sffamily\color{teal}}{}{0pt}{}
\titleformat{\subsubsection}{\bfseries\sffamily\color{red}}{}{0pt}{}
\setlength{\parindent}{0pt}\setlength{\parskip}{4pt plus 1pt minus 1pt}
\setlength{\emergencystretch}{2em}
\setlength{\headheight}{15pt}
\linespread{1.035}\sloppy
\setcounter{secnumdepth}{0}
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
\newcommand{\tightmath}{\small}\widowpenalty=10000\clubpenalty=10000
\raggedbottom
\allowdisplaybreaks
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 22}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries The price of a missing turn}\par
\vspace{2mm}
{\large Positive production, observable signs and closed frame transport}\par\vspace{2mm}
{\centering\fontsize{19}{23}\selectfont\bfseries\color{teal}
$7\ \mathrm{turns}\qquad 5\ \mathrm{layers}\qquad 37\ \mathrm{products}$\par}
\vspace{3mm}
\textbf{Fixed roster.} The hard twelve-dimensional example now costs between 149 and 169 calls. Exact completion through 129 calls outside the silent subgroup costs 169. The unrestricted optimum remains open.\\[2pt]
\textbf{Observation.} The live coherent polar signal vanishes. Two stable invocations with an off-sheet probe recover the missing bit. Fresh hidden calibration can erase it.\\[2pt]
\textbf{Prepared roster.} Seven is the exact dispatch minimum. The 37 positive products below attain the optimal depth five on Sparse A.\\[3pt]
\includegraphics[width=\linewidth]{stock.png}\par
{\small\color{ink}Sparse A. Each node is an actual binary grade. Horizontal position gives production depth. Gold indicates a dispatched grade. The product count is a witness. Both turn count and depth at seven are optimal.}\par
\vspace{4mm}
\includegraphics[width=\linewidth]{matrix.pdf}
{\small\color{ink}All eleven unit guards, in order from bit zero. Every column agrees after seven turns.}\par
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['grid','strip','matrix','growth','map','echo','joins']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'stock.png').write_bytes((here/'stock.png').read_bytes())
    src=header
    for name,layout in {
      'Stock':[(1,'map'),(1,''),(1,'matrix'),(1,''),(1,'growth')],
      'Access':[(1,''),(1,'strip'),(1,''),(1,''),(1,'grid')],
      'Echo':[(1,''),(1,''),(1,'echo')],
      'Splice':[(1,'joins'),(1,''),(1,''),(1,''),(1,'')]
    }.items():
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        parts=re.split(r'(?m)(?=^## )',md)
        title=parts.pop(0)
        parts[0]=title+parts[0]
        for num,fig in layout:
            text=''.join(parts[:num])
            parts=parts[num:]
            body=sp.check_output(['pandoc','--no-highlight','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=text.encode()).decode()
            if fig=='strip': body+=r'\par{\small Start zero. Top, the linear and polar coefficients. Below, the three polar matrices. The last one vanishes.}\par'
            if fig=='grid':body+=r'\par{\small Step three. The colored marks give accessible contexts. Together steps two and three cover all six.}\par'
            if fig=='growth':body+=r'\par{\small The two work curves use different dispatch permissions. Depth assumes retained products and free label fanout.}\par'
            if fig:body+=r'\par{\centering\includegraphics[width=.99\linewidth]{'+fig+r'.pdf}\par}'
            size=(r'\fontsize{10.95}{13.1}\selectfont' if fig else r'\fontsize{11.55}{14.1}\selectfont')
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
