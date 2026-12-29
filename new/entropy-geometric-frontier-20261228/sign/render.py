"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "The exact entropy cost of four signs").replace("DECEMBER 21","SIGN COST")
header=header.replace("28 DEC 2026","29 DEC 2026")
header=r"\usepackage{longtable}"+header
header+=r"""
\usepackage{tikz}\definecolor{ember}{HTML}{B64C25}
\titleformat{\section}{\sffamily\bfseries\huge\color{ink}}{\thesection}{0.7em}{}
\titleformat{\subsection}{\sffamily\bfseries\Large\color{ink}}{\thesubsection}{0.7em}{}
\titleformat{\subsubsection}{\sffamily\bfseries\large\color{lagoon}}{\thesubsubsection}{0.7em}{}
"""
def plate(body):
    return r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={text=ink,font=\sffamily\small}]
""" + body + r"""
\end{tikzpicture}
\end{center}
"""


def title(text,ht):
    return rf"\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,{ht}) {{{text}}};"+'\n'

from math import log2, sqrt

tau = .4614374756699076
def eta(x):
    return -x*log2(x) if x > 0 else 0.

def binary(x):
    return eta(x)+eta(1-x)

def branch_b(b):
    return 4+binary(b)/2

def branch_a(b):
    u=min(b,1-b)
    return branch_b(b)+(eta(1+u)+eta(1-2*u)+eta(u))/4

def stroke(start,end,count,point,col,width=1.35):
    dots=[point(start+(end-start)*k/count) for k in range(count+1)]
    return rf"\draw[{col},line width={width}pt,line join=round] "+'--'.join(dots)+';\n'

def main_plot():
    t=title("LEAST POPULATION ENTROPY AT EACH BIAS MAGNITUDE",9.6)
    t+=r"""
\fill[ember!9] (7.9811,1.65) rectangle (9.0189,8.8);
\foreach \y/\w in {1.65/4.0,2.95/4.1,4.25/4.2,5.55/4.3,6.85/4.4,8.15/4.5}{
 \draw[steel!24] (1.75,\y)--(15.25,\y);
 \node[text=steel,anchor=east] at (1.57,\y) {\w};}
\draw[steel] (1.75,8.82)--(1.75,1.65)--(15.25,1.65);
\foreach \x/\w in {1.75/0,5.125/{.25},8.5/{.5},11.875/{.75},15.25/1}
 \node[text=steel] at (\x,1.25) {\w};
\node[rotate=90,text=steel] at (.32,5.3) {Entropy in bits};
\draw[steel,dashed] (11.296,1.65)--(11.296,7.32);
\node[anchor=east,align=right] at (11.02,4.7) {Equilibrium\\$4.436215$};
\node[anchor=east,align=right,text=ember] at (7.54,6.04) {$4.405639$};
\draw[ember,->] (7.47,6.04)--(8.44,6.84);
\node[text=steel] at (8.5,.62) {Conditional bias magnitude $\beta$};
\node[anchor=west,text=lagoon] at (.05,-.06) {B \quad Flanks};
\node[anchor=west,text=ember] at (5.4,-.06) {A \quad Central interval};
\node[anchor=east] at (15.4,-.06) {$\beta = \sqrt{1-r^2}$};
"""
    for l,h,fn,col in [(0,tau,branch_b,"lagoon"),(tau,.5,branch_a,"ember"),
                      (.5,1-tau,branch_a,"ember"),(1-tau,1,branch_b,"lagoon")]:
        t+=stroke(l,h,150,lambda b:f"({1.75+13.5*b:.5f},{1.65+13*(fn(b)-4):.5f})",col,1.65)
    t+=r"\fill[ink] (11.296,7.3208) circle(.105);"
    return plate(t)

def annulus():
    t=title("THE BALANCED DISK, DRAWN BY RADIUS",6.93)
    t+=r"""
\filldraw[fill=lagoon!7,draw=steel] (3.27,3.22) circle(2.97);
\draw[ember!85,line width=3.77pt] (3.27,3.22) circle(2.5687);
\draw[lagoon,dashed,line width=1.15pt] (3.27,3.22) circle(2.1001);
\fill[ink] (3.27,3.22) circle(.055);
\draw[ink,->] (3.27,3.22)--(6.24,3.22);
\node[above,text=ink] at (4.55,3.22) {$r$};
\node[anchor=west,text=lagoon] at (7.2,5.54) {Dashed equilibrium circle};
\node[anchor=west] at (7.2,4.78) {$r=1/\sqrt{2}$ \quad Family B};
\node[anchor=west,text=ember] at (7.2,3.58) {Annulus where A wins};
\node[anchor=west] at (7.2,2.83) {$0.842586 \lesssim r\lesssim 0.887173$};
\node[anchor=west,text=steel,align=left] at (7.2,1.16) {Each ring has one radius.\\No physical angle or density\\is assigned.};
"""
    return plate(t)

def matching():
    return plate(title("THE SIX MATCHING CONDITIONS BETWEEN FOUR BLOCKS",6.7)+r"""
\draw[lagoon,thick] (1.2,5.35)--(5.55,5.35) (1.2,1)--(5.55,1);
\draw[ember,thick] (1.2,1)--(1.2,5.35) (5.55,1)--(5.55,5.35);
\draw[steel,dashed,thick] (1.2,1)--(5.55,5.35) (1.2,5.35)--(5.55,1);
\foreach \x/\y/\n in {1.2/5.35/00,5.55/5.35/01,1.2/1/10,5.55/1/11}
 \node[draw=ink,fill=white,minimum size=11mm,circle] at (\x,\y) {$\n$};
\node[anchor=west,text=lagoon] at (7.2,5.48) {Horizontal \quad $d=01$};
\node[anchor=west,text=ember] at (7.2,4.65) {Vertical \qquad $d=10$};
\node[anchor=west,text=steel] at (7.2,3.82) {Diagonals \quad $d=11$};
\node[anchor=west,align=left] at (7.2,1.85) {Each vertex fixes $x$.\\It includes both $z$ values and\\both possible answers $w$.};
""")

def masses():
    t=title("MASSES PER PAIR OF RECORDS, IN SIXTEENTHS OF THE FULL LAW",6.8)
    for b,family,y in [(1/sqrt(2),'B',5.04),(9/19,'A',3.03),(.5,'A',1.02)]:
        a=([1,1,b,b,1-b,1-b] if family=='B' else [1+b,1-2*b,b,b,b,1-b,1-b])
        desc={1/sqrt(2):'1/\\sqrt2',9/19:'9/19',.5:'1/2'}[b]
        t+=rf"\node[anchor=west] at (0,{y}) {{{family}\ \ $\beta={desc}$}};"
        x=3.8
        for v in sorted(a,reverse=True):
            if v <= 0:continue
            h=x+2.8*v
            col='lagoon' if family=='B' else 'ember'
            t+=rf"\filldraw[draw=white,fill={col}!{round(27+42*v)}] ({x},{y-.38}) rectangle ({h},{y+.38});"
            if v>.24:
                label=f"{v:.3f}" if v>.40 else f"{v:.2f}"
                t+=rf"\node[font=\sffamily\footnotesize] at ({(x+h)/2},{y}) {{{label}}};"
            x=h
        t+=rf"\node[anchor=west,text=steel,font=\sffamily\footnotesize] at (3.65,{y-.78}) {{{sum(v>0 for v in a)} responses per block, four blocks in all}};"
    return plate(t)

def full():
    t=title("THE SIGN PENALTY AT THE HISTORICAL EQUILIBRIUM",10.92)
    t+=r"""
\draw[steel!25] (.08,10.46)--(15.28,10.46);
\node[anchor=west,text=steel] at (.05,9.85) {In both laws};
\node[anchor=west] at (.05,9.03) {$d=0\qquad r^2=1/2\qquad H(X\mid R)=0.600876\ldots$ bits};
\node[anchor=west,text=lagoon] at (.05,7.9) {Negative product};
\node[anchor=west] at (.05,7.13) {Only the requested bit is unresolved after keeping $R$.};
\fill[steel!22] (.22,5.98) rectangle (7.72,6.73);
\fill[lagoon!48] (7.72,5.98) rectangle (9.22219,6.73);
\node[anchor=west] at (9.4,6.35) {$3.600876$};
\node[anchor=west,text=ember] at (.05,4.99) {Positive product};
\node[anchor=west] at (.05,4.22) {The two remaining entries must also carry information.};
\fill[steel!22] (.22,3.07) rectangle (7.72,3.82);
\fill[lagoon!48] (7.72,3.07) rectangle (9.22219,3.82);
\fill[ember!84] (9.22219,3.07) rectangle (11.31054,3.82);
\node[anchor=west] at (11.44,3.45) {$4.436215$};
\draw[ember,<-] (10.27,2.99)--(10.27,2.28)--(8.4,2.28);
\node[anchor=east,text=ember] at (8.4,2.28) {Extra entropy \quad $0.835339$ bits};
\foreach \x/\z/\w in {.22/{steel!22}/Record,4.07/{lagoon!48}/Answer,8.06/{ember!84}/Remaining entries}{
 \fill[\z] (\x,.6) rectangle ++(.42,.42);
 \node[anchor=west] at (\x+.48,.8) {\w};}
"""
    return plate(t)

figures={0:main_plot(),1:annulus(),4:matching(),10:masses(),17:full()}


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("sign/README.md")
    source=re.sub(r'^\[Reading copy\].*? · ', '', source, flags=re.M)
    source=source.replace('\n## ', '\n\n\\clearpage\n\n## ')
    with tempfile.TemporaryDirectory(dir=os.getenv('WORKDIR')) as td:
        t=Path(td)
        hdr=t/'header.tex'
        hdr.write_text(header)
        args=['pandoc','-f','markdown+tex_math_dollars-implicit_figures-smart','-t','latex','-s',
              '--wrap=none','-H',hdr,'-V','papersize=a4','-V','geometry:margin=22mm',
              '-V','fontsize=12pt','-V','mainfont=Liberation Serif','-V','sansfont=Liberation Sans',
              '-V','monofont=DejaVu Sans Mono','-V','monofontoptions=Scale=0.79',
              '-V','colorlinks=true','-V','linestretch=1.26']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        pieces=tex.split(r'\clearpage')
        assert len(pieces)==18
        pieces[-1]=pieces[-1].split(r'\end{document}')[0]
        for i,fig in figures.items():
            pieces[i]+=r'\par\vspace{9pt}'+fig
        tex=r'\clearpage'.join(pieces)+r'\end{document}'
        file=t/'study.tex'
        file.write_text(tex)
        for _ in range(2):
            run=subprocess.run(['xelatex','-interaction=nonstopmode','-halt-on-error','-output-directory='+str(t),file],
                               stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if run.returncode:
                print(run.stdout[-1100:])
                run.check_returncode()
        log=(t/'study.log').read_text()
        for match in re.finditer(r'Overfull .+|Missing character:.+|LaTeX Warning:.+',log):
            print(match[0])
        shutil.copyfile(t/'study.pdf','Signs.pdf')

if __name__=='__main__':
    main()
