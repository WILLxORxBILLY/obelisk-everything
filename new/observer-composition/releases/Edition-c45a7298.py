"""Build the print edition from Observer 50, in a fresh temporary directory.
Run from any directory with python3 Edition-c45a7298.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/c45a72988ce2719009da00ae33641d0f13534e38/new/observer-composition/"
names=["REPORT-50.md","compulsion/Frames.md","compulsion/flow/README.md","compulsion/bypass/README.md","compulsion/bypass/Uniform.md","compulsion/sign/README.md","compulsion/ATLAS.md"]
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 5 0}
\fancyhead[R]{\color{ink}\sffamily\footnotesize THE SIGN OF AN ENCOUNTER}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} c45a7298}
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
    s=s.replace('50 · The comparison','The comparison').replace('—',' - ').replace('–','-').replace('−','-')
    s=s.replace('Observer 50 · Evidence and resource ledger','Evidence and resource ledger')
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
text(43,790,'O B E L I S K    /    O B S E R V E R    5 0',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,696,'The sign of',45,'DejaVuSerif')
text(41,642,'an encounter',45,'DejaVuSerif')
text(43,598,'What can the original eight retain after a return?',15,'DejaVuSans',green)
import json
db=json.loads((src/'compulsion/index.html').read_text().split('const db=')[1].split(';\n')[0])
X=[(x,y) for x,y,*_ in db['P']]
scale=167/max((x*x+y*y)**.5 for x,y in X)
def pos(i,e):
    x,y=X[i]
    return 296+scale*e*x,395+scale*e*y
for i,t in enumerate(db['R']['gram'][0]):
    if abs(t)==1:rule(*pos(0,1),*pos(i,t),'#aed1c7',.56)
for i,t in enumerate(db['R']['gram'][0]):
    for e in [-1,1]:
        c.setFillColor(HexColor({1:green,-1:'#ba512f',0:'#9bafae'}.get(t*e,dark)))
        c.circle(*pos(i,e),4.4 if i==0 else 2.65 if t else 2,stroke=0,fill=1)
text(43,195,'A SINGLE CUT    /    56 REPLACEMENTS    /    240 ROOTS',10,'DejaVuSans-Bold',green)
text(43,169,'Coxeter projection of the reconstructed roots. The selected pole has',11)
text(43,150,'56 neighbors at positive unit overlap, shown in green.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 50    /    SIX SUPPLEMENTS    /    SEVEN EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source c45a7298    •    Written proofs, exact calculations, Lean and native controls',9)
c.linkURL(base+'REPORT-50.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'compulsion/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'The sign of an encounter | Observer 50','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
