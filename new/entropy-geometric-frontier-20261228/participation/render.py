"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, shutil
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "What must survive to act again?").replace("DECEMBER 21","PARTICIPATION")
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




def rowtitle(label,ht):
    return r"\node[anchor=west,font=\sffamily\bfseries\small,text=lagoon] at (0,"+str(ht)+") {"+label+"};\n"
def node(x,y,c='ink'):
    return rf"\fill[{c}] ({x},{y}) circle (.105);"+'\n'
def link(x,y,a,b,c='steel'):
    return rf"\draw[{c},line width=.82pt] ({x},{y})--({a},{b});"+'\n'

def opening():
    t=rowtitle("SAME TOTAL ACTION ON ALL 64 TARGETS",7.0)
    for j,(label,desc,n,extra) in enumerate([
        ("Six turns","9 names in one orbit",3,[]),
        ("Seven turns","63 names in one orbit",4,[(i,3) for i in range(3)]),
        ("Eight turns","36 charged names",5,[(i,r) for i in range(3) for r in (3,4)])]):
        xx=2.5+5.3*j
        t+=rf"""\node[font=\sffamily\bfseries] at ({xx},6.05) {{{label}}};
\node[font=\sffamily\small,text=lagoon] at ({xx},1.93) {{{desc}}};
"""
        xs=[xx+i-1 for i in range(3)]
        ys=[xx+(i-(n-1)/2)*.79 for i in range(n)]
        base=[(i,r) for i in range(3) for r in range(3) if (i!=r)==(j==1)]
        for i,r in base+extra:t+=link(xs[i],3.0,ys[r],5.18,'lagoon' if r>=3 else 'steel')
        for x in xs:t+=node(x,3.0)
        for x in ys:t+=node(x,5.18,'lagoon')
    t+=r"""
\draw[steel!40] (0,1.26)--(15.5,1.26);
\node[text=steel,anchor=west] at (0,.74) {Each dot is a position. Each edge is a positive comparison between its actors.};
\node[text=steel,anchor=west] at (0,.07) {The three starting words admit different sets of participants under crossings.};
"""
    return plate(t)

def triangle():
    return plate(rowtitle("ONE RETURN, THREE PARTNERS",5.4)+r"""
\foreach \x/\sym/\ans in {1.3/{a}/{0},6.7/{Ga}/{1},12.1/{G^2a}/{1}}{
  \draw[draw=lagoon,fill=lagoon!6] (\x,3.58) circle (.74);
  \node[font=\sffamily\large] at (\x,3.58) {$\sym$};
  \node[text=steel] at (\x,2.16) {$B(a,\sym)=\ans$};}
\draw[->,steel,thick] (2.2,3.58)--node[above]{$G$}(5.8,3.58);
\draw[->,steel,thick] (7.6,3.58)--node[above]{$G$}(11.2,3.58);
\draw[->,steel,thick] (13,3.58)--(14.5,3.58)--(14.5,1.25)--(.14,1.25)--(.14,3.58)--(.46,3.58);
\node[text=lagoon] at (7.3,.55) {The silent position distinguishes the three shifts.};
""")

def diagnosis():
    return plate(rowtitle("ON ONE TARGET, A FOUR-VERTEX PATH",5.8)+r"""
\draw[line width=1.2pt,steel] (1.6,4.57)--(13.6,4.57);
\foreach \x/\sym/\lab in {1.6/{s}/{sensor},5.6/{a_1}/{one turn},9.6/{a_2}/{two turns},13.6/{a_3}/{three turns}}{
  \filldraw[draw=steel,fill=white] (\x,4.57) circle(.44);
  \node at (\x,4.57) {$\sym$};
  \node[text=steel] at (\x,3.57) {\lab};}
\node[anchor=west] at (0,2.3) {Shortest test for the farthest difference};
\node[anchor=west,text=lagoon] at (9.7,2.3) {$a_3,\,a_2,\,a_1$};
\node[anchor=west] at (0,1.45) {Read all three hidden bits without resetting};
\node[anchor=west,text=lagoon] at (9.7,1.45) {$a_1\mid a_2,\,a_1\mid a_3,\,a_2,\,a_1$};
\draw[steel!30] (0,.87)--(15.2,.87);
\node[text=steel,anchor=west] at (0,.26) {Vertical marks end a block. Earlier answers correct later disturbances.};
""")

def table(title,heads,rows,xpos):
    h=len(rows)+1
    t=rowtitle(title,h+.93)
    for i,row in enumerate([heads]+rows):
        if i:
            t+=rf"\draw[steel!28] (0,{h-i+.49}) -- (15.55,{h-i+.49});"
        for x,item in zip(xpos,row):
            style="text=steel,font=\\sffamily\\bfseries\\footnotesize" if not i else "text=ink"
            t+=rf"\node[anchor=west,{style}] at ({x},{h-i}) {{{item}}};"+'\n'
    return plate(t)

def cube():
    t=rowtitle("THE EIGHT ACTORS IN A SHORTEST CONNECTED WORD",5.1)
    v=[(.6,3.95),(4.7,3.95),(4.7,.32),(.6,.32),(1.8,2.9),(3.5,2.9),(3.5,1.4),(1.8,1.4)]
    for i,j in [(i,(i+1)%4) for i in range(4)]+[(i,i+4) for i in range(4)]+[(i,4+(i+1)%4) for i in range(4,8)]:
        t+=link(*v[i],*v[j])
    for i,p in enumerate(v):
        t+=node(*p,'lagoon' if i in (0,2,5,7) else 'ink')
    t+=r"""
\node[anchor=west] at (6.26,3.7) {Each $e_j$ meets the three $b_i$ with $i\ne j$.};
\node[anchor=west] at (6.26,2.65) {The other four actors form the opposite color.};
\node[anchor=west,text=lagoon] at (6.26,1.6) {No extra positions are needed here.};
\node[anchor=west,text=steel] at (6.26,.55) {Edges show comparisons, not time order.};
"""
    return plate(t)

def disk():
    return plate(rowtitle("AT ZERO BIAS, THE RECORD SETS THE RADIUS",7.6)+r"""
\filldraw[fill=steel!4,draw=steel] (3.76,3.65) circle (2.98);
\draw[steel!50,dashed] (3.76,3.65) circle (2.581);
\draw[lagoon,thick,->] (6.76,3.65)--(3.9,3.65);
\fill[ink] (3.76,3.65) circle (.11);
\fill[lagoon] (6.74,3.65) circle (.11);
\fill[steel] (3.76,6.231) circle (.11);
\draw[steel] (3.76,6.231)--(7.6,6.231);
\node[anchor=west,text=steel] at (7.8,6.23) {$r^2=3/4$ after the correlated bit};
\node[anchor=west] at (7.8,4.56) {$r=1$ when only $G$ remains};
\node[anchor=west] at (7.8,3.31) {$r=0$ when this answer survives};
\node[anchor=west,text=lagoon,align=left] at (7.8,1.51) {Only radius is specified here.\\The plotted angle has no role.};
""")

def window():
    t=rowtitle("A SINGLE WINDOW AT POSITION THREE",5.15)
    for i in range(4):
        t+=rf"\node[anchor=west,text=steel] at (.08,{4.12-i}) {{$h={i}$}};"
        for j in range(6):
            c="lagoon!16" if abs(j-2)<=i else "steel!4"
            x=2.6+1.4*j
            t+=rf"\filldraw[draw=steel!35,fill={c},rounded corners=2pt] ({x},{3.8-i}) rectangle ++(1.18,.65);"
            t+=rf"\node at ({x+.59},{4.12-i}) {{$\lambda_{j+1}$}};"
        t+=rf"\node[anchor=west,text=lagoon] at (11.4,{4.12-i}) {{{min(6,2*i+1)} "+('bit' if i==0 else 'bits')+"};"
    t+=r"""\draw[draw=lagoon,thick,rounded corners=3pt] (5.32,.66) rectangle (6.66,4.59);
\node[anchor=west,text=steel] at (0,.06) {Shading marks the original answers a record must determine by horizon $h$.};"""
    return plate(t)



figures={
    0:opening(),3:diagnosis(),4:triangle(),6:window(),15:cube(),24:disk(),
    10:table("ONE ACTOR REUSED ON THE SAME TARGET",
        ["ACTOR","AFTER TURNING $b$","READ BY $e,f$"],
        [[r"$a$","$a+b$","00"],["$a+c+e$","$a+b+c+e$","01"],
         ["$a+c+f$","$a+b+c+f$","10"],["$a+c+e+f$","$a+b+c+e+f$","11"]],[0,5.3,11]),
    16:table("FREE PARAMETERS AFTER NORMALIZATION",
        ["COMMON SHARE ATTACHED TO","2 PAIRS","3 PAIRS","4 PAIRS","5 PAIRS"],
        [["Actor in any shortest word","1","8","0","0"],["Line of a fixed return","1","8","15","0"],
         ["Plane of a fixed charge","1","80","35","0"],["Any active plane","10","0","0","0"]],[0,6.9,9.13,11.35,13.6]),
    20:table("THE THREE CYCLIC READINGS",
        ["SILENCE","COMPARISON ROW","INTEGRAL VALUE"],
        [["First","0 1 1","$1$"],["Second","1 0 1","$z^2$"],["Third","1 1 0","$z$"],
         ["All","0 0 0","$1+z+z^2=0$"]],[0,4.5,10.2])}


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("participation/README.md")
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
        shutil.copyfile(t/'study.pdf','Participation.pdf')

if __name__=='__main__':
    main()
