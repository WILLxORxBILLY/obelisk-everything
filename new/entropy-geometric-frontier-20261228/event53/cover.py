"""Cover chart using the exact return contacts."""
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
    text(52,780,"OBELISK     /     DECEMBER 21 FORK                                            REPORT 53","Sans-Bold",11,teal)
    text(52,700,"Can the act be its own receipt?","Serif-Bold",32)
    text(52,662,"A physical test for the six-state monitor","Serif-Regular",19)
    text(52,575,"THE SAME SIGNED CONTACT AT EXACT STOCK RETURN","Sans-Bold",11,teal)
    d=json.loads(Path("stationary.json").read_text())["samples"][1]["calls"]
    for j,t in enumerate(["Job","Left","Right","Result","Step"]):
        text([52,105,245,380,500][j],514,t,'Sans-Bold',11,teal)
    for i,g in enumerate([3,17]):
        for j,x in enumerate([g,*d[g],[-1,0][i]]):
            text([52,105,245,380,500][j],476-36*i,str(x),"Sans-Bold" if j in [0,4] else "Sans-Regular",13,"#a13c22" if j==4 else navy)
    text(52,351,"If the work spends a permission, keep the change","Serif-Bold",18)
    text(52,326,"that stops the next use.","Serif-Bold",18)
    text(52,267,"Even a perfect copy of these operands cannot tell which job actually ran.",size=12)
    text(52,246,"Witness from the installed box 141 words. Axes in original signed coordinates.",size=11)
    text(52,108,"DECEMBER 21 FORK    /    MATHEMATICAL MODEL AND NATIVE CHECKS","Sans-Bold",10,teal)
    text(52,78,"02 January 2027     •     Entropy and geometry     •     Proofs, replay and nine plates",size=11)
    c.showPage();c.save()
