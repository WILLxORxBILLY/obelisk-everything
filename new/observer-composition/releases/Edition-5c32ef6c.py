"""Build the print edition from Observer 48, in a fresh temporary directory.
Run from any directory with python3 Edition-5c32ef6c.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/5c32ef6c984e80d487a9549df3cfa461179a3e12/new/observer-composition/"
names=['REPORT-48.md','attachment/Bootstrap.md','attachment/pivot/README.md','attachment/anonymous/README.md','attachment/formal/README.md']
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 4 8}
\fancyhead[R]{\color{ink}\sffamily\footnotesize THE ACQUIRED FRAME}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} 5c32ef6c}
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
    s=s.replace('48 · When an','When an').replace('—',' - ').replace('–','-').replace('−','-')
    s=s.replace(r'\mathbb F_3',r'\mathbb{F}_3')
    s=s.replace(r'_\mathbb R',r'_{\mathbb{R}}').replace(r'_\pm',r'_{\pm}')
    s=s.replace('|---|---|---|---|---:|\n| H |','|-------------|------------------------------|--------------------|------------------|-------:|\n| H |')
    s=s.replace('|---|---:|---:|---:|---|---|\n| '+chr(96)+'YBYB','|--------------------------|----:|------------------:|-----:|---------------|---------------|\n| '+chr(96)+'YBYB')
    s=s.replace('$. On U they are','$.\\newline\nOn U they are')
    s=s.replace('The E start is $','The E start is'+chr(92)+'newline'+chr(10)+'$')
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
text(43,790,'O B E L I S K    /    O B S E R V E R    4 8',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,695,'When an encounter',42,'DejaVuSerif')
text(41,643,'supplies its own reference',36,'DejaVuSerif')
text(43,596,'Can the original eight identify who acted?',16,'DejaVuSans',green)
text(43,565,'Two ordered contacts, one retained grade and a verifiable signed return',11)
def cube(cx,cy,mode):
    pts=[(cx+u*114+v*53-83.5,cy+w*118+v*53-85.5) for u,v,w in [(0,0,0),(1,1,0),(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,0,1),(0,1,1)]]
    edges=[(0,1),(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(3,7),(4,5),(4,6),(5,7),(6,7)]
    pts=[pts[i]for i in [0,2,3,1,4,6,7,5]]
    for i,j in edges:
        rule(*pts[i],*pts[j],'#90aaa7',1.3)
    for i,j,col in [(1,3,green),(0,2,'#bf5325')]:
        rule(*pts[i],*pts[j],col,4.0)
        x=(pts[i][0]+pts[j][0])/2
        y=(pts[i][1]+pts[j][1])/2
        c.setFillColor(HexColor(col))
        c.circle(x,y,11,fill=1,stroke=0)
        text(x-3.6,y-4,str(mode if i else 3-mode),11,'DejaVuSans-Bold','#ffffff')
    for i,(x,y) in enumerate(pts):
        c.setStrokeColor(HexColor('#FFFFFF'))
        c.setFillColor(HexColor(dark if i<4 else '#7f9d9a'))
        c.circle(x,y,12 if i<4 else 7,stroke=1,fill=1)
        if i<4:text(x-3.5,y-4,str(i),10,'DejaVuSans-Bold','#ffffff')
cube(160,390,1);cube(431,390,2)
text(70,250,'DA    /    first sum 253',11,'DejaVuSans-Bold',green)
text(343,250,'AD    /    first sum 254',11,'DejaVuSans-Bold',green)
text(43,188,'BANK E    /    THE SAME EXIT, TWO ORDERS',10,'DejaVuSans-Bold',green)
text(43,167,'The colored links show two disjoint contacts on the opening graph.',11)
text(43,149,'Their order changes which grade supplies each working role.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 48    /    FOUR PROOF SUPPLEMENTS    /    EIGHT EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source 5c32ef6c     •     Written proofs, exact calculations and native controls',9)
c.linkURL(base+'REPORT-48.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'attachment/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.append(str(src/'attachment/anonymous/plate.pdf'),outline_item='Graph-only control')
pdf.add_metadata({'/Title':'The acquired frame | Observer 48','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
