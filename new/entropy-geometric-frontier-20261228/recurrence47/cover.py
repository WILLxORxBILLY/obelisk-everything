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
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 47","Sans-Bold",11,teal)
    from fractions import Fraction
    from math import sqrt
    text(52,700,"Four directions, one crossing","Serif-Bold",34)
    text(52,663,"What can continue when exact scale cannot return?","Serif-Regular",18)
    text(52,602,"THE EXTREMAL PATH     /     FIRST 48 TWO-PRODUCT RETURNS","Sans-Bold",11,teal)
    text(52,580,"Radius at completed returns, in units of the outer wall. The dot at zero is the start.",size=11)
    rows=json.loads(Path('path.json').read_text())['path']
    def xy(i,r):return 85+9.4*i,315+238*r
    for j in range(3):
        r=(8/21)**j
        c.setFillColor(HexColor('#e0f1ee'))
        c.rect(*xy(0,r*16/21),9.4*48,238*r*5/21,fill=1,stroke=0)
    for j in (0,.25,.5,.75,1):
        x,y=xy(0,j)
        c.setStrokeColor(HexColor('#aabac4'));c.setLineWidth(.45);c.line(x,y,*xy(48,j))
        text(53,y-4,str(j),size=10)
    for i,(a,b,*_) in enumerate(rows[:49]):
        x,y=xy(i,sqrt(16/21)*float(Fraction(2**a,21**b)))
        c.setFillColor(HexColor(navy))
        if i:
            c.setStrokeColor(HexColor(teal));c.setLineWidth(.88);c.line(*prev,x,y)
        c.circle(x,y,1.9,stroke=0,fill=1)
        prev=(x,y)
        if i%6==0:text(x-4,295,str(i),size=10)
    text(52,265,"Shading shows the three occupied bands. Lines link successive discrete readings.",size=11)
    text(52,247,"Source   /   path.json      •      Full six-direction menu with the highest sustainable floor.",size=11)
    text(52,187,"Two ways to continue","Serif-Bold",21)
    text(52,155,"The crossing is the logarithmic centre when every return preserves a ray",size=13)
    text(52,136,"and maximizes the minimum radius. A different feedback law reproduces",size=13)
    text(52,117,"six logical phases forever while the required sensitivity diverges.",size=13)
    text(52,55,"EXACT CONSTRUCTIONS     /     PROOFS     /     NINE MATHEMATICAL PLATES","Sans-Bold",10,teal)
    c.showPage()
    c.save()
