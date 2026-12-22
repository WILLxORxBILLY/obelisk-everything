"""One-page summary. Needs ReportLab 4 and the standard macOS Georgia and Arial fonts."""
from pathlib import Path
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor as color
from reportlab.pdfbase import pdfmetrics as metrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.utils import simpleSplit
from math import sqrt

out=Path("output/pdf");out.mkdir(parents=True,exist_ok=True)
for key,face in [('G','Georgia'),('I','Georgia Italic'),('A','Arial'),('B','Arial Bold')]:
    metrics.registerFont(TTFont(key,'/System/Library/Fonts/Supplemental/'+face+'.ttf'))
c=canvas.Canvas(str(out/'Gravity-identity.pdf'), pagesize=(612,792))
c.setTitle('Gravity from a comparison of differences')
c.setAuthor('Obelisk • Research note')
ink='#122D38';blue='#1F5265';green='#006D61';warm='#9D4522';gray='#4C646B'
def line(x,y,X,Y,col=gray,w=.65):
    c.setLineWidth(w);c.setStrokeColor(color(col));c.line(x,y,X,Y)
def text(x,y,msg,font='G',size=11,col=ink,center=False):
    c.setFillColor(color(col));c.setFont(font,size)
    (c.drawCentredString if center else c.drawString)(x,y,msg)
    assert x+metrics.stringWidth(msg,font,size)/(2 if center else 1) < 597, msg
def para(x,y,w,msg,font='G',size=11,lead=15,col=ink):
    for row in simpleSplit(msg,font,size,w):
        text(x,y,row,font,size,col)
        y-=lead
    print('next baseline',y)
    return y
text(42,750,'OBELISK     /     GRAVITY', 'B',10,green)
text(432,750,'CONDITIONAL THEOREM','B',10,gray)
line(42,738,570,738,green,1.2)
text(41,697,'Gravity from a comparison of differences','G',26.5)
para(43,669,524,'Two observers pass each other. Each measures energy density and the volume of a tiny ball in their own rest space. Compare what they report. Can the difference in energy density alone predict whether the difference in volume deficit crosses a fixed threshold?',size=11.6,lead=16)
c.setFillColor(color('#E8F4F0'));c.rect(42,518,528,92,fill=1,stroke=0)
text(306,588,'Equal energy gaps always give the same geometric bit','B',13,green,True)
text(306,568,'if and only if there are constants κ and Λ such that','G',11,ink,True)
text(306,535,'G + Λg = κT','I',23,ink,True)
text(43,493,'WHAT THE BIT MEASURES','B',10,green)
para(43,473,525,'At radius r, subtract the observed volume from the Euclidean volume. Divide by the Euclidean volume, multiply by 15/r² and take the limit as r shrinks to zero. This gives the Einstein tensor G evaluated twice on the observer’s four-velocity. The bit asks whether the signed difference between two such readings reaches a positive threshold.',size=10.9,lead=14.7)
text(43,396,'WHY THE RESPONSE MUST BE LINEAR','B',10,green)
cx=115;cy=316;r=49;dx=25;dy=sqrt(r*r-dx*dx)
c.setStrokeColor(color('#8AA3A5'));c.setLineWidth(1.2);c.circle(cx,cy,r)
line(52,cy,181,cy,gray)
line(cx+dx,cy-dy,cx+dx,cy+dy,warm,1)
c.setLineWidth(3.3);c.setStrokeColor(color(green))
from math import degrees,acos
t=degrees(acos(dx/r));c.arc(cx-r,cy-r,cx+r,cy+r,-t,2*t)
for v in [-1,1]:
    c.setFillColor(color(warm));c.circle(cx+dx,cy+v*dy,2.7,fill=1,stroke=0)
text(84,322,'NO','B',8,gray);text(166,322,'YES','B',8,green)
text(cx,250,'One circle of directions','A',9,gray,True)
para(202,376,365,'Vary the direction of the observers’ relative motion at fixed relative speed. The energy gap and volume deficit gap are both linear in that direction. Reflecting across the energy axis keeps the energy gap unchanged. The same reflection must preserve the arc of yes answers.',size=10.7,lead=14.3)
para(202,292,365,'This forces the two axes to align whenever the arc exists. A single decoder makes the gain common to all circles. Increasing the shared boost exposes every discrepancy except a multiple of the metric. Conservation makes that multiple constant.',size=10.7,lead=14.3)
line(42,213,570,213,'#9EB2B1')
text(43,193,'WHAT REMAINS UNDETERMINED','B',10,warm)
para(43,174,526,'Flat space and the Schwarzschild vacuum give identical bits. Their tides differ. A measurement of angular sectional curvature at a known radius fixes the missing mass in this spherical family. The comparison rule alone permits zero coupling and either sign.',size=10.7,lead=14.4)
text(43,114,'ASSUMPTIONS AND EVIDENCE','B',9.3,green)
para(43,98,525,'Assume connected smooth 4D Lorentzian spacetime, conserved stress T, exact measurements and unbounded common boosts. The recovery condition is a physical postulate. Lean verifies the decoder and tensor algebra. The geometric and conservation steps are written proofs.',font='A',size=9.7,lead=12.4,col=gray)
line(42,51,570,51,'#9EB2B1')
text(43,35,'Proof     GravityIdentity.field     /     Decoder.lean','B',8.8,blue)
text(408,35,'OBELISK V6     /     12 DEC 2026','B',8.8,gray)
c.showPage();c.save()
