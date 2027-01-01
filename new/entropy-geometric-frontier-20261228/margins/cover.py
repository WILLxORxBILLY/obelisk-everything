"""Opening plate using the actual ordered four-slide phases."""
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
    d=json.loads(Path("../cycles/data.json").read_text())
    def text(x,y,s,face="Sans-Regular",size=12,color="#112942"):
        c.setFont(face,size)
        c.setFillColor(HexColor(color))
        c.drawString(x,y,s)
    navy="#112942"
    teal="#00736c"
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 45","Sans-Bold",11,teal)
    text(50,697,"What fixes both balances?","Serif-Regular",39)
    text(52,651,"The eight signed cells reduce to five comparisons.","Serif-Regular",19)
    text(52,620,"Aligned sixth calls and activity recover the order.","Serif-Regular",19)
    text(52,536,"ORIGINAL FOUR-SLIDE ANSWER     /     ONE ACTIVE NAME","Sans-Bold",11,teal)
    text(52,498,"Cumulative signed credits","Sans-Regular",11)
    v=[t[0] for t in d['panels']['scalar']['H']]+[0]
    assert min(v)>=-60 and max(v)<=60 and len(set(v))==60
    X=lambda i:85+440*i/512
    Y=lambda y:359+2*y
    for i in range(-60,61,20):
        c.setLineWidth(.6)
        c.setStrokeColor(HexColor('#8ca1a8' if i else navy))
        c.line(85,Y(i),525,Y(i))
        text(56,Y(i)-4,str(i),size=10)
    for j in range(0,513,64):
        text(X(j)-7,216,str(j),size=10)
    c.setLineWidth(1.15)
    c.setStrokeColor(HexColor(teal))
    p=c.beginPath()
    p.moveTo(85,Y(0))
    for j in range(512):
        p.lineTo(X(j+1),Y(v[j]))
        p.lineTo(X(j+1),Y(v[j+1]))
    c.drawPath(p)
    text(244,192,"Completed departures",size=11)
    text(52,142,"The scalar balance visits 60 levels and ends at zero. Each step credits one relative sign.","Serif-Regular",13)
    text(52,120,"Source     cycles/data.json    /    scalar.H    /    512 phases in the archived order",size=10)
    text(52,69,"1 January 2027    /    Continuing Report 44 at f8081d42    /    Eight appendices and seven plates","Sans-Bold",10,teal)
    c.showPage()
    c.save()
