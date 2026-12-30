"""Render the continuation using the source links and style of the earlier report."""
from pathlib import Path
import os, re, sys, subprocess, tempfile, hashlib
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import build_report as report

report.widths=iter([])
header=report.header.replace("What a second crossing can still distinguish",
    "Can the packet select its own crossing?").replace("DECEMBER 21","DECEMBER 21 FORK")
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
    s=title('ONE COMPARISON   /   TWO NECESSARY CONSEQUENCES',5.75)
    s+=badge(3,4.7,r'Act on this word \enspace $X(Sx)$','ink')
    s+=badge(11.5,4.7,r'Match fresh records \enspace $J_g X(x)$','ink')
    s+=badge(7.25,2.85,r'Mean squared difference is zero','steel')
    s+=badge(3,1,r'Every active answer reverses')
    s+=badge(11.5,1,r'Every name has equal mass')
    for x in (3,11.5):
        s+=rf'\draw[steel,->] ({x},4.23)--({x},3.88)-|(7.25,3.33);'
        s+=rf'\draw[lagoon,->] (7.25,2.35)--(7.25,1.96)-|({x},1.5);'
    s+=node(7.25,.06,r'For the stated packet record, the converse also holds.','text=steel')
    return plate(s)

def chain():
    s=title('FROM THE DECEMBER FORK TO THIS TEST',6.3)
    for i,(x,y) in enumerate([
        ('Midnight comparison','What is forced on a record?'),
        ('6:48 compression','Which component is lost at the second use?'),
        ('Quarter turn','Does an actual act reverse the residual?'),
        ('Independent return','Which pairs survive the auxiliary comparison?'),
        ('Fresh agreement','Does retrying both draws preserve the law?'),
        ('Endpoint reuse','Can the next value be predicted without leakage?')]):
        h=5.34-i
        s+=node(0,h,x,'anchor=west')+node(5.1,h,y,'text=steel,anchor=west')
        s+=rf'\fill[lagoon] (4.78,{h}) circle (2.5pt);'
        if i:s+=rf'\draw[->,lagoon] (4.78,{h+.87})--(4.78,{h+.16});'
    return plate(s)
def plot():
    s=title('COUNTED SHELL   /   REVEALING THE REPAIR LABEL AT FIXED DEPTH',6.4)
    def xy(t,u):return (1+48*(t-.62),.9+123*(u-.010))
    def curve(f,c):return r'\draw[very thick,'+c+'] '+ ' -- '.join("(%0.5f,%0.5f)"%xy(t,f(t)) for t in [.62+j*.001 for j in range(151)])+';'
    s+=r'\draw[steel,->](1,.9)--(8.75,.9);\draw[steel,->](1,.9)--(1,5.82);'
    for x in (.62,.66,.70,.74,.77):
        a,_=xy(x,0)
        s+=rf'\draw[steel]({a},.81)--({a},.99);'+node(a,.47,f'{x:.2f}')
    for u in (.02,.03,.04):
        _,y=xy(0,u)
        s+=rf'\draw[steel](.92,{y})--(1.08,{y});'+node(.36,y,f'{u:.2f}')
    s+=node(9.2,.5,'$r^2$')+node(.63,5.7,'$U$')
    s+=curve(lambda t:3*t*t/64,'lagoon')
    a,b=xy(16/21,4/147)
    c,d=xy(16/21-.014,4/147-.014)
    s+=rf'\draw[->,very thick,ember] ({a},{b})--({c},{d});\fill[ink] ({a},{b}) circle(2.8pt);'
    for y,t,col in [(5.14,r'$U=3r^4/64$','lagoon'),(4.07,r'Packet at $d=6/7$','ink'),
                    (3.07,r'$U$ and $r^2$ fall equally','ember'),(1.96,'Detail of the chart','steel'),(1.25,'Arrow shows direction','steel')]:
        s+=node(9.34,y,t,'anchor=west,text='+col)
    return plate(s)
def controls():
    s=title('SAME WORDS AND ALLOWED TURNS   /   FOUR OUTCOMES',5.6)
    for x,t in [(6.3,'Two reversals'),(11.6,'Three reversals')]:s+=node(x,4.53,t)
    for y,a in [(3.38,512),(2.05,4096)]:
        s+=node(.15,y,rf'$a={a}$','anchor=west')
        for x,t in [(6.3,'No pivots'),(11.6,'All pivot')]:
            t+=r'$\quad\cdot\quad$'+('on shell' if a==512 else 'off shell')
            s+=badge(x,y,t,'lagoon' if (x>10 and a==512) else 'steel')
    s+=node(7.1,.68,'The law fixes the shell. The selected move fixes the derivative.','text=steel')
    return plate(s)
def atoms():
    s=title('A SINGLE ODD VISIBLE TRIPLE   /   WORDS AT EACH MINUS COUNT',5.3)
    for j,h in enumerate([3,9,28,60,90,118,108,60,27,9],1):
        c='ember' if j%2 else 'lagoon'
        x=1.32*j
        s+=rf'\fill[{c}!83]({x-.41},1.27) rectangle ({x+.41},{1.27+h/40});'
        s+=node(x,1.57+h/40,str(h),'text='+c)+node(x,.94,str(j))
    s+=r'\draw[steel](.55,1.27)--(14,1.27);'
    s+=node(7.25,.2,r'The two 60s have the same parity. No equal sizes cross the parity cut.','text=steel')
    return plate(s)
def matched():
    s=title('THE SHARP ONE-BIT REPAIR   /   ONE ODD VISIBLE TRIPLE',4.9)
    for y,tail,txt in [(3.5,[1,8],'Odd'),(2.48,[3,6],'Even')]:
        s+=node(.25,y,txt,'anchor=west')
        for i,val in enumerate([2,7,19,21,39,41,51,67]+tail):
            col='lagoon' if i<8 else 'ember'
            s+=badge(2.15+i*1.25,y,str(val),col)
    s+=node(6.5,1.49,'247 words matched on each side','text=lagoon')
    s+=node(12.78,1.49,'9 left','text=ember')
    s+=node(7.25,.4,'Each box is one observed cell, grouped here by size.','text=steel')
    return plate(s)
def swap():
    s=title('ON A SPLIT PAIR   /   THE SECOND WORD SUPPLIES THE NEXT ENDPOINT',4.35)
    for x,c in [(3.3,'ink'),(11.3,'lagoon')]:
        s+=node(x,3.42,'First word' if x<5 else 'Partner')
        s+=badge(x,2.4,'Even bin $i$' if x<5 else 'Odd bin $j$',c)
        s+=badge(14.6-x,.58,'Even bin $i$' if x<5 else 'Odd bin $j$',c)
        s+=rf'\draw[->,thick,{c}] ({x},1.98)--({14.6-x},1);'
    return plate(s)
figures={0:flow(),1:chain(),2:plot(),12:controls(),15:atoms(),18:matched(),22:swap()}

def main():
    os.chdir(here)
    os.environ.setdefault("SOURCE_DATE_EPOCH","1798502400")
    source=report.chapter("selection/README.md")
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
        assert len(pieces)==27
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
        Path('Selection.pdf').write_bytes(tag.sub(ids(content_id),blank))

if __name__=='__main__':
    main()
