"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([(42,32,26),(29,14,14,21,22)])
header=report.header.replace("What a second crossing can still distinguish",
    "What forces the 512-to-one ratio?").replace("DECEMBER 21","EXECUTION")
header=header.replace("28 DEC 2026","29 DEC 2026")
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

result=plate(r"""
\draw[steel!50] (0,3)--(15,3);
\foreach \x/\val/\txt in {2.25/256/memory values,7.5/572/distinct actors,12.75/{150{,}528}/ticks per return}{
\filldraw[rounded corners=3pt,fill=lagoon!6,draw=lagoon!40] (\x-2.24,.05) rectangle ++(4.48,2.38);
\node[text=lagoon,font=\sffamily\bfseries\Large] at (\x,1.63) {$\val$};
\node at (\x,.70) {\txt};
}
""")
pause=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\small\bfseries] at (0,5.1) {PAUSE AT ANY MEMORY VALUE};
\foreach \y/\k in {3.70/k,1.00/l}{
\foreach \x/\i in {1.6/s,7.5/e,13.4/t}{
\filldraw[rounded corners=2pt,fill=steel!6,draw=steel!50] (\x-1.48,\y-.55) rectangle ++(2.96,1.10);
\node at (\x,\y) {$(\i,\k)$};
}
\draw[->,thick,lagoon] (3.16,\y)--(5.94,\y);
\draw[->,thick,lagoon] (9.06,\y)--(11.84,\y);
}
\node[text=lagoon] at (4.55,2.38) {replay the first path};
\node[text=lagoon] at (10.45,2.38) {undo the second};
\node at (7.5,-.15) {The same physical target $e$ connects the two inputs at either fixed memory value.};
""")
ring=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\small\bfseries] at (0,5.30) {EIGHT SEGMENTS AT BYTE $t$};
\foreach \x/\v/\n in {0/0/40,1/1/40,2/2/40,3/3/40,4/4/39,5/5/39,6/6/39,7/7/9}{
\filldraw[draw=lagoon,fill=lagoon!7] (.85+1.9*\x,4.12) circle (.44);
\node at (.85+1.9*\x,4.12) {$v_{\v}$};
\draw[->,steel,thick] (.85+1.9*\x,3.62)--(.85+1.9*\x,3.02);
\filldraw[rounded corners=2pt,draw=steel!55,fill=steel!6] (.16+1.9*\x,2.05) rectangle ++(1.38,.90);
\node at (.85+1.9*\x,2.5) {\n};
}
\foreach \x in {0,...,6}{
\draw[->,steel] (1.59+1.9*\x,2.5)--(1.79+1.9*\x,2.5)--(1.79+1.9*\x,4.12)--(2.25+1.9*\x,4.12);
}
\draw[->,thick,lagoon] (14.15,1.98)--(14.15,1.52)--(-.15,1.52)--(-.15,4.12)--(.31,4.12);
\node at (7.5,.94) {Each box gives the number of available flats. Enter one, then exit to the next profile.};
\node[text=lagoon] at (7.5,.23) {The return from segment seven increments the byte and shifts the hidden rank.};
""")
marks=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\small\bfseries] at (0,4.35) {FLAT ZERO \quad / \quad 256 SLOTS};
\foreach \x/\z/\n/\c in {0/40/40/steel,40/80/40/lagoon,80/120/40/steel,120/160/40/lagoon,160/200/40/steel,200/240/40/lagoon,240/256/16/steel}{
\filldraw[fill=\c!13,draw=\c!75] (.056*\x+.27,2.35) rectangle (.056*\z+.27,3.4);
\node at (.028*\x+.028*\z+.27,2.88) {\n};
\draw[thick,lagoon] (.056*\z+.27,2.26)--(.056*\z+.27,2.04);
}
\foreach \x/\n in {0/0,40/40,80/80,120/120,160/160,200/200,240/240,256/0}{
\node[font=\sffamily\scriptsize] at (.056*\x+.27,1.68) {\n};
}
\node at (7.5,.86) {Visit lengths appear inside the bars. The right endpoint is the marked exit byte.};
\node[text=steel] at (7.5,.18) {The last visit uses bytes $241$ through $255$ and then $0$.};
""")
entropy=plate(r"""
\node[anchor=west,text=lagoon,font=\sffamily\small\bfseries] at (0,4.23) {SAME RAW COUNTS \quad / \quad DIFFERENT OBSERVER};
\node[anchor=west] at (0,3.28) {Original shifts};
\node[anchor=west] at (0,2.03) {Relabeled shifts};
\foreach \y/\a/\b in {3.28/+/-,2.03/+/+}{
\foreach \x/\s in {5.5/\a,6.9/\b}{
\filldraw[fill=lagoon!8,draw=lagoon] (\x,\y) circle (.46);
\node[font=\sffamily\large] at (\x,\y) {$\s$};
}}
\node[anchor=west] at (8.3,3.28) {Opposite answers \quad $U=4/147$};
\node[anchor=west] at (8.3,2.03) {Equal answers \qquad $U=0$};
\node at (7.5,.80) {The signs illustrate a pair at one early record and memory value.};
\node at (7.5,.17) {Both rows still leave one bit of uncertainty about the rank.};
""")
def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("execution/README.md")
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
        pieces[0]+=result
        pieces[1]+=pause
        pieces[4]+=ring
        pieces[5]+=marks
        pieces[9]+=entropy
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
        shutil.copyfile(t/'study.pdf','Execution.pdf')

if __name__=='__main__':
    main()
