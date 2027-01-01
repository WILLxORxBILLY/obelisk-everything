"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/191fd8e3d1891906453ceba2ed62f76efc9b71eb/new/paper-frontier/13/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 13 | Six calls and a hidden sign}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 13}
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
\allowdisplaybreaks
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 13}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries Six calls and a hidden sign}\par
\vspace{2mm}
{\large Disconnected roles, the nonlinear record and the price of comparing orders}\par\vspace{4mm}
\includegraphics[width=\linewidth]{map.pdf}
\fontsize{12.2}{15.1}\selectfont
\subsection{What can a short test certify?}
\textbf{Six calls suffice for the record.} Even on disconnected networks, the first failure of the fair quadratic record must occur within six calls when one unit edge is required. A five-role obstruction attains both limits.\par
\textbf{No fixed depth certifies the literal order.} For every even $k\ge4$ there are $k$ calibrated roles whose two orders agree on every conjugation and use the same letters. They differ by a sign. The shortest negative closed word has exactly $2k$ calls.\par
\textbf{One carrier.} The smallest member of this family uses 16 comparison coordinates, or 24 with the reversible six-slot meter. A common physical route comparison remains an independent obligation.
\subsection{Evidence}
Written proofs, exact enumerations, Lean checks and native binary replays are distinguished in the linked ledger. No occurrence law, probability, physical reference or priority claim is assumed.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','six','phase','cross','square','mass','fold']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,layout in {
      'Six':[(1,''),(1,''),(1,'six'),(1,'')],
      'Sign':[(1,'cross'),(1,''),(1,'phase'),(1,''),(1,'')],
      'Experiment':[(1,''),(1,'square'),(1,'mass'),(1,'fold'),(1,'')],
      'Ledger':[(1,''),(1,''),(1,'')]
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
            if fig:body+=r'\par{\centering\includegraphics[width=.99\linewidth]{'+fig+r'.pdf}\par}'
            size=r'\fontsize{12.2}{15.1}\selectfont'
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
