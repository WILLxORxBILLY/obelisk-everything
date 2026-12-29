"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "Which records survive an untimed turn?").replace("DECEMBER 21","PERSISTENCE")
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
\draw[steel!45] (0,4.0)--(15,4.0);
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,3.45) {EXACT MINIMUM CONTROLLER MEMORY};
\foreach \x/\val/\txt in {3.6/256/{each profile counts visits},11.35/{9{,}216}/{count every tick}}{
  \filldraw[rounded corners=4pt,fill=lagoon!5,draw=lagoon!40] (\x-3.49,.2) rectangle ++(6.98,2.7);
  \node[text=lagoon,font=\sffamily\bfseries\huge] at (\x,1.97) {$\val$};
  \node at (\x,.94) {\txt};
}
""")
trial=plate(r"""
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,4.54) {TWO USES OF THE SAME MENU};
\foreach \x/\y/\s in {1.3/2.95/{start $x$},6.4/2.95/{tick $P$},12.8/2.95/{next tick},1.3/.6/{copy $x$},6.4/.6/{word $W$},12.8/.6/{one bit $q(Wx)$}}{
\filldraw[draw=steel!60,fill=steel!6,rounded corners=3pt] (\x-1.28,\y-.52) rectangle ++(2.56,1.04);
\node at (\x,\y){\s};}
\foreach \y in {.6,2.95}{
\draw[->,thick,steel] (2.6,\y)--(5.1,\y);
\draw[->,thick,steel] (7.7,\y)--(11.5,\y);}
\draw[->,dashed,steel] (1.3,2.4)--(1.3,1.16);
\node[anchor=west,text=lagoon] at (2,1.8) {The copy does not change the next tick.};
""")
contact=plate(r"""
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,5.2) {WHERE THE DELAY STARTS};
\foreach \x/\s/\c in {1.2/{v,w}/ink,3.25/f/lagoon,5.3/f/lagoon,7.35/{\dots}/lagoon,9.4/f/lagoon,11.45/{v,w'}/ink,13.5/{\dots}/steel}{
\filldraw[draw=\c!80,fill=\c!8,rounded corners=3pt] (\x-.92,2.5) rectangle ++(1.84,1.02);
\node[text=\c] at (\x,3){$\s$};}
\draw[<->,line width=.8pt,lagoon] (1.2,4)--node[above]{one flat block of length $L$} (9.4,4);
\foreach \x/\s in {1.2/{t_w},9.4/{t_{w'}}}{
\draw[->,ink,thick] (\x,1.84)--(\x,2.4);
\node at (\x,1.48){$\s$};}
\node[anchor=west] at (0,.51) {Every pair of remote-name readings agrees at equal delays from these two ticks.};
""")
bias=plate(r"""
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,4.5) {SIGNED WORD COUNTS AT ONE PROFILE};
\foreach \y/\lab/\ll/\rr/\a/\b in {3.28/{seven tested}/6/6/108/108,1.85/{one omitted}/8/4/144/72}{
  \node[anchor=east] at (2.68,\y) {\lab};
  \fill[lagoon] (2.9,\y-.44) rectangle ++(\ll,.88);
  \fill[ink] (2.9+\ll,\y-.44) rectangle ++(\rr,.88);
  \node[text=white] at (2.9+\ll/2,\y) {$\a$ each};
  \node[text=white] at (2.9+\ll+\rr/2,\y) {$\b$ each};
}
\fill[lagoon] (2.98,.27) rectangle ++(.32,.32);
\node[anchor=west] at (3.45,.43) {256 ranks with $b_0=0$};
\fill[ink] (9,.27) rectangle ++(.32,.32);
\node[anchor=west] at (9.47,.43) {256 ranks with $b_0=1$};
""")
phase=plate(r"""
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,6.56) {THE 512-VISIT RING};
\foreach \j in {0,...,9}{
  \pgfmathtruncatemacro{\n}{9-\j}
  \fill[lagoon!78] (.87+1.39*\j,1.7) rectangle ++(.87,.37*\n);
  \node at (1.305+1.39*\j,2+.37*\n) {\n};
  \node[text=steel] at (1.305+1.39*\j,1.31) {\j};
}
\draw[steel!60] (.5,1.7)--(14.7,1.7);
\node[anchor=west] at (.49,.57) {Known low bits of the visit index};
\node[anchor=east,text=lagoon] at (14.72,5.92) {Residual rank entropy in bits};
\draw[ink,thick] (7.65,4.65)--(13.79,4.65)--(13.79,3.28)--(14.61,3.28);
\node[anchor=east] at (13.8,5.03) {$h$ hidden until the ninth bit};
\node[anchor=east] at (13.55,3.28) {$h$ known};
""")
pair=plate(r"""
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,4.6) {ONE PHASE FOR BOTH BITS};
\foreach \x/\lab/\desc in {1.91/{256}/{eight-bit windows},7.49/{510}/{nine-bit windows},13.02/{512}/{ten-bit windows}}{
  \filldraw[fill=lagoon!5,draw=lagoon!40,rounded corners=3pt] (\x-1.89,1.4) rectangle ++(3.78,2.4);
  \node[text=lagoon,font=\sffamily\bfseries\Large] at (\x,2.93) {$\lab$};
  \node at (\x,2) {\desc};}
\draw[->,thick,steel] (3.85,2.6)--(5.53,2.6);
\draw[->,thick,steel] (9.44,2.6)--(11,2.6);
\node[anchor=west] at (0,.58) {Distinct cyclic windows of the constructed comparison sequence.};
""".replace('ONE PHASE FOR BOTH BITS','HOW MANY PHASES CAN A WINDOW DISTINGUISH?'))


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("persistence/README.md")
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
        assert len(pieces)==17
        for i,fig in [(0,opening),(1,trial),(6,contact),(8,bias),(12,phase),(14,pair)]:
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
        shutil.copyfile(t/'study.pdf','Persistence.pdf')

if __name__=='__main__':
    main()
