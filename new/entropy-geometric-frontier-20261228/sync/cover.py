"""Opening plate using the actual ordered four-slide phases."""
import json
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from pathlib import Path

def cover(path):
    c=Canvas(str(path), pagesize=A4, invariant=1)
    w,h=A4
    d=json.loads(Path("../capture/rig.json").read_text())
    def text(x,y,s,face="Helvetica",size=12,color="#112942"):
        c.setFont(face,size)
        c.setFillColor(HexColor(color))
        c.drawString(x,y,s)
    navy="#112942"
    teal="#00736c"
    c.setFillColor(HexColor('#fbfbf6'))
    c.rect(0,0,w,h,fill=1,stroke=0)
    c.setFillColor(HexColor(navy))
    c.rect(0,h-253,w,253,fill=1,stroke=0)
    text(52,782,"OBELISK     /     DECEMBER 21 FORK                                           REPORT 31","Helvetica-Bold",11,"#96e8d7")
    text(51,700,"What has to come back?","Times-Roman",44,"#ffffff")
    text(53,656,"Physical return, information and recovery","Helvetica",19,"#d6f4ec")
    text(53,625,"Signed return    /    4,382 original words    /    294 names    /    512 phases","Helvetica",12,"#ffffff")
    text(53,535,"All 512 preparations return. A carried reader can take two laps.","Times-Bold",18)
    text(53,507,"Even a synchronized repair leaves the signed period independent.","Times-Roman",18)
    text(53,455,"ONE ADDRESS     /     PHASES 0 TO 511 IN CHRONOLOGICAL ORDER","Helvetica-Bold",10,teal)
    for i,(b,s) in enumerate(zip(d["series"][18]["bits"],d["sign"])):
        x=59+15.35*(i%32)
        y=421-14*(i//32)
        c.setFillColor(HexColor(teal if not s else '#be4f26'))
        c.circle(x,y,5.75,stroke=0,fill=1)
        if s!=b:
            c.setFillColor(HexColor("#ffffff"))
            c.circle(x,y,2.85,stroke=0,fill=1)
    text(53,174,"Teal and rust mark the two signs. White centers mark all 36 site errors.","Helvetica",12)
    text(53,151,"This 55/64 receipt reaches the finite peak. Its signed rotation has infinite order.","Helvetica",12)
    c.setStrokeColor(HexColor("#9cb7b3"))
    c.line(53,112,540,112)
    text(53,83,"Six findings     /     Seven proof appendices     /     Nine mathematical plates","Helvetica-Bold",11,teal)
    text(53,56,"31 December 2026     /     Continuing Report 30 at 48594c0e","Helvetica",10)
    c.showPage()
    c.save()
