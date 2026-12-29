"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "The one weight that survives every triple").replace("DECEMBER 21","PROBE WEIGHTS")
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

from math import log2,sqrt,cos,sin,pi

def floor_plot():
    body=title("RESPONSE ENTROPY IN BITS",7.66)
    body+=r"""
\foreach \y/\v in {1.6/{3.75},3.1/{4.00},4.6/{4.25},6.1/{4.50}}{
 \draw[steel!25](1.35,\y)--(15.1,\y);
 \node[text=steel,anchor=east] at (1.27,\y) {\v};}
\foreach \x/\v in {1.35/0,4.7875/{.25},8.225/{.50},11.6625/{.75},15.1/1}{
 \node[anchor=north,text=steel] at (\x,1.15) {\v};}
\draw[steel] (1.35,6.46)--(1.35,1.23)--(15.1,1.23);
\node[text=steel] at (8.225,.16) {Squared disk radius $U$};
\draw[dashed,steel!70] (8.225,1.68)--(8.225,5.717);
\draw[lagoon,line width=1.65pt] (1.35,3.1)--(8.225,1.6)--(15.1,3.1);
\node[text=lagoon,anchor=west] at (1.8,1.72) {Convex lower bound};
\draw[ember,line width=1.35pt] (1.4,6.95)--(2.15,6.95);
\node[text=ember,anchor=west] at (2.22,6.95) {Exact minimum with equal bias magnitudes};
\node[fill=white,inner sep=2pt,anchor=east] at (7.65,6.08) {$4.436214\ldots$};
\node[text=lagoon,anchor=west] at (8.32,2.25) {$3.75$};
"""
    def eta(v): return -v*log2(v) if v>0 else 0.
    def point(b):
        u=min(b,1-b)
        h=4+(eta(b)+eta(1-b))/2+min(0,eta(1+u)+eta(1-2*u)+eta(u))/4
        return f"({1.35+13.75*(1-b*b):.5f},{1.6+6*(h-3.75):.5f})"
    knots={i/500 for i in range(501)}|{.4614374756699076,1-.4614374756699076,1/sqrt(2)}
    body+=r'\draw[ember,line width=1.45pt,line join=round] '+'--'.join(point(b) for b in sorted(knots))+';\n'
    body+=r"""
\foreach \x/\y in {1.35/3.1,8.225/1.6,15.1/3.1}
 \filldraw[fill=lagoon,draw=white] (\x,\y) circle(.117);
\filldraw[fill=ember,draw=white] (8.225,5.717) circle(.117);
\node[anchor=west,text=steel,font=\sffamily\footnotesize] at (0,-.53)
 {Green dots mark all contacts. Between them the variable-magnitude minimum lies above the line.};
"""
    return plate(body)

def graphs_plot():
    body=title("THE SAME SIX OBJECTS UNDER TWO CHOICES OF TESTS",9.35)
    for dx,heading,extra,foot in [(4,'Four coordinate triples',[(2,5),(1,4)],'Bipartite, two parameters'),
                                  (12,'Two coordinates and one tilt',[(0,2),(1,5)],'Odd cycle, one parameter')]:
        body+=rf"\node[font=\sffamily\bfseries] at ({dx},8.55) {{{heading}}};"+'\n'
        for i in range(6):
            ang=pi/2-i*pi/3
            body+=rf"\coordinate (p{i}) at ({dx+2.6*cos(ang):.3f},{4.91+2.6*sin(ang):.3f});"+'\n'
        for i in range(6):
            body+=rf"\draw[steel,line width=1.4pt] (p{i})--(p{(i+1)%6});"+'\n'
        for i,j in extra:
            body+=rf"\draw[ember,line width=1.6pt] (p{i})--(p{j});"+'\n'
        for i in range(6):
            fill,ink=('lagoon','white') if i%2 else ('white','lagoon')
            body+=rf"\node[fill={fill},text={ink},draw=lagoon,thick,circle,minimum size=6.5mm] at (p{i}) {{{i}}};"+'\n'
        body+=rf"\node at ({dx},1.35) {{{foot}}};"+'\n'
    body+=r"""
\draw[steel,line width=1.5pt](.72,.32)--(1.48,.32);
\node[anchor=west] at (1.55,.32) {First two matchings};
\draw[ember,line width=1.5pt](8.05,.32)--(8.81,.32);
\node[anchor=west] at (8.88,.32) {New edges from further tests};
"""
    return plate(body)

def outcomes():
    body=title("FOURTEEN RESPONSES IN SIXTEEN OCCURRENCES",4.8)
    for s,row in enumerate(['0','1','37','26','57','46','35','24']):
        x=1.44+1.85*s
        body+=rf"\node[text=steel] at ({x},3.88) {{$s={s}$}};"+'\n'
        if len(row)==1:
            body+=rf"\fill[lagoon] ({x-.74},2.03) rectangle ++(1.48,1.35);\node[text=white] at ({x},2.705) {{{row}}};"+'\n'
        else:
            for j,t in enumerate(row):
                c='steel!19' if j==0 else 'steel!38'
                body+=rf"\fill[{c}] ({x-.74+.76*j},2.03) rectangle ++(.72,1.35);\node at ({x-.38+.76*j},2.705) {{{t}}};"+'\n'
        body+=rf"\node[text=steel] at ({x},1.51) {{{'fixed' if s in (0,1,4,5) else 'free'}}};"+'\n'
    return plate(body+r"""
\node[anchor=west,text=steel,font=\sffamily\footnotesize] at (.32,.72) {Each digit is a reply $T$. Width represents probability within its record.};
\node[anchor=west,text=steel,font=\sffamily\footnotesize] at (.32,.12) {The bottom line reports force on $w$. Two replies may agree on $w$ and still need separation.};""")

def weights():
    body=title("WHAT THE TRIPLE READINGS CANNOT SEE",6.5)
    body+=r"""
\foreach \y/\l in {5/{Asymmetric},2.75/{Midpoint}}{
 \node[anchor=west] at (0,\y) {\l};}
\foreach \y/\a/\b in {5/3/1,2.75/2/2}{
 \foreach \i in {0,1}{
  \fill[steel] (3.27+.91*\i,\y-.58) rectangle ++(.8,1.16);
  \node[text=white] at (3.67+.91*\i,\y) {4};}
 \foreach \i in {0,...,5}{
  \fill[lagoon] (5.09+.91*\i,\y-.58) rectangle ++(.8,.29*\a);
  \node[text=lagoon] at (5.49+.91*\i,\y-.96) {\a};
  \fill[ember] (10.55+.91*\i,\y-.58) rectangle ++(.8,.29*\b);
  \node[text=ember] at (10.95+.91*\i,\y-.96) {\b};}}
\node[anchor=west,text=steel] at (0,.94) {Counts per 32 visits. Each joint triple answer still occurs four times.};
\node[anchor=west,text=steel] at (0,.28) {The two common points retain count four. The turn exchanges the green and orange rows.};
"""
    return plate(body)

def support_plot():
    return plate(title("MINIMUM NUMBER OF DISTINCT RESPONSES AT STRICT POSITIVE PRODUCT",3.56)+r"""
\draw[steel,line width=1.2pt] (1,1.77)--(15,1.77);
\draw[lagoon,line width=2.8pt] (1,1.77)--(4.5,1.77) (8,1.77)--(10.3333,1.77);
\foreach \x/\s in {1/0,4.5/{1/4},8/{1/2},10.3333/{2/3},15/1}{
   \node[text=steel] at (\x,1.16) {$\s$};
   \filldraw[draw=steel,line width=.7pt,fill=white] (\x,1.77) circle(.106);}
\fill[lagoon] (10.3333,1.77) circle(.113);
\foreach \x in {2.75,9.1667} \node[text=lagoon] at (\x,2.39) {$19$};
\foreach \x in {6.25,12.6667} \node[text=steel] at (\x,2.39) {$\ge 20$};
\node[text=steel] at (1,2.39) {$16$};
\node[anchor=west,text=steel,font=\sffamily\footnotesize] at (.48,.26)
 {Squared radius $U$. The first interval excludes both ends. The second includes $2/3$. Strict signs exclude 1.};""")

def snapshots():
    return plate(title("TWO READINGS OF ONE WORD",3.62)+r"""
\node[fill=steel!12,minimum height=.99cm,minimum width=3.15cm] at (2.03,1.71) {8 first answers};
\draw[->,thick,steel] (3.7,1.92)--(5.08,2.64)--(10.51,2.64);
\draw[->,thick,lagoon] (3.7,1.5)--(5.08,.78)--(10.51,.78);
\node[text=steel,fill=white] at (7.73,2.64) {7 actors inside};
\node[text=lagoon,fill=white] at (7.73,.78) {8 actors outside};
\node[anchor=west] at (10.73,2.64) {8 joint answers};
\node[anchor=west,text=lagoon] at (10.73,.78) {14 joint answers};
\node[anchor=west,text=steel,font=\sffamily\footnotesize] at (10.73,2.13) {No additional bits};
\node[anchor=west,text=lagoon,font=\sffamily\footnotesize] at (10.73,.27) {Up to $3/4$ bit};""")

figures={0:floor_plot(),13:support_plot(),19:snapshots(),7:outcomes(),17:graphs_plot(),33:weights()}


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("flexibility/README.md")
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
        assert len(pieces)==34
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
        shutil.copyfile(t/'study.pdf','Flexibility.pdf')

if __name__=='__main__':
    main()
