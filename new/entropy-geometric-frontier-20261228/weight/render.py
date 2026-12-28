"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([(19,26,28,27),(12,26,24,16,22)])
header=report.header.replace("What a second crossing can still distinguish",
    "Can continuations force the 512-to-one ratio?").replace("DECEMBER 21","WEIGHT STUDY")
header+=r"""
\usepackage{tikz}
\titleformat{\section}{\sffamily\bfseries\huge\color{ink}}{\thesection}{0.7em}{}
\titleformat{\subsection}{\sffamily\bfseries\Large\color{ink}}{\thesubsection}{0.7em}{}
\titleformat{\subsubsection}{\sffamily\bfseries\large\color{lagoon}}{\thesubsubsection}{0.7em}{}
"""
fig=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\sffamily\small,text=ink}]
\node[anchor=west,font=\sffamily\small\bfseries,text=lagoon] at (0,2.4) {ONE FLAT COVER};
\node[anchor=west,font=\sffamily\small\bfseries,text=lagoon] at (8.6,2.4) {ONE CURVED PROFILE};
\filldraw[fill=ink!6,draw=ink!30,rounded corners=3pt] (0,.5) rectangle (5.9,2.03);
\node at (2.95,1.53) {1 empty early word};
\node at (2.95,.94) {mass $a_f$};
\foreach \xx in {0,...,31} {
 \foreach \yy in {0,...,15} {
  \fill[lagoon!66] (8.6+\xx*.182,.50+\yy*.096) rectangle ++(.154,.075);
 }
}
\node at (2.95,.1) {286 such records};
\node at (11.46,.1) {512 words of mass $b$};
\draw[<->,steel,thick] (6.08,1.23)--(8.41,1.23);
\node[font=\sffamily\scriptsize,text=steel] at (7.25,1.59) {exchange?};
\node[font=\sffamily\scriptsize,text=steel] at (7.25,.9) {which law?};
\end{tikzpicture}
\end{center}
"""
cubes=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\sffamily\small,text=ink}]
\node[anchor=west,font=\sffamily\small\bfseries,text=lagoon] at (-0.7,2.34) {CURVED SINGLETONS THAT THE BANK CAN READ};
\foreach \k/\lbl in {1/none,2/line,3/plane,4/cube}{
 \begin{scope}[xshift={(\k-1)*3.9cm}]
 \foreach \u in {0,1}{
  \foreach \v in {0,1}{
   \foreach \w in {0,1}{
    \coordinate (p\u\v\w) at (1.25*\u+.56*\w,1.25*\v+.48*\w);
   }
  }
 }
 \foreach \i in {0,1}{\foreach \j in {0,1}{
  \draw[steel!65] (p0\i\j)--(p1\i\j);
  \draw[steel!65] (p\i0\j)--(p\i1\j);
  \draw[steel!65] (p\i\j0)--(p\i\j1);
 }}
 \foreach \u in {0,1}{\foreach \v in {0,1}{\foreach \w in {0,1}{
  \pgfmathtruncatemacro{\yes}{(\k==4)||(\k==3&&\u==1)||(\k==2&&\u==1&&\v==1)}
  \ifnum\yes=1
    \fill[lagoon] (p\u\v\w) circle (.094);
  \else
    \filldraw[draw=steel,fill=white] (p\u\v\w) circle (.065);
  \fi
 }}}
 \node at (.92,-.42) {\k\enspace/\enspace\lbl};
 \end{scope}
}
\end{tikzpicture}
\end{center}
"""
tape=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\sffamily\small,text=ink}]
\node[anchor=west,font=\sffamily\small\bfseries,text=lagoon] at (0,2.88) {SMALL REPLAY\quad /\quad 480 TICKS IN EACH RUN};
\node[anchor=west] at (0,2.37) {3 flats, 2 curved profiles. Each of the 6 swaps succeeds 16 times each way.};
\foreach \i/\x/\y/\lbl in {0/96/120/$f_1$,1/96/120/$f_2$,2/96/120/$f_3$,3/96/60/$v_1$,4/96/60/$v_2$}{
 \fill[steel] (1.94*\i+.43,0) rectangle ++(.50,\x*.016);
 \fill[lagoon] (1.94*\i+.99,0) rectangle ++(.50,\y*.016);
 \node[font=\sffamily\footnotesize,text=white] at (1.94*\i+.68,\x*.016-.25) {\x};
 \node[font=\sffamily\footnotesize,text=white] at (1.94*\i+1.24,\y*.016-.25) {\y};
 \node at (1.94*\i+.96,-.30) {\lbl};
}
\draw[steel!65] (.15,0)--(9.55,0);
\fill[steel] (10.2,1.28) rectangle ++(.27,.27);
\fill[lagoon] (10.2,.63) rectangle ++(.27,.27);
\node[anchor=west] at (10.54,1.41) {X\quad visits per record};
\node[anchor=west] at (10.54,.76) {Y\quad visits per record};
\end{tikzpicture}
\end{center}
"""
def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798416000")
    source=report.chapter("weight/README.md")
    source=re.sub(r'^\[Reading copy\].*? · ', '', source, flags=re.M)
    source=source.replace('\n## ', '\n\n\\clearpage\n\n## ')
    with tempfile.TemporaryDirectory(dir=os.getenv('WORKDIR')) as td:
        t=Path(td)
        hdr=t/'header.tex'
        hdr.write_text(header)
        args=['pandoc','-f','markdown+tex_math_dollars-implicit_figures-smart','-t','latex','-s',
              '--wrap=none','-H',hdr,'-V','papersize=a4','-V','geometry:margin=22mm',
              '-V','fontsize=11pt','-V','mainfont=Liberation Serif','-V','sansfont=Liberation Sans',
              '-V','monofont=DejaVu Sans Mono','-V','monofontoptions=Scale=0.79',
              '-V','colorlinks=true','-V','linestretch=1.10']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        tex=tex.replace(r'\clearpage',fig+'\n'+r'\clearpage',1)
        pieces=tex.split(r'\clearpage')
        pieces[4]+=cubes
        pieces[6]+=tape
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
        shutil.copyfile(t/'study.pdf','Weights.pdf')

if __name__=='__main__':
    main()
