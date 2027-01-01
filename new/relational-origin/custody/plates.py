"""Vector technical plates with matched orthographic frames. Usage: plates.py images out.pdf"""
from pathlib import Path
from reportlab import rl_config
rl_config.useA85=0
from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor as hc
import sys,json,fitz
imgs,out=Path(sys.argv[1]),Path(sys.argv[2])
S=json.loads(Path('cases.json').read_text());K=1024;H=730
for f,n in zip('rbms',['Sans','Sans-Bold','SansMono','Serif']):fm.registerFont(TTFont(f,'/usr/share/fonts/truetype/dejavu/DejaVu'+n+'.ttf'))
p=Canvas(str(out),pagesize=(K,H),invariant=1);p.setTitle('The witness and the working path | Obelisk 74–77');p.setAuthor('Obelisk • Relational Origin')
navy='#0c2834';ink='#12333b';teal='#01696a';orange='#b64116';dim='#456168';line='#cbd6d3';ice='#e5eeec';hot='#ffdfca';paper='#fbfbf7';white='#ffffff';violet='#64479b'
names=['P0','P1','P2','P3','P4','P5','A','X','J','W']
def box(x,y,w,h,c,r=0):
    p.setFillColor(hc(c));p.roundRect(x,H-y-h,w,h,r,stroke=0,fill=1)
def rule(x,y,w,c=line):box(x,y,w,.8,c)
def text(x,y,t,sz=13,c=ink,f='r',anchor='left'):
    t=str(t);p.setFillColor(hc(c));p.setFont(f,sz);w=fm.stringWidth(t,f,sz)
    if anchor=='mid':x-=w/2
    if anchor=='right':x-=w
    assert x>=0 and x+w<K+1,(x,t,w)
    p.drawString(x,H-y,t)
def para(x,y,t,w,sz=13,c=dim,leading=19):
    row=''
    for term in t.split():
        a=(row+' '+term).strip()
        if fm.stringWidth(a,'r',sz)>w:text(x,y,row,sz,c);row=term;y+=leading
        else:row=a
    text(x,y,row,sz,c);return y
def fig(k,x,y,w):
    p.drawImage(str(imgs/(k+'.png')),x,H-y-w*500/1160,w,w*500/1160)
def head(n,topic,title,sub):
    box(0,0,K,H,paper);box(36,27,13,13,teal);box(52,27,4,13,orange)
    text(69,38,'OBELISK   /   RELATIONAL ORIGIN      74 – 77',11,teal,'m')
    text(986,38,f'{n:02d}   /   {topic.upper()}',11,teal,'m','right');rule(36,55,950)
    text(36,101,title,33,navy,'s');text(37,130,sub,13,dim)
    rule(36,688,950);text(36,709,'ORIGIN   /   d633ebf5   +   CUSTODY STUDY      •      Conditional models of positive writes',10,dim,'m')
    text(986,709,f'{n:02d}   /   08',10,teal,'m','right')
def block(x,y,w,label,msg):
    text(x,y,label,14,teal,'b')
    return para(x,y+23,msg,w,12.4,leading=17)
def end():p.showPage()
def signed(v):return ('−' if v[1]else '+')+str(v[0])
head(1,'The experiment','Who supplied the return?','The terminal values are correct. No input path runs from the current actor to the returned target.')
fig('detour5',36,151,950)
block(36,591,294,'A   /   actor','A = 36. The orange path follows the input of this request. Its first outgoing write happens at step 4.')
block(361,591,292,'X   /   target','X begins at 128. At step 3 it receives its final value from W. A bridge indicates an effective update.')
block(686,591,298,'W   /   witness','W began with the earlier product XA. Its final value agrees with the original. Here W is temporarily writable.')
end()
head(2,'Paired control','Equal duration, different routes','Read from left to right. Every label gives sign and grade. A warm cell has a path from the current A input.')
def table(key,y,title):
    r=S['E'][key];q=r['cuts'][0];text(36,y,title,16,ink,'b')
    text(984,y,'BANK E   /   EVEN RETURN',10,dim,'m','right')
    for i,s in enumerate(q):
        x=128+i*143
        label='Entry' if not i else str(i)+'   '+' → '.join(names[j]for j in r['ops'][i-1])
        text(x+68,y+28,label,12,dim,'m','mid')
        for k,j in enumerate([6,7,9]):
            cy=y+40+k*37;warm=s['path'][j]&64
            if not i:text(42,cy+22,names[j],14,navy,'b')
            box(x,cy,138,32,hot if warm else ice,3)
            text(x+69,cy+22,signed(s['values'][j]),16,orange if warm else teal,'m','mid')
    text(36,y+173,'Final X coefficients',12,dim)
    text(177,y+173,'A + X'if key=='equal'else'W',13,ink,'m')
    text(410,y+173,'Direct A → X',12,dim);text(520,y+173,'5 times'if key=='equal'else'never',13,ink,'m')
    text(730,y+173,'Signed bank',12,dim);text(862,y+173,'matches',13,teal,'m')
table('equal',167,'01     Five direct writes')
table('detour',382,'02     The five-write detour')
rule(36,583,950)
block(36,609,441,'A temporal path is weaker than influence.','Path color records possible transmission. Coefficients record the parity of contributions. Evenly repeated contributions can cancel.')
block(528,609,454,'The window matters.','W carries a product made before the first step. The detour loses the current A input at X, while the earlier opening still matters.')
end()
head(3,'A second input','Let the previous gate supply the test','One grade trajectory at the return admits two signs. No new random choice or external sign change is required.')
for q,title,w,count in [(0,'Even return','A B C D   [E]   D C B A',28),(1,'Odd return','A B C D   [E]   D A B C',16)]:
    x=36+q*486;box(x,156,464,253,ice,9)
    text(x+22,191,title,21,teal,'s');text(x+440,190,f'{count} / 44',13,dim,'m','right')
    text(x+22,226,w,20,navy,'m')
    for i,k in enumerate(['one','detour','relay']):
        r=S['E'][k];v=r['cuts'][q][-1]
        yy=274+i*45;rule(x+22,yy-26,419)
        text(x+22,yy,['Direct hit','Witness detour','Relay'][i],14,ink,'b')
        text(x+222,yy,'X  '+signed(v['values'][7]),15,ink,'m')
        ok=r['ok'][q];text(x+438,yy,'Match' if ok else 'Mismatch',14,teal if ok else orange,'b','right')
text(36,452,'The same word must work for both inputs.',23,navy,'s')
para(36,483,'The two histories use the same five H actors. The attempted refusal [E] leaves the payload stationary. At the common return only X has opposite sign. The proposed next A service is tested before sign correction, which is an extra permission.',930)
box(36,531,950,53,navy,5);text(511,564,'Two candidates for the X column      eX + eA    or    eW',18,white,'m','mid')
block(36,617,447,'A sign change resolves the choice.','Only the first column transmits a reversal of X. It necessarily carries an odd A contribution too.')
block(523,617,460,'Scope of the result','This uses one identical write plan. If the operator can branch on the sign or the earlier history, it can choose a different plan.')
end()
head(4,'Comparison geometry','Which witnesses can move unnoticed?','Only the ten resident profiles enter these comparisons. The cold neighbors are computed at the current cut.')
for b,x in [('E',36),('U',528)]:
    s=S[b]['detour']['cuts'][0][0];text(x,174,'Bank '+b,18,ink,'b')
    cold=[i for i,r in enumerate(s['row'])if not r]
    text(x+441,174,'COLD    '+'  '.join(names[i]for i in cold),12,teal,'m','right')
    for i,j in enumerate(names):
        text(x+82+i*37,207,j,11,teal if i in cold else dim,'m','mid')
        text(x+48,235+i*33,j,11,teal if i in cold else dim,'m','right')
        for l,q in enumerate(s['gram'][i]):
            c=teal if q=='1'else ice
            if l in cold and i==4:c=hot if q=='0'else orange
            xx=x+65+37*l;yy=215+i*33
            box(xx,yy,34,30,c,2);text(xx+17,yy+20,q,12,white if q=='1'else ink,'m','mid')
    text(x+24,573,'P4 = 16',14,orange,'m')
    para(x+114,573,'Misses both cold roles. An aligned loop can hide a W write.'if b=='E'else'Hits P2. That cold relationship exposes a proposed W write.',325,12.5)
rule(36,609,950)
para(36,635,'A hot resident hits W. A cold resident other than W is silent to it. If a hot writer hits a cold neighbor, its write into W turns that silence positive. Every hot resident on U has such a neighbor. The highlighted P4 cells explain the exception on E.',940,13)
end()
head(5,'Per-write permission','One local rule forces a direct use','Throughout one requested hit, forbid a silent comparison with W from turning positive. This rule is supplied.')
fig('shift6',36,148,766)
text(829,176,'SLOT',12,teal,'m')
for k,(a,b) in enumerate(S['E']['shift']['ops']):
    yy=210+k*40;rule(829,yy-21,152)
    text(830,yy,str(k+1),12,dim,'m');text(865,yy,names[a]+' → '+names[b],15,orange if k==2 else ink,'m')
text(36,517,'A writes X exactly once, but its value has changed.',22,navy,'s')
para(36,549,'The cold actor P3 (grade 8) changes A from grade 36 to 44 and X from 128 to 136. The direct write at step 3 uses those current values. Three more uses of P3 restore the original A. All existing silences at W survive.',941)
block(36,614,455,'What is forced','A keeps a cold neighbor and cannot write W. Its mandatory outgoing write must remove a positive reply. Only X loses one.')
block(525,614,455,'What is left open','To require the original signed operand at that instant, impose an additional restriction. No initiation or physical connection is derived.')
end()
head(6,'Hidden motion','A complete comparison row can stay fixed','Bank E allows an excursion through P4. W changes at step 4 and returns at step 7. Every W reply survives the excursion.')
fig('probe4',36,148,710)
s=S['E']['probe'];text(773,175,'SIGNED W',13,teal,'m')
for i,r in enumerate(s['cuts'][0]):
    y=200+22*i;text(773,y,f'{i:02}',10,dim,'m');text(808,y,signed(r['values'][9]),12,orange if r['values'][9]!=s['cuts'][0][0]['values'][9] else teal,'m');text(879,y,''.join(map(str,r['row'])),11,dim,'m')
text(36,499,'How the loop works',23,navy,'s')
para(36,531,'W acts on the three hot neighbors of P4 that P4 currently hits. That alignment leaves P4 silent to every resident except W. P4 can now act on W four times, restoring the signed value. Reverse the alignment and perform the requested direct hit.',945)
rule(36,587,950)
block(36,612,452,'No external copy','Every operation uses a current occupant. There is no auxiliary address. The heavier permission is the freedom to write W.')
block(526,612,455,'Control on bank U','P4 has a cold neighbor on U. A proposed P4 write into W would create a new hit. The same rule prevents every W write there.')
end()
head(7,'A one-write repair','Let an existing H actor expose P4','Bank E. Compare P4 with each cold resident before and after the preparation. Then restore the original roster.')
for k,(title,caption) in enumerate([
 ('Entry', 'P4 misses both cold residents.'),
 ('P2 → P0', '101 exposes P4. All writers exposed.'),
 ('A → X', 'Service ends. X becomes cold.'),
 ('P2 → P0', 'Release restores P0 to grade 1.')]):
    s=S['E']['prepare']['cuts'][0][k]
    x=36+k*241
    box(x,164,225,298,ice if k in (1,2) else '#eff2f1',5)
    text(x+15,193,f'0{k}   '+title,15,navy,'b')
    text(x+15,230,'P0   '+signed(s['values'][0]),14,teal,'m')
    text(x+15,254,' X   '+signed(s['values'][7]),14,teal,'m')
    text(x+15,292,'COLD     HIT BY P4?',12,dim,'m')
    for m,c in enumerate(j for j,b in enumerate(s['row']) if not b):
        hit=s['gram'][4][c]=='1'
        text(x+15,317+22*m,names[c]+'   '+str(s['values'][c][0]),13,ink,'m')
        text(x+136,317+22*m,'Yes' if hit else 'No',13,teal if hit else dim,'b')
    para(x+15,421,caption,192,11.5,leading=16)
text(36,509,'One preparation, one hit, one release',23,navy,'s')
para(36,540,'P2 has grade 100 and squares to +1. It hits P0, so their product has grade 101. P4 hits 1 and misses 100, hence hits 101. Both inputs hit W, so their product is silent to W. The original cold residents continue to expose every other writer.',944)
rule(36,589,948)
block(36,615,456,'No extra address','One preparation write suffices. Zero cannot work here under the same permission rule. Bank U needs no preparation.')
block(526,615,455,'A separate release','Undo restores a positive response at P0. It needs permission outside the protected interval. Reuse supplies no such release.')
end()
head(8,'Interpretation' ,'What follows from reuse alone?','The original words preserve what a formulation requires at the boundaries it makes available.')
for i,(a,b,c) in enumerate([
('Ordinary reuse','No continuous guarantee','A positive update and its inverse can return the same signed values. If intermediate use is unavailable, every continuation can agree.'),
('Two sign preparations','A contribution reaches X','Require one fixed word to return the direct result on both signs. The earlier witness cannot substitute for the present operands.'),
('Persistent refusals','Direct A-slot contact','Check every elementary write. Both original banks force a direct hit in this window. Only U forces W to remain untouched.'),
('Exact input theorem','All possible paths into W','Under this rule only W and hot residents missing every cold neighbor can ever feed W. Each such writer can already act on W directly.'),
('Physical occurrence','Additional operational premise','A profile comparison is an algebraic distinction. The original rules do not commission, authenticate or activate a physical link.')]):
    y=153+84*i;box(36,y,950,76,ice if i%2==0 else '#edf1f1',5)
    text(54,y+26,'0'+str(i+1),13,teal,'m');text(97,y+26,a,16,navy,'b');text(97,y+51,b,13,teal,'r')
    para(443,y+23,c,517,12.3,leading=16)
rule(36,573,950)
text(36,601,'Reading map',14,navy,'b')
para(36,624,'Origin 71–73 define the transfer and terminal gate. Origin 74–75 at d633ebf5 establish the four- and five-write bounds. Origin 76–77 give the reuse and refusal results. The accompanying archive contains the exact scripts, comparison matrices and proof logs. Display lengths and bridge heights are illustrative. No metric, scheduler or physical observation is assumed.',939,12.4,leading=17)
end();p.save()
doc=fitz.open(out);assert len(doc)==8
for pg in doc:
    assert 'ORIGIN' in pg.get_text()
    for q in pg.get_text('blocks'):
        assert q[0]>=0 and q[2]<1024 and q[1]>0 and q[3]<730
print('Eight illustrated plates, text bounds verified')
