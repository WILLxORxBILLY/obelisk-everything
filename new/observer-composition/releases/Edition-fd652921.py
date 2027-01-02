"""Build the print edition from Observer 49, in a fresh temporary directory.
Run from any directory with python3 Edition-fd652921.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd652921e480896ac011772098058012d75375a4/new/observer-composition/"
names=['REPORT-49.md','elementary/ATLAS.md']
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 4 9}
\fancyhead[R]{\color{ink}\sffamily\footnotesize THE COMPARISON IS THE WRITE}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} fd652921}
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
    s=s.replace('49 · The comparison','The comparison').replace('—',' - ').replace('–','-').replace('−','-')
    s=s.replace('Observer 49 · Evidence and resource ledger','Evidence and resource ledger')
    if '~~~mermaid' in s:s=s[:s.index('~~~mermaid')]+s[s.index('The historical target'):]
    if i:s=s.replace('# ','# '+chr(64+i)+'  /  ',1)
    alltext.append(s)
Path('text.md').write_text('\n\n\\clearpage\n\n'.join(alltext))
cmd=['pandoc','-s','text.md','-o','text.tex','-H','header.tex','-f','markdown+tex_math_dollars-implicit_figures-smart','-V','geometry:a4paper,left=23mm,right=23mm,top=24mm,bottom=23mm','-V','fontsize=11pt','-V','mainfont=Latin Modern Roman','-V','sansfont=DejaVu Sans','-V','monofont=DejaVu Sans Mono','-V','mathfont=Latin Modern Math','-V','linestretch=1.035','-V','lang=en']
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
text(43,790,'O B E L I S K    /    O B S E R V E R    4 9',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,695,'The comparison',46,'DejaVuSerif')
text(41,641,'is the write',46,'DejaVuSerif')
text(43,596,'Can an encounter be its own receipt?',16,'DejaVuSans',green)
text(43,563,'An elementary identity, an ordered causal inverse and its sharp limit',11)
gold='#b96b13'
for cx,vs,bits,name in [(117,[1,2,4],'110','INITIAL'),(297,[1,3,4],'111','FIRST TURN'),(477,[1,3,7],'101','SECOND TURN')]:
    coords=[(cx,471),(cx-56,358),(cx+56,358)]
    for h,(i,j) in enumerate([(0,1),(0,2),(1,2)]):
        on=bits[h]=='1'
        c.setDash([] if on else [5,4])
        rule(*coords[i],*coords[j],(green if i==0 else gold) if on else '#96aaa6',3 if on else 1.4)
    c.setDash([])
    for j,(x,y) in enumerate(coords):
        c.setFillColor(HexColor(dark));c.circle(x,y,16,stroke=0,fill=1)
        text(x-4.1,y-4,str(vs[j]),12,'DejaVuSans-Bold','#ffffff')
    text(cx-20,300,bits,18,'DejaVuSans-Bold',green)
    text(cx-3.1*len(name),271,name,9,'DejaVuSans-Bold')
text(43,191,'BANK E    /    THREE RESIDENTS, TWO WRITES',10,'DejaVuSans-Bold',green)
text(43,167,'The first turn creates the gold relationship by changing the left recipient.',11)
text(43,148,'That relationship enables the second turn. No observer issues a reply.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 49    /    RESOURCE LEDGER    /    FIVE EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source fd652921     •     Written proofs, exact calculations and native controls',9)
c.linkURL(base+'REPORT-49.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'elementary/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'The comparison is the write | Observer 49','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
