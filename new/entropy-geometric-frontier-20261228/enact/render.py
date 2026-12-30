"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, hashlib
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "What it takes to enact the December reflection").replace("DECEMBER 21","DECEMBER 21 FORK")
header=header.replace("28 DEC 2026","30 DEC 2026")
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

def node(x,y,txt,opt=""):
    return rf"\node[{opt}] at ({x},{y}) {{{txt}}};"
def badge(x,y,t,c='lagoon'):
    return node(x,y,t,'fill='+c+'!8,rounded corners=3pt,inner sep=7pt,text='+c)
def flow():
    s=title('ONE INDEPENDENT DISPATCH',5.6)
    s+=badge(3.1,4.52,'Held word','ink')+badge(11,4.52,'Fresh arrival','ink')
    s+=badge(7,3.1,'Same address?','steel')+badge(1.28,3.1,'Miss','ember')
    s+=badge(7,1.63,'Same answer?','steel')
    s+=badge(2.7,.26,'Keep')+badge(11.5,.26,'Apply the controller')
    s+=r'''\draw[steel,->] (3.1,4.04)--(3.1,3.77)-|(6.3,3.53);
\draw[steel,->] (11,4.04)--(11,3.77)-|(7.7,3.53);
\draw[ember,->] (5.25,3.1)--(2.18,3.1) node[midway,above]{No};
\draw[steel,->] (7,2.65)--(7,2.08) node[midway,right]{Yes};
\draw[lagoon,->] (5.28,1.63)--(2.7,1.63) node[midway,above]{Yes}--(2.7,.72);
\draw[lagoon,->] (8.72,1.63)--(11.5,1.63) node[midway,above]{No}--(11.5,.72);'''
    return plate(s)
def chain():
    s=title('WHAT THE PROOF USES',6.5)
    for k,(x,y) in enumerate([('Midnight comparison','Record classes and the permitted replies'),
        ('December 6:48','The cost of comparing twice through a record'),
        ('Quarter turn','Balanced replies on the minimal carrier'),
        ('Fresh matching','A single test for the law and the move'),
        ('Optimal dispatch','A separate task that forces that test'),
        ('Ordered crossing','The private resource needed to enact it')]):
        h=5.5-k
        s+=node(0,h,x,'anchor=west')+node(5.05,h,y,'text=steel,anchor=west')
        s+=rf'\fill[lagoon] (4.68,{h}) circle (2.5pt);'
        if k:s+=rf'\draw[->,lagoon] (4.68,{h+.87})--(4.68,{h+.16});'
    return plate(s)
def graph():
    s=title('ONE REPLY AND TWO REPLIES   /   CHART DETAIL',6.4)
    def xy(t,u):return (1.25+9*(t-.68)/.13,1.1+4*u/.064)
    s+=r'\draw[steel,->](1.25,1.1)--(10.75,1.1);\draw[steel,->](1.25,1.1)--(1.25,5.75);'
    for u in [.02,.04,.06]:
        x,y=xy(.68,u)
        s+=node(.67,y,str(u))+rf'\draw[steel](1.15,{y})--(1.33,{y});'
    for t in [.69,.73,.77,.81]:
        x,y=xy(t,0)
        s+=node(x,.7,str(t))+rf'\draw[steel]({x},1)--({x},1.18);'
    s+=node(.85,5.67,'$U$')+node(10.94,.7,'$r^2$')
    def curve(f,c,start,step):
        return r'\draw[very thick,'+c+'] '+' -- '.join("(%0.5f,%0.5f)"%f(start+step*j) for j in range(101))+';'
    def point(u):return xy((252*(1-u)/286)**2+u,u)
    s+=curve(lambda t:xy(t,3*t*t/64),'lagoon',.68,.0013)
    s+=curve(point,'steel',0,.00064)
    for x,t,c in [(8/294,'One','ink'),(16/302,'Two','ember')]:
        a,b=point(x)
        s+=rf'\fill[{c}]({a},{b}) circle(3pt);'+node(a-.35,b+.35,t,'text='+c+',anchor=east')
    s+=node(11.22,4.1,'Packet law','text=steel,anchor=west')
    s+=node(11.22,3.22,'Counted shell','text=lagoon,anchor=west')
    s+=node(11.22,2.5,r'$U=3r^4/64$','text=lagoon,anchor=west')
    s+=node(7.2,0,'The dots use the optimal blind rate for one and two independent reply bits.','text=steel')
    return plate(s)
def rankplot():
    s=title('COST OF A RICHER REPLY   /   FIXED PUBLIC ADDRESS',5.8)
    for r in range(1,10):
        x=1.48*r
        h=.36*(10-r)
        col='lagoon' if r==1 else 'steel'
        s+=rf'\fill[{col}!80]({x-.47},1.27) rectangle ({x+.47},{1.27+h});'
        s+=node(x,1.59+h,str(2**(10-r)),'text='+col)+node(x,.94,str(r))
    s+=r'\draw[steel](.65,1.27)--(14,1.27);'
    s+=node(7.32,.1,r'Active reply bits. Labels give flat mass per raw word. Height uses $\log_2$.','text=steel')
    return plate(s)
def phases():
    s=title('PRIVATE PHASE   /   THE PRODUCT FIXES THE DIRECTION',5.45)
    for x,y,i in [(2,1,0),(5,4.1,1),(8,1,2)]:
        s+=node(x,y,str(i),r'circle,fill=lagoon!10,text=lagoon,minimum size=9mm')
    s+=r'''\draw[->,lagoon,thick](2.37,1.37)--(4.62,3.71);
\draw[->,lagoon,thick](5.38,3.71)--(7.63,1.37);
\draw[->,lagoon,thick](7.45,1)--(2.55,1);'''
    for h,t in [(4,'Positive to negative'),(3.28,'advances one place.'),(2.12,'The reverse pivot'),(1.4,'goes back one place.')]:
        s+=node(9.33,h,t,'anchor=west,text=steel')
    s+=node(7.2,.01,'The three phase classes must have equal mass.','text=lagoon')
    return plate(s)
def tracks():
    s=title('ACTUAL F19 MOVES   /   TARGET COLOUR 1',5.9)
    for pos,(j,trace) in enumerate([(0,'1100'),(1,'10'),(2,'01')]):
        start=pos*5+.3
        x=[j,(-j)%3,1]
        s+=node(start+1.71,5.13,'Phase '+str(j),'text=steel')
        for k in range(5):
            y=4.29-.89*k
            if k>len(trace):break
            for i,v in enumerate(x):
                col=['steel','ink','lagoon'][v]
                s+=node(start+.67+1.04*i,y,str(v),'circle,inner sep=3pt,text='+col+',fill='+col+'!11')
            if k<len(trace):
                a=int(trace[k])
                for i in range(3):
                    b=a+(a+1-i) if i in (a,a+1) else i
                    x1,x2=start+.67+1.04*i,start+.67+1.04*b
                    c='lagoon' if b!=i else 'steel!45'
                    s+=rf'\draw[{c},thick]({x1},{y-.2})--({x2},{y-.69});'
                x[a],x[a+1]=(2*x[a]-x[a+1])%3,x[a]
        assert x==[(j+1)%3,(-j-1)%3,2]
    s+=node(7.2,-.02,'The rightmost slot ends at 2. Negating all colours gives the other three paths.','text=steel')
    return plate(s)
def costs():
    s=title('PRIVATE TRANSFORMATIONS   /   ONE ACTIVE NAME',5.85)
    for k in range(5):
        c='steel' if k<4 else 'lagoon'
        y=4.77-.91*k
        n=44-k*(k+1)
        s+=node(.71,y,str(2*k))
        s+=rf'\fill[{c}!83](1.4,{y-.26}) rectangle ({1.4+.204*n},{y+.26});'
        s+=node(11.1,y,rf'$3\cdot2^{{{n}}}$','text='+c+',anchor=west')
    s+=node(7.15,.17,r'Left, selector budget in \texttt{change} gates. Bars give the binary exponent.','text=steel')
    return plate(s)
figures={0:flow(),1:chain(),5:graph(),6:rankplot(),12:phases(),15:tracks(),18:costs()}

def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("enact/README.md")
    source=re.sub(r'^\[Reading copy\].*? · ', '', source, flags=re.M)
    source=source.replace('\n## ', '\n\n\\clearpage\n\n## ')
    appendix=report.chapter("enact/Theorem.md").replace('\n## ', '\n\n\\clearpage\n\n## ')
    source+='\n\n\\clearpage\n\n'+appendix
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
        assert len(pieces)==36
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
        Path('Enact.pdf').write_bytes(tag.sub(ids(content_id),blank))

if __name__=='__main__':
    main()
