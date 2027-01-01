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
    d=json.loads(Path("../capture/rig.json").read_text())
    def text(x,y,s,face="Sans-Regular",size=12,color="#112942"):
        c.setFont(face,size)
        c.setFillColor(HexColor(color))
        c.drawString(x,y,s)
    navy="#112942"
    teal="#00736c"
    c.setFillColor(HexColor('#fbfbf6'))
    c.rect(0,0,w,h,fill=1,stroke=0)
    c.setFillColor(HexColor(navy))
    c.rect(0,h-253,w,253,fill=1,stroke=0)
    text(52,782,"OBELISK     /     DECEMBER 21 FORK                                           REPORT 40","Sans-Bold",11,"#96e8d7")
    text(51,700,"The price of a returned sign","Serif-Regular",34,"#ffffff")
    text(53,656,"Reference, service and the geometry of a counted return","Sans-Regular",19,"#d6f4ec")
    text(53,625,"Signed return    /    4,382 original words    /    294 names    /    512 phases","Sans-Regular",12,"#ffffff")
    text(53,535,"What does it take to preserve a comparison?","Serif-Bold",18)
    text(53,507,"When can its receipt leave entropy unchanged?","Serif-Regular",18)
    text(53,455,"ONE ADDRESS     /     PHASES 0 TO 511 IN CHRONOLOGICAL ORDER","Sans-Bold",10,teal)
    d2=json.loads(Path("phase.json").read_text())["laws"]
    for i,s in enumerate(d["sign"]):
        b=d2["raw"]["routes"][i]!=d2["feedback"]["routes"][i]
        x=59+15.35*(i%32)
        y=421-14*(i//32)
        c.setFillColor(HexColor(teal if not s else '#be4f26'))
        c.circle(x,y,5.75,stroke=0,fill=1)
        if b:
            c.setFillColor(HexColor("#ffffff"))
            c.circle(x,y,2.85,stroke=0,fill=1)
    text(53,174,"Teal and rust mark the two signs. White centres mark the 236 changed paths.","Sans-Regular",12)
    text(53,151,"The eight active addresses retain the same 512 phases and 286 flats stay inert.","Sans-Regular",12)
    c.setStrokeColor(HexColor("#9cb7b3"))
    c.line(53,112,540,112)
    text(53,83,"Six findings     /     Eleven appendices     /     Twelve mathematical plates","Sans-Bold",11,teal)
    text(53,56,"1 January 2027     /     Continuing Report 39 at 0d69b63d","Sans-Regular",10)
    c.showPage()
    c.save()
