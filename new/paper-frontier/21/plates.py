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
diagram('map','Dependencies and scope',[
 ('Trace obstruction','A spanning word must return every live mask.',teal),
 ('Long path','One test column → cut traffic → near-linear error.',blue),
 ('Dimension twelve','Four columns → silent interval → rigid sweeps.',rust),
 ('Sign readings','169 letters → 55 dimensions via cyclic starts.',teal)])
diagram('scope','What the formal checks cover',[
 ('Carrier.lean','Basis replacement and masked inversion cost.',teal),
 ('Feedback.lean','Window sums, strip substitution and comparison.',blue),
 ('Projection.lean','Column addition and radical translation.',rust),
 ('Fork and Law','Local rewrites, arithmetic, witness and decoder.',teal)])
