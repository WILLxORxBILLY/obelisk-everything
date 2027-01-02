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
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 49","Sans-Bold",11,teal)
    from math import sqrt
    text(52,700,"The price of keeping a reference","Serif-Bold",31)
    text(52,663,"Two permanent operands and the cost of a late comparison","Serif-Regular",17)
    text(52,602,"MASK 255     /     ALL 120 DEPARTURES OF THE REPAIRED LAP","Sans-Bold",11,teal)
    text(52,578,"Radius after first scan, in units of the outer wall. The dashed line marks 1/8.",size=11)
    rows=[s for s in json.loads(Path("live.json").read_text())["steps"] if s[1]==0]
    def xy(i,r):return 83+3.74*i,301+240*r
    for i,r in enumerate([0,.125,.25,.5,.75,1]):
        x,y=xy(0,r)
        c.setStrokeColor(HexColor('#a04023' if i==1 else '#c8d5d8'))
        if i==1:c.setDash(4,3)
        c.line(x,y,xy(120,r)[0],y);c.setDash()
        text(50,y-3,['0','1/8','1/4','1/2','3/4','1'][i],size=10)
    for j in range(0,121,30):text(xy(j,0)[0]-5,280,str(j),size=10)
    for j,row in enumerate(rows):
        p=row[4][0];v=row[5][1:]
        c.setFillColor(HexColor(teal if p==0 else '#395aad'))
        c.circle(*xy(j,sqrt((int(v[0])+int(v[1]))/(1<<81))),2.45,fill=1,stroke=0)
    text(52,249,"56 positive readings","Sans-Bold",11,teal)
    text(187,249,"64 negative readings","Sans-Bold",11,"#395aad")
    text(375,249,"Signed mean   −1/15","Sans-Bold",11)
    text(52,198,"Each dot uses the midpoint of the certified squared-radius interval before taking",size=11)
    text(52,182,"the square root. The enclosure is narrower than a dot. Source   live.json.",size=11)
    text(52,106,"MATHEMATICAL CONSTRUCTION     /     NO PHYSICAL TIMESCALE ASSUMED","Sans-Bold",10,teal)
    text(52,78,"02 January 2027     •     Entropy and geometry     •     Proofs, controls and eight plates",size=11)
    c.showPage();c.save()
