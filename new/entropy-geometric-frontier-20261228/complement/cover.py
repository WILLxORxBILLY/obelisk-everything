"""Cover chart using the exact contact census."""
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
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 46","Sans-Bold",11,teal)
    text(50,704,"Which expressions can return?","Serif-Regular",35)
    text(52,654,"A sharp depth threshold for the signed return","Serif-Regular",19)
    text(52,623,"and an obstruction for every rational rim bank","Serif-Regular",19)
    text(52,542,"ORDERED CONTACTS    /    PAIRED FRAME    /    k = 4","Sans-Bold",11,teal)
    text(52,511,"Local contacts in blue. Contacts in at least one balanced matching in green.","Sans-Regular",13)
    data=json.loads(Path("contacts.json").read_text())
    X=lambda j:94+3.8*j
    for j in range(0,121,20):
        c.setLineWidth(.45)
        c.setStrokeColor(HexColor('#b1c1c7' if j else navy))
        c.line(X(j),228,X(j),465)
        text(X(j)-7,207,str(j),size=10)
    for i,(key,m)in enumerate(data.items()):
        y=434-57*i
        text(52,y-4,key,"Sans-Bold",13)
        for j,n in enumerate([len(m["edges"]),sum(e[2]for e in m["edges"])]):
            z=y+2-17*j
            c.setFillColor(HexColor(['#3869a6',teal][j]))
            c.rect(X(0),z,n*3.8,14,fill=1,stroke=0)
            text(X(n)+5,z+3,str(n),size=10)
    text(52,176,"Rows give rim positions. The horizontal scale counts ordered pairs.",size=11)
    text(52,150,"Fresh antipodal rational witnesses reproduce the recovered counts.",size=11)
    text(52,66,"Source    /    contacts.json                                                    01 JANUARY 2027","Sans-Bold",11,teal)
    c.showPage()
    c.save()
