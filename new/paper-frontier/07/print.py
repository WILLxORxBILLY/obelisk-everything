"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/853413684fbf5710044da9d865f32e698d7960b3/new/paper-frontier/07/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 07 | The price of a comparison}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 07}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad 07}\par\vspace{6mm}
{\fontsize{32}{35}\selectfont\bfseries The price of a comparison}\par
\vspace{2mm}
{\large Exact row prices, a sharp stability law and the physical limits of a spin projection.}\par\vspace{5mm}
\includegraphics[width=\linewidth]{triple.pdf}
\subsection{How to read these results}
\textbf{I\quad Permanent.} The minimum at one chosen triple is attained by a norm. The minimizing norm depends on the triple. A three-by-three counterexample rules out a single least factor. The same distinction matters when one insists on keeping every other row below Nguyen's original bound.\par
\textbf{II\quad Quantum entropy.} A physical ensemble with the same means as the canonical one can attain its Holevo cost without admitting a channel to those canonical states. The five signed questions give both an exact real implementation and a sharp complex obstruction.\par
\textbf{III\quad Access.} A reversible four-edge encoding preserves two spin directions. The loop, a proper marginal and a timed sensor report different amounts of information.\par
\smallskip
{\small\color{teal}Written arguments for review. Lean checks cover specified algebraic and finite steps. The online ledger gives source locations, the exact hypotheses, interactive figures and replay commands. No priority or hardware claim.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['triple','stability','area','channel','quantum/spin','sensors/access']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(Path(name).name+'.pdf')))
    src=header
    for name,fig in [('Audit',None),('Modulus','stability'),('Triple',None),('quantum/Spin','area'),('quantum/Equality',None),('quantum/Chirality','spin'),('channels/Channel',None),('channels/Price','channel'),('sensors/README','access')]:
        md=(here/(name+'.md')).read_text().split('## Checks and scope')[0]
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base+name+'.md',m[1])+')',md)
        md=md.replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if fig:
            i=body.find('\n\n',body.find(r'\section{'))
            body=body[:i]+r'\par\includegraphics[width=.95\linewidth]{'+fig+'.pdf}'+body[i:]
        breaks={'Triple':['Minimal conflict'], 'quantum/Chirality':['Exact price for a split'], 'channels/Channel':['Reconstructing the five'], 'channels/Price':['2. Why a two','5. If the output','7. Retention'], 'sensors/README':['Sharp timed acquisition'], 'quantum/Spin':['Conditional theorem and']}
        for sub in breaks.get(name,[]):
            start=body.index(sub)
            cut=body.rfind(r'\hypertarget',0,start)
            if cut<0 or start-cut>250:cut=body.rfind(r'\subsection',0,start)
            if cut>0:body=body[:cut]+r'\clearpage'+'\n'+body[cut:]
        if name=='sensors/README': body=body.replace(r'\textbf{General access test.}',r'\clearpage \textbf{General access test.}')
        size=r'\fontsize{9.4}{11.0}\selectfont' if name in ('quantum/Equality','quantum/Spin','sensors/README','channels/Price') else ''
        src+=r'\clearpage'+'\n'+r'\begingroup'+size+'\n'+body+'\n'+r'\endgroup'
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
