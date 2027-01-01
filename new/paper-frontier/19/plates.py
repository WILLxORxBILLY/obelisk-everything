"""Vector guides for the reading edition. The ledger figures come from the browser."""
from pathlib import Path
ink='#113046';teal='#05665f';rust='#993810';blue='#485b99'
def diagram(out,title,rows):
    s=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1040 365" font-family="DejaVu Sans, sans-serif">']
    def text(x,y,t,c,size,w=400):
        s.append(f'<text x="{x}" y="{y}" font-size="{size}" fill="{c}" font-weight="{w}">{t}</text>')
    text(8,32,title,ink,26,700)
    for i,(a,b,c) in enumerate(rows):
        y=54+76*i
        s.append(f'<rect x="6" y="{y}" width="1020" height="66" fill="#f1f5f4"/><path d="M9 {y}v66" stroke="{c}" stroke-width="6"/>')
        text(26,y+40,a,c,22,700);text(337,y+40,'→',c,25);text(383,y+40,b,ink,21)
    Path(out+'.svg').write_text(''.join(s)+'</svg>\n')
diagram('map','Proof dependencies',[
    ('16–17   Trace','One indispensable word has residual rrᵀ.',teal),
    ('18         Linear lift','Every cyclic start needs all other inputs.',blue),
    ('19         Moving flag','Three disjoint charges give the lower price.',rust),
    ('18 + 19  Squeeze','The two-route ceiling fixes the limit at 2.',teal)])
diagram('ledger','Which increasing exchanges qualify?',[
    ('Initial pair','The earlier exit must overtake a nearer wire.',teal),
    ('Internal, before F','An untouched input forces a rank drop.',blue),
    ('Internal, after F','Quotient by the shared row before counting.',blue),
    ('Completed output','Charge outward motion past lower priorities.',rust)])
diagram('audit','Different promises give different conclusions',[
    ('Contact order','No three-pass decomposition is assumed.',teal),
    ('Exact endpoint','Every register column is constrained.',blue),
    ('Eleven guards','Four binary readings identify the guard.',teal),
    ('All live guards','The cyclic family spans only 52 of 55.',rust)])
