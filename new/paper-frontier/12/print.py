"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1d12ec8f8b2dcf1a70d57aca039f2ba00f1c910/new/paper-frontier/12/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 12 | What survives the next call?}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 12}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 12}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries What survives the next call?}\par
\vspace{2mm}
{\large Calibrated products, reversible transport and the price of a retained reference}\par\vspace{4mm}
\includegraphics[width=\linewidth]{map.pdf}
\subsection{How long must an installation be tested?}
\textbf{Three calls or six.} On the active rank-six packet a single nonconstant fair record survives the joint test. For quotient lifts one demanded unit edge suffices for a three-call cutoff. With all shortest lifts and connected unit demands the sharp cutoff doubles. A polynomial reachability test covers disconnected installations.\par
\textbf{One shared carrier.} A profile can remember both a residual distinction and part of a reversible meter. The same coordinates suffice for a unital calibrated product. Losing a role reference raises the meter price when the entire state must remain recoverable.\par
\textbf{Which answers are required?} An exact quantum advantage on a promised question disappears when a common transport can expose every pair. Requiring compulsory refusal also closes the gap.\par
\subsection{Evidence}
The formulas are conditional on supplied operations, controls and access. The linked proof ledger separates written arguments, finite exhaustions and Lean checks. No claim of physical attestation or publication priority.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','joint','mass','trace','delay','meter','conflict']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,layout in {
      'Carrier':[(1,''),(1,''),(1,'')],
      'Roles':[(1,'joint'),(1,''),(1,'mass'),(1,'trace'),(1,'')],
      'Wide':[(1,''),(1,'delay'),(1,'')],
      'Boundary':[(1,''),(1,''),(1,'meter'),(1,'')],
      'Contexts':[(1,''),(1,'conflict')]
    }.items():
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        parts=re.split(r'(?m)(?=^## )',md)
        title=parts.pop(0)
        parts[0]=title+parts[0]
        for num,fig in layout:
            text=''.join(parts[:num])
            parts=parts[num:]
            body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=text.encode()).decode()
            if fig:body+=r'\par{\centering\includegraphics[width=.92\linewidth]{'+fig+r'.pdf}\par}'
            size=r'\fontsize{11.1}{13.5}\selectfont'
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
