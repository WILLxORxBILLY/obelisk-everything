"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, hashlib
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "Which distinctions survive another turn?").replace("DECEMBER 21","JOINT RESPONSES")
header=header.replace("28 DEC 2026","29 DEC 2026")
header=r"\usepackage{longtable}"+header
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
w=runpy.run_path(str(here/'twins.py'))
def node(x,y,txt,opt=""):
    return rf"\node[{opt}] at ({x},{y}) {{{txt}}};"
def tile(x,y,col,a=.35,b=.35):
    return rf"\fill[{col},rounded corners=1.4pt]({x-a},{y-b}) rectangle ({x+a},{y+b});"
def step():
    body=title(r"LEAST NUMBER OF RESPONSES \quad / \quad STRICT POSITIVE PRODUCT",9.45)
    def x(q):return 1.1+13.8*q
    def y(n):return 1.65+0.76*(n-16)
    for n in (16,19,22,23,24):
        body+=rf'\draw[steel!20] (1.1,{y(n)})--(14.9,{y(n)});'+node(.95,y(n),n,'anchor=east')
    for q,s in [(0,0),(.25,'1/4'),(.5,'1/2'),(2/3,'2/3'),(.75,'3/4'),(1,1)]:
        body+=rf'\draw[steel!18] ({x(q)},1.35)--({x(q)},8.25);'+node(x(q),1.25,'$'+str(s)+'$','anchor=north')
    for l,r,n,start,stop in [(0,.25,19,0,0),(.25,.5,22,1,0),(.5,2/3,19,0,1),(2/3,.75,23,0,0),(.75,1,24,1,0)]:
        body+=rf'\draw[lagoon,line width=2.3pt] ({x(l)},{y(n)})--({x(r)},{y(n)});'
        for q,c in [(l,start),(r,stop)]:
            body+=rf'\draw[lagoon,line width=1pt,fill={"lagoon" if c else "white"}]({x(q)},{y(n)})circle(3pt);'
    body+=rf'\fill[lagoon] (1.1,1.65) circle(3.3pt);\fill[ember]({x(.5)},{y(23)})circle(4pt);'
    body+=node(7.6,y(23),'23 at one half','anchor=east,text=ember')
    body+=node(.75,.1,'Filled endpoints are attained.','anchor=west,text=steel')
    body+=node(15.2,.1,'Squared disk radius $U=r^2$','anchor=east,text=steel')
    return plate(body)

def matrix(kind):
    data=w['g']['masks']
    common=data[0]|data[1]|data[2]|data[3]
    body=title(("SAFE SECOND DIRECTIONS BEHIND EACH RECORD","VISITS BY RECORD AND REPLY","THE TWO 28-RESPONSE CONSTRUCTIONS")[kind],9.7)
    for k,key in enumerate(['Adaptive','Blocked']):
        x=8*k
        L=w['examples'][key]
        t=sum(1<<i for i,a in enumerate(L) if a)
        body+=node(x,8.8,key if kind!=2 else ['Below the cut','Above the cut'][k],r'anchor=west,font=\sffamily\bfseries')
        body+=node(x+7.2,8.8,'Reply $T$' if kind else 'Direction','anchor=east,text=steel')
        body+=node(x+.37,8,'$R$','text=steel')
        for i in range(8):
            y=7.3-.8*i
            body+=node(x+.37,y,i,'text=steel')
            safe=w['pol']['allowed'](t,i)
            for j in range(8 if kind else 7):
                q=j+int(not kind)
                u=x+1.18+j*(.8 if kind else .92)
                if not i:body+=node(u,8,q,'text=steel')
                a=L[i*8+j] if kind else safe>>q&1
                bg='steel!6' if not a else ('lagoon!'+str(10+9*a) if kind else 'lagoon!22')
                if not safe and not kind:bg='ember!18'
                if kind==2:
                    b=1<<(8*i+j)
                    bg='lagoon' if common&b else 'ember' if data[4+k]&b else 'steel!9'
                body+=tile(u,y,bg)
                if kind==1 and a:body+=node(u,y,a)
                if not kind and a:body+=rf'\fill[lagoon]({u},{y})circle(2.7pt);'
                if not kind and not safe and j==3:body+=node(u,y,'None',r'text=ember,font=\sffamily\bfseries')
    if kind==2:
        body+=node(0,.6,'Common 24','text=lagoon,anchor=west')+node(4.3,.6,'Four added','text=ember,anchor=west')+node(8,.6,'Each side uses five vertices.','text=steel,anchor=west')
    else:
        note="Each row sums to ten. Both arrays have the same count histogram." if kind else "A dot marks a move that separates the row. Row 6 on the right has none."
        body+=node(0,.65,note,'text=steel,anchor=west')
    return plate(body)

def dots():
    body=title("SIX STAR TOGGLES AND FOUR DUAL PROBES",6.45)
    opt='circle,fill=ink,text=white,minimum size=7mm'
    for i,key in enumerate('abcde'):
        x=1.55+3.02*i
        body+=rf'\draw[steel!60] (7.59,5.23)--({x},3);'
        if i:
            body+=rf'\draw[lagoon,line width=1.2pt] ({x},3)--({x},.92);'+node(x,.92,'pqrv'[i-1],opt.replace("ink","lagoon"))
    body+=node(7.59,5.23,'s',opt)
    for i,key in enumerate('abcde'):
        body+=node(1.55+3.02*i,3,key,opt)
    return plate(body+node(1.55,.92,'listeners','text=steel'))

def counts():
    body=title("HOW MANY VISITS CAN HIT THE CIRCLE?",6.7)
    for i in range(1,21):
        x=.95+1.49*((i-1)%10)
        y=5.25-2.05*((i-1)//10)
        c='lagoon' if i&(i-1) else 'ember'
        body+=tile(x,y,c+'!13',.64,.79)+node(x,y+.23,16*i,'text='+c+r',font=\sffamily\bfseries')+node(x,y-.35,'$m{=}'+str(i)+'$',r'text=steel,font=\sffamily\scriptsize')
    body+=node(.2,1.53,'Excluded powers of two','text=ember,anchor=west')+node(8,1.53,'Attainable with strict signs','text=lagoon,anchor=west')
    return plate(body+node(.2,.6,'Only multiples of 16 qualify for this test.','text=steel,anchor=west'))

def panel():
    u=w['d']
    body=title(r"FIRST PROBE FIXED \quad / \quad ROWS OF THRESHOLD",7.95)
    for i in range(8):
        x=1.23+i*1.84
        body+=node(x,6.86,'$R='+str(i)+'$')
        for j,t in enumerate(t for s,t in u['S'] if s==i):
            col='lagoon' if (i,t) in u['H'] else 'ember'
            if (i,t) in u['G'] and (i,t) in u['H']:col='ink'
            body+=node(x,5.76-1.14*j,t,'fill='+col+',text=white,circle,minimum size=8mm')
        body+=node(x,2.2,'East' if i<4 else 'West','fill=steel!9,rounded corners=2pt,minimum width=14mm')
    body+=node(.3,1.15,'Flat only','anchor=west,text=lagoon')+node(4.7,1.15,'Graph only','anchor=west,text=ember')+node(9.7,1.15,'Shared answer','anchor=west')
    return plate(body+node(.3,.31,'Numbers give $T$. East misses a pair in row 4, West in row 1.','anchor=west,text=steel'))

figures={0:step(),2:dots(),4:matrix(2),24:counts(),32:panel(),35:matrix(0),36:matrix(1)}


def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("threshold/README.md")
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
              '-V','colorlinks=true','-V','linestretch=1.36']
        tex=subprocess.run(args,input=source,text=True,capture_output=True,check=True).stdout
        pieces=tex.split(r'\clearpage')
        assert len(pieces)==39
        pieces[-1]=pieces[-1].split(r'\end{document}')[0]
        for i,fig in figures.items():
            pieces[i]+=r'\par\vspace{9pt}'+fig
        tex=r'\clearpage'.join(pieces)+r'\end{document}'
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
        Path('Threshold.pdf').write_bytes(tag.sub(ids(content_id),blank))

if __name__=='__main__':
    main()
