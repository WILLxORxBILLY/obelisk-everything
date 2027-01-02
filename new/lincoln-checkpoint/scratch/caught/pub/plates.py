"""One static plate: the lines of the three hard problems, by what anyone inside can find out. Light ground, said in words too."""
from pathlib import Path
H=Path(__file__).resolve().parent
INK,SUB,LINE,A,B,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#f47230','#ffffff','#f4f4f4'
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8,stroke='none'): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}"/>'
rows=(('Some thing can find it wrong',A,('Who may act with whom','Who goes first, once that is said')),
('Two that compare notes can find it wrong',A,('Each two are compared only once','All things fit one start')),
('It can be found right, never wrong',A,('Both orders happen','This thing gets made')),
('Neither',B,('All of it','It goes on','In step, or any other rule on the order that leaves all of it possible','One moment for all','Makers come first')),
('Not about which things there are',B,('How much each reader counts','When one looks','A gap is a count of ring signs','Next to is other','The sign is read as an outcome')))
b=[T(28,38,'What could anyone inside ever find out?',19,INK,600),T(28,60,'Evidence from inside: a thing that is there, with all that went into it. What is missing never shows.',13.5,SUB)]
y=80
for name,c,items in rows:
    lines=[];cur=''
    for it in items:
        s=it if not cur else cur+'  ·  '+it
        if len(s)>78 and cur: lines.append(cur); cur=it
        else: cur=s
    lines.append(cur); h=max(44,16+20*len(lines)+6)
    b+=[R(28,y,848,h),f'<rect x="28" y="{y}" width="5" height="{h}" rx="2.5" fill="{c}"/>',T(48,y+h/2+5,name,13.5,INK,600)]
    for i,l in enumerate(lines): b.append(T(352,y+h/2+5-10*(len(lines)-1)+20*i,l,13))
    y+=h+8
b.append(T(28,y+20,'Blue: something inside the world can settle it one way. Orange: nothing inside ever does.',13,INK,600))
H2=int(y+42)
(H/'plates').mkdir(exist_ok=True); (H/'plates'/'five-sorts.svg').write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 {H2}" width="904" height="{H2}" role="img" aria-label="What anyone inside can find out" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="{H2}" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
