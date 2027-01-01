"""Build the print edition from Observer 47, in a fresh temporary directory.
Run from any directory with python3 Edition-32e6b3d1.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e6b3d152295fc6d5316e75b0b64319e2116776/new/observer-composition/"
names=['REPORT-47.md','relative/Continuity.md','relative/Custody.md','relative/formal/README.md','relative/native/README.md','relative/audit/README.md','releases/Proof-32e6b3d1.md']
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 4 7}
\fancyhead[R]{\color{ink}\sffamily\footnotesize THE NONREAL COMPARISON}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} 32e6b3d1}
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
    s=s.replace('47 · A nonreal','A nonreal').replace('—',' - ').replace('–','-').replace('−','-')
    s=s.replace(r'\mathbb F_3',r'\mathbb{F}_3')
    s=s.replace(r'_\mathbb R',r'_{\mathbb{R}}').replace(r'_\pm',r'_{\pm}')
    s=s.replace('|---|---|---|---|---:|\n| H |','|-------------|------------------------------|--------------------|------------------|-------:|\n| H |')
    s=s.replace('|---|---:|---:|---:|---|---|\n| '+chr(96)+'YBYB','|--------------------------|----:|------------------:|-----:|---------------|---------------|\n| '+chr(96)+'YBYB')
    s=s.replace('$. On U they are','$.\\newline\nOn U they are')
    if i==1:s=s.replace('**A route', 'See appendix F for the sharp choice between one link and two more calls.\n\n**A route')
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
text(43,790,'O B E L I S K    /    O B S E R V E R    4 7',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,695,'The nonreal',47,'DejaVuSerif')
text(41,643,'comparison',47,'DejaVuSerif')
text(43,596,'Can the original eight preserve a common reference?',16,'DejaVuSans',green)
text(43,565,'A live comparison, a path compiler and the exact price of joining two histories',11)
from itertools import product
O=(0,-1,1);A=(1,0,1);J=(-1,0,1)
def pt(v):
    a,b,d=v
    x,y=cos(.51)*a-sin(.51)*b,cos(.51)*b+sin(.51)*a
    t,z=.36,.19
    r,h=cos(t)*d-sin(t)*y,sin(t)*d+cos(t)*y
    return 297+110*(cos(z)*x-sin(z)*r),372+110*(cos(z)*r+sin(z)*x),h
pts=sorted((v for v in product((-1,0,1),repeat=3) if v.count(0)==1),key=lambda v:pt(v)[2])
for i,v in enumerate(pts):
    for w in pts[:i]:
        if sum(x*y for x,y in zip(v,w))==1:
            rule(*pt(v)[:2],*pt(w)[:2],'#91ABA9' if pt(w)[2]<0 else green,1.2)
gold='#BF7312';red='#BD4217'
for end,col in [(A,gold),(J,red)]:rule(*pt(O)[:2],*pt(end)[:2],col,3.1)
for v in pts:
    x,y,z=pt(v)
    c.setStrokeColor(HexColor('#FFFFFF'))
    c.setLineWidth(1.7)
    c.setFillColor(HexColor({O:dark,A:gold,J:red}.get(v,green if z>0 else '#96ABA7')))
    c.circle(x,y,9 if v in [O,A,J] else 6.4,stroke=1,fill=1)
text(43,188,'TWELVE RAYS    /    THREE SIGNED RETURNS',10,'DejaVuSans-Bold',green)
text(43,167,'Dark marks the opening point. Gold follows the 17-turn word.',11)
text(43,149,'Rust marks its conjugate. Only the first response changes sign.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 47    /    SIX PROOF SUPPLEMENTS    /    NINE EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source 32e6b3d1     •     Written proofs, exact calculations and native controls',9)
c.linkURL(base+'REPORT-47.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'relative/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.append(str(src/'relative/evidence/seam.pdf'),outline_item='Six possible switches')
pdf.add_metadata({'/Title':'The nonreal comparison | Observer 47','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
