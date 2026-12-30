"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, hashlib
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "What the December return actually measures").replace("DECEMBER 21","DECEMBER 21 FORK")
header=header.replace("28 DEC 2026","29 DEC 2026")
header=r"\usepackage{longtable,pdfpages}"+header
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

import runpy
def node(x,y,txt,opt=""):
    return rf"\node[{opt}] at ({x},{y}) {{{txt}}};"
# Generated diagrams are functions of the proved profiles. No fitted data.
from math import sin,cos,pi,log2,sqrt
def path(fn,style,n=120):
    return r"\draw["+style+"] "+' -- '.join("(%0.5f,%0.5f)"%fn(j/n) for j in range(n+1))+";\n"
def flow():
    s=title("TWO READINGS OF ONE RETURN",5)
    for x,y,t,c in [(2,3.7,"Record pair $i,j$","steel"),(7.6,3.7,"Four signs and two bits","steel"),(13,3.7,"Return $Y$","ink"),
                    (3.1,1.75,"All trials","lagoon"),(11.3,1.75,"Trials with $v=1$","ember"),
                    (3.1,.4,"$2M=r^2=1-V$","lagoon"),(11.3,.4,r"$2\sqrt Z=U$","ember")]:
        s+=node(x,y,t,'fill='+c+'!8,rounded corners=3pt,inner sep=7pt,text='+c)
    s+=r"""\draw[->,steel,thick] (4,3.7)--(4.95,3.7);
\draw[->,steel,thick] (10.3,3.7)--(11.45,3.7);
\draw[->,thick,lagoon] (13,3.19)--(13,2.86)-|(3.1,2.25);
\draw[->,thick,ember] (13,2.86)-|(11.3,2.25);
\draw[->,thick,lagoon] (3.1,1.28)--(3.1,.88);
\draw[->,thick,ember] (11.3,1.28)--(11.3,.88);"""
    return plate(s)
def diagram():
    s=title("WHAT EACH STEP ADDS",5.9)
    for i,(main,aux) in enumerate([("Midnight incidence","Equal records and invisible variation"),("6:18 setpoints","Cone, cap and the area map"),("6:48 compression","Variance and the return expectation"),("7:29 minimal carrier","Quarter turn and entropy equality"),("This continuation","Recover the defect from the return")]):
        y=4.9-1.1*i
        s+=node(0,y,main,"anchor=west,text=ink")+node(5.9,y,aux,"anchor=west,text=steel")
        s+=rf"\fill[lagoon] (5.3,{y}) circle (2.4pt);"
        if i:s+=rf"\draw[->,lagoon] (5.3,{y+.95})--(5.3,{y+.17});"
    return plate(s)
def disk():
    s=title("CLOSURE OF THE ORIGINAL CELL",6.2)
    s+=r"""\fill[lagoon!6] (0.5,5.35)--(5.1,5.35)--(5.1,.75)--cycle;
\draw[steel,thick] (0.5,5.35)--(5.1,.75)--(5.1,5.35);
\draw[steel,dashed] (0.5,5.35)--(5.1,5.35);
\draw[lagoon,very thick] (1.88,3.97)--(4.05,3.97)--(4.05,1.8);
\fill[ember] (4.05,3.97) circle (2.3pt);
\draw[steel,->] (.5,.75)--(4.55,.75);
\draw[steel,->] (.5,.75)--(.5,4.8);"""
    for x,y,t in [(1.35,3.84,'$P_h$'),(3.67,1.52,'$P_v$'),(3.88,4.47,'$(r,h)$'),(.3,5.64,'$A$'),(.24,3,'$h$'),(2.6,.36,'$r$'),(5.45,.75,'pole')]:
        s+=node(x,y,t)
    s+=title('BALANCED DISK',6.2).replace('(0,','(8.15,')
    for a,c,sty in [(1,'ink','thick'),(1/sqrt(2),'lagoon','very thick'),(sqrt(3)/4,'ember','thick,dashed')]:
        s+=rf'\draw[{c},{sty}] (10.95,3.05) circle ({2.27*a});'
    s+=r'\fill[ink] (10.95,3.05) circle(2pt);'
    s+=node(8.85,.03,r'$1/\sqrt 2$ equilibrium','text=lagoon')+node(12.98,.03,r'$\sqrt 3/4$ cap','text=ember')
    return plate(s)
def chart():
    s=title("HOW EQUAL AREAS EXCHANGE",6)
    s+=r"""\draw[->,steel] (.6,.65)--(.6,5.65);
\draw[->,steel] (.6,.65)--(5.7,.65);
\draw[lagoon,very thick] (.6,5.15) arc (90:0:4.5);
\draw[steel,dashed] (.6,.65)--(3.78,3.83);
\draw[steel] (1.78,5)--(.6,.65)--(4.95,1.83);
\fill[ember] (1.765,4.997) circle(2.3pt);
\fill[ember] (4.947,1.815) circle(2.3pt);"""
    for x,y,t in [(.28,5.35,"$b$"),(5.5,.32,"$s$"),(4.65,4.2,'$U=V$'),(2.6,5.23,'$(s,b)$'),(5.73,2.1,'$(b,s)$')]:s+=node(x,y,t)
    s+=node(7.5,5.25,r'Volume per unit $\mathrm d d\,\mathrm d\phi\,\mathrm d\theta$','anchor=west,text=steel')
    s+=r'\draw[steel,->](7.8,1)--(14.5,1);\draw[steel,->](7.8,1)--(7.8,4.9);'
    s+=path(lambda a:(7.8+6.3*a,1+3.1*sin(pi*a)),'lagoon,very thick')
    s+=r'\draw[steel,dashed] (10.95,1)--(10.95,4.1);\fill[ember](10.95,4.1) circle(2.2pt);'
    for x,y,t in [(7.8,.58,'$0$'),(10.95,.58,r'$\pi/4$'),(14.1,.58,r'$\pi/2$'),(10.95,4.55,'$(1-d^2)/2$')]:s+=node(x,y,t)
    s+=node(7,0,r'At fixed depth the plot on the right uses the informational angle $\phi$.','text=steel')
    return plate(s)
def gap():
    s=title(r"GLIDES AT FIXED HISTORY   /   $N=12$",5.9)
    s+=r'\draw[steel,->](.55,1)--(14.55,1);\draw[steel,->](.55,1)--(.55,5.2);'
    def a(t):return cos(t*pi/2)**6
    def b(t):return sin(t*pi/2)**6
    s+=path(lambda t:(.55+13.5*t,1+970*a(t)*b(t)*(3*a(t)**2+3*a(t)*b(t)+b(t)**2)), 'ember,very thick')
    s+=node(.58,.62,'0')+node(7.3,.62,r'$\pi/4$')+node(14.05,.62,r'$\pi/2$')
    s+=node(10.8,4.65,r'$D_0(\tau)-D_v(\tau)$','text=ember')
    s+=node(10.8,3.66,'Same raw variance','text=steel')+node(10.8,2.98,'Same terminal defect','text=steel')
    s+=node(7.3,-.04,r'Test angle $\tau$ in radians. One vertical division is $0.001$.','text=steel')
    for j in [1,2,3]:
        s+=rf"\draw[steel](.44,{1+.97*j})--(.65,{1+.97*j});"
    return plate(s)
def entropy():
    def g(x):
        p=(1-x)/2
        return 0 if p==0 else -p*log2(p)-(1-p)*log2(1-p)
    s=title('BALANCED DISK   /   ENTROPY IN BITS',6.05)
    s+=r'\draw[steel,->](.5,.82)--(10.5,.82);\draw[steel,->](.5,.82)--(.5,5.65);'
    for f,c in [(lambda x:g(sqrt(1-x)),'lagoon'),(lambda x:g(sqrt(x)),'ink'),(lambda x:x,'ember')]:
        s+=path(lambda t:(.5+9.6*t,.82+4.4*f(t)),c+',very thick')
    s+=r'\draw[dashed,steel] (5.3,.82)--(5.3,3.465);\fill[ink] (5.3,3.465) circle(2.3pt);'
    for x,y,t in [(.47,.46,'0'),(5.3,.42,'$U=1/2$'),(10.1,.44,'1'),(.18,5.25,'1')]:s+=node(x,y,t)
    for y,t,c in [(4.65,'Upper $C$','lagoon'),(3.55,'Spectral $S$','ink'),(2.45,'Lower $C$','ember')]:
        s+=node(10.94,y,t,'anchor=west,text='+c)
    return plate(s)
figures={0:flow(),1:diagram(),9:chart(),10:disk(),12:entropy(),25:gap()}

def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("fork/README.md")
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
              '-V','colorlinks=true','-V','linestretch=1.50']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        pieces=tex.split(r'\clearpage')
        assert len(pieces)==37
        pieces[-1]=pieces[-1].split(r'\end{document}')[0]
        for i,fig in figures.items():
            pieces[i]+=r'\par\vspace{9pt}'+fig
        tex=r'\clearpage'.join(pieces)+r'\includepdf[pages=-,fitpaper=true]{../atlas/Obelisk-atlas.pdf}\end{document}'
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
        # Only the automatically generated file IDs vary with the scratch path.
        # Replace them with a content ID of the same length, keeping offsets.
        pdf=(t/'study.pdf').read_bytes()
        tag=re.compile(rb'/ID\[<[0-9a-f]{32}><[0-9a-f]{32}>\]')
        def ids(b):return b'/ID[<'+b+b'><'+b+b'>]'
        blank,n=tag.subn(ids(b'0'*32),pdf)
        assert n==1 and len(blank)==len(pdf)
        content_id=hashlib.sha256(blank).hexdigest()[:32].encode()
        Path('Fork.pdf').write_bytes(tag.sub(ids(content_id),blank))

if __name__=='__main__':
    main()
