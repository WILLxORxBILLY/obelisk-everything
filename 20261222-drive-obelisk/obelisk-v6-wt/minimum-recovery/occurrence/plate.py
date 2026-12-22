"""Vector plate for the common readings. Run from the occurrence directory."""
from pathlib import Path
from itertools import combinations
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / "balance"))
from audit import twisted
def D(a,t):
    return twisted(divmod(a,8),divmod(t,8))
I=range(64)
R=[sum(D(i,t)<<t for t in I) for i in I]
f=R[4]^R[39]
q=(1,2,12,24)
P={sum(D(a,t)<<(3-k) for k,t in enumerate(q)):(a,b) for a,b in combinations(I,2) if R[a]^R[b]==f}
assert len(P)==16
out=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080" width="1920" height="1080" role="img"><title>Sixteen shortest recipes for one profile. Two cubes encode four common readings.</title><rect width="1920" height="1080" fill="#091522"/>']
def text(x,y,s,size=26,col="#f0f6ff",anchor="start",weight=400,font="Helvetica Neue,Arial,sans-serif"):
    out.append(f'<text x="{x}" y="{y}" fill="{col}" font-size="{size}" font-family="{font}" text-anchor="{anchor}" font-weight="{weight}">{s}</text>')
def line(x,y,u,v,c,w=2):
    out.append(f'<line x1="{x}" y1="{y}" x2="{u}" y2="{v}" stroke="{c}" stroke-width="{w}"/>')
def rect(x,y,w,h,c,r=0):
    out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
cyan,gold,muted,lav="#61e6d5","#ffc479","#a4bed5","#c4afff"
text(90,69,"OBELISK    /    THE COMMON ANSWER THEOREM",22,cyan,weight=600)
text(90,147,"Sixteen pairs give one answer",66,weight=600)
text(90,197,"The four digits record what both rows say at probes 1, 2, 12 and 24. Their disagreement is zero at all four.",30,muted)
line(90,231,1830,231,"#2d4862")
for j,col in enumerate([cyan,gold]):
    center=507+906*j
    text(center,287,f"Probe 1 reads {j}    /    Mutual reading {1-j}",30,col,"middle",600)
    def point(i):
        return center+((i&1)-.5)*456+(((i>>1)&1)-.5)*192,535+(.5-((i>>2)&1))*247+(.5-((i>>1)&1))*104
    for i in range(8):
        for delta in (1,2,4):
            if (i&delta)==0:
                line(*point(i),*point(i+delta),col if not i else "#476078",4 if not i else 2.5)
    for i in range(8):
        x,y=point(i)
        k=i+8*j
        a,b=P[k]
        rect(x-78,y-44,156,88,col if i==0 else "#162d42",15)
        text(x,y-4,f"{a} · {b}",31,"#091522" if not i else "#fcfdff","middle",600)
        text(x,y+28,f"{k:04b}",23,"#163447" if not i else col,"middle",500,"Menlo,monospace")
line(90,805,1830,805,"#2d4862")
text(90,856,"All 64 probes",31,weight=600)
text(1830,856,"Bright cells read 1. Both pairs yield the same profile F.",25,muted,"end")
for j,(a,b,col) in enumerate([(4,39,cyan),(12,47,gold)]):
    y=899+j*54
    text(90,y+21,f"{a} · {b}",28,col,weight=600)
    for t in I:
        rect(277+t*24.3,y,20.5,28,col if D(a,t)^D(b,t) else "#23394e",3)
for i in [0,8,16,24,32,40,48,56,63]:
    text(287+i*24.3,1028,str(i),22,muted,"middle")
out.append("</svg>")
Path("common.svg").write_text(chr(10).join(out))
