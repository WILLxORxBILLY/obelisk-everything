from common import *
from reportlab.pdfgen import canvas
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
from functools import lru_cache
from itertools import groupby
import unicodedata,math
tt=Path.home()/'.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/fonts'
for key,name in [('Body',tt/'DejaVuSans.ttf'),('Bold',tt/'Ubuntu-B.ttf'),('Serif','/System/Library/Fonts/Supplemental/Georgia.ttf')]:fm.registerFont(TTFont(key,str(name)))
INK='#132B38';TEAL='#006960';MUTE='#455C69';CLAY='#A64027';PAPER='#FFFCF5'
paragraphs=[sec.splitlines()for sec in Path('essay.txt').read_text().strip().split('\n') if False]
essay=[]
for s in Path('essay.txt').read_text().splitlines():
 if '|' in s:idx,name,lead=s.split('|');essay.append((name,[lead]))
 else:essay[-1][1].append(s)
assert len(essay)==10
def tidy(s):
 s=''.join((unicodedata.normalize('NFKC',c) if ord(c)>65535 else c) for c in s)
 s=s.translate(str.maketrans({'🟢':'[green]','🔴':'[red]','🟠':'[orange]','🔵':'[blue]','🟣':'[purple]','⌣':'smile','⨅':'inf','⸝':',','⟂':'⊥'}))
 s=re.sub(r'\[([^\]]*)\]\([^)]*\)',r'\1',str(s))
 s=s.replace('**','').replace('`','').replace('𝓛','L').replace('〈','⟨').replace('〉','⟩')
 return ' '.join(s.split())
@lru_cache(maxsize=None)
def width(t,f):return fm.stringWidth(t,f,1)
def wrap(t,f,z,w):
 t=tidy(t)
 if any(ord(c) not in fm.getFont(f).face.charWidths for c in t):f='Body'
 lines=[];s='';n=0;maxw=w/z;sp=width(' ',f)
 for a in t.split():
  l=width(a,f)
  if s and n+sp+l>maxw:lines.append(s);s='';n=0
  if s:s+=' ';n+=sp
  while l>maxw:
   j=1
   while j<len(a) and width(a[:j+1],f)<maxw:j+=1
   lines.append(a[:j]);a=a[j:];l=width(a,f)
  s+=a;n+=l
 if s:lines.append(s)
 return f,lines
def blocks(items,w):
 res=[]
 for s,f,z,col,step,after in items:
  f,lines=wrap(s,f,z,w)
  if lines:
   for l in lines:res.append((l,f,z,col,step,0))
   res[-1]=(*res[-1][:-1],after)
 return res
def block(t,f='Body',z=13,c=INK,p=8,sp=1.36):return (t,f,z,c,z*sp,p)
def label(t):return block(t,'Bold',11,TEAL,5,1.16)
def title(t):return block(t,'Serif',18,INK,9,1.16)
def note(t):return block(t,'Body',11.9,MUTE,7,1.29)
def height(b):return sum(x[4]+x[5]for x in b)
W0,H0=420,704;pad=24;cw=W0-2*pad
folder=Path('pdf');folder.mkdir(exist_ok=True)
def book(name,subtitle,chapters,desc,compact=False):
 f=folder/(name+'.pdf');c=canvas.Canvas(str(f),pagesize=(W0,H0),pageCompression=1);c.setTitle('Obelisk  /  '+subtitle);c.setAuthor('Obelisk research register')
 def draw(x,y,s,font,z,color):
  c.setFillColor(HexColor(color));c.setFont(font,z);c.drawString(x,y,s)
 def rule(y,col='#CDD9D5'):
  c.setStrokeColor(HexColor(col));c.setLineWidth(.6);c.line(pad,y,W0-pad,y)
 def link(dest,rect):c.linkRect('',dest,rect,relative=0,thickness=0)
 def page(tag=''):
  nonlocal y
  if y:c.showPage()
  c.setFillColor(HexColor(PAPER));c.rect(0,0,W0,H0,stroke=0,fill=1)
  draw(pad,H0-27,'OBELISK    /    '+subtitle.upper(),'Bold',10,TEAL)
  draw(W0-83,H0-27,'Contents','Bold',11,CLAY);link('start',(W0-94,H0-39,W0-16,H0-9));rule(H0-39)
  rule(35);draw(pad,17,'20 DEC 2026     /     PRIVATE EDITION','Bold',9,MUTE)
  draw(W0-68,17,str(c.getPageNumber()),'Bold',10,TEAL);y=H0-53
 def render(b):
  nonlocal y
  for t,fo,z,col,step,p in b:
   if y-step<38:page()
   draw(pad,y-z,t,fo,z,col);y-=step+p
 y=0;page();c.bookmarkPage('start');c.addOutlineEntry('Contents','start')
 render(blocks([block(subtitle,'Serif',30,INK,12,1.14),block(desc,'Body',13,MUTE,16)],cw))
 for j,(head,records) in enumerate(chapters):
  if y<78:page();render(blocks([title('Contents continued')],cw))
  top=y;draw(pad,y-15,f'{j+1:02d}','Bold',11,CLAY);draw(pad+29,y-15,head,'Bold',12.2,INK);y-=26
  assert width(head,'Bold')*12.2<cw-28,head
  link('ch'+str(j),(pad,top-26,W0-pad,top));rule(y+1)
 for j,(head,records) in enumerate(chapters):
  page();c.bookmarkPage('ch'+str(j));c.addOutlineEntry(head,'ch'+str(j))
  render(blocks([block(head,'Bold',14,TEAL,13,1.1)],cw))
  for i,items in enumerate(records):
   b=blocks(items,cw);h=height(b)
   if (name=='Assessment' and i) or (h>y-51 and (y<185 or (h<605 and i))):page()
   if i and y<H0-55:rule(y+1);y-=11
   render(b);y-=7
 c.save();print(name,c.getPageNumber()-1,f.stat().st_size,flush=True)
def loc(x):
 path=Path(x['source']);return ('Remote edition' if x['source'].startswith('https:') else path.parent.name+' / '+path.name+' · '+x['line'])
def item(x):
 s=x['id']+'    /    '+x['evidence']
 if x['program']:s+='    /    '+x['program']
 a=[label(s),title(x['title']),block(x['statement']),note(x['scope'])]
 if x['decision'] and x['decision']!='See the stated scope and linked argument.':a.append(block(x['decision'],'Body',12,TEAL,8,1.3))
 a.append(block(loc(x),'Body',10.3,MUTE,7,1.24));return a
def extracts(x):
 return [label(x['id']+'    /    '+x['collection']),block(x['title'],'Bold',13,INK,4,1.16),block(x['statement'],'Body',11.8,INK,6,1.25),block(x['scope'],'Body',11,MUTE,6,1.25),block(x['decision'],'Body',11,CLAY,5,1.25),block(loc(x),'Body',9.9,MUTE,4,1.2)]
def ranges(v,n):
 for i in range(0,len(v),n):yield v[i:i+n]
if 'big' not in sys.argv:
 v=read('Selections.csv');sections=[('The research argument',0,0),('The eighteen manuscripts',0,18),('D01–D26  /  Comparison and memory',18,44),('D27–D49  /  Fields and communication',44,67),('D50–D74  /  Operators and formation',67,92),('X01–X08  /  Corrections',92,100),('H01–H12 and E01–E03  /  Open and empirical',100,115),('RX01–RX36  /  Recovered studies',115,151),('Earlier foundations and acquisition',151,167),('N01–N11  /  Codes and information',167,178),('N12–N21  /  Reversible memory',178,188),('N22–N34  /  Return, geometry and recovery',188,201),('X09–X16 and H13–H14  /  Revised limits',201,211)]
 ch=[(h,[item(x)for x in v[a:b]])for h,a,b in sections]
 ch[0][1].extend([[block(h,'Serif',23,INK,11,1.16),block(par[0],'Bold',14.3,TEAL,12)]+[block(t,'Body',12.8,INK,10,1.32) for t in par[1:]]for h,par in essay])
 book('Obelisk','The integrated report',ch,'211 entries and ten short essays. Tap a chapter to begin. Use the Contents link on every page to return here. The IDs connect this edition to the publication assessment and evidence.')
 a=read('Assessment.csv')
 def card(x):
  z=[label('RANK '+x['rank']+'    /    '+x['code']+'    /    '+x['verdict']),title(x['title']),block(x['readiness']+'    ·    '+('Archive' if x['wave']=='A' else 'Wave '+x['wave'])+'    ·    Ranks '+x['first rank']+' → '+x['second rank']+' → '+x['rank'],'Bold',11.4,CLAY),block(x['formulation'],'Body',12.5,INK,8,1.28),note(x['referee finding'] if x['origin']=='Final matrix' else '')]
  for k in 'Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split():z.append(block(k+' '+x[k]+'   /   '+x[k+' reason'],'Body',11.5,MUTE,5,1.25))
  return z+[block(x['action'],'Bold',12.5,TEAL),note('Source codes   '+x['sources']+'   '+x['linked results'])]
 book('Assessment','Publication assessment',[(f"Ranks {g[0]['rank']}–{g[-1]['rank']}    /    "+'   '.join(x['code']for x in g),[card(x)for x in g])for g in ranges(a,5)],'50 programs in the final audit order. Six ratings run from 1 to 10. Larger risk scores mean greater danger. Wait runs from −5 for urgency to +5 for holding. Ranks show the first, second and final audits. A dash means absent. The judgments apply to the stated scope.')
 for fn,sub,desc in [('Candidates','Historical candidates','The 19 NEW chapter tags and 143 December candidates. These are historical labels, including conditional claims and a refutation. Compare the current assessment before attributing priority.'),('Library','Expanded library','269 manuscripts, editions, further results, archive references and conversations. A catalogue listing may describe a draft or an earlier version. The final action is shown after the original scope.')]:
  a=read(fn+'.csv');ch=[]
  for coll,group in groupby(a,key=lambda x:x['collection']):
   for g in ranges(list(group),32):ch.append((coll.replace('Library · ','')+'   /   '+g[0]['id']+' – '+g[-1]['id'],[item(x) for x in g]))
  book(fn,sub,ch,desc)
else:
 v=read('session-statements.csv')
 ch=[('Parent and follow-up reports',[extracts(x)for x in v[4024:]])]
 for g in ranges(v[:4024],250):ch.append(('Earlier excerpts   /   '+g[0]['id']+' – '+g[-1]['id'],[extracts(x)for x in g]))
 book('Sessions','Session excerpts',ch,'Searchable excerpts from the earlier inventory and the ten later-indexed reports. These preserve superseded claims, embedded mathematical notation and abbreviated citations. Check the current selection before relying on a claim.')
 v=read('records.csv')
 ch=[]
 for coll in sorted(set(x['collection'] for x in v)):
  a=[x for x in v if x['collection']==coll]
  ch.append((coll+'   /   '+str(len(a)),[extracts(x)for x in a]))
 book('Register','Research register',ch,'6,750 records by collection. Search for an ID or distinctive phrase. Evidence types include paper statements, review notes, source excerpts, publication decisions and historical proof receipts. The separate session book preserves conversation material.')
 v=read('sources.csv')
 ch=[]
 for j,g in enumerate(ranges(v,200)):
  ch.append((f'Locations {200*j+1}–{200*j+len(g)}',[[label(str(200*j+i+1)+'  /  '+x['comparison']+'  /  '+x['unit']+' '+x['extent']),block(x['source'],'Body',11.2,INK,4,1.25),block(x['sha256'],'Body',9.7,MUTE,6,1.15)]for i,x in enumerate(g)]))
 book('Sources','Source manifest',ch,'Local file locations, lengths and SHA-256 digests. Remote references and five inaccessible backup locations are marked separately. Compressed sessions use decoded line counts and hashes of the stored files.')
