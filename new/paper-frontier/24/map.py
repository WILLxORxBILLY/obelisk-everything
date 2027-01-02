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
box(18,24,'Marked binary stock','Common pair embeddings','Three tensor slots',teal)
box(18,197,'Paired loops and swaps','Restrict f to differences','Polarize on the linear span',teal)
box(18,370,'One positive repair','8 atoms → rank 84','Add 3 = 1 + 2 → rank 92',teal)
box(375,24,'Missing E₈ representation','Twelve calls, certain grade','Zero sum over sign labels',blue)
box(375,197,'Uniform nonzero modes','Simplex of 256 labels','Delayed choice of request',blue)
box(375,370,'Singleton error','Quantum memory   1 / 65026','Classical record     1 / 510',blue)
box(732,24,'Eleven actors','Common radical target','Minimize length, then counts',red)
box(732,197,'Opposite meetings','Silent prefix dominance','C₁₃₅ = 169 → cap 21',red)
box(732,370,'Replay all histories','No cyclic lift through 157','159 ≤ Sparse A ≤ 169',red)
print(''.join(s)+'</svg>')
