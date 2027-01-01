"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/6eaeab38dd85dc3de5df60c7a4adceaa410ca0df/new/paper-frontier/16/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 16 | When a sign survives}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 16}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 16}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries When a sign survives}\par
\vspace{2mm}
{\large Exact star tours and the final independent relation}\par\vspace{4mm}
\includegraphics[width=\linewidth]{rails.png}
\fontsize{12.2}{15.1}\selectfont
\subsection{A closed placement with an open question}
Every token in this nine-label model returns to its starting slot. Every pair exchanges once. This is a shortest simultaneous minus on the two-subset layer. The first theorem resolves every star size, including the extra cost of joining two disconnected crossing graphs.\par
\textbf{Beyond stars.} In the worst seven-actor example, twenty directions are present by call 20. A final dimension appears only at call 55. The sharp universal maxima in binary dimensions 4, 6 and 8 are 12, 28 and 55. The general polynomial bound leaves the growth rate open.\par
\subsection{Reading guide}
Begin with the tours or turn to the trace identity for the general case. The last section explains the spatial models, the limits on observation and what the executable checks certify.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','uniform','patch','maxima','ranks','sign','bill']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    (p/'rails.png').write_bytes((here/'rails.png').read_bytes())
    src=header
    for name,layout in {
      'Star':[(1,'uniform'),(1,''),(1,'patch'),(1,''),(1,'')],
      'Frontier':[(1,'maxima'),(1,''),(1,''),(1,''),(1,''),(1,'ranks'),(1,'sign'),(1,''),(1,''),(1,''),(1,'')],
      'Panel':[(1,''),(1,'')],
      'Reading':[(1,'bill'),(1,''),(1,'map')]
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
            size=(r'\fontsize{11.25}{13.7}\selectfont' if fig else r'\fontsize{12.3}{15.5}\selectfont')
            src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
        assert not parts

    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
