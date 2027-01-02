from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import Paragraph
import json,csv,re,html,sqlite3,math,os
from pathlib import Path
D=Path('../obl-final-20261220')
R=Path('../obl-reconciliation-20261220')
def load(n):return json.loads((D/(n+'.json')).read_text())
for name,fn in [('Body','Arial'),('Bold','Arial Bold'),('Serif','Georgia'),('Math','Arial Unicode')]:
 pdfmetrics.registerFont(TTFont(name,'/System/Library/Fonts/Supplemental/'+fn+'.ttf'))
pdfmetrics.registerFontFamily('Body',normal='Body',bold='Bold',italic='Body',boldItalic='Bold')
W,H=380,682
M=22;L=W-2*M
ink='#113739';sea='#075E55';mut='#415E5D';clay='#A84120';mint='#D9EEE3';paper='#FBFAF6';rule='#CFDDD6';light='#EEF3EF';white='#FFFFFF';lime='#B2F5C8';warm='#FBE6D7'
file='output/pdf/Obelisk-Four-Distinctions.pdf'
dest={};pageMeta=[];links=[];bad=[];mono=0
def col(x):return HexColor(x)
def rect(x,y,w,h,c=white,r=0):
 C.setFillColor(col(c));C.roundRect(x,H-y-h,w,h,r,fill=1,stroke=0)
def bar(x,y,w,c=rule):rect(x,y,w,.7,c)
def clean(t):
 t=str(t).replace('–','-').replace('—',' - ').replace('‑','-').replace('−','-')
 for a,b in {'ᵀ':'^T','ᵐ':'^m','ᵖ':'^p','ᶻ':'^z','ₐ':'_a','ₕ':'_h','ₖ':'_k','ˣ':'^x','ʳ':'^r','₊₁':'+1','↦':'→'}.items():t=t.replace(a,b)
 return t
def tx(x,y,t,size=14,f='Body',color=ink,align='left',maxw=None):
 t=clean(t)
 if maxw:
  size=min(size,maxw*size/max(.1,pdfmetrics.stringWidth(t,f,size)))
 w=pdfmetrics.stringWidth(t,f,size)
 if size<9.3 or x+(w if align=='left' else w/2 if align=='center' else 0)>W-5 or (align=='right' and x-w<5):bad.append((n,'width',size,t[:52]))
 if any(ord(i)not in pdfmetrics.getFont(f).face.charWidths for i in t):bad.append((n,'glyph',t[:62]))
 C.setFillColor(col(color));C.setFont(f,size)
 {'left':C.drawString,'center':C.drawCentredString,'right':C.drawRightString}[align](x,H-y,t)
def hit(k,x,y,w,h):
 links.append([n,k]);C.linkRect('',k,(x,H-y-h,x+w,H-y),relative=0,thickness=0)
def btn(x,y,w,h,t,k,style=0,size=13):
 bg,fg=[(light,sea),(sea,white),(mint,ink),(warm,clay),(lime,ink),(white,ink)][style]
 rect(x,y,w,h,bg,7);tx(x+w/2,y+h/2+size*.33,t,size,'Bold',fg,'center',w-10)
 if k:hit(k,x,y,w,h)
def mapref(k):
 dest[k]=n;C.bookmarkPage(k)
def page(name='',k=None,parent='home',tag='Index',dark=False,title=None):
 global n,Y,head,par,nav
 if n:C.showPage()
 n+=1;Y=63;head=name;par=parent;nav=tag
 pageMeta.append([n,k,name])
 if k:mapref(k)
 if title:C.addOutlineEntry(title,k,level=0,closed=False)
 rect(0,0,W,H,ink if dark else paper)
 if dark:return
 tx(M,29,'OBELISK',11,'Bold',sea);tx(W-M,29,name.upper(),10.2,'Bold',clay,'right',244)
 bar(M,43,L);bar(M,H-57,L)
 btn(M,H-48,73,36,'Home','home',2)
 if parent!='home':btn(M+80,H-48,124,36,tag,parent,0,12)
 tx(W-M,H-25,str(n),13,'Bold',mut,'right')
def again():
 page(head,None,par,nav)
def para(t,size=15,color=ink,f='Body',lead=1.34,bold=False):
 t=html.escape(clean(t),quote=False)
 t=re.sub(r'\*\*(.*?)\*\*',r'<b>\1</b>',t)
 t=re.sub(r'`([^`]+)`',r'<b>\1</b>',t)
 t=re.sub(r'\*([^*\n]+)\*',r'\1',t)
 if n<=dest.get("archive",1000000):
  t=re.sub(r'([TqQLv])_([a-zA-Z]|\([^()]*\))',r'\1<sub>\2</sub>',t)
  t=t.replace('~_k','~<sub>k</sub>').replace('~₂','~<sub>2</sub>').replace('~₁','~<sub>1</sub>')
  for orig,repl in [('2^(2^r)','2<super>2<super>r</super></super>'),('2^dim(L<sub>h</sub>)','2<super>dim(L<sub>h</sub>)</super>'),('2^(r-1)','2<super>r-1</super>'),('2^(r-2)','2<super>r-2</super>'),('(−1)^f','(−1)<super>f</super>')]:
   t=t.replace(orig,repl)
  t=re.sub(r'([2)])\^(16|[Ndyrf])',r'\1<super>\2</super>',t)
  t=t.replace('<sub>', '<sub rise="3" size="10.5">').replace('<super>', '<super rise="5" size="10.5">')
 t=t.replace('\n','<br/>')
 t=re.sub(r'([↔∅⊥∀∃⊢⊩⊂⊇⊗∨∩∪∏∑ΔΓδεθρσχ≤≥⇒⇔₃₄₅₆₇₉⁰⁵⁷⁸⁹→∧⊕⁴⁶⁻₀₁₂₈∂∈⊆≠∞√]+)',r'<font name="Math">\1</font>',t)
 return Paragraph(t,ParagraphStyle('base',fontName=f if not bold else 'Bold',fontSize=size,textColor=col(color),leading=size*lead,allowWidows=0,allowOrphans=0,splitLongWords=True,spaceAfter=0))
def draw(p,x,y,w):
 h=p.wrap(w,4000)[1]
 if y+h>H-57:bad.append((n,'overrun',y+h,str(p.text)[:40]))
 p.drawOn(C,x,H-y-h)
 return h
def text(t,size=15,color=ink,f='Body',gap=12,x=M,w=L,lead=1.34,avoid=0):
 global Y
 p=para(t,size,color,f,lead)
 while True:
  h=p.wrap(w,4000)[1]
  if Y+h+avoid<=H-68:
   Y+=draw(p,x,Y,w)+gap;break
  if h+avoid<238 or H-68-Y<3*size*lead or avoid:
   if Y==63:raise Exception(t)
   again();continue
  parts=p.split(w,H-68-Y)
  if len(parts)!=2:again();continue
  draw(parts[0],x,Y,w);again();p=parts[1]
def title(t,size=29):
 text(t,size,ink,'Serif',14,lead=1.12,avoid=55)
def sub(t):text(t,19,sea,'Bold',8,lead=1.17,avoid=56)
def normal(t):
 t=re.sub(r'\[([^\]]+)\]\((?:<[^>]*>|[^)]*)\)',r'\1',t)
 t=re.sub(r'^\s*#{1,6}\s*','',t.strip())
 return t.replace('`','').replace('**','').strip().strip('|').replace(' | ',' · ').strip()
def card(tag,t,size=14.5,flavor=0):
 global Y
 p=para(t,size);q=para(tag,14.7,clay if flavor else sea,'Bold',1.19)
 h=q.wrap(L-24,2000)[1];z=p.wrap(L-24,3000)[1];total=h+z+29
 if total>540:sub(tag);text(t,size);return
 if Y+total>H-67:again()
 rect(M,Y,L,total,[light,warm][flavor],9)
 draw(q,M+12,Y+10,L-24);draw(p,M+12,Y+h+16,L-24)
 Y+=total+10
def go(t,k):
 global Y
 if Y+41>H-65:again()
 btn(M,Y,L,40,t,k,1);Y+=51
def tocrow(i,k,t,y,code=None,h=42):
 rect(M,y,L,h,light if i%2==0 else white,7)
 tx(M+11,y+h/2+4,code or f'{i+1:02}',11.3,'Bold',clay)
 tx(M+46,y+h/2+5,t,14.7,'Bold',ink,'left',237)
 tx(W-M-12,y+h/2+4,str(numbering.get(k,'')),12,'Bold',sea,'right')
 hit(k,M,y,L,h)
def oldhome():
 page('','archive',dark=True,title='Research and experiments')
 tx(M,34,'OBELISK     /     .OBL',12,'Bold',lime)
 tx(W-M,34,'PRIVATE EDITION',10.5,'Bold',white,'right')
 tx(M,90,'Research &',40,'Serif',white);tx(M,134,'experiments',40,'Serif',white)
 tx(M,170,'20 December 2026     /     Phone edition',13,'Body',lime)
 for i,(label,k) in enumerate([('Read the blueprint','contents'),('Try the four experiments','labs'),('Review the six decisions','dec'),('Explore the dependency graph','graph'),('Browse 99 historical claims','hist'),('Check the evidence','evidence'),('Find a study or proof','library')]):
  y=206+55*i;rect(M,y,L,46,lime if i==0 else '#204A4A',8)
  tx(M+14,y+29,label,16,'Bold',ink if i==0 else white)
  tx(W-M-15,y+28,str(numbering.get(k,'')),13,'Bold',ink if i==0 else lime,'right');hit(k,M,y,L,46)
 btn(M,602,L,49,'Return to foundations','home',2,15)

 page('Blueprint','contents','archive','Research',title='The written blueprint')
 title('The blueprint')
 for j,t in enumerate(['The central decision','First principles','A1  /  Interaction','A2  /  Autonomous selection','The locality theorem','The price of disclosure','Memory and continuation','Language and runtime','A permanent research graph','Geometry and quantum tests','What to adopt']):
  tocrow(j,'s'+str(j+1),t,114+j*45,h=41)
def report(path,root):
 global Y
 lines=(D/path).read_text().splitlines();i=0;section=0;table=0
 while i<len(lines):
  s=lines[i].strip();i+=1
  if not s or s.startswith('# ') or s.startswith('**Consolidated') or s.startswith('[Interactive report') or s.startswith('[Main argument]') or s.startswith('[Report]'):continue
  if s.startswith('## '):
   section+=1
   name=re.sub(r'^## (?:\d+ +)?','',s)
   k=root+str(section)
   main=(root=='s')
   nm='Blueprint    /    '+f'{section:02}' if main else ('Decisions' if root=='d' else 'Evidence')
   parid='contents' if main else ('dec' if root=='d' else 'evidence')
   page(nm,k,parid,'Chapters' if main else 'Section index',title=(str(section)+'. ' if main else '')+name)
   title(name)
  elif s.startswith('### '):sub(normal(s))
  elif s.startswith('|'):
   keys=[normal(x)for x in s.split('|')[1:-1]];i+=1;table+=1;j=0
   while i<len(lines) and lines[i].startswith('|'):
    vals=[normal(x)for x in lines[i].strip().strip('|').split('|')];i+=1;j+=1
    if keys[0]=='#':tag=vals[0]+'   /   '+vals[1];body=vals[2]
    elif keys[0]=='ID':tag='Decision '+vals[0];body=vals[1]+'\n'+vals[2]
    elif keys[0]=='Area':tag=vals[0];body='**Recommendation**  '+vals[1]+'\n**Authority**  '+vals[2]+'\n**Evidence needed**  '+vals[3]
    elif keys[0]=='Distance along the unique path':tag='Distance   /   '+vals[0];body=vals[1]+'\n**Requests**  '+vals[2]
    elif keys[0].startswith('Minimum distinct'):tag=vals[0]+'   /   '+vals[1]+' tasks';body=vals[2]
    elif keys[0]=='Task':tag='Task '+vals[0];body='With 1, 2, 3 or 4 private labels, the public trace counts are '+', '.join(vals[1:])+'.'
    elif keys[0].startswith('Receiver guarantee'):tag=vals[0];body=f'{vals[1]} private bits, {vals[2]} groups and {vals[3]} of 175 old releases still valid.'
    elif keys[0]=='Interface':tag=vals[0];body=vals[1]+'\n**Failure**  '+vals[2]
    else:tag=vals[0];body='\n'.join(vals[1:])
    card(tag,body,14.5)
  elif s.startswith('~~~'):
   a=[]
   while not lines[i].startswith('~~~'):a.append(lines[i]);i+=1
   i+=1
   if root=='e':
    if s=='~~~sh':card('Validation','The edition was checked against its file manifest. Lean checked the formal statements with warnings treated as errors.')
    else:card('Following a claim','Follow the input links to see what a claim uses. Trace in the opposite direction to find conclusions that need review when an input changes.')
   elif len(a)==4 and 'model port' in a[0]:go('Open the 32-word dictionary','d4')
   else:card('Rule','\n'.join(a))
  elif root=='s' and s.startswith('**First use.**'):text(normal(s))
  else:
   z=normal(s)
   if not z or (s.startswith('[')and ' · 'in s and len(z)<108):continue
   if z.startswith('* '):z='•  '+z[2:]
   if s.startswith('**') and '**' in s[2:]:
    a=normal(s.split('**')[1])
    if z.startswith(a):z='**'+a+'**'+z[len(a):]
   text(z)
def secondary():
 for k,nm,rows in [('dec','Decision register',[('Six areas to settle','d1'),('Twenty design decisions','d2'),('All 33 numbered questions','d3'),('The 32-word dictionary','d4')]),('evidence','Evidence & verification',[('Search coverage and gaps','e1'),('Proofs and finite checks','e2'),('Verification methods','e3')])]:
  page(nm,k,title=nm);title(nm)
  text('Separate the author’s decisions from the mathematical consequences and the evidence still needed.' if k=='dec' else 'These pages distinguish original records, new calculations, formal proofs and remaining coverage limits.')
  for j,(a,b)in enumerate(rows):tocrow(j,b,a,248+55*j,h=49)
  if k=='dec':btn(M,510,L,44,'See how a future duty changes a decision','future0',1)
  else:btn(M,475,L,44,'Open the proof guide','library',1)
  report('Decisions.md'if k=='dec'else 'Evidence.md','d'if k=='dec'else 'e')


P=load('public');EX=load('exposure');S=load('selection');PATH=load('paths');F=load('frontier');LOSS=load('loss');AUX=load('custody');RR=load('radius')
HP=load('handoff85');dec=load('Handoff')[1]['claims'][-1]['witness']['decoder']
reviews=list(csv.DictReader((R/'Residuals.tsv').open(),delimiter='\t'))
def fixed(x,y,w,t,size=14,colour=ink,cap=90):
 z=draw(para(t,size,colour),x,y,w)
 if z>cap:bad.append((n,'fixed',z,cap,t[:26]))
def rowbtn(y,items,active=-1,h=39):
 w=(L-5*(len(items)-1))/len(items)
 for j,(t,k) in enumerate(items):btn(M+j*(w+5),y,w,h,t,k,1 if active==j else 2,13)
def indexGrid(heading,k,items,chunk=48,cols=6,parent='labs',note='Select a number to open the corresponding record.'):
 for i in range(0,len(items),chunk):
  g=i//chunk
  page('Index    /    '+str(g+1),k+str(g),parent,'Experiments' if parent=='labs'else 'Register',title=heading if i==0 else None)
  title(heading,27)
  fixed(M,106,L,note,14,mut,58)
  w=(L-5*(cols-1))/cols
  for l,(a,b) in enumerate(items[i:i+chunk]):btn(M+(l%cols)*(w+5),172+48*(l//cols),w,42,str(a),b,2 if l//cols%2==0 else 0,14)
  pages=math.ceil(len(items)/chunk)
  if pages>1:rowbtn(567,[(str(items[j][0])+' - '+str(items[min(j+chunk,len(items))-1][0]),k+str(j//chunk))for j in range(0,len(items),chunk)],g)
def labs():
 page('Experiments','labs',title='Four experiments')
 title('Try the experiments')
 fixed(M,118,L,'Tap a choice to open its calculated result. Each page includes a way back. The outcomes come from the checked research tables.',14.5,mut,88)
 for j,(label,detail,k)in enumerate([
 ('Choose a future duty','Test which order leaves the next contact available.','future0'),
 ('Explore 96 inquiries','Compare the public transcript with the private memory needed to continue.','tasks0'),
 ('Lose the original readings','See how lost information changes the handoff in 62 studies.','banks0'),
 ('Restore the device','Supply an answer and an optional label. Choose a new contact.','resume10')]):
  y=208+j*101;rect(M,y,L,92,light,10);tx(M+13,y+25,label,17,'Bold',sea)
  fixed(M+13,y+35,L-54,detail,13.6,mut,53);tx(W-M-12,y+25,str(numbering.get(k,'')),12,'Bold',sea,'right');hit(k,M,y,L,92)
 for choice in range(4):
  page('01    /    Task 85','future'+str(choice),'labs','Experiments',title='Which contact must stay ready?'if not choice else None)
  title('Which future matters?',26)
  fixed(M,106,L,'Both orders answer the same question in two requests. Select what must stay available afterward.',14,mut,68)
  rowbtn(175,[(s,'future'+str(j))for j,s in enumerate(['Answer only','Left','Right','Both'])],choice)
  for b in [0,1]:
   y=234+108*b
   z=P[85]['target'];left=z if b else [1]*8;right=[1]*8 if b else [1-v for v in z]
   ok=(not(choice&1) or min(left)) and (not(choice&2) or min(right))
   rect(M,y,L,98,mint if ok else light,10);tx(M+13,y+26,'2 then 1'if b else '1 then 2',17,'Bold')
   tx(W-M-12,y+25,'ELIGIBLE'if ok else 'FALLS SHORT',11,'Bold',sea if ok else clay,'right')
   for j,(label,v) in enumerate([('Left',left),('Right',right)]):
    tx(M+13,y+54+24*j,label,14);tx(W-M-14,y+54+24*j,f'{sum(v)}/8',14,'Bold',sea,'right')
    for u,value in enumerate(v):
     C.setStrokeColor(col(sea));C.setFillColor(col(sea if value else white));C.circle(M+86+u*22,H-y-49-j*24,5.5,stroke=1,fill=1)
  fixed(M,456,L,'Filled dots mark worlds where the contact remains available.',12,mut,38)
  fixed(M,498,L,['Both orders work. The answer alone leaves a choice.','Only 1 then 2 keeps the left contact ready in all eight worlds.','Only 2 then 1 keeps the right contact ready in all eight worlds.','Two steps cannot guarantee both. Try 1 then 2. If reply 2 is zero, request 1 once more. Three steps suffice.'][choice],14,ink,80)
  btn(M,575,L,37,'Inspect inquiry 85','t85',1)
 indexGrid('Inquiry index','tasks',[(i,'t'+str(i))for i in range(96)],note='Try 30 for preparation, 63 for excess disclosure, 85 for a tie or 0 for an impossible inquiry.')
 for i,m in enumerate(P):
  page('02    /    Inquiry','t'+str(i),'tasks'+str(i//48),'All inquiries')
  target=m['target'];d=EX[i];w=PATH[i]['paths'];f=F[i]['minimum'];q=AUX[i]
  tx(M,87,'Inquiry '+str(i),28,'Serif')
  tx(W-M,86,'STRICT' if d['minimum']==2 else ('EXCESS' if w else 'IMPOSSIBLE'),11.5,'Bold',sea if d['minimum']==2 else clay,'right')
  for j,(u,v) in enumerate([('Public traces',d['minimum']),('Private depth',m['private']),('Strict depth',len(m['best']or []))]):
   x=M+j*114;rect(x,105,108,67,light,6);tx(x+11,134,v or 'None',19,'Bold');tx(x+11,157,u,12,'Body',mut)
  words=S[i]['words'];z='   /   '.join(''.join(map(str,a))for a in words)
  fixed(M,185,L,('Shortest strict orders   **'+z+'**. Each digit names a contact.')if words else (f'No strict plan. Worlds {q["collision"][0]} and {q["collision"][1]} behave identically but need opposite answers.' if not w else 'A correct inquiry reveals additional distinctions. Equal answers can have different visible traces.'),13.7,ink,63)
  for a,x in zip(['World','Answer','Split replies','Same trace'],[0,78,152,248]):tx(M+x,260,a,11.4,'Bold',sea)
  for a,o in enumerate(m['menu']):
   y=268+23*a;rect(M-3,y,L+6,23,light if a%2==0 else paper)
   tx(M,y+16,o,13.4,'Bold');tx(M+96,y+16,target[a],13.4);tx(M+153,y+16,''.join(map(str,w[a]['split'])) if w else '-',13.4)
   tx(M+254,y+16,('Group '+str(1+q['trace'][a])) if w else '-',12.2,'Body',mut)
  tx(M,477,'Minimum traces by private capacity',15,'Bold')
  for j,x in enumerate(f):
   a=M+j*85;rect(a,490,80,51,mint,6);tx(a+40,510,f'{j+1} label'+('s'if j else ''),12,'Body',sea,'center');tx(a+40,532,x or '-',15,'Bold',ink,'center')
  if w:btn(M,562,L,43,'View all eight request sequences','a'+str(i),1)
  else:fixed(M,552,L,'No permitted inquiry works, even in private. More storage cannot replace missing observations.',13.4,mut,60)
 indexGrid('Handoff index','banks',[(j,'b'+str(j))for j in range(1,63)],chunk=36,parent='labs',note='Choose a study. Study 7 separates one loss from two. Study 40 shows excess disclosure.')
 for j,d in enumerate(LOSS):
  i=d['i'];page('03    /    Handoff','b'+str(i),'banks'+str(j//36),'All studies')
  title('Study '+str(i),27)
  fixed(M,108,L,'Compare what must be stored when a reader loses part or all of the original evidence.',14,mut,60)
  for x,t in [(0,'Loss'),(115,'States'),(189,'Groups'),(261,'Joint bits')]:tx(M+x,188,t,12,'Bold',sea)
  for r,(label,k,bits)in enumerate([('None',0,87),('One column',1,100),('Two columns',2,102),('Complete',2,102)]):
   y=202+34*r;rect(M-3,y,L+6,32,mint if r==1 else light,4)
   for x,u in zip([0,126,200,277],[label,d[['old','one','lost'][k]],d['g'+str(k)],bits]):tx(M+x,y+21,u,13.5)
  fixed(M,350,L,'States and groups belong to this study. Joint bits cover all 62 independent banks.',13,mut,45)
  tx(M,412,'Existing releases after loss',16,'Bold')
  for x,t in [(0,'Demand'),(80,'One'),(165,'Two'),(247,'Complete')]:tx(M+x,441,t,12,'Bold',sea)
  for l,e in enumerate([x for x in RR if x['i']==i]):
   y=464+l*22;tx(M,y,e['demand'],13,'Bold')
   for x,k in zip([80,165,247],[1,2,20]):
    a,b=[v is None or v>k for v in e['firstLoss']];msg={ (1,1):'Works',(0,1):'Lost',(1,0):'Excess',(0,0):'Both'}[a,b]
    tx(M+x,y,msg,13,'Body',sea if a and b else clay)
  fixed(M,569,L,'Lost means the answer cannot be recovered. Excess means more was revealed than allowed.',12.8,mut,46)
 for z in (1,0):
  for j in range(4):
   page('04    /    Continuation',f'resume{z}{j}','labs','Experiments',title='Resume the device'if(z,j)==(1,0)else None)
   title('A fresh request',27)
   tx(M,120,'1   Choose the public answer',14,'Bold')
   rowbtn(134,[(str(u),f'resume{u}{j}') for u in (0,1)],z)
   tx(M,203,'2   Choose the next contact',14,'Bold')
   rowbtn(217,[(f'{u} - {u+1}',f'resume{z}{u}')for u in range(4)],j)
   tx(M,286,'3   Find your private label',14,'Bold')
   fixed(M,298,L,'With no label, all four rows remain possible. With a label, use its row to continue.',13.5,mut,59)
   for x,t in [(0,'Label'),(79,'Restored'),(184,'Reply'),(260,'Next state')]:tx(M+x,371,t,12,'Bold',sea)
   answers=[]
   for k in range(4):
    code=[z,k&1,k>>1];u=HP['records'].index(code);r=HP['table'][u]
    v=next(b for a,b in dec if a==code+[int(j==l)for l in range(4)])
    ans=v[0];answers.append(ans);nxt=sum(val<<l for l,val in enumerate(v[1:]));y=381+36*k
    rect(M-4,y,L+8,33,light if k%2 else mint,4)
    for x,t in zip([0,85,194,270],[f'{k:02b}',r,ans,nxt]):tx(M+x,y+22,t,15,'Bold'if not x else 'Body')
   fixed(M,540,L,'The reply is already fixed. Keeping the label still matters for the next state.' if len(set(answers))==1 else 'The answer alone cannot determine the new reply. Two private bits select the right state.',14,ink,70)


db=sqlite3.connect('file:../obl-final-20261220/ledger.sqlite?mode=ro&immutable=1',uri=True)
def history():
 page('Historical reviews','hist',title='99 historical interpretations')
 title('99 historical reviews')
 text('A registry number identifies a historical claim. The inquiry and handoff experiments use separate numbering systems.')
 text('Select a topic or look up the original registry number. Each entry gives the captured claim, current evidence and remaining work.')
 go('Browse by topic','topics')
 go('Look up a registry number','ids0')
 card('Eight entries advanced','63, 69, 70, 72, 117 and 151-153 gained new evidence. The remaining 91 still require individual review.')
 indexGrid('Registry numbers','ids',[(x['registry_id'],'r'+x['registry_id'])for x in reviews],parent='hist',note='Use the original registry number. Gaps are intentional. This list contains the 99 incomplete translations.')
 lanes=list(dict.fromkeys(x['lane']for x in reviews))
 page('Historical reviews','topics','hist','Register')
 title('Topics')
 for j,l in enumerate(lanes):
  group=[x for x in reviews if x['lane']==l]
  btn(M+170*(j%2),125+55*(j//2),165,46,l.capitalize()+'  /  '+str(len(group)),'lane'+l,2,14)
 for l in lanes:
  group=[x for x in reviews if x['lane']==l]
  page('Historical reviews','lane'+l,'topics','All topics')
  title(l.capitalize())
  fixed(M,116,L,'Tap an entry number to read the claim and its remaining obligation.',14,mut,64)
  for j,x in enumerate(group):btn(M+57*(j%6),185+56*(j//6),51,47,x['registry_id'],'r'+x['registry_id'],2,15)
 for j,x in enumerate(reviews):
  rid=x['registry_id'];lane=x['lane']
  page('Review   /   '+lane,'r'+rid,'lane'+lane,'More in topic')
  tx(M,87,'Entry '+rid,27,'Serif')
  tx(W-M,86,f'{j+1} of 99',12,'Bold',sea,'right')
  global Y
  Y=106
  text(normal(x['new_scope']),14,clay,'Bold',8)
  text('Recorded speaker   /   '+x['original_role']+'     •     '+x['occurrence_ref'],12,mut)
  text('Original claim',14,sea,'Bold',5,avoid=45)
  text(typeset(x['original_claim']),14.5)
  card('Current evidence',normal(x['current_evidence']),14.2)
  card('Remaining work',normal(x['remaining']),14.2,1)
def graph():
 global Y
 page('Research map','graph',title='Research dependency graph')
 title('Follow the evidence')
 nodes,slots=[db.execute('select count(*) from '+a).fetchone()[0]for a in ['object','operand']]
 text(f'The graph contains **{nodes:,} objects** and **{slots:,} ordered links**. Each link has a role. Follow a result down to its inputs, or start with a changed input to find what needs review.')
 text('These three routes follow actual dependency records in the database. Use the full inventory to see how many records of each kind it holds.')
 for j,(k,l)in enumerate([('route0','How a device resumes'),('route1','When the reader loses evidence'),('route2','What changes after a correction'),('kinds','Complete inventory by record type')]):go(l,k)
 go('Browse the grounds for all 20 decisions','roots')
 for j,(t,items,desc,ref,label)in enumerate([
 ('Resuming task 85',[('gate.2','Disclosure and continuity decision'),('Handoff.Resume85.review','Review of the successor'),('Handoff.Resume85#0.lean','Checked declaration'),('Handoff.Resume85#0','First projected claim'),('Handoff.Resume85','Successor computation'),('Handoff.Acquire85.review','Evidence for the private label')],'The successor depends on an earlier acquisition. The public answer alone cannot restore the state.','resume10','Try the successor'),
 ('Loss of prior readings',[('gate.2','Disclosure and continuity decision'),('continuity.7','Study 7 handoff review'),('erasure.7','Effect of losing a prior column'),('bank7.contract','Original reader obligations')],'Two private states suffice after a single lost reading. A second possible loss raises the minimum to five.','b7','Inspect study 7'),
 ('A correction travels',[('gate.1','Interaction and choice decision'),('FuturesCheck.Futures.review','Review of two possible orders'),('FuturesCheck.Futures#0.lean','Formal declaration'),('FuturesCheck.Futures#0','Projected judgment'),('FuturesCheck.Futures','Program comparing the futures'),('orders.85','Permitted shortest orders'),('trial.85','The original eight cases')],'Changing the cases reopens the work above them. That is a request for review. It does not automatically refute the claims.','future0','Test the order of contacts')]):
  page('Graph path    /    '+str(j+1),'route'+str(j),'graph','Graph')
  title(t,25)
  for a,b in zip(items,items[1:]):assert db.execute('select 1 from operand where application=? and target=?',(a[0],b[0])).fetchone(),(a,b)
  for u,(oid,h)in enumerate(items):
   y=115+49*u;rect(M+7,y+11,2,50 if u<len(items)-1 else 1,sea)
   C.setFillColor(col(sea));C.circle(M+8,H-y-11,5,stroke=0,fill=1)
   tx(M+24,y+15,h,14,'Bold',ink,maxw=L-26);tx(M+24,y+32,oid,12,'Body',mut)
  fixed(M,470,L,desc,14,ink,95);btn(M,569,L,40,label,ref,1)
 page('Research map','kinds','graph','Graph')
 title('Objects by type')
 for typ,count in db.execute('select kind,count(*) as c from object group by kind order by c desc,kind'):
  if Y>590:again()
  tx(M,Y+17,typ,14);tx(W-M,Y+17,f'{count:,}',14,'Bold',sea,'right');bar(M,Y+24,L);Y+=29
def library():
 global Y
 page('Study guide','library',title='Study and proof guide')
 title('Study and proof guide')
 text('The original study folder mixes programs, calculations and proofs. These links open the corresponding explanations in this book.')
 for j,(l,k)in enumerate([('Why the turn is special','s3'),('When a public answer is possible','s4'),('What survives an inquiry','s7'),('Which choices preserve both contacts','future3'),('How the successor uses two bits','resume10'),('How formal claims were checked','e2'),('Index of the 209 study files','inventory')]):tocrow(j,k,l,232+52*j,h=46)
 page('Study guide','inventory','library','Proof guide')
 title('File index')
 text('Use Find in your PDF reader to look up any file. This catalog identifies its role. The underlying files remain in the original private study folder.',14)
 types={'.lean':'Formal statement or proof','.obl':'Language program','.json':'Data and checks','.log':'Verification record','.md':'Research text','.sqlite':'Graph database','.py':'Study procedure','.html':'Reader page','.mjs':'Reader tools','.js':'Reader logic','.css':'Layout','.tsv':'Evidence table','.olean':'Compiled rules','.png':'Layout example','.txt':'Projection'}
 fs=[t.split(maxsplit=1)[1] for t in (D/'SHA256SUMS').read_text().splitlines()]
 assert len(fs)==209
 for fn in fs:
  if Y>583:again()
  tx(M,Y+15,fn,13,'Body',ink,maxw=172)
  tx(W-M,Y+15,types.get(Path(fn).suffix,'Study record'),11.5,'Bold',sea,'right',153);bar(M,Y+23,L);Y+=27
def typeset(t):
 t=t.replace(r'\frac{A_{x,y}}{A_0}', 'A_(x,y) / A_0').replace(r'\frac{G(x)-G(y)}6','(G(x)-G(y)) / 6')
 t=re.sub(r'\\frac\{([^{}]*)\}\{([^{}]*)\}',r'(\1) / (\2)',t)
 t=re.sub(r'\\binom\{([^{}]*)\}\{([^{}]*)\}',r'C(\1, \2)',t)
 t=t.replace(r'\begin{pmatrix}','[[').replace(r'\end{pmatrix}',']]').replace(r'\begin{cases}','[').replace(r'\end{cases}',']').replace(r'flat},\\','flat}, ').replace('\\\\','], [').replace('&=', '=').replace('&',', ')
 t=t.replace(r'\{','〈').replace(r'\}','〉')
 for u in [r'\(',r'\)',r'\[',r'\]']:t=t.replace(u,' ')
 t=t.replace(r'\,',' ').replace(r'\!','').replace(r'\ ',' ')
 names={'oplus':' XOR ','Delta':'Δ','eta':'η','iff':' iff ','forall':'for every ','ne':' ≠ ','in':' ∈ ','perp':' perpendicular ','land':' AND ','rightarrow':' → ','vdash':' determines ','deg':'degree','partial':'∂','prod':'product ','psi':'ψ','Rightarrow':' implies ','subseteq':' ⊆ ','Vdash':' forces ','varnothing':'empty set','neg':' NOT ','vee':' OR ','neq':' ≠ ','exists':'there exists ','kappa':'κ','bmod':' mod ','circ':' composed with ','to':' → ','sim':' ~ ','ldots':'...','cdot':' · ','dagger':'†','sum':'sum ','infty':'∞','min':'min','delta':'δ','overline':'mean ','sqrt':'√','quad':' ','qquad':' '}
 t=re.sub(r'\\([a-zA-Z]+)',lambda m:names.get(m[1],''),t)
 t=re.sub(r'(?<![_^])\{([^{}]*)\}',r'\1',t)
 t=t.replace(chr(92)+';',' ')
 t=re.sub(r'\|(?: *:?-{3,}:? *\|)+',' ',t)
 t=t.replace('〈','{').replace('〉','}').replace('| |','\n')
 t=re.sub(r'\|[-:| ]{4,}\|',' ',t)
 t=re.sub(' +',' ',t)
 return normal(t).replace(' | ', ' · ')
def pathways():
 global Y
 page('Decision evidence','roots','graph','Graph')
 title('Decision evidence')
 regs=list(csv.DictReader((R/'grounds.tsv').open(),delimiter='\t'))
 for i,d in enumerate(regs):
  x=i%2;y=i//2
  btn(M+x*171,113+y*49,165,44,d['decision']+'   '+d['topic'],'g'+str(i+1),2,13)
 ds=[s.strip().strip('|').split('|')for s in (D/'Decisions.md').read_text().splitlines()if re.match(r'^\| [0-9]{2} \|',s)]
 ds=ds[:20];assert len(ds)==len(regs)==20
 notes={'reading.agent':'Private expression identity','reading.pair':'Two-party interaction','reading.plan':'Computation inside the expression','reading.withdrawal':'Withdrawal of later proposals','episode':'Recorded occurrence','pair-test':'Choice under a changing menu','decision-test':'Finite choice tests','basis.Gemini':'Gemini identity record','withdrawn':'F23 and F24 withdrawn','restore':'Restoration after interruptions','right6':'Authorized transfer','basis.Guard':'Guarded crossing theorem','basis.SourceAudit':'Compiler source audit','basis.Swift':'Frozen Swift reference','basis.Uniform':'Growing memory simulation','basis.Phase':'Coherent reference calculation','basis.Inquiry':'Inquiry experiment','continue':'Continuing a session','registry':'Historical interpretation registry','edition.engine':'Rust evaluator','edition.reader':'Independent finite translation','edition.release':'Audience and release rule','t63P':'Task 63 policy','t63K':'Task 63 check','fix69':'Controlled product proof','fix70':'NAND calculation'}
 for i,(d,row)in enumerate(zip(regs,ds)):
  links1=list(db.execute('select target,kind from operand join object on target=id where application=? order by pos',('decision'+d['decision'],)))
  assert set(x for x,k in links1)==set(d['dependency_ids'].split())
  page('Decision '+d['decision'],'g'+str(i+1),'roots','20 decisions')
  title(d['topic'],25);text(normal(row[1]),14.5);text(normal(row[2]),13.8,mut)
  sub('Recorded grounds')
  for label,kind in links1:
   if re.fullmatch(r'[DF]\d+',label):desc=(Path('/Users/will/ArkenOS/qntm-oblsk/obelisk/spec')/label/'text.md').read_text().splitlines()[0].split('.',1)[-1].strip()
   else:desc=notes.get(label,kind.capitalize())
   desc=desc.split(' (author')[0].replace('One additional operation for nonlinear computation','The nonlinear operation')
   if Y>578:again()
   tx(M,Y+15,label,11.3,'Bold',sea,maxw=105);tx(M+113,Y+15,desc,12.7,'Body',ink,maxw=L-113);bar(M,Y+23,L);Y+=28
def details():
 for i in range(96):
  paths=PATH[i]['paths']
  if not paths:continue
  page('Inquiry '+str(i)+'    /    Trace','a'+str(i),'t'+str(i),'Inquiry '+str(i))
  title('Follow the requests',25)
  fixed(M,103,L,'Each pair of rows lists the requested contacts and the replies in order. A dot separates stages. After each stage, undo successful contacts in reverse order by repeating each twice.',13.3,mut,100)
  for j,r in enumerate(paths):
   y=192+51*j
   rect(M,y,L,47,light if j%2==0 else mint,5)
   tx(M+9,y+20,r['world'],14,'Bold');tx(M+9,y+36,'bit '+str(r['answer']),11.5,'Body',sea)
   for l,name in enumerate(['Ask','Reply']):
    tx(M+68,y+18+l*19,name,12,'Bold',mut)
    code='  ·  '.join(' '.join(str(a[l])for a in z['forward'])for z in r['path'])
    tx(M+115,y+18+l*19,code,13.5,'Body',ink,maxw=L-123)


exec(Path('foundation.py').read_text())
def make():
 global C,n,dest,links,bad,pageMeta
 n=0;dest={};links=[];bad=[];pageMeta=[]
 C=Canvas(file,pagesize=(W,H),pageCompression=1,invariant=1)
 C.setTitle('Obelisk | Foundations and language blueprint | Phone edition')
 C.setAuthor('Obelisk research')
 foundations();oldhome();report('Report.md','s');secondary();labs();graph();pathways();history();library();details()
 missing=set(x[1]for x in links)-set(dest)
 assert not missing,missing
 C.save()
 print('pages',n,'links',len(links),'flags',len(bad),bad[:14])
 return dest.copy()
numbering={}
numbering=make()
assert numbering==make()
Path('tmp/pdfs/plan.json').write_text(json.dumps(dict(pages=pageMeta,dest=dest,links=links,flags=bad)))

