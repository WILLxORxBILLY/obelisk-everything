"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d86234ef4265cd10df93eb1eb6c20c524f5f216/new/paper-frontier/17/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 17 | The hidden cost of a return}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 17}
\fancyhead[R]{\footnotesize\sffamily\color{teal}1 JANUARY 2027}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 17}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries The hidden cost of a return}\par
\vspace{2mm}
{\large Sharp quadratic growth and the exact maximum in dimension ten}\par\vspace{4mm}
\begin{minipage}{.47\linewidth}\includegraphics[width=\linewidth]{volume.png}\end{minipage}\hfill
\begin{minipage}{.48\linewidth}
{\fontsize{33}{39}\selectfont\sffamily\bfseries\color{teal}75 calls}\par
{\large Two nine-actor examples restore every live grade. Any family that spans all loop signs must include a word at least this long.}\par\vspace{3mm}
{\Large\bfseries $B(d)=\Theta(d^2)$}\par
{\large A rank-one residual can force a full path of binary labels through a single entrance. A six-root reduction and a separate token presentation give a matching upper order.}\par
\end{minipage}
\vspace{4mm}
\includegraphics[width=\linewidth]{map.pdf}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','probes','frontier','core','cut','flat','repair','chord','sectionA','sectionB','traffic','scaling']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'volume.png').write_bytes((here/'volume.png').read_bytes())
    src=header
    for name,layout in {
      'Growth':[(1,'scaling'),(1,''),(1,'core'),(1,'cut'),(1,'repair'),(1,'flat'),(1,''),(1,''),(1,'chord'),(1,''),(1,'traffic')],
      'Ten':[(1,'sectionA'),(1,''),(1,''),(1,''),(1,'frontier'),(1,'sectionB')],
      'Reading':[(1,''),(1,''),(1,'probes')]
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
            size=(r'\fontsize{10.95}{13.1}\selectfont' if fig else r'\fontsize{11.9}{14.6}\selectfont')
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
