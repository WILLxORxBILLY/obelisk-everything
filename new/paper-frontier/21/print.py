"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/2743c08efa02959e467ac11adb78b78e9f655e59/new/paper-frontier/21/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 21 | One column, many cuts}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 21}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 21}\par\vspace{6mm}
{\fontsize{29}{32}\selectfont\bfseries One column, many cuts}\par
\vspace{2mm}
{\large A near-linear deficit and an unrestricted lower bound at dimension twelve}\par\vspace{2mm}
{\centering\fontsize{19}{23}\selectfont\bfseries\color{teal}
$B(d)=2d^2+O_\epsilon(d^{1+\epsilon})\qquad B(12)\ge145$\par}
\vspace{3mm}
\includegraphics[width=\linewidth]{braid.png}\par
{\small\color{ink}Nine path registers at dimension sixteen. The amber inner cut and cyan outer cut share one traffic budget. The vertical plane marks call 55.}\par
\vspace{2mm}
\includegraphics[width=\linewidth]{map.pdf}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','graph','life','scope','codes','history','nest','sweeps','matrix','strip','depth','short']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'braid.png').write_bytes((here/'braid.png').read_bytes())
    src=header
    for name,layout in {
      'Deficit':[(1,''),(1,'history'),(1,''),(1,'life'),(1,'strip'),(1,''),(1,'graph')],
      'Fork':[(1,'matrix'),(1,'depth'),(1,''),(1,'nest'),(1,''),(1,'sweeps'),(1,'scope'),(1,'codes')]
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
            if fig=='life':body+=r'\par{\small Dimension 16 at start 31. Green ends at first exit, blue begins at final entry. The vertical band shows one internal residence. Rows are ordered by first exit.}\par'
            if fig=='history':body+=r'\par{\small The ticks show the four payment types. Gold rules mark a carrier priority change. The cursor marks call 55 at dimension 16.}\par'
            if fig=='short':body+=r'\par{\small Dimension 24, start 659. Blue shows the window budget. Green shows the required distance. Each label counts short departures.}\par'
            if fig=='nest':body+=r'\par{\small The four gold bands are the selected nines. The lower row shows the nineteen inactive letters in their original relative order.}\par'
            if fig=='sweeps':body+=r'\par{\small The nineteen-round case is highlighted. The horizontal axis counts rounds completed. Zero lies on a separate baseline. The positive control recovered a 75-call solution for the test target.}\par'
            if fig=='strip':body+=r'\par{\small Each offset gives a simultaneous inequality. The full-period bound in blue uses all crossings with multiplicity $h$. Green uses only the measured window crossings and the near-place allowance.}\par'
            if fig=='depth':body+=r'\par{\small Green marks the active columns, orange the farthest compulsory actor. Below, each bar counts the new states at that search radius. The first meeting occurs at depth 63.}\par'
            if fig=="matrix":body+=r"\par{\small All eleven unit masks after 169 calls, their target and the zero difference matrix.}\par"
            if fig=='codes':body+=r'\par{\small Each filled circle is a negative reading. Columns are labeled by the initial guard in decimal.}\par'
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
