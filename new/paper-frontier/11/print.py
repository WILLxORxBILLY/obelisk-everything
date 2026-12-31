"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/53b6c2f29ca1c6780596f07c4ef885004e13d3e8/new/paper-frontier/11/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,array,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 11 | One frame, many demands}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 11}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 11}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries One frame, many demands}\par
\vspace{2mm}
{\large Extension, assembly and the cost of answering incompatible questions}\par\vspace{4mm}
\includegraphics[width=\linewidth]{map.pdf}
\subsection{Can the cheapest local choices coexist?}
\textbf{Overlapping spaces.} Each of three products agrees with some ambient frame in every pair. No frame can realize all three, even if arbitrary extra dimensions are available. The obstruction first occurs at rank five. An exact parity and rank test supplies a construction whenever one exists.\par
\textbf{Shared answers.} Three users of a bit suffice for NP-complete assembly with identical positive switches. On a cyclic family an eight-state calculation gives the exact price. At nine sites, one bad switch and one disagreement can be strictly cheaper than either pure repair.\par
\textbf{One apparatus.} Both models give six possible histories. Their actual questions distinguish three prices. Choose a measurement later, issue an unrestricted string now, or report one legal history. The first preserves strictly more matched weight than either simultaneous strategy at one-fifth error.\par
\subsection{Reading the evidence}
These are mathematical implementation criteria under stated access assumptions. The native experiments and Lean checks have narrower scope. Source links open the proof inputs, programs and evidence ledger. No external priority claim.
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['map','charts','overlap','ring','front','audit','table','survive','instrument']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    breaks={'Glue':[('Two charts and the price','overlap'),('A minimal three','charts')],
            'Assembly':[('Where polynomial',None),('The cyclic family','ring'),('Nine switches','front')],
            'Audit':[('A joint audit','audit'),('Acquisition with',None)],
            'Receipt':[('The sequential check','table')],
            'Delayed':[('Chart questions',None)]}
    for name,subs in breaks.items():
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        for sub,fig in subs:
            start=body.index(sub)
            i=body.index('\n\n',start)
            if fig:
                body=body[:i]+r'\par\includegraphics[width=.94\linewidth]{'+fig+'.pdf}'+body[i:]
            cut=body.rfind(r'\hypertarget',0,start)
            if cut<0 or start-cut>250:cut=max(body.rfind(r'\subsection',0,start),body.rfind(r'\subsubsection',0,start))
            if cut>0:body=body[:cut]+r'\clearpage'+'\n'+body[cut:]
        def plate(fig,width='.89'):
            return r'\par{\centering\includegraphics[width='+width+r'\linewidth]{'+fig+r'.pdf}\par}'
        if name=='Audit':
            body+=r"""
\subsection{A finite witness to false acceptance}
In the nine-site repair with no triples the original full tensor is a frame. The original rejection probability is exactly zero. Two wires disagree and each has two unequal incidence pairs. A single uniform trial on the enlarged object misses with probability $(37/64)^4$. Directly comparing the endpoints is deterministic once the bits are known.
"""
        if name=='Delayed':
            body=body.replace(r'\clearpage',plate('survive','.91')+r'\clearpage',1)
        if name=='Delayed':
            body+=plate('instrument','.78')
        size=r'\fontsize{9.6}{11.4}\selectfont'
        if name in ['Glue','Assembly','Audit']:
            size=r'\fontsize{10.5}{12.65}\selectfont'
        src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
