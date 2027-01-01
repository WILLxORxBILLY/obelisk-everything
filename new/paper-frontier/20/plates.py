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
diagram('map','Three questions, three certificates',[
    ('Asymptotic price','Short departures share a travel budget.',teal),
    ('Dimension twelve','Centroid splits reduce seven leaves to triples.',blue),
    ('Sign information','Each canceling pair adds at most one direction.',rust),
    ('Scope','The unrestricted finite maximum remains open.',teal)])
diagram('ledger','What Lean checks',[
    ('Flag.lean','Binary exchange and the quotient payment.',teal),
    ('Flag.lean','Rank changes by at most one under a shear.',teal),
    ('Crowd.lean','Variance, payment accounting and recursion.',blue),
    ('Law.lean','The short residual and eleven distinct codes.',rust)])
diagram('sparse','Eleven actors   /   at most fifteen edges',[
    ('468,239 graphs','Connected, counted up to relabeling.',blue),
    ('41,584 candidates','Rank ten and both radical tests passed.',teal),
    ('156 beyond 169','Pair transports bring 155 within the cap.',rust),
    ('1 remaining case','The exact tree solver reaches 169.',teal)])
diagram('edits','How much does a complete program cost?',[
    ('111 calls   /   rank 45','Ten insertions reach rank 55 at 131 calls.',teal),
    ('157 calls   /   rank 52','Three insertions reach 55 at 163 calls.',blue),
    ('157 calls   /   rewritten','Commutations and braids alone reach 55.',rust),
    ('11-probe service','Both original words need four readings.',teal)])
