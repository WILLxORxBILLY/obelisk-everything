"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "What two new probes can recover").replace("DECEMBER 21","REDUCTION")
header=header.replace("28 DEC 2026","29 DEC 2026")
header=r"\usepackage{longtable}"+header
header+=r"""
\usepackage{tikz}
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

def cover():
    return plate(title("ONE HISTORY AND A POPULATION OF HISTORIES",8.38)+r"""
\draw[steel!40] (.05,7.93)--(15.36,7.93);
\foreach \x/\cap/\head/\tail in {0/{ONE NEW PROBE}/{No change}/{All 64 effects agree},5.22/{TWO TOGETHER}/{One bit}/{Any two effects separate},10.44/{FOUR TOGETHER}/{Six bits}/{The whole law is visible}} {
 \filldraw[fill=steel!4,draw=steel!25,rounded corners=3pt] (\x,4.5) rectangle ++(4.92,3.08);
 \node[text=steel,font=\sffamily\bfseries\footnotesize] at (\x+2.46,7) {\cap};
 \node[text=lagoon,font=\sffamily\bfseries\large] at (\x+2.46,6.05) {\head};
 \node[font=\sffamily\footnotesize] at (\x+2.46,5.08) {\tail};}
\node[anchor=west,text=steel] at (0,3.86) {The star has four independent silent directions. Tests may choose their directions.};
\node[anchor=west,font=\sffamily\bfseries\small] at (0,2.8) {JOINT ENTROPY WITH IDENTICAL PAIR TESTS};
\node[anchor=west] at (.0,1.77) {8 equally likely responses};
\node[anchor=west] at (.0,.65) {64 equally likely responses};
\fill[lagoon] (6,1.47) rectangle ++(3.45,.57);
\fill[ink] (6,.35) rectangle ++(6.9,.57);
\node[anchor=west] at (9.6,1.77) {3 bits};
\node[anchor=west] at (13.05,.65) {6 bits};
""")

def star():
    return plate(title("A FOUR-NAME STAR WITH TWO NEW LISTENERS",6.8)+r"""
\foreach \a/\x/\y in {a/1.3/4.3,b/5.5/4.3,c/3.4/1.1}{
 \draw[steel,thick] (3.4,3.48)--(\x,\y);
 \node[draw=steel,circle,fill=white,minimum size=8mm] at (\x,\y) {$\a$};}
\node[draw=ink,circle,fill=ink!6,minimum size=8mm] at (3.4,3.48) {$s$};
\foreach \a/\x in {p/1.3,q/5.5}{
 \draw[lagoon,thick] (\x,4.72)--(\x,5.93);
 \node[draw=lagoon,circle,fill=lagoon!8,minimum size=8mm] at (\x,5.93) {$\a$};}
\draw[->,lagoon,very thick,dashed] (1.86,5.93)--node[above] {changed reply} (4.93,5.93);
\node[anchor=west] at (7.37,5.3) {Solid lines are positive comparisons.};
\node[anchor=west] at (7.37,4.37) {Initially $p$ and $q$ are silent to each other.};
\node[anchor=west,text=lagoon] at (7.37,3.02) {Turn $p$ by the four old actors.};
\node[anchor=west] at (7.37,2.07) {The change is $b+c$.};
\node[anchor=west] at (7.37,1.12) {Only $q$ detects it in this table.};
""")

def matrix():
    return plate(title("FOUR BASIS DIRECTIONS, SIX POSSIBLE PAIR ENTRIES",5.92)+r"""
\foreach \i in {1,...,4}{
 \node at (1.02+1.03*\i,5.14) {$\i$};
 \node at (.99,5.14-1.03*\i) {$\i$};
 \foreach \j in {1,...,4}{
  \ifnum\j>\i
   \fill[lagoon!13] (.53+1.03*\j,4.65-1.03*\i) rectangle ++(.98,.98);
   \node at (1.02+1.03*\j,5.14-1.03*\i) {$K_{\i\j}$};
  \else
   \fill[steel!5] (.53+1.03*\j,4.65-1.03*\i) rectangle ++(.98,.98);
   \ifnum\i=\j \node[text=steel] at (1.02+1.03*\j,5.14-1.03*\i) {$0$};
   \else \node[text=steel!66] at (1.02+1.03*\j,5.14-1.03*\i) {$K_{\j\i}$};\fi
  \fi}}
\node[anchor=west] at (6.98,4.28) {A probe listening to itself sees zero.};
\node[anchor=west] at (6.98,3.28) {Reversing a pair gives the same reply.};
\node[anchor=west] at (6.98,2.28) {All six shaded bits can be set separately.};
\node[anchor=west,text=lagoon] at (6.98,1.28) {Together they label $2^6=64$ effects.};
""")

def thresholds():
    t=title('LEAST JOINT ENTROPY WHEN EVERY SMALL BATCH IS MAXIMAL',6.46)
    for i,row in enumerate([['DIRECTIONS','0 OR 1','2 OR 3','4 OR 5','6 OR 7','8'],[4,0,3,6,6,6],[5,0,5,10,10,10],[6,0,5,10,15,15],[8,0,7,14,21,28]]):
        y=5.46-i
        t+=rf"\draw[steel!25] (0,{y-.44})--(15.2,{y-.44});"
        for j,x in enumerate([1.83,4.74,7.17,9.58,11.99,14.4]):
            if i and j and row[j]==row[-1]:
                t+=rf"\fill[lagoon!13] ({x-.74},{y-.37}) rectangle ++(1.48,.78);"
            style=r"\sffamily\bfseries\footnotesize" if not i else r"\sffamily\small"
            t+=rf"\node[font={style}] at ({x},{y}) {{{row[j]}}};"+'\n'
    t+=r"\node[anchor=west,text=steel] at (0,.4) {Columns give probes per batch. Shading marks a forced uniform law. Values are in bits.};"
    return plate(t)


def entropy():
    from math import sqrt,log2,floor
    def phi(u):
        p=(1-sqrt(max(0,1-u)))/2
        return -p*log2(p)-(1-p)*log2(1-p) if p else 0
    def pt(u,h):
        return f'({1+9*u:.4f},{1+5.4*h:.4f})'
    xs=[i/240 for i in range(241)]
    top=[pt(u,phi(u)) for u in xs]
    low=[pt(u,(floor(4*u)+phi(4*u-floor(4*u)))/4) for u in xs]
    t=title("FOUR CONDITIONAL VARIANCES AT THE SAME GLOBAL BIAS",7.2)
    t+=r"""
\draw[steel,->] (1,.89)--(1,6.77);
\draw[steel,->] (.9,1)--(10.47,1);
\foreach \x/\s in {1/0,3.25/{.25},5.5/{.5},7.75/{.75},10/1}
  \node[text=steel,font=\sffamily\footnotesize] at (\x,.63) {\s};
\foreach \y/\s in {1/0,3.7/{.5},6.4/1}
  \node[text=steel,font=\sffamily\footnotesize] at (.63,\y) {\s};
\draw[steel!25] (1,3.7)--(10,3.7) (1,6.4)--(10,6.4);
\node[text=steel,font=\sffamily\footnotesize] at (5.5,.13) {Unresolved variance $U=r^2$};
"""
    t+="\\fill[lagoon!15] "+"--".join(top+list(reversed(low)))+"--cycle;\n"
    for c,curve in [('lagoon',top),('ink',low)]:
        t+=rf"\draw[{c},line width=1pt] "+'--'.join(curve)+';\n'
    t+=r"""
\draw[dashed,steel] (5.5,1)--(5.5,4.245);
\fill[lagoon] (5.5,4.245) circle(.09);
\fill[ink] (5.5,3.7) circle(.09);
\node[anchor=west,text=ink,font=\sffamily\bfseries\small] at (10.65,5.55) {At $U=1/2$};
\node[anchor=west,text=lagoon] at (10.65,4.35) {Upper\quad $0.600876$};
\node[anchor=west] at (10.65,3.55) {Lower\quad $0.5$};
\node[anchor=west,text=steel,align=left] at (10.65,1.94) {Vertical axis\\conditional entropy\\in bits.};
"""
    return plate(t)

def counts():
    return plate(title("OPPOSITE BIASES AT PAIRED RECORDS",6.38)+r"""
\foreach \i/\a/\b in {0/0/0,1/0/1,2/1/0,3/1/1}{
 \node[font=\sffamily\bfseries\small] at (2.1+3.67*\i,5.33) {$K_{12}K_{13}=\a\b$};
 \node[draw=lagoon,rounded corners,fill=lagoon!6,inner sep=6pt] at (2.1+3.67*\i,4.1) {$+f(\a,\b)$};
 \node[draw=steel,rounded corners,fill=steel!4,inner sep=6pt] at (2.1+3.67*\i,2.8) {$-f(\a,\b)$};}
\node[anchor=west,text=lagoon] at (.4,1.48) {Top row\quad $K_{14}=0$};
\node[anchor=west,text=steel] at (7.85,1.48) {Bottom row\quad $K_{14}=1$};
\node[anchor=west] at (.4,.48) {The recorded triple is uniform. These eight conditional means determine $U$ and $H_c$.};
""")

def gap():
    from math import sqrt,log2
    t=title("EXTRA POPULATION ENTROPY REQUIRED BY A POSITIVE SIGN PRODUCT",6.93)
    t+=r"""
\draw[steel,->] (1,.89)--(1,6.39);
\draw[steel,->] (.9,1)--(10.47,1);
\foreach \x/\s in {1/0,3.25/{.25},5.5/{.5},7.75/{.75},10/1}
  \node[text=steel,font=\sffamily\footnotesize] at (\x,.63) {\s};
\foreach \y/\s in {1/0,3.45/{.5},5.9/1}
  \node[text=steel,font=\sffamily\footnotesize] at (.63,\y) {\s};
\draw[steel!25] (1,3.45)--(10,3.45) (1,5.9)--(10,5.9);
\node[text=steel,font=\sffamily\footnotesize] at (5.5,.13) {Conditional bias magnitude $\beta$};
\node[anchor=west,text=lagoon,align=left] at (10.6,5.15) {Lower bound\\in bits above\\$3+g(\beta)$};
\node[anchor=west,text=steel,align=left] at (10.6,2.5) {At equilibrium\\at least $0.7493$\\extra bits};
"""
    def point(b):
        p=(1+b)/2
        v=p*max(0,1-log2(1+3*((1-p)/p)**2))
        return f"({1+9*b:.4f},{1+4.9*v:.4f})"
    eq=1/sqrt(2)
    xs=sorted([i/200 for i in range(201)]+[eq,2-sqrt(3)])
    t+=r"\draw[lagoon,line width=1.3pt] "+'--'.join(map(point,xs))+';\n'
    t+=rf"\draw[dashed,steel] ({1+9*eq:.4f},1)--{point(eq)};\fill[ink] {point(eq)} circle(.10);"
    return plate(t)


figures={0:cover(),2:star(),7:matrix(),17:thresholds(),24:counts(),25:entropy(),32:gap()}


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("reduction/README.md")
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
        for i,fig in figures.items():
            pieces[i]+=r'\par\vspace{9pt}'+fig
        tex=r'\clearpage'.join(pieces)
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
        shutil.copyfile(t/'study.pdf','Reduction.pdf')

if __name__=='__main__':
    main()
