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
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                             REPORT 51","Sans-Bold",11,teal)
    text(52,700,"Who made the next contact?","Serif-Bold",35)
    text(52,662,"Reversible progress and the limits of a signed receipt","Serif-Regular",19)
    text(52,575,"ONE X UPDATE    /    THE FIVE ORIGINAL ACTORS","Sans-Bold",11,teal)
    text(52,548,"Each row starts at one boundary grade. Apply the actors left to right. U reverses them.",size=11)
    rows=json.loads(Path("monitor.json").read_text())["states"]
    for j,t in enumerate(["Balance","Start","p0","p1","p2","p5","p7","Veto"]):
        text(52+64*j,500,t,'Sans-Bold',11,teal)
    for i,row in enumerate(rows):
        for j,v in enumerate([i,*row["forward"],row["test"]]):
            text(52+64*j,464-i*33,str(v),"Sans-Bold" if j in (1,6,7) else "Sans-Regular",14,"#A83C26" if i==2 else navy)
    text(52,248,"Grade 11 is the unique veto before X. The comparison reads the starting grade against p3.",size=11)
    text(52,225,"The first 36 products force this guard only under explicit custody and progress conditions.",size=11)
    text(52,108,"DECEMBER 21 FORK    /    MATHEMATICAL MODEL AND NATIVE CHECKS","Sans-Bold",10,teal)
    text(52,78,"02 January 2027     •     Entropy and geometry     •     Proofs, replay and eight plates",size=11)
    c.showPage();c.save()
