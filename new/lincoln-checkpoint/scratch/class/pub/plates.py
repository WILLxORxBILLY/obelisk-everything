"""One static plate: the share at the ends of the classes, for two order rules on one linked net. Light ground, said in words too."""
from pathlib import Path
import replay as r
H=Path(__file__).resolve().parent
INK,SUB,LINE,A,BG='#191919','#666666','#d9d9d9','#257de0','#ffffff'
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
sh=lambda c:sum(n for m,n in enumerate(c) if bin(m).count('1')%2==0)/sum(c)
S=[sh(c) for c in r.by_size(*r.row,16)]; D=[sh(c) for c in r.by_depth(*r.row,15)]
b=[T(28,38,'Two orders, both can be found wrong, and two shares',19,INK,600),T(28,60,'Four start things in a row. Share of the meanings that add up an even number of them, each thing counted once. Dashed: all alike, 0.4.',13.5,SUB)]
for k,(v,t,s,u) in enumerate(((S,'Smallest first','Swings for ever.','size at most, 1 to 16'),(D,'In step (least deep first)','Goes to even.','depth at most, 0 to 15'))):
    x0=60+k*430; X=lambda i:x0+10+i*23; Y=lambda p:340-p*200
    b+=[T(x0-32,98,t,15,INK,600),T(x0-32,118,s,13,SUB)]
    for p in (0,.5,1): b+=[f'<path d="M{x0} {Y(p)}h370" stroke="{LINE}" stroke-width="1"/>',T(x0-8,Y(p)+4,f'{p:g}',12,SUB,400,'end')]
    b+=[f'<path d="M{x0} {Y(.4)}h370" stroke="{SUB}" stroke-width="1.5" stroke-dasharray="4 4"/>']
    b.append('<path d="M'+'L'.join(f'{X(i):.1f} {Y(p):.1f}' for i,p in enumerate(v))+f'" fill="none" stroke="{A}" stroke-width="2"/>')
    b+=[f'<circle cx="{X(i):.1f}" cy="{Y(p):.1f}" r="4" fill="{A}" stroke="{BG}" stroke-width="2"/>' for i,p in enumerate(v)]; b.append(T(x0+185,366,u,12.5,SUB,400,'middle'))
b.append(T(28,402,'Read at the ends of the classes. Both orders make all there is, if it goes on. Between the ends the share can stray.',13,INK,600))
(H/'plates').mkdir(exist_ok=True); (H/'plates'/'two-orders.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 424" width="904" height="424" role="img" aria-label="Share by size and by depth" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="424" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
