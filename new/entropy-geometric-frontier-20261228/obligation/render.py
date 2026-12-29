"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "Can Obelisk force the 293 tests?").replace("DECEMBER 21","OBLIGATION")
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
\draw[steel!50] (0,4.8)--(15,4.8);
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.2) {WHAT THE PREDICTOR RETAINS};
\foreach \x/\sym/\desc in {2.18/{x}/{present state},7.5/{R_V(x)}/{all future answers},12.82/{V(x)}/{current report}}{
\filldraw[draw=lagoon!45,fill=lagoon!5,rounded corners=4pt] (\x-2.08,1.6) rectangle ++(4.16,2.02);
\node[text=lagoon,font=\sffamily\bfseries\Large] at (\x,2.97) {$\sym$};
\node at (\x,2.14){\desc};}
\draw[->,steel,very thick] (4.28,2.62)--(5.37,2.62);
\draw[->,steel,very thick] (9.60,2.62)--(10.69,2.62);
\draw[->,ink,thick,dashed] (12.82,1.56)--(12.82,.63)--(7.5,.63)--(7.5,1.55);
\node[text=ink,fill=white] at (10.16,.61) {extra requirement};
""")
triangle=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,5.7) {THE THREE-POINT COLLISION};
\filldraw[draw=lagoon!45,fill=lagoon!5,rounded corners=3pt] (.2,1.3) rectangle (9.15,4.4);
\filldraw[draw=steel!45,fill=steel!6,rounded corners=3pt] (10.55,1.3) rectangle (14.8,4.4);
\foreach \x/\s in {2.0/b,7.35/{a+b},12.67/a}{
  \draw[fill=white,draw=ink] (\x,2.78) circle (.68);
  \node at (\x,2.78){$\s$};}
\draw[<->,thick,lagoon] (2.72,2.78)--node[above]{tick $a$} (6.63,2.78);
\draw[<->,thick,ink] (8.08,2.78)--node[above,fill=white]{turn $b$} (11.95,2.78);
\node[anchor=west] at (1,4.94) {same cyclic report $01$};
\node at (12.68,4.94) {constant $1$};
\node[anchor=west] at (.32,.54) {The manual turn fixes $b$ and sends $a+b$ into the other report class.};
""")
switch=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,5.4) {ONE ACTOR CHANGE AT ONE PROJECTED ADDRESS};
\foreach \x/\s/\u/\v in {3.55/{0}/36/37,6.6/{1}/36/35,9.65/{256}/36/35,12.7/{257}/36/37}{
  \node[text=steel] at (\x,4.56) {rank $\s$};
  \filldraw[draw=steel!30,fill=steel!5] (\x-1.37,3) rectangle ++(2.74,1.02);
  \node at (\x,3.51){$\u$};
  \filldraw[draw=lagoon!40,fill=lagoon!10] (\x-1.37,1.73) rectangle ++(2.74,1.02);
  \node[text=lagoon,font=\sffamily\bfseries] at (\x,2.24){$\v$};}
\node[anchor=west] at (0,3.51) {original};
\node[anchor=west] at (0,2.24) {edited};
\node[anchor=west] at (0,.74) {Each of the other 508 counts stays at 36. The same change occurs at every profile.};
""")
bias=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,5) {9,216 TICKS IN A SINGLE COMPARISON CLASS};
\foreach \y/\a/\b/\s in {3.7/36/9180/{balanced},2.28/8961/255/{extremal}}{
\node[anchor=west] at (0,\y) {\s};
\fill[steel!18] (2.42,\y-.4) rectangle (14.79,\y+.4);
\fill[lagoon] (2.42,\y-.4) rectangle ++(\a/9216*12.37,.8);
\node[anchor=east] at (14.79,\y) {};
}
\node at (8.6,3.7) {36 at one word, 9,180 across the rest};
\node[text=white] at (8.35,2.28) {8,961 at one word};
\node[anchor=west] at (0,.95) {The narrow remainder contains 255 different signed words, each appearing once.};
""")
period=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.9) {RECOVERING THE MASK BY OR WITH THE OTHER LAP};
\foreach \x/\s in {0/1,1/1,2/0,3/0,4/1,5/0,6/1,7/1,8/0,9/1,10/0,11/0,12/1,13/1}{
  \foreach \y in {1.2,2.26,3.32}{
  \ifnum\s=1 \fill[lagoon] (3.3+.8*\x,\y) rectangle ++(.7,.7);
  \else \fill[steel!14] (3.3+.8*\x,\y) rectangle ++(.7,.7);\fi
  }}
\filldraw[draw=ink,dashed,fill=white] (8.1,3.32) rectangle ++(.7,.7);
\foreach \y/\l in {3.67/{first lap},2.61/{second lap},1.55/{restored}}{\node[anchor=west] at (0,\y){\l};}
\node[anchor=west,text=steel] at (0,.46) {Schematic view of a missing pulse at a common projected position.};
""")
gaps=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\bfseries\small] at (0,4.94) {TWO INDIVIDUAL PASSES, ONE FAILED XOR};
\foreach \x in {0,...,7}{
 \node[text=steel] at (3.65+1.4*\x,4.1) {$\x$};
 \foreach \y in {1.62,2.78}{
   \fill[steel!14] (3.1+1.4*\x,\y) rectangle ++(1.1,.8);
 }}
\foreach \x in {0,3}{\fill[lagoon] (3.1+1.4*\x,2.78) rectangle ++(1.1,.8);}
\foreach \x in {1,2}{\fill[lagoon] (3.1+1.4*\x,1.62) rectangle ++(1.1,.8);}
\node[anchor=west] at (0,3.18) {before};
\node[anchor=west] at (0,2.02) {after};
\node[anchor=west] at (0,.73) {One unit is 64 layers. The indicated pulses change their separation from three to one.};
""")


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("obligation/README.md")
    source=re.sub(r'^\[Reading copy\].*? · ', '', source, flags=re.M)
    # Include the complete second proof in the reading copy.
    extra=report.chapter("obligation/pairs/README.md")
    extra=extra[extra.index('## The finite string theorem'):]
    extra=extra.replace('### Unequal diagonal','## Handling a variable diagonal')
    extra=extra.replace('### Odd prime factors can vary only one group at a time','## Separating the odd factors of the clock')
    extra=extra.replace('## The plane at one frequency','### The plane at one frequency')
    extra=extra.replace('### Equal diagonal','## When the diagonal is constant')
    extra=extra.replace('## Handling a variable diagonal','### Handling a variable diagonal')
    marker='## How many distinct XOR tests must fail?'
    source=source.replace(marker, extra+'\n\n'+marker)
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
        for i,fig in [(0,opening),(2,triangle),(5,switch),(7,bias),(11,period),(-2,gaps)]:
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
        shutil.copyfile(t/'study.pdf','Obligation.pdf')

if __name__=='__main__':
    main()
