"""Build the four-site parity studio and the exact memory plate."""
from pathlib import Path
import sys,json
from pins import *
from math import log2
here=Path(__file__).resolve().parent
def build():
    cells={0:[0,"1"]};outside=[]
    for j in range(number(4)):
        R=decode(4,j);k=pack(4,R)
        if k is None:continue
        t=synthesise(4,k)
        raw=sum(1<<s for s in run(t))
        assert raw not in cells
        cells[raw]=[k,''.join('abc'[i] if op=='D' else str(2*i+b[0]) for op,i,*b in t)]
    assert len(cells)==1637
    temp=(here/'studio.in').read_text()
    page=temp.replace('/*KEYS*/',json.dumps(cells,separators=(',',':'),sort_keys=True))
    plate=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1180 690" role="img" aria-label="Exact packed parity memory for a line of two to sixteen sites" font-family="DejaVu Sans,sans-serif" fill="#112c42"><rect width="1180" height="690" fill="#fff"/><rect width="1180" height="130" fill="#112c42"/>']
    def text(x,y,w,size=17,c='#112c42',bold=False,anchor='start'):
        plate.append(f'<text x="{x}" y="{y}" fill="{c}" font-size="{size}" font-weight="{700 if bold else 400}" text-anchor="{anchor}">{w}</text>')
    text(48,43,'OBELISK  /  BLUEPRINT 31     •     PLATE C',16,'#88e3d7',True)
    text(48,98,'The cost of retaining every future parity answer',35,'white',True)
    text(49,171,'Bits at the cut',18,bold=True)
    text(1118,171,'Teal   minimum        Amber   extra bit used by the compiler',17,anchor='end')
    for y in [0,32,64,96,128]:
        h=549-y*2.5
        text(70,h+6,str(y),16,anchor='end')
        plate.append(f'<path d="M85 {h} H1118" stroke="#c0d2d5"/>')
    for n in range(2,17):
        x=96+(n-2)*69;r=count(n);v=(r-1).bit_length();w=(len(labels(n))*number(n-1)).bit_length()
        assert 0<=w-v<=1
        plate.append(f'<rect x="{x}" y="{549-v*2.5}" width="46" height="{v*2.5}" fill="#007d70"/><rect x="{x}" width="46" y="{549-w*2.5}" height="{(w-v)*2.5}" fill="#d17511"/>')
        text(x+23,538-w*2.5,str(v),16,bold=True,anchor='middle')
        text(x+23,577,str(n),16,anchor='middle')
    text(1108,610,'Physical sites',16,bold=True,anchor='end')
    text(48,651,'64 sites   /   2,027 bits                   128 sites   /   8,140 bits                   256 sites   /   32,653 bits',20,'#00776a',True)
    plate.append('</svg>')
    for f,s in [('studio.html',page),('memory.svg',''.join(plate))]:
        if '--write' in sys.argv:(here/f).write_text(s)
        assert (here/f).read_text()==s
    print('1637 compiled four-site records and exact memory plate regenerated')
if __name__=='__main__':build()

