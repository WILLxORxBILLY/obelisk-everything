"""Full scale marking template, printable at actual size. Ink, not a cutting path."""
import os,math
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Circle,Rectangle
from matplotlib.backends.backend_pdf import PdfPages
from plan import polar
ink='#153346';jade='#007465';rust='#be4b2b'
def page(w,h):
    f=plt.figure(figsize=(w/25.4,h/25.4))
    a=f.add_axes([0,0,1,1],xlim=(-w/2,w/2),ylim=(-h/2,h/2),aspect='equal')
    a.axis('off')
    return f,a
def label(x,y,s,size=10,c=ink,r=0):
    a.text(x,y,s,ha='center',va='center',color=c,fontsize=size,rotation=r)
def calibration(x,y):
    a.plot([x,x,x+100,x+100],[y+3,y,y,y+3],color=ink,lw=1)
    label(x+50,y+5,'100 mm   /   verify before transfer',9)
with PdfPages('Markings.pdf') as pdf:
    f,a=page(520,520)
    for rad in [254,229,12]:
        a.add_patch(Circle((0,0),rad,fill=False,ec='#92aaa8',lw=.65))
    for i in range(4):
        ang=i*90
        x,y=polar(240,ang)
        a.add_patch(Circle((x,y),3.3,fill=False,ec=ink))
        for pos,k,b in [(21,'E',0),(51,'P',0),(82,'F',1)]:
            az=pos+ang;c=rust if b else jade
            a.plot(*zip(polar(230,az),polar(251,az)),lw=.58,color=ink)
            a.add_patch(Circle(polar(237+8*b,az),1.5,fc=c))
            a.add_patch(Circle(polar(245-8*b,az),1.5,fill=False,ec=ink))
            label(*polar(243,az-2),k+str(i+1),10,c,az-90)
        label(*polar(241,ang+34),'SECTOR '+str(i+1),11,ink,ang-56)
    label(0,56,'IX   /   STATIONARY READ PORTS',17)
    label(0,41,'Transfer only the outer band    •    +X points right    •    counterclockwise travel',11)
    label(0,-36,'Filled inner dot = B zero       /       filled outer dot = B one',11)
    calibration(-50,-64)
    pdf.savefig(f);plt.close(f)
    f,a=page(297,210)
    label(0,89,'IX   /   MARKING TRANSFER     •     1:1 mm',16)
    label(0,77,'Origin at the left edge of each indicated part. Face up. Outward is right. Use a fine line.',10)
    for y,key,length,mark,c in [(54,'N slide',72,33,jade),(21,'R slide',32,15,rust)]:
        x=-101
        label(-122,y,key)
        a.add_patch(Rectangle((x,y-7),length,14,fill=False))
        if key=='R slide':
            a.add_patch(Rectangle((x+mark-4,y-6),8,12,fc=ink))
            label(43,y,'Dark 8 mm stripe centered on flush pin. Rest white.')
        else:
            a.plot([x+mark]*2,[y-6,y+6],color=c,lw=.85)
            label(54,y,'Index at 125 mm radius in zero position.')
    for y,key,length,mark in [(-10,'N lid',88,41),(-40,'R lid',50,21)]:
        x=-101
        label(-122,y,key)
        a.add_patch(Rectangle((x,y-15),length,30,fill=False,ec='#91a6a8'))
        for i in range(9):
            p=x+mark+i
            a.plot([p,p],[y-10,y-7 if i in [0,4,8] else y-8.5],color=ink,lw=.65)
            if i in [0,4,8]:label(p,y-12,str(i),7)
        label(53,y,'Scale at left side of travel, extending outward.')
    label(0,-63,'Flag windows    /    mark a hairline through each center on transparent tape. Read perpendicular to the lid.',10)
    calibration(-50,-87)
    pdf.savefig(f);plt.close(f)
