"""Build the linked reading copy from the study chapters and plates."""
from pathlib import Path
from urllib.parse import unquote, quote
import os, re, subprocess, tempfile, shutil

here=Path(__file__).resolve().parent
repo=here.parents[1]
origin="https://github.com/WILLxORxBILLY/obelisk-everything/"
base="5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d"
branch="codex/entropy-geometric-frontier-20261228-5d1b7f0"
chapters=["README.md","history/README.md","Geometry.md","Realization.md",
          "crossing/README.md","native/README.md","Transfer.md","history/proofs.md",
          "formal/README.md","Verification.md"]
widths=iter([(31,69),(22,20,58),(19,24,57),(38,37,25),(42,58),(25,75),
             (35,10,21,13,21),(24,17,10,12,15,22),(31,69)])
def table(m):
    w=next(widths)
    raw=m[0].strip('|').split('|')
    assert len(w)==len(raw),m[0]
    return '|'+'|'.join('-'*d for d in w)+'|'

def chapter(name):
    f=here/name
    s=f.read_text().split('\n## Reproduce\n')[0] if name.startswith("history/") else f.read_text()
    s=s.split('\n## Reproducing the checks')[0].split('\n## Replay from this directory')[0]
    if name=="README.md":
        s=s[:s.index("**December")] + s[s.index("## Recovery"):]
        s=s.split('## How the pieces fit')[0]+s[s.index('## Remaining frontier'):]
        s=s.replace('# What a second crossing can still distinguish','# The open implication and three results')
        next(widths)
    if name=="native/README.md":
        s=re.sub(r"^\[Report\].*\n","",s,flags=re.M)
    def href(m):
        label,url=m.groups()
        if url.startswith("https://"): return m[0]
        target,mark,frag=url.partition("#")
        dest=(f.parent/unquote(target)).resolve() if target else f
        pin=branch if dest.is_relative_to(here) else base
        kind="tree" if target.endswith("/") else "blob"
        path=dest.relative_to(repo).as_posix()
        url=origin+kind+'/'+pin+'/'+quote(path)+mark+frag
        return '['+label+']('+url+')'
    s=re.sub(r'(?<!!)\[([^\]\n]+)\]\(([^)\n]+)\)',href,s)
    s=re.sub(r'```mermaid.*?```',lambda m:'![Dependency diagram](atlas/dependencies.png)',s,flags=re.S)
    s=re.sub(r'^\|[-:| ]+\|$',table,s,flags=re.M)
    s=s.replace('→',' to ')
    s=re.sub(r'`([A-Za-z0-9._-]{14,})`',lambda m:r'\nolinkurl{'+m[1]+'}',s)
    return s.strip()

header=r"""
\usepackage{fancyhdr,titlesec,xurl}
\definecolor{ink}{HTML}{112942}
\definecolor{lagoon}{HTML}{006E68}
\definecolor{steel}{HTML}{456076}
\AtBeginDocument{\hypersetup{urlcolor=lagoon,linkcolor=lagoon,pdftitle={What a second crossing can still distinguish}}}
\setlength{\headheight}{15pt}
\setlength{\parskip}{4pt plus 1pt}
\setlength{\emergencystretch}{4em}
\setlength{\LTpre}{5pt}
\renewcommand{\arraystretch}{1.15}
\setlength{\tabcolsep}{4pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\footnotesize\sffamily\bfseries\color{lagoon}OBELISK\quad / \quad ENTROPY AND GEOMETRY}
\fancyhead[R]{\footnotesize\sffamily\color{steel}DECEMBER 21\quad / \quad CONTINUATION}
\fancyfoot[L]{\footnotesize\sffamily\color{steel}RESEARCH RECORD \qquad 28 DEC 2026}
\fancyfoot[R]{\sffamily\bfseries\color{lagoon}\thepage}
\renewcommand{\headrulewidth}{0.3pt}
\titleformat{\section}{\sffamily\bfseries\Large\color{ink}}{\thesection}{0.7em}{}
\titleformat{\subsection}{\sffamily\bfseries\large\color{lagoon}}{\thesubsection}{0.7em}{}
\titleformat{\subsubsection}{\sffamily\bfseries\normalsize\color{ink}}{\thesubsubsection}{0.7em}{}
\AtBeginEnvironment{longtable}{\small\raggedright}
\clubpenalty=8000\widowpenalty=8000
\raggedbottom
"""
cover=r"""
\thispagestyle{empty}
{\sffamily\bfseries\color{lagoon}OBELISK \quad / \quad RESEARCH RECORD \hfill 28 DEC 2026\par}
\vspace{14mm}
{\sffamily\bfseries\color{ink}\fontsize{29}{33}\selectfont What a second crossing\\can still distinguish\par}
\vspace{5mm}
{\sffamily\large\color{steel}Entropy, comparison records and the counted crossing\par}
\vspace{8mm}
{\color{lagoon}\hrule height 1pt}
\vspace{4mm}
A balanced answer has one bit of comparison entropy everywhere on the upper disk.
A record at the center recovers it completely. A record at the rim hides it completely.
Which of these distinctions has to survive so that the next interaction can still be performed?
\vspace{6mm}
\setcounter{tocdepth}{1}
\tableofcontents
\vfill
{\sffamily\color{steel}\small December 21 reconstruction and continuation\par
Source links open the repository. The final chapter distinguishes checked statements, written derivations and unresolved evidence.\par}
"""
def build():
    os.chdir(here)
    os.environ.setdefault('SOURCE_DATE_EPOCH','1798416000')
    subprocess.run(['dot','-Tpng','-Gdpi=175','atlas/dependencies.dot','-o','atlas/dependencies.png'],check=True)
    source='```{=latex}\n'+cover+'```'+'\n\n'+ '\n\n'.join(('' if f=='Verification.md' else '\\clearpage\n\n')+chapter(f) for f in chapters)
    with tempfile.TemporaryDirectory(dir=os.getenv("WORKDIR")) as t:
        tmp=Path(t)
        hdr=tmp/'head.tex'
        hdr.write_text(header)
        args=['pandoc','-f','markdown+tex_math_dollars-implicit_figures-smart','-t','latex','-s',
              '--wrap=none','-H',hdr,'-V','papersize=a4','-V','geometry:margin=22mm',
              '-V','fontsize=10pt','-V','mainfont=Liberation Serif','-V','sansfont=Liberation Sans',
              '-V','monofont=DejaVu Sans Mono','-V','monofontoptions=Scale=0.79',
              '-V','colorlinks=true','-V','graphics=true','-V','linestretch=1.065']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        file=tmp/'book.tex'
        file.write_text(tex)
        for _ in range(2):
            run=subprocess.run(['xelatex','-interaction=nonstopmode','-halt-on-error','-output-directory='+str(tmp),file],
                               stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if run.returncode:
                print(run.stdout[-1250:])
                run.check_returncode()
        log=(tmp/'book.log').read_text()
        for match in re.finditer(r'Overfull .+|Missing character:.+|LaTeX Warning:.+',log):
            print(match[0])
            loc=re.search(r'lines? (\d+)',match[0])
            if loc: print(tex.splitlines()[int(loc[1])-1][:130])
        shutil.copyfile(tmp/'book.pdf','Report.pdf')

if __name__=="__main__":
    build()
