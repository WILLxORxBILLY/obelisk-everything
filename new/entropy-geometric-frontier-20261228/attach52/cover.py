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
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 52","Sans-Bold",11,teal)
    text(52,700,"Who updated the monitor?","Serif-Bold",35)
    text(52,662,"The difference between a hit and a receipt","Serif-Regular",19)
    text(52,575,"FIVE ACTORS    /    ONE MISSING DISTINCTION","Sans-Bold",11,teal)
    text(52,548,"At both grades every actor hits. Only the outside reading distinguishes the two.",size=11)
    d=json.loads(Path("corner.json").read_text())
    for j,t in enumerate(["Grade","p2","p0","p1","p5","p7","p3"]):
        text(52+71*j,500,t,'Sans-Bold',11,teal)
    for i,g in enumerate([10,140]):
        u=d["triples"][d["grades"].index(g)]
        for j,v in enumerate([g,*[int(x!=y)for x,y in zip(u,u[1:])],(g&134).bit_count()%2]):
            text(52+71*j,460-44*i,str(v),"Sans-Bold" if j in (0,6) else "Sans-Regular",17,"#A83C26" if j==6 else navy)
    text(52,336,"The veto probe already exists. It can orient a repair.",'Serif-Bold',18)
    text(52,307,"It cannot tell us whether someone actually consumed the input.",'Serif-Regular',16)
    text(52,233,"Data from the original eight-port chart and the 20 reachable grades in Corner.obl.",size=11)
    text(52,108,"DECEMBER 21 FORK    /    MATHEMATICAL MODEL AND NATIVE CHECKS","Sans-Bold",10,teal)
    text(52,78,"02 January 2027     •     Entropy and geometry     •     Proofs, replay and nine plates",size=11)
    c.showPage();c.save()
