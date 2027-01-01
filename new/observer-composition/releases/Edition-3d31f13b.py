"""Build the print edition from Observer 46, in a fresh temporary directory.
Run from any directory with python3 Edition-3d31f13b.py /absolute/output.pdf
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
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/3d31f13bd4bd76a7fb0508ed56a58cccdb249db7/new/observer-composition/"
names=['REPORT-46.md','quantum/Bridge.md','quantum/Calibration.md','quantum/Reference.md','quantum/native/README.md','quantum/descent/Synthesis.md']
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
\fancyhead[L]{\color{teal}\sffamily\bfseries\footnotesize O B E L I S K \hspace{6pt} / \hspace{6pt} O B S E R V E R \hspace{2pt} 4 6}
\fancyhead[R]{\color{ink}\sffamily\footnotesize THE COMMON REFERENCE}
\fancyfoot[L]{\color{teal}\sffamily\footnotesize RESEARCH EDITION \hspace{4pt} / \hspace{4pt} 3d31f13b}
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
    s=s.replace('46 · Which','Which').replace('—',' - ').replace('–','-').replace('−','-')
    s=s.replace(r'\mathbb F_3',r'\mathbb{F}_3')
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
text(43,790,'O B E L I S K    /    O B S E R V E R    4 6',11,'DejaVuSans-Bold',green)
rule(43,774,550,774,dark,1)
text(41,695,'The common',47,'DejaVuSerif')
text(41,643,'reference',47,'DejaVuSerif')
text(43,596,'Which comparisons force a quantum realization?',16,'DejaVuSans',green)
text(43,565,'Signed transport, causal composition and the price of a shared carrier',11)
pt=lambda i,r:(297+r*sin(i*2*pi/5),366+r*cos(i*2*pi/5))
for i in range(5):
    for j in range(i):rule(*pt(i,138),*pt(j,138),'#AEC1C1',1)
    rule(*pt(i,138),*pt(i,70),green,3)
for i in range(5):
    for j in range(i):rule(*pt(i,70),*pt(j,70),dark,1.25)
for i in range(5):
    for labels,r,col in [([96,132,164,131,195],138,green),([55,86,105,231,239],70,dark)]:
        x,y=pt(i,r)
        c.setFillColor(HexColor(col));c.circle(x,y,16,stroke=0,fill=1)
        c.setFillColor(HexColor('#ffffff'));c.setFont('DejaVuSans-Bold',9);c.drawCentredString(x,y-3,str(labels[i]))
text(43,188,'RANK EIGHT    /    FIVE JOINT PRODUCTS',10,'DejaVuSans-Bold',green)
text(43,167,'Within each set the signs anticommute. Across sets they commute.',11)
text(43,149,'The five matched products have a common positive test.',11)
rule(43,115,550,115,dark,1)
text(43,87,'REPORT 46    /    FIVE PROOF SUPPLEMENTS    /    EIGHT EXPERIMENTAL PLATES',9,'DejaVuSans-Bold')
text(43,61,'Source 3d31f13b     •     Written proofs, exact calculations and native controls',9)
c.linkURL(base+'REPORT-46.md',(42,50,550,90),relative=0)
c.save()
pdf=PdfWriter()
pdf.append('cover.pdf')
pdf.append(body)
pdf.append(str(src/'quantum/evidence/plates.pdf'),outline_item='Experimental plates')
pdf.add_metadata({'/Title':'The common reference | Observer 46','/Author':'Obelisk research'})
pdf.write(out)
print('pages',len(pdf.pages))
