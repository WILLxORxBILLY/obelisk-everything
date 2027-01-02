"""Cover chart using the exact optimal path."""
import json
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from pathlib import Path

def cover(path):
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont
    for face in ("Sans-Regular","Serif-Regular","Sans-Bold","Serif-Bold"):
        pdfmetrics.registerFont(TTFont(face, "/usr/share/fonts/truetype/liberation/Liberation"+face+".ttf"))
    c=Canvas(str(path), pagesize=A4, invariant=1)
    w,h=A4
    def text(x,y,s,face="Sans-Regular",size=12,color="#112942"):
        c.setFont(face,size)
        c.setFillColor(HexColor(color))
        c.drawString(x,y,s)
    navy="#112942"
    teal="#00736c"
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 50","Sans-Bold",11,teal)
    from math import sqrt
    text(52,700,"Return without a permanent operand","Serif-Bold",31)
    text(52,663,"The six moving phases and the cost of keeping the centre","Serif-Regular",17)
    text(52,602,"FOUR SLIDES    /    645 SWEEPS IN THE LOSS-DRIVEN CIRCUIT","Sans-Bold",11,teal)
    text(52,578,"Live radius after each sweep, in units of the outer wall. The dashed line marks 1/8.",size=11)
    rows=json.loads(Path("logic.json").read_text())["path"]["pulse"]
    def xy(i,r):return 83+440*i/645,301+240*r
    for i,r in enumerate([0,.125,.25,.5,.75,1]):
        x,y=xy(0,r)
        c.setStrokeColor(HexColor('#a04023' if i==1 else '#c8d5d8'))
        if i==1:c.setDash(4,3)
        c.line(x,y,xy(645,r)[0],y);c.setDash()
        text(50,y-3,['0','1/8','1/4','1/2','3/4','1'][i],size=10)
    for j in (0,100,200,300,400,500,645):text(xy(j,0)[0]-5,280,str(j),size=10)
    for i,clr in ((7,teal),(8,'#395aad')):
        c.setStrokeColor(HexColor(clr));c.setLineWidth(1)
        for j,row in enumerate(rows):
            w=xy(j+1,sqrt(int(row[i])/2**160))
            if j:c.line(*v,*w)
            v=w
    text(52,249,"Minimum live radius","Sans-Bold",11,teal)
    text(187,249,"Maximum live radius","Sans-Bold",11,"#395aad")
    text(375,249,"20,259 attempts","Sans-Bold",11)
    text(52,198,"Input 0111 at lags 0, 4, 6, 10. The loss factor is .997 per sweep. Each layer replaces",size=11)
    text(52,182,"every operand. Curves show the outer endpoints of the certified intervals in logic.json.",size=11)
    text(52,106,"MATHEMATICAL CONSTRUCTION     /     NO PHYSICAL TIMESCALE ASSUMED","Sans-Bold",10,teal)
    text(52,78,"02 January 2027     •     Entropy and geometry     •     Proofs, controls and eight plates",size=11)
    c.showPage();c.save()
