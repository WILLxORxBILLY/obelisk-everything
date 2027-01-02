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
label(14,31,'22    /    WHICH EXPERIMENT IS BEING PRICED?',teal,20,700)
label(14,72,'One common word    •    positive hits only    •    all-column target  X = rrᵀ',size=25,b=700)
for x in (180,540,900):
    edge(540,84,x,131);edge(x,250,x,298)
for j,(a,b,c,d,e,f,C) in enumerate([
 ('Normalized signs','Fixed alphabet, all calls paid','The trace forces rrᵀ','Transport','Cyclic cuts → short lifts','Full correction on 7 axes',blue),
 ('Real live signs','Charge supplies a square −1','Loop signs are linear','Loss of the polar form','Two calls span each basis bit','One off-sheet reference helps',red),
 ('Reusable products','Positive XOR, retain labels','Dispatch is a separate grant','Rigid seven-turn solution','A punctured singular 3-flat','Linear work, log depth on path',teal)]):
    x=15+360*j;box(x,131,a,b,c,C);box(x,298,d,e,f,C)
label(16,470,'Different fixture    /    Six hidden contexts on the real quaternionic bank',teal,21,700)
label(16,507,'Signed frame reset    •    0, 1, 2, 3 retained products   →   14, 10, 8, 6 turns    •    Separate trials for incompatible reads')
print(''.join(s)+'</svg>')
