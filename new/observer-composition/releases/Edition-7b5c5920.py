"""Build the print edition from Observer 52, in a fresh temporary directory.
Run from any directory with python3 Edition-7b5c5920.py /absolute/output.pdf
Use Pandoc 3.1.11.1, XeLaTeX 2025, reportlab, pypdf, DejaVu and Latin Modern.
The tests of the science and plates run separately inside the released ZIP.
"""
from pathlib import Path
import sys,tempfile,re,subprocess,os
from pypdf import PdfWriter,PdfReader
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfbase import pdfmetrics
src=Path(__file__).resolve().parents[1]
out=Path(sys.argv[1]).resolve()
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/7b5c5920ee185d89117f78411422e21a32fdcbdc/new/observer-composition/"
names=["REPORT-52.md","interlock/Group.md","interlock/Metric.md","interlock/inplace/README.md","interlock/formal/README.md","interlock/repair/README.md","interlock/ATLAS.md"]
work=Path(tempfile.mkdtemp());os.chdir(work)
print(work,flush=True)
header=r"""
\usepackage{fancyhdr,titlesec,etoolbox}
\definecolor{teal}{HTML}{006F66}
\definecolor{ink}{HTML}{132E3A}
\definecolor{rulecolor}{HTML}{91ADA8}
\AtBeginDocument{\color{ink}}
\titleformat{\section}{\fontsize{24}{27}\selectfont\color{ink}\raggedright}{}{0pt}{}
\titleformat{\subsection}{\sffamily\bfseries\color{teal}\large\raggedright}{}{0pt}{}
\titleformat{\subsubsection}{\bfseries\large\raggedright}{}{0pt}{}
\setlength{\headheight}{17pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 5 2}
\fancyhead[R]{\color{ink}\sffamily\footnotesize WHO ENFORCES THE NEXT TURN?}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} 7b5c5920}
\fancyfoot[R]{\color{ink}\sffamily\bfseries\small\thepage}
\renewcommand{\headrulewidth}{.5pt}
\setlength{\emergencystretch}{5em}
\setlength{\tabcolsep}{4pt}
\AtBeginEnvironment{longtable}{\small\raggedright\renewcommand{\arraystretch}{1.17}}
\AtBeginDocument{\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal}}
\widowpenalty=9500\clubpenalty=9500
\raggedbottom
"""
Path('header.tex').write_text(header)
alltext=[]
for i,name in enumerate(names):
    s=(src/name).read_text()
    def ab(m):
        path=m[1]
        if path.startswith('https:'):return m[0]
        return ']('+base+os.path.normpath(str(Path(name).parent/path))+')'
    s=re.sub(r'\]\(([^)]+)\)',ab,s)
    s=s.replace('—',' - ').replace('–','-').replace('−','-')
    for mark in {0:['## 2 · Even','## 5 · The 168'],3:['| Seed | A offers']}.get(i,[]):
        s=s.replace(mark,'\\clearpage\n\n'+mark)
    if i:s=s.replace('# ','# '+chr(64+i)+'  /  ',1)
    alltext.append(s)
Path('text.md').write_text('\n\n\\clearpage\n\n'.join(alltext))
cmd=['pandoc','-s','text.md','-o','text.tex','-H','header.tex','-f','markdown+tex_math_dollars-implicit_figures-smart','-V','geometry:a4paper,left=22mm,right=22mm,top=23mm,bottom=22mm','-V','fontsize=11pt','-V','mainfont=Latin Modern Roman','-V','sansfont=DejaVu Sans','-V','monofont=DejaVu Sans Mono','-V','mathfont=Latin Modern Math','-V','linestretch=1.002','-V','lang=en']
subprocess.run(cmd,check=True)
for j in range(2):
    with open('run.log','w') as f:
        subprocess.run(['xelatex','-halt-on-error','-interaction=nonstopmode','text.tex'],stdout=f,stderr=f,check=True)
body=PdfReader('text.pdf')
for f in ['DejaVuSans','DejaVuSans-Bold','DejaVuSerif']:
    pdfmetrics.registerFont(TTFont(f,'/usr/share/fonts/truetype/dejavu/'+f+'.ttf'))
from math import pi,cos,sin
c=Canvas('cover.pdf',pagesize=A4)
def text(x,y,st,size=10,font='DejaVuSans',col='#143340'):
    c.setFillColor(HexColor(col));c.setFont(font,size);c.drawString(x,y,st)
def rule(a,b,d,e,col,w):
    c.setStrokeColor(HexColor(col));c.setLineWidth(w);c.line(a,b,d,e)
c.setFillColor(HexColor('#F5F4EF'));c.rect(0,0,*A4,stroke=0,fill=1)
green='#00776A';dark='#143340'
text(43,790,'O B E L I S K    /    O B S E R V E R    5 2',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,696,'Who enforces',47,'DejaVuSerif')
text(41,640,'the next turn?',47,'DejaVuSerif')
text(43,594,'Two possible laws on the same eight residents',16,'DejaVuSans',green)
red='#A74429'
text(43,522,'E   /   ONE FORK, TWO REQUIRED INVERSES',10,'DejaVuSans-Bold',green)
for i,number in enumerate([3,1,39,8,48,34,64,128]):
    x=43+64*i
    c.setFillColor(HexColor(dark))
    c.roundRect(x,468,58,28,2,stroke=0,fill=1)
    text(x+25-3*(len(str(number))-1),477,str(number),12,'DejaVuSans-Bold','#ffffff')
cx=295
for inverse,dy in [(False,66),(True,-66)]:
    col=red if inverse else green
    rule(68,355,cx,355+dy,col,1.6)
    rule(cx,355+dy,521,355,col,1.6)
    c.setFillColor(HexColor(col))
    c.circle(cx,355+dy,6,stroke=0,fill=1)
    text(165,398 if not inverse else 301,'57' if inverse else '01',15,'DejaVuSans-Bold',col)
    text(399,398 if not inverse else 301,'01' if inverse else '57',15,'DejaVuSans-Bold',col)
for x,t in [(68,'Fork'),(521,'Join')]:
    c.setFillColor(HexColor(dark))
    c.circle(x,355,7,stroke=0,fill=1)
    text(x-12,370,t,10,'DejaVuSans-Bold')
for i,number in enumerate([3,2,39,8,48,34,64,162]):
    x=43+64*i
    c.setFillColor(HexColor(green if i in [1,7] else dark))
    c.roundRect(x,215,58,28,2,stroke=0,fill=1)
    text(x+25-3*(len(str(number))-1),224,str(number),12,'DejaVuSans-Bold','#ffffff')
text(43,170,'Both rules give exactly the same eight grades at the join. The next',11)
text(43,151,'reverse contact must be 57 on the upper path and 01 on the lower.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 52    /    SIX SUPPLEMENTS    /    NINE EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source 7b5c5920    •    Written proofs, exact calculations, Lean and native controls',9)
c.linkURL(base+'REPORT-52.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'interlock/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'Who enforces the next turn? | Observer 52','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
