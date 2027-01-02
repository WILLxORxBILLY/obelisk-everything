"""Vector theorem dependency plate, no imported imagery."""
from html import escape
s=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 535" style="font-family:DejaVu Sans,sans-serif"><rect width="1080" height="535" fill="white"/>']
def label(x,y,t,c='#163547',size=17,b=400):
    s.append(f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{b}" fill="{c}">{escape(t)}</text>')
def box(x,y,a,b,c,accent):
    s.append(f'<rect x="{x}" y="{y}" width="331" height="119" rx="9" fill="#eef4f5"/>')
    label(x+15,y+30,a,accent,19,700)
    label(x+15,y+67,b)
    label(x+15,y+94,c)
def edge(x,y,X,Y):
    s.append(f'<path d="M{x} {y} V{(y+Y)//2} H{X} V{Y-6}" fill="none" stroke="#657a80" stroke-width="2"/><path d="M{X-6} {Y-8}h12l-6 8z" fill="#657a80"/>')
blue='#455da2';teal='#006d66';red='#ae4119'
for x in [183,540,897]:
    for y in [143,316]:edge(x,y,x,y+54)
box(18,24,'Cycle plus contact','Double the independent signs','Cost bound n(n + 1)',teal)
box(375,24,'Common displacement','Four projected columns','An exact silent correction',red)
box(732,24,'Collision representation','Twelve calls with grade','Zero sum and simplex',blue)
box(18,197,'Roster census','One billion dense graphs','Other prices at most 163',teal)
box(375,197,'Schedules at cap 23','45 local patterns survive','No full return through 167',red)
box(732,197,'Spectral prefixes','Ordered projection bounds','Two endpoint instruments',blue)
box(18,370,'Unique extremal graph','Sparse A controls B(12)','All guards covered',teal)
box(375,370,'Remaining corrections','Long gathers at cap 27','1,073 residual targets',red)
box(732,370,'Memory frontier','255 certified dimensions','Full asymmetric curve',blue)
print(''.join(s)+'</svg>')
