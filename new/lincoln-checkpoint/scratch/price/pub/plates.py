"""One static plate: three ways of two gaps with a told total of 0, and how many comparings each allows. Light ground, said in words too."""
from pathlib import Path
H=Path(__file__).resolve().parent
INK,SUB,LINE,A,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#ffffff','#f4f4f4'
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def count(way,one):
    P=[(i,s) for i,g in enumerate(way) for s in [1]*((4+g)//2)+[-1]*((4-g)//2)]
    return sum(1 for a,(i,s) in enumerate(P) for b,(j,r) in enumerate(P) if a!=b and (s!=r if (one or i==j) else True))
W=((0,0),(2,-2),(4,-4))
b=[T(28,38,'Does counting comparings pick the even way?',19,INK,600),T(28,60,'Two links, four pieces each, each piece goes one way or the other. Told: the two gaps add up to 0.',13.5,SUB)]
for k,(one,t,s) in enumerate(((True,'All pieces of one pair','Every way allows as many. Nothing is picked.'),(False,'Link to link as a whole','The even way allows the most.'))):
    x0=28+k*440; b+=[T(x0,98,t,15,INK,600),T(x0,118,s,13,SUB)]
    for i,w in enumerate(W):
        n=count(w,one); h=n*3.4; x=x0+20+i*126; y=330-h
        b+=[f'<path d="M{x} 330V{y+4}a4 4 0 0 1 4 -4h56a4 4 0 0 1 4 4V330z" fill="{A}"/>',T(x+32,y-8,str(n),15,INK,600,'middle'),T(x+32,350,f'gaps {w[0]} and {str(w[1]).replace("-","−")}',12.5,INK,400,'middle'),T(x+32,367,f'squares {w[0]**2+w[1]**2}',12.5,SUB,400,'middle')]
    b.append(f'<path d="M{x0} 330h390" stroke="{LINE}" stroke-width="1"/>')
b.append(T(28,402,'Height: ordered pairs of pieces that are other. On the right each two more comparings take 4 off the sum of squares.',13,INK,600))
(H/'plates').mkdir(exist_ok=True); (H/'plates'/'which-way.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 424" width="904" height="424" role="img" aria-label="Which way allows the most comparings" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="424" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
print([(count(w,True),count(w,False)) for w in W])
