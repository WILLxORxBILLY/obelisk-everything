"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/fbc18bfffa2845d72262fab22e9ac8a419f4927d/new/paper-frontier/14/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 14 | The length of a hidden sign}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 14}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 14}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries The length of a hidden sign}\par
\vspace{2mm}
{\large Positive contacts, shared references and the cost of hidden order}\par\vspace{4mm}
\includegraphics[width=\linewidth]{map.pdf}
\fontsize{12.2}{15.1}\selectfont
\subsection{How long can an order sign hide?}
\textbf{Sharp for elementary contacts.} With even multiplicities, the greatest finite shortest negative length in dimensions 2, 4, 6 and 8 is respectively 8, 12, 20 and 20. From dimension ten onward it equals $8\lfloor(d+2)/4\rfloor$. The proof includes noncommuting grade actions.\par
\textbf{Which object can read it?} One working child realizes the long Checkpoint 13 ratio with signed updates and a matched read. Other installations require a joint test spanning every block. Grade-only experiments cannot force that observation.\par
\textbf{Other units of cost.} Whole calibrated roles admit a polynomial test length. A fixed recipient can block every negative return even on an odd actor cycle.
\subsection{Reading guide}
Pages 2--8 prove the sharp law. Pages 9--12 give the access experiment. Pages 13--15 derive the hit criterion. Pages 16--23 bound whole roles. Links distinguish written proofs, exact searches, kernel checks and binary replays.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','law','local','sectors','ring','child']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,layout in {
      'Length':[(1,'law'),(1,''),(1,'local'),(1,''),(1,''),(1,''),(1,'')],
      'Reference':[(1,''),(1,'child'),(1,'sectors'),(1,'')],
      'Hits':[(1,'ring'),(1,''),(1,'')],
      'Roles':[(1,'')]*4,
      'Permutation':[(1,'')]*4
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
