"""Build the print edition from Observer 51, in a fresh temporary directory.
Run from any directory with python3 Edition-22a68a58.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/22a68a58d853edd5c84e357553fcbf46e9a1062d/new/observer-composition/"
names=["REPORT-51.md","encounter/First.md","encounter/ATLAS.md","encounter/formal/README.md","encounter/taps/README.md","encounter/blind/README.md"]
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 5 1}
\fancyhead[R]{\color{ink}\sffamily\footnotesize WHEN A RETURN CHANGES THE NEXT HIT}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} 22a68a58}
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
    if not i:
        for title in ['## 3 · An anonymous','## 6 · How easily']:
            s=s.replace(title, '\\clearpage\n\n'+title)
    s=s.replace('The three answers are:', 'The next table lists all three minima.')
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
text(43,790,'O B E L I S K    /    O B S E R V E R    5 1',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,696,'When a return',45,'DejaVuSerif')
text(41,642,'changes the next hit',43,'DejaVuSerif')
text(43,599,'One collective contact rule on the original eight residents',15,'DejaVuSans',green)
import json
db=json.loads((src/'encounter/index.html').read_text().split('const db=')[1].split(';\n')[0])
a=list(db['banks']['E'])
def B(x,y):
    return sum((row&y).bit_count() for k,row in enumerate(db['rows'])if (x>>k)&1)%2
w=db['edge']['words']['E'].split()
text(43,532,'E    /    SLOT 0 ONTO SLOT 7    /    UNFILTERED COMPARISON',10,'DejaVuSans-Bold',green)
for i in range(13):
    if i:
        actor,recipient=map(int,w[i-1]);assert B(a[actor],a[recipient])
        a[recipient]^=a[actor]
    bit=B(a[0],a[7])
    assert bit==(i>=11)
    x=56+40*i;y=358+104*bit
    if i:rule(x-40,old,x,y,'#BC7027' if i==11 else green,1.8)
    old=y
    c.setFillColor(HexColor(green if bit else dark))
    c.circle(x,y,4.2,stroke=0,fill=1)
    text(x-4,y+14,str(bit),11,'DejaVuSans-Bold',green if bit else dark)
    if i:
        colour=dark if w[i-1] in ('01','10') else green
        c.setFillColor(HexColor(colour))
        c.roundRect(x-17,288,34,27,3,stroke=0,fill=1)
        text(x-8,297,w[i-1],10,'DejaVuSans-Bold','#ffffff')
    text(x-6,265,str(i).zfill(2),9)
rule(41,334,553,334,'#AEC5C1',.6)
text(43,206,'SIX PAIR HITS    /    FIVE OTHER WRITES    /    ONE NEW USE',10,'DejaVuSans-Bold',green)
text(43,176,'The dark boxes mark turns of the opening pair. The sixth restores both',11)
text(43,157,'partners and enables 07. That encounter changes grade 162 to 163.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 51    /    FIVE SUPPLEMENTS    /    EIGHT EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source 22a68a58    •    Written proofs, exact calculations, Lean and native controls',9)
c.linkURL(base+'REPORT-51.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'encounter/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'When a return changes the next hit | Observer 51','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
