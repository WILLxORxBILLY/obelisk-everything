"""Build the print edition from Observer 54, in a fresh temporary directory.
Run from any directory with python3 Edition-47ee1927.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/47ee19271815ab6df772edb0f88d97c07d32b953/new/observer-composition/"
names=["REPORT-54.md","endure/Rigidity.md","endure/Quotients.md","endure/local/README.md","endure/orbit/README.md","endure/ATLAS.md"]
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 5 4}
\fancyhead[R]{\color{ink}\sffamily\footnotesize WHAT MUST SURVIVE?}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} 47ee1927}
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
    if i==0:
        for title in ('## 3 ·', 'On a pair with starting grades','## 6 ·'):
            s=s.replace(title,'\\clearpage\n\n'+title)
    if i==4:
        s=s.replace('What survives one encounter of unknown direction?', 'The unmarked direction')
        s='\\linespread{0.936}\\selectfont\n\n'+s+'\n\n\\clearpage\n\\linespread{1.057}\\selectfont'
    if i:s=s.replace('# ','# '+chr(64+i)+'  /  ',1)
    alltext.append(s)
Path('text.md').write_text('\n\n\\clearpage\n\n'.join(alltext))
cmd=['pandoc','-s','text.md','-o','text.tex','-H','header.tex','-f','markdown+tex_math_dollars-implicit_figures-smart','-V','geometry:a4paper,left=22mm,right=22mm,top=23mm,bottom=22mm','-V','fontsize=10pt','-V','mainfont=Latin Modern Roman','-V','sansfont=DejaVu Sans','-V','monofont=DejaVu Sans Mono','-V','mathfont=Latin Modern Math','-V','linestretch=1.057','-V','lang=en']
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
text(43,790,'O B E L I S K    /    O B S E R V E R    5 4',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,698,'What must',51,'DejaVuSerif')
text(41,638,'survive?',51,'DejaVuSerif')
text(43,586,'The original eight can lose every continuous witness',15,'DejaVuSans',green)
text(43,565,'and return to exactly the same grades.',15,'DejaVuSans',green)
import json
red='#B94B28'
w=json.loads((src/'endure/evidence/relay.json').read_text())[1]
assert w['name']=='ELoop'
text(43,500,'E    /    DIFFERENCES WITH AT LEAST ONE CONTINUOUS RESPONDER',10,'DejaVuSans-Bold',green)
v=[255]+[255-u for u,_ in w['record']]
for i,count in enumerate(v):
    x=44+20.37*i
    c.setFillColor(HexColor('#dfe7e3'))
    c.rect(x,272,17.5,159,stroke=0,fill=1)
    c.setFillColor(HexColor(green if count else red))
    c.rect(x,272,17.5,max(1,count*159/255),stroke=0,fill=1)
    if i%6==0:
        text(x+8-3.5*len(str(count)),446,str(count),11,'DejaVuSans-Bold',red if i==24 else dark)
        text(x+8-3*len(str(i)),250,str(i),10)
rule(43,271,550,271,dark,.6)
text(43,220,'CUT AFTER EACH HIT    /    FOUR MATCHED PAIRS    /    24 HITS',9,'DejaVuSans-Bold',green)
text(43,176,'Every cut still separates all 255 differences. The bars count those for which',11)
text(43,157,'one resident has stayed responsive at every cut from launch to that point.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 54    /    FIVE SUPPLEMENTS    /    NINE EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source 47ee1927    •    Written proofs, exact calculations, Lean and native controls',9)
c.linkURL(base+'REPORT-54.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'endure/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'What must survive? | Observer 54','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
