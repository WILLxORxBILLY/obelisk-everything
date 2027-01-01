"""Two static plates: what is put in for each result; and what "all of it" settles. Light ground, said in words too."""
from pathlib import Path
H=Path(__file__).resolve().parent
INK,SUB,LINE,A,B,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#f47230','#ffffff','#f4f4f4'
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8,stroke='none'): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}"/>'
cols=(('Each two get','compared, ever',372),('Each order','is an act',478),('An order','rule',574),('A linked','start',664),('One moment','for all',752),('A reading',832))
rows=(('It goes on for ever',(1,0,0,0,0,0)),('Both orders of each two come',(1,1,0,0,0,0)),('So a minus is there',(1,1,0,0,0,0)),('The minus is read',(1,1,0,0,0,1)),('The acts come in rounds',(1,1,0,0,1,0)),('The share goes to even on the way',(1,1,1,1,0,0)))
b=[T(28,38,'What is put in for each result?',19,INK,600),T(28,60,'Filled: used here. All of them rest on the first column, and nothing that has happened gives that one.',13.5,SUB)]
for c in cols:
    for k,l in enumerate(c[:-1]): b.append(T(c[-1],94+17*k+(17 if len(c)==2 else 0),l,12.5,SUB,400,'middle'))
for i,(l,v) in enumerate(rows):
    y=126+i*46; b+=[R(28,y,848,37),T(44,y+24,l,14.5,INK,600)]
    for c,on in zip(cols,v): b.append(f'<circle cx="{c[-1]}" cy="{y+18.5}" r="9" fill="{A if on else BG}" stroke="{A if on else LINE}" stroke-width="2"/>')
b.append(T(28,428,'The first column is "all of it". It can not be found wrong: a world that stops shows the same record up to there.',13,INK,600))
(H/'plates').mkdir(exist_ok=True); (H/'plates'/'what-each-needs.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 450" width="904" height="450" role="img" aria-label="What each result needs" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="450" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
print('plates what-each-needs.svg')

cols=(('"All of it"','settles it',470),('A record can','show it wrong',610),('Neither, and no','record will tell',760))
rows=(('It goes on for ever',0),('Both orders of each two come, and a minus',0),('x acts first on y',1),('The acts go in step',1),('Who goes first, from some depth on',2),('The share on the way goes to even',2))
b=[T(28,38,'Forced, tested, or neither?',19,INK,600),T(28,60,'Questions about what happens. Some are about the end: after every record they can still go both ways.',13.5,SUB)]
for c in cols:
    for k,l in enumerate(c[:-1]): b.append(T(c[-1],94+17*k,l,12.5,SUB,400,'middle'))
for i,(l,v) in enumerate(rows):
    y=126+i*46; b+=[R(28,y,848,37),T(44,y+24,l,14.5,INK,600)]
    for k,c in enumerate(cols):
        on=k==v; f=(B if k==2 else A) if on else BG; b.append(f'<circle cx="{c[-1]}" cy="{y+18.5}" r="9" fill="{f}" stroke="{f if on else LINE}" stroke-width="2"/>')
b.append(T(28,428,'Row 2: with each order as an act of its own. Last row: by hand. To settle the last two, something must be put in.',13,INK,600))
(H/'plates'/'forced-tested-neither.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 450" width="904" height="450" role="img" aria-label="Forced, tested, or neither" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="450" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
