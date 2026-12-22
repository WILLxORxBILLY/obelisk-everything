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
file='output/pdf/Obelisk-Interaction.pdf'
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
 mapref("pg"+str(n))
 if k:mapref(k)
 if title:C.addOutlineEntry(title,k,level=0,closed=False)
 rect(0,0,W,H,ink if dark else paper)
 if dark:return
 tx(M,29,'OBELISK',11,'Bold',sea);tx(W-M,29,name.upper(),10.2,'Bold',clay,'right',244)
 bar(M,43,L);bar(M,H-57,L)
 btn(M,H-48,73,36,'Home','home',2)
 if parent!='home':btn(M+80,H-48,124,36,tag,parent,0,12)
 if n>1:btn(256,H-48,54,36,'Next' if n<numbering.get('last',9999) else 'Index',('pg'+str(n+1)) if n<numbering.get('last',9999) else 'home',0,12)
 tx(W-M,H-25,str(n),13,'Bold',mut,'right')
def again():
 page(head,None,par,nav)
def para(t,size=15,color=ink,f='Body',lead=1.34,bold=False):
 t=html.escape(clean(t),quote=False)
 t=re.sub(r'\*\*(.*?)\*\*',r'<b>\1</b>',t)
 t=re.sub(r'`([^`]+)`',r'<b>\1</b>',t)
 t=re.sub(r'\*([^*\n]+)\*',r'\1',t)
 if not head.startswith("R "):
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
def fixed(x,y,w,t,size=14,colour=ink,cap=90):
 z=draw(para(t,size,colour),x,y,w)
 if z>cap:bad.append((n,'fixed',z,cap,t[:26]))
def rowbtn(y,items,active=-1,h=39):
 w=(L-5*(len(items)-1))/len(items)
 for j,(t,k) in enumerate(items):btn(M+j*(w+5),y,w,h,t,k,1 if active==j else 2,13)
def folio(key,section,name,source,*parts,links=()):
 entries.append((key,section,name,source,parts,links))
 global Y
 page(section,key,'reference' if section.startswith('R ') and key!='reference' else 'home','Reference',title=name)
 def makeparts(size):
  items=[]
  for a in (('head',name),)+parts:
   if type(a)==str:a=('txt',a)
   kind=a[0]
   if kind=='tab':
    items.append((kind,a[1:],(len(a)-1)*(size+12)+11))
   else:
    h=kind=='head';card=kind in ('law','warn');w=L-22 if card else L
    pr=para(a[1],size*1.72 if h else size,ink if kind!='warn' else '#823B20','Serif' if h else 'Body',1.12 if h else 1.29)
    items.append((kind,pr,pr.wrap(w,3000)[1]+(31 if card else 13)))
  return items
 Hmax=554 if links else 605
 size=16
 while True:
  items=makeparts(size)
  if Y+sum(i[2] for i in items)<=Hmax or size<=12:break
  size-=.25
 if size<14 or Y+sum(i[2] for i in items)>Hmax:print('fit',key,size,Y+sum(i[2] for i in items))
 for kind,z,h in items:
  if kind=='tab':
   for j,row in enumerate(z):
    cells=row.split('|');wi=L/len(cells)
    rect(M,Y,L,size+11,sea if not j else mint if j%2 else light,4)
    for i,v in enumerate(cells):tx(M+(i+.5)*wi,Y+size+3,v,min(14,size-1),'Bold' if i==0 or not j else 'Body',white if not j else ink,'center',wi-6)
    Y+=size+12
   Y+=11
  elif kind in ('law','warn'):
   rect(M,Y,L,h-12,mint if kind=='law' else warm,8);draw(z,M+11,Y+8,L-22);Y+=h
  else:draw(z,M,Y,L);Y+=h
 if Y>Hmax:bad.append(('height',key,Y))
 if links:rowbtn(556,links,h=40)
 tx(M,613,source,10.6,'Bold',mut,'left',L)
def law(s):return ('law',s)
def warn(s):return ('warn',s)
def tab(*t):return ('tab',)+t
