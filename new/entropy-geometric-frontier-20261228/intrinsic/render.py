"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([(13,12,19,10,23,23),(35,19,46),(20,20,20,20,20)])
header=report.header.replace("What a second crossing can still distinguish",
    "Can the packet supply its own eight occurrences?").replace("DECEMBER 21","PACKET STUDY")
header+=r"""
\usepackage{tikz}
\titleformat{\section}{\sffamily\bfseries\huge\color{ink}}{\thesection}{0.7em}{}
\titleformat{\subsection}{\sffamily\bfseries\Large\color{ink}}{\thesubsection}{0.7em}{}
\titleformat{\subsubsection}{\sffamily\bfseries\large\color{lagoon}}{\thesubsubsection}{0.7em}{}
"""
fig=r"""
\begin{center}
\begin{tikzpicture}[x=1cm,y=1cm,every node/.style={font=\sffamily\small,text=ink}]
\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (-.2,2.3) {ONE EARLY HISTORY};
\node[anchor=east,font=\sffamily\bfseries\small,text=lagoon] at (14.8,2.3) {286 LATE HISTORIES};
\foreach \x/\label in {0/{z_0,z_3,z_6},2.5/{z_1,z_4,z_7},5/{z_2,z_5,z_8},7.5/{c_0,c_1,c_2}} {
  \node[rounded corners=2pt,fill=ink!7,minimum width=2.25cm,minimum height=.7cm] at (\x+1,1.65) {$\label$};
  \draw[->,steel] (\x+1,1.25)--(\x+1,.86);
}
\foreach \x/\label in {0/v_0,2.5/v_1,5/v_2} {
  \node[rounded corners=2pt,fill=lagoon,minimum width=2.25cm,minimum height=.64cm,text=white] at (\x+1,.48) {$\label$};
}
\node[rounded corners=2pt,fill=ink,minimum width=2.25cm,minimum height=.64cm,text=white] at (8.5,.48) {$h$};
\node at (3.5,-.31) {8 visible sign profiles};
\node at (8.5,-.31) {hidden switch};
\draw[steel!50] (10.4,-.45)--(10.4,2.35);
\node at (12.8,1.64) {Empty early word};
\node at (12.8,.87) {269 aligned covers};
\node at (12.8,.34) {17 mixed covers};
\node at (12.8,-.31) {inert switch};
\end{tikzpicture}
\end{center}
"""
def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798416000")
    source=report.chapter("intrinsic/README.md")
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
        shutil.copyfile(t/'study.pdf','Packet.pdf')

if __name__=='__main__':
    main()
