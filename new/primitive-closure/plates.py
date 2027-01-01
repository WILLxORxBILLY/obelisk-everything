"""Static plates from data.json. Light ground, two colours (blue: can meet / first order; orange: one common sign / second order), all said in words too."""
import json
from pathlib import Path
H=Path(__file__).resolve().parent; D=json.loads((H/'data.json').read_text())
INK,SUB,LINE,A,B,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#f47230','#ffffff','#f4f4f4'
def svg(name,w,h,body,title):
    (H/'plates'/name).write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" role="img" aria-label="{title}" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="{w}" height="{h}" fill="{BG}"/>'+''.join(body)+'</svg>\n')
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8,stroke='none'): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}"/>'
def arrow(x1,y1,x2,y2,c,w=2):
    from math import hypot
    d=hypot(x2-x1,y2-y1); u,v=(x2-x1)/d,(y2-y1)/d; a,b=x2-9*u,y2-9*v
    return f'<line x1="{x1}" y1="{y1}" x2="{a:.1f}" y2="{b:.1f}" stroke="{c}" stroke-width="{w}" stroke-linecap="round"/><path d="M{x2} {y2} L{a-5*v:.1f} {b+5*u:.1f} L{a+5*v:.1f} {b-5*u:.1f} Z" fill="{c}"/>'
# 0 both orders, or a minus
b=[T(28,38,'Two acts: both orders can happen, or there is a minus. Never both.',19,INK,600),T(28,60,'Two native acts on one thing x. Each act needs the two to be other to each other.',13.5,SUB)]
for k,(t,o,end,say) in enumerate((('The two actors are silent to each other',('x','x + a','x + v','x + a + v'),True,'Both orders can be done. The words are equal: no minus.'),('The two actors are other to each other',('x','x + a','x + u','?'),False,'Opposite words, but neither order can be finished.'))):
    x=28+k*430; c=('a','v') if end else ('a','u'); b+=[R(x,84,402,318),T(x+20,112,t,15.5,INK,600)]
    q={'s':(x+80,300),'r':(x+310,300),'u':(x+80,165),'e':(x+310,165)}
    b+=[arrow(q['s'][0]+42,300,q['r'][0]-42,300,A),arrow(q['s'][0],272,q['u'][0],193,B),T(x+195,322,c[0],13.5,SUB,400,'middle'),T(x+62,236,c[1],13.5,SUB,400,'middle')]
    if end: b+=[arrow(q['r'][0],272,q['e'][0],193,A),arrow(q['u'][0]+42,165,q['e'][0]-52,165,B),T(x+328,236,c[1],13.5,SUB,400,'middle'),T(x+190,153,c[0],13.5,SUB,400,'middle')]
    else: b+=[T(x+310,228,'silent now: '+c[1]+' can not act',13,SUB,400,'middle'),T(x+236,169,'silent now: '+c[0]+' can not act',13,SUB,400,'middle')]
    for n,l in zip('srue',o):
        if n=='e' and not end: continue
        w=100 if n=='e' else 80; b+=[R(q[n][0]-w/2,q[n][1]-22,w,44,BG,22,INK),T(q[n][0],q[n][1]+5,l,14.5,INK,600,'middle')]
    b.append(T(x+20,376,say,13,INK,600))
svg('0-both-or-minus.svg',888,420,b,'Both orders or a minus')
# 0b three acts
b=[T(28,38,'Three acts: both orders can happen, and there is a minus',19,INK,600),T(28,60,'On the real rank-8 square. The actors 14, 11 and 32 are other to each other. 39 is other to 14 and 32, and silent to 11.',13.5,SUB)]
q=((80,190),(290,120),(500,120),(290,260),(500,260),(710,190))
for i,j,c,l,dy in ((0,1,A,'14',-14),(1,2,A,'11',-12),(2,5,A,'32',-14),(0,3,B,'32',24),(3,4,B,'11',24),(4,5,B,'14',24)):
    (x1,y1),(x2,y2)=q[i],q[j]; d=((x2-x1)**2+(y2-y1)**2)**.5; u,v=(x2-x1)/d,(y2-y1)/d; b+=[arrow(round(x1+33*u,1),round(y1+33*v,1),round(x2-33*u,1),round(y2-33*v,1),c),T((x1+x2)/2,(y1+y2)/2+dy,l,13.5,SUB,400,'middle')]
for (x,y),l in zip(q,('39','41','34','7','12','2')): b+=[f'<circle cx="{x}" cy="{y}" r="27" fill="{BG}" stroke="{INK}" stroke-width="1.5"/>',T(x,y+5,l,15,INK,600,'middle')]
b+=[T(28,330,'Every act is allowed when it comes. Both ways end at 2, and nothing that compares tells them apart. The words are opposite.',13,INK,600),T(28,352,'In general: a minus like this can come just when the actors have an odd ring.',13,SUB),T(28,372,'Found by the Pusey session (step 282). Checked here on every graph of one to five actors.',13,SUB)]
svg('0b-three-acts.svg',888,394,b,'Three acts')
# 1 the square
def square(n):
    q=[s for s in D['squares'] if s['rank']==n]; L=q[0]['lap']; a,v=q[0]['order']; M=q[1]['lap']
    b=[T(28,38,f'Two orders of the same two acts, on the real rank-{n} square',19,INK,600),T(28,60,f'The target starts at {L[0]}. Actors {a} and {v} are silent to each other. Both orders end at {L[2]}.',13.5,SUB)]
    X0,X1,Y0,Y1=150,430,130,330
    P={L[0]:(X0,Y1),L[1]:(X1,Y1),L[2]:(X1,Y0),M[1]:(X0,Y0)}
    def edge(p,s,c,t,dx,dy):
        (x1,y1),(x2,y2)=P[p],P[s]; from_=32; d=max(abs(x2-x1),abs(y2-y1)); ux,uy=(x2-x1)/d,(y2-y1)/d
        return arrow(x1+from_*ux,y1+from_*uy,x2-from_*ux,y2-from_*uy,c)+T((x1+x2)/2+dx,(y1+y2)/2+dy,t,13,SUB,400,'middle')
    b+=[edge(L[0],L[1],A,str(a),0,22),edge(L[1],L[2],A,str(v),20,4),edge(L[0],M[1],B,str(v),-20,4),edge(M[1],L[2],B,str(a),0,-12)]
    for k,(x,y) in P.items(): b+=[f'<circle cx="{x}" cy="{y}" r="27" fill="{BG}" stroke="{INK}" stroke-width="1.5"/>',T(x,y+6,str(k),17,INK,600,'middle')]
    x=520; rows=[(A,f'{a} first, then {v}',L[1],q[0]['read']['3'][1]),(B,f'{v} first, then {a}',M[1],q[1]['read']['3'][1])]
    for i,(c,t,held,r) in enumerate(rows):
        y=112+i*92; b+=[R(x,y,350,78),f'<rect x="{x}" y="{y}" width="6" height="78" rx="3" fill="{c}"/>',T(x+20,y+27,t,14.5,INK,600),T(x+20,y+50,f'displaced value that is held: {held}',13.5),T(x+20,y+68,f'witness 3 reads it as {r}',13.5,SUB)]
    tells=rows[0][3]!=rows[1][3]; g=q[0]['gate']['3']
    b+=[R(x,300,350,66,'#fff'),T(x,318,f'Gate bit B(3, {a} + {v}) = {g}.',14.5,INK,600),T(x,340,'The displaced values differ, since the actors do.' if g else 'The displaced values differ here too,',13.5,SUB),T(x,358,'The gate bit lets witness 3 read which it is.' if tells else 'but witness 3 does not read it.',13.5,SUB)]
    svg(f'1-square-rank{n}.svg',900,390,b,f'Two orders on the rank {n} square')
square(8); square(6)
# 2 one or the other
b=[T(28,38,'Left alone, what is left over tells which came first, or the sign can show',19,INK,600),T(28,60,'For supplied sum-lifts, routed in two sectors and recombined. Exact sums. 0 means: never found there.',13.5,SUB)]
for k,(t,sub,r1) in enumerate((('Nothing left that differs','The displaced value was handed back.',0),('Something left that differs','The displaced value is still held.',1))):
    x=28+k*430; b+=[R(x,84,402,258),T(x+20,112,t,16,INK,600),T(x+20,132,sub,13.5,SUB)]
    left=[0] if not r1 else [0,1]
    for i,s in enumerate((1,-1)):
        y=164+i*74; b.append(T(x+20,y+27,'same word' if s==1 else 'opposite word',13.5)); 
        for c in (0,1):
            for j,r in enumerate(left):
                v=(1 if r==0 else 0)+(-s if c else s)*(1 if r==r1 else 0); w=(112 if not r1 else 54); cx=x+136+c*124+j*58
                b+=[R(cx,y,w,44,'#fff' if v==0 else '#dbe9fb',6,LINE),T(cx+w/2,y+28,str(v).replace('-','−'),16,SUB if v==0 else INK,600 if v else 400,'middle')]
    for c,n in enumerate(('sum sector','difference sector')): b.append(T(x+136+c*124+56,156,n,12.5,SUB,400,'middle'))
    b.append(T(x+20,326,'The sign: shown. Which came first: not told.' if not r1 else 'Which came first: told. The sign: not shown.',14,INK,600))
b.append(T(28,372,'Who acted may be kept in both cases. If the left-over is recombined together with the route, the sign shows again, and the order is lost.',13,SUB))
svg('2-one-or-the-other.svg',888,392,b,'One or the other')
# 3 sixteen
b=[T(28,38,'Two pairs in all sixteen cross patterns',19,INK,600),T(28,60,'Each small square: are x and z, x and w, y and z, y and w other (filled) or silent (empty)?',13.5,SUB)]
for k,p in enumerate(D['patterns']):
    x,y=28+(k%4)*212,84+(k//4)*96; c=A if p['meets'] else B if p['common'] else None
    b+=[R(x,y,198,82)]
    if c: b.append(f'<rect x="{x}" y="{y}" width="6" height="82" rx="3" fill="{c}"/>')
    for i,ch in enumerate(p['p']): b.append(f'<rect x="{x+20+(i%2)*25}" y="{y+17+(i//2)*25}" width="21" height="21" rx="4" fill="{INK if ch=="1" else "#fff"}" stroke="{INK}" stroke-width="1.2"/>')
    t=('What they make','can meet') if p['meets'] else ('One common sign',{1:'for both orders: +',-1:'for both orders: −'}[p['common']]) if p['common'] else ('Neither','')
    b+=[T(x+80,y+36,t[0],13,INK,600),T(x+80,y+54,t[1],13,SUB)]
b.append(T(28,490,'The common sign is that of the supplied sums x + y and z + w. No pattern has both.',14,INK,600))
b.append(T(28,510,'The native products [x, y] and [z, w] change places with a minus in just the 8 patterns where they can meet.',13,SUB))
svg('3-sixteen-patterns.svg',888,530,b,'Sixteen cross patterns')
# 4 four worlds
b=[T(28,38,'Sign and progress do not help one another',19,INK,600),T(28,60,'Four lawful worlds. Along the way, all four are told just the same about the record so far.',13.5,SUB)]
for i,(r,c) in enumerate((('It goes on',0),('It stops here',1))):
    for j,(s,t) in enumerate((('x first: [x, y]','word xy'),('y first: [y, x]','word −xy'))):
        x,y=190+j*340,112+i*120; b+=[R(x,y,320,100),T(x+20,y+32,s,15.5,INK,600),T(x+20,y+54,t,13.5,SUB),T(x+20,y+80,'there is always a next act' if i==0 else 'no record says that it stopped',13.5)]
    b.append(T(28,112+i*120+54,r,15,INK,600))
svg('4-four-worlds.svg',888,360,b,'Four worlds')
# 5 premises
b=[T(28,38,'What is free, and what has to be put in',19,INK,600),T(28,60,'Enough for a sign that matters and for acts that come. Not shown to be the least.',13.5,SUB)]
def box(x,y,w,t,sub,put): return R(x,y,w,64,'#fff' if put else SOFT,8,INK if put else 'none')+T(x+14,y+26,t,13.5,INK,600)+T(x+14,y+46,sub,12.5,SUB)
b+=[T(28,98,'Makers stay (H2)',16,INK,600),T(466,98,'Acts change things in place (F18)',16,INK,600)]
Lf=[('Origin','the thing is its own receipt',0),('The sign inside a making','in the record, needs no reference',0),('A rule that asks who was first','else nothing ever hangs on that sign',1),('It goes on; a rule on what may not wait','else both orders need not come',1)]
Rt=[('An odd ring of actors, or the sum-lift','else the two orders have no minus',1),('A route and a recombining','else the sign is not shown',1),('No record left of which came first','who acted may be kept',1),('A promise that it is done','else nothing happens',1)]
for i,(t,s,p) in enumerate(Lf): b.append(box(28,114+i*76,394,t,s,p))
for i,(t,s,p) in enumerate(Rt): b.append(box(466,114+i*76,394,t,s,p))
b+=[R(28,430,22,16,SOFT,4),T(58,443,'free, from F2, F8 and makers that stay',12.5,SUB),R(330,430,22,16,'#fff',4,INK),T(360,443,'has to be put in',12.5,SUB)]
svg('5-premises.svg',888,464,b,'Premises')
print('plates',sorted(p.name for p in (H/'plates').glob('*.svg')))
