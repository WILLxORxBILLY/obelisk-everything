"""Build the print edition from Observer 53, in a fresh temporary directory.
Run from any directory with python3 Edition-e59dab5b.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/e59dab5b8a041f12b5a393f0fccbafa2e49e5430/new/observer-composition/"
names=["REPORT-53.md","reach/Slack.md","reach/Route.md","reach/Forests.md","reach/persistence/README.md","reach/distance/README.md","reach/catalogue/README.md","reach/ATLAS.md"]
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 5 3}
\fancyhead[R]{\color{ink}\sffamily\footnotesize WHICH ENCOUNTERS REMAIN POSSIBLE?}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} e59dab5b}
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
    for key in {0:['## 6 · How much'],7:['## What was executed']}.get(i,[]):
        s=s.replace(key,'\\clearpage\n\n'+key)
    s=s.replace('From U both of these give $(4,13,43,71,16,32,91,142)$.','Both words from U give the same ordered grades.\n\n$$(4,13,43,71,16,32,91,142).$$')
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
text(43,790,'O B E L I S K    /    O B S E R V E R    5 3',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,698,'Which encounters',45,'DejaVuSerif')
text(41,643,'remain possible?',45,'DejaVuSerif')
text(43,594,'A sharp limit on what the eight can tell each other',16,'DejaVuSans',green)
red='#B94B28'
text(43,521,'U    /    OPENING PAIR  0  AND  7     •     EIGHT EFFECTIVE TURNS',10,'DejaVuSans-Bold',green)
for i,number in enumerate(['07','01','10','31','63','46','26','52']):
    x=43+64*i
    c.setFillColor(HexColor(dark))
    c.roundRect(x,466,58,30,3,stroke=0,fill=1)
    text(x+20,476,number,12,'DejaVuSans-Bold','#ffffff')
pos=[(66,340),(142,340),(218,340),(294,404),(370,340),(446,340),(522,340),(294,276)]
for i,j in [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(2,7)]:
    rule(*pos[i],*pos[j],green if j<7 else '#77908f',3 if j<7 else 1)
for i,number in enumerate([0,4,5,2,6,1,7,3]):
    x,y=pos[i]
    c.setFillColor(HexColor(red if i in [0,6] else green if i<7 else dark))
    c.circle(x,y,17,stroke=0,fill=1)
    text(x-4.9,y-5,str(number),14,'DejaVuSans-Bold','#ffffff')
text(43,209,'DISTANCE   6     /     MINIMUM INTERVENING HITS   5',10,'DejaVuSans-Bold',green)
text(43,179,'A single hit can shorten the path by at most one edge. These two residents',11)
text(43,160,'cannot change each other again until at least five other hits have occurred.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 53    /    SEVEN SUPPLEMENTS    /    TEN EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source e59dab5b    •    Written proofs, exact calculations, Lean and native controls',9)
c.linkURL(base+'REPORT-53.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'reach/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'Which encounters remain possible? | Observer 53','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
