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
edge(540,316,183,370)
box(18,24,'Occupied fibres','120 charged masks','Seven calibrated readers',teal)
box(375,24,'Stable coherent calls','One unknown bank element','Common input and readout',blue)
box(732,24,'Fixed roster','Eleven actors, one word','Full residual on all guards',red)
box(18,197,'Collision geometry','28 pairs → exterior basis','Twist excludes five factors',teal)
box(375,197,'Coefficient projection','Odd or even number of calls','Coset and full scores',blue)
box(732,197,'Silent correction','C₁₂₉ = 169 → cap 19','Slide each defective gap',red)
box(18,370,'Original eight','12 calls for grades','13 for all lift signs',teal)
box(375,370,'All shear ranks','Grade cost m','Signed cost 2⌊m/2⌋ + 1',blue)
box(732,370,'Five-column test','Every schedule fails at 149','151 ≤ Sparse A ≤ 169',red)
print(''.join(s)+'</svg>')
