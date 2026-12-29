"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "What would make 512 to one necessary?").replace("DECEMBER 21","NECESSITY")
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




opening=plate(r"""
\draw[steel!40] (0,4.6)--(15.4,4.6);
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.0) {THE SAME QUESTION AT THREE LEVELS};
\foreach \x/\label/\desc in {0/{Correct verdict}/{Is there a collision?},5.3/{Protected verdict}/{Can erasing rows hide it?},10.6/{Best protection}/{Can all tests do as well?}}{
  \filldraw[draw=steel!38,fill=steel!6,rounded corners=3pt] (\x,1.35) rectangle ++(4.85,2.1);
  \node[text=ink,font=\sffamily\bfseries\small] at (\x+2.425,2.79) {\label};
  \node[font=\sffamily\footnotesize] at (\x+2.425,1.99) {\desc};}
\node[text=steel] at (2.425,.76) {Support suffices};
\node[text=steel] at (7.725,.76) {Multiplicity matters};
\node[text=lagoon,font=\sffamily\bfseries\small] at (13.025,.76) {Raw ratio forced};
""")
oracle=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.9) {A SINGLE UNSAMPLED WORD CAN REVERSE THE VERDICT};
\foreach \i/\sym in {0/{flat $A$},1/{flat $B$},2/{$(v,0)$},3/{$(v,1)$}}{
 \node[text=steel] at (3.62+2*\i,4) {\sym};
 \foreach \y in {2.6,1.42}{
   \fill[steel!10] (2.77+2*\i,\y) rectangle ++(1.7,.97);
   \node at (3.62+2*\i,\y+.485) {0};}}
\fill[lagoon] (8.77,1.42) rectangle ++(1.7,.97);
\node[text=white] at (9.62,1.905) {1};
\node[anchor=west] at (0,3.085) {table 1};
\node[anchor=west] at (0,1.905) {table 2};
\node[anchor=west] at (10.8,3.085) {name suffices};
\node[anchor=west] at (10.8,1.905) {collision at $v$};
\draw[steel,dashed,thick] (8.64,1.3) rectangle (10.6,3.66);
\node[anchor=west,text=steel] at (0,.6) {Without the last sample the tables agree everywhere tested.};
""")
witness=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.65) {HIDING ALL COLLISIONS};
\foreach \y/\l/\n/\m in {3/{fibre 1}/5/2,1.78/{fibre 2}/3/3,.56/{fibre 3}/4/0}{
 \node[anchor=west] at (0,\y+.39) {\l};
 \foreach \i in {1,...,\n}{\fill[steel!17] (1.7+\i,\y) rectangle ++(.87,.78);}
 \ifnum\m>0 \foreach \i in {1,...,\m}{\fill[lagoon] (1.7+\n+\i,\y) rectangle ++(.87,.78);}\fi
 \node[anchor=west] at (10.35,\y+.39) {erase \m};}
\node[anchor=west,text=steel] at (0,-.26) {One example. The two fills code binary answers. Five deletions make the verdict pass.};
""")
gate=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,5.65) {FOUR PRODUCTS AND A FREE XOR};
\foreach \i/\a/\b in {0/0/1,1/2/3,2/4/5,3/6/7}{
 \node at (1.3,4.67-1.1*\i) {$x_{\a},\,x_{\b}$};
 \draw[->,steel] (2.1,4.67-1.1*\i)--(3.1,4.67-1.1*\i);
 \filldraw[rounded corners=3pt,draw=lagoon,fill=lagoon!6] (3.15,4.25-1.1*\i) rectangle ++(2.1,.84);
 \node at (4.2,4.67-1.1*\i) {$x_{\a}x_{\b}$};
 \draw[->,steel] (5.27,4.67-1.1*\i)--(7.05,3.53-.34*\i);}
\filldraw[rounded corners=3pt,draw=lagoon,fill=lagoon!6] (7.08,2.15) rectangle ++(1.93,1.74);
\node at (8.045,3.02) {XOR};
\draw[->,steel] (9.02,3.02)--(10.35,3.02);
\node[anchor=west] at (10.42,3.02) {one bit $g$};
\node[anchor=west,text=steel] at (0,.34) {Keep $g$ with the name and the existing parity $h$. The nine inputs are granted.};
""")
limits=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.8) {MINIMUM MEMORY FOR THE AUDIT};
\foreach \x/\v in {0/{0--3},1/{4},2/{5},3/{6},4/{7},5/{8},6/{9}}{
 \node at (3.05+\x*1.84,3.91) {\v};
 \fill[steel!11] (2.22+\x*1.84,1.22) rectangle ++(1.68,2.18);}
\fill[lagoon!18] (2.22,1.22) rectangle ++(1.68,2.18);
\foreach \x/\v/\w in {0/256/256,1/286/512,2/572/768,3/1144/1280,4/2288/2304,5/4576/4608,6/9152/9216}{
 \node at (3.05+\x*1.84,2.87) {\v};
 \node at (3.05+\x*1.84,1.78) {\w};}
\node[anchor=west] at (0,3.91) {bits};
\node[anchor=west] at (0,2.87) {audit};
\node[anchor=west] at (0,1.78) {+ ratio};
\node[anchor=west,text=steel] at (0,.53) {The highlighted minima coincide. In the other columns exact weights need more slots.};
""")
erase=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.78) {ERASE THE SAME TWO TICKS};
\foreach \i in {0,...,11}{
 \node[text=steel] at (2.52+1.07*\i,3.99) {\i};
 \foreach \y in {2.52,1.28}{\fill[steel!14] (2.1+1.07*\i,\y) rectangle ++(.85,.85);}}
\foreach \i in {2,8}{\fill[lagoon] (2.1+1.07*\i,2.52) rectangle ++(.85,.85);}
\foreach \i in {1,7}{\foreach \y in {2.52,1.28}{
 \fill[lagoon!20] (2.1+1.07*\i,\y) rectangle ++(.85,.85);
 \draw[ink,thick] (2.1+1.07*\i,\y)--++(.85,.85);
 \draw[ink,thick] (2.1+1.07*\i,\y+.85)--++(.85,-.85);}}
\node[anchor=west] at (0,2.94) {first};
\node[anchor=west] at (0,1.7) {second};
\node[anchor=west,text=steel] at (0,.45) {The only surviving hits of flat $A$ are the dark cells in the first run.};
""")
potential=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.6) {TWO PREFIXES WITH ONE COMMON RETURN};
\draw[->,steel,thick] (1.8,2.52) -- (9.4,2.52) node[midway,below] {chosen path to $v$};
\draw[->,lagoon,thick] (1.79,2.71) -- (5.23,3.56);
\draw[->,lagoon,thick] (6.17,3.56) -- (9.4,2.71) node[midway,above] {$e$};
\draw[->,steel,thick] (9.95,2.03) .. controls (9.65,.27) and (1.35,.27) .. (1.25,2.03);
\foreach \x/\y/\s in {1.25/2.52/{o},5.7/3.65/{u},9.95/2.52/{v}}{
 \filldraw[draw=steel,fill=steel!6] (\x,\y) circle (.44);
 \node at (\x,\y) {$\s$};}
\node[anchor=west,align=left] at (10.94,2.53) {Unequal sums\\force a bad\\closed walk.};
\node[text=steel] at (5.6,.28) {suffix to the root};
""")

def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("necessity/README.md")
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
        for i,fig in [(0,opening),(3,oracle),(4,witness),(8,gate),(10,limits),(14,erase),(19,potential)]:
            pieces[i]+=fig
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
        shutil.copyfile(t/'study.pdf','Necessity.pdf')

if __name__=='__main__':
    main()
