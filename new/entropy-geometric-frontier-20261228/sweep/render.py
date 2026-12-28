"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([(25,13,27,35),(26,15,15,22,22)])
header=report.header.replace("What a second crossing can still distinguish",
    "One binary test for the 512-to-one weights").replace("DECEMBER 21","RETURN TEST")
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

terminal=plate(r"""
\draw[steel!60] (0,3.7)--(15,3.7);
\node[anchor=west,text=lagoon,font=\sffamily\small\bfseries] at (0,3.2) {ONE BIT AFTER A FIXED WORD};
\foreach \x/\txt in {0/Current state,5.3/Apply the word,10.6/Any minus sign?}{
\filldraw[rounded corners=3pt,draw=lagoon!45,fill=lagoon!6] (\x,1.52) rectangle ++(4.4,1.1);
\node at (\x+2.2,2.07) {\txt};
}
\draw[->,thick,steel] (4.42,2.07)--(5.22,2.07);
\draw[->,thick,steel] (9.72,2.07)--(10.52,2.07);
\node[anchor=west] at (0,.98) {Move the all-plus exception \quad $\Longrightarrow$ \quad compare individual sign words.};
\node[anchor=west] at (0,.30) {Exchange a different profile \quad $\Longrightarrow$ \quad compare a flat with 512 sign words.};
""")
timing=plate(r"""
\node[anchor=west,font=\sffamily\small\bfseries,text=lagoon] at (0,4.92) {A RETURN TO ONE PROFILE};
\node[anchor=west] at (0,4.25) {First lap \quad 256 entries};
\node[anchor=west] at (7.7,4.25) {Second lap \quad 256 entries};
\foreach \x/\panelink in {0/steel,7.7/lagoon}{
  \foreach \i in {0,...,31}{
    \foreach \j in {0,...,7}{
      \fill[fill=\panelink!78] (\x+.224*\i,2.05+.23*\j) rectangle ++(.19,.19);
    }
  }
}
\draw[->,steel,thick] (3.56,1.86)--(3.56,1.48)--node[below] {flip the $c_2$ sign} (11.26,1.48)--(11.26,1.86);
\node[anchor=west] at (0,.4) {Each square is a different signed completion lasting eight command ticks.};
""")
quarter=plate(r"""
\foreach \x/\y/\a in {1/4.2/00,5/4.2/01,5/1/11,1/1/10}{
    \filldraw[thick,draw=lagoon,fill=lagoon!8] (\x,\y) circle (.60);
    \node[font=\sffamily\bfseries] at (\x,\y) {\a};
}
\draw[->,thick,steel] (1.66,4.2)--(4.27,4.2);
\draw[->,thick,steel] (5,3.54)--(5,1.73);
\draw[->,thick,steel] (4.34,1)--(1.73,1);
\draw[->,thick,steel] (1,1.66)--(1,3.47);
\node[text=lagoon] at (3,2.85) {128 entries};
\node[text=lagoon] at (3,2.32) {per arrow};
\node[anchor=west,text=lagoon,font=\sffamily\small\bfseries] at (6.68,4.2) {OBSERVED QUARTER TURN};
\node[anchor=west] at (6.68,3.26) {At one profile, read $h$ now and};
\node[anchor=west] at (6.68,2.69) {again after 128 entries.};
\node[anchor=west] at (6.68,1.73) {Four equally frequent pairs};
\node[anchor=west] at (6.68,1.16) {give two bits about the rank.};
""")

def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798416000")
    source=report.chapter("sweep/README.md")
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
              '-V','colorlinks=true','-V','linestretch=1.12']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        pieces=tex.split(r'\clearpage')
        pieces[0]+=terminal
        pieces[6]+=timing
        pieces[10]+=quarter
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
        shutil.copyfile(t/'study.pdf','Sweep.pdf')

if __name__=='__main__':
    main()
