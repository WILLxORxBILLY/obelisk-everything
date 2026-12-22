from pypdf import PdfWriter,PdfReader
from pypdf.annotations import Link
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from pathlib import Path
import json,collections,textwrap,os
for s,n in [('a','Arial'),('b','Arial Bold')]:pdfmetrics.registerFont(TTFont(s,'/System/Library/Fonts/Supplemental/'+n+'.ttf'))
base=Path('tmp/volumes')
vols=['Audit','Foundations','Proofs','Register','Coverage']
books=[PdfReader(base/('Obelisk-'+s+'.pdf')) for s in vols]
off=[];p=3
for b in books:off.append(p);p+=len(b.pages)
c=Canvas('tmp/intro.pdf',pagesize=(342,600))
ink='#112F43';green='#006C62';dim='#405B6D'
def label(y,t,f='a',size=12,x=22,col=ink):
 c.setFillColor(HexColor(col));c.setFont(f,size);assert x+pdfmetrics.stringWidth(t,f,size)<339,(t,x+pdfmetrics.stringWidth(t,f,size));c.drawString(x,y,t)
def box(y,h,col='#EDF5F4'):
 c.setFillColor(HexColor(col));c.roundRect(18,y,306,h,6,fill=1,stroke=0)
def para(y,t):
 words=t.split();line=''
 for a in words:
  if pdfmetrics.stringWidth((line+' '+a).strip(),'a',12.7)>293:
   label(y,line,'a',12.7);line='';y-=17
  line=(line+' '+a).strip()
 label(y,line,'a',12.7);return y-17
buttons=[]
label(568,'PRIVATE RESEARCH     /     20 DECEMBER 2026','b',9,22,green)
label(523,'Obelisk','b',36)
label(496,'What survives the audit','b',20)
para(466,'Release B03a and S1 separately. Prepare noisy parity in parallel. Keep the memory, acquisition and restoration results together for the architectural paper.')
names=['Portfolio decisions','Foundations','Proofs and counterexamples','Research register','Folder review']
descs=['64 ranked entries, scores, prior art and release order','Critical exponentials, entropy, gate cost and P vs NP','Problem 6.2, formal inputs and independent tests','Original selections, restored work and J01–J17','415 folders, repeated content and disposition']
for i,(title,d) in enumerate(zip(names,descs)):
 y=345-59*i;box(y,52);label(y+31,'0'+str(i+1),'b',11,27,green);label(y+30,title,'b',14,51);label(y+12,d,'a',10.6,27,dim);label(y+30,str(off[i]+1),'b',10,291,green)
 buttons.append((0,(18,y,324,y+52),off[i]))
box(58,38,ink);label(72,'What the second review changed','b',13,28,'#FFFFFF');label(72,'2','b',11,301,'#FFFFFF')
buttons.append((0,(18,58,324,96),1))
label(34,'Tap a row to open it. Tap OBELISK at top left to return.','a',11,22,dim)
label(18,'Page numbers restart inside each volume.','a',11,22,dim)
c.showPage()
label(577,'OBELISK','b',9,20,green);label(577,'MERGED REVIEW    /    02','b',9,207,dim)
label(540,'What changed','b',25)
y=510
for title,t in [('Two candidates enter the top ten','F08 prices the nonlinear gates needed for minimum-width encoding. U1 extends the redraw process to countable orbits. Both need separate priority review. The proofs identify which parts Lean checks.'),('Three costs must stay separate','F02 counts reusable records. U2 counts fresh preparations when observations change a state. U5 counts receipts needed to reverse a branch. Entropy depends on the input law and cannot replace any of these counts.'),('The second review is reconciled by source','The companion session ending in 6954 contributes six U entries and 17 findings labeled J01–J17. The workbook expands the earlier index to 39,923 overlapping records. The ranking counts each shared program once.'),('Coverage and verification','Of 415 folders, 78 added no new file content, including 57 with matching sets of hashes. All 107 archive sources matched. The 31 judgments marked Compare still call for mathematical comparison. The literature search cannot establish exclusive priority.')]:
 label(y,title,'b',14,22,green);y=para(y-19,t)-14
print('intro end',y);assert y>5
buttons.append((1,(14,0,322,45),2))
label(10,'Next    /    The corrected 84-bit result','b',10,22,green)
c.showPage()
label(577,'OBELISK','b',9,20,green);label(577,'CORRECTION     /    J17','b',9,204,dim)
label(540,'Who chooses the question?','b',21)
y=para(512,'Across 62 independent studies, choosing the demand after encoding costs 17 more bits than the worst advance choice. Pooling observations changes the problem again.')
for j,(s,t) in enumerate([('First designated demand','66 bits'),('Worst choice before encoding','67 bits'),('Late choice, separate readings','84 bits'),('Late choice, pooled readings','25 bits')]):
 h=y-23-27*j;box(h,25,('#D0EDE7' if j==2 else '#EFF4F5'));label(h+8,s,'a',12,25);label(h+8,t,'b',12,267,green)
y=para(h-24,'Join two cases when a reader sees identical inputs but needs different answers. A valid message is a proper coloring. Each graph has a clique as large as its coloring. Products of the cliques force the product of the color counts, and sending the color tuple attains it.')
y=para(y-7,'I rebuilt the 175 demands from their original tables and operations. All 892 edges, 62 colorings and matching cliques checked. The color counts give')
xx=26
for num,exp in [('2','35'),(' × 3','18'),(' × 4','8'),(' × 16 = 3','18'),(' × 2','55')]:
 label(y-7,num,'b',16,xx,green);xx+=pdfmetrics.stringWidth(num,'b',16)
 label(y-1,exp,'b',10,xx,green);xx+=pdfmetrics.stringWidth(exp,'b',10)+1
y=para(y-32,'The printed exponent 53 would give 82 bits. The corrected count needs 84. These are fixed widths for independent cases, with the encoder able to see the case. The finite comparison belongs in F07. The coloring principle is classical.')
print('J17 end',y);assert y>8
c.showPage();c.save()
w=PdfWriter();w.append('tmp/intro.pdf',import_outline=False)
w.add_metadata({'/Title':'Obelisk • Integrated research audit','/Author':'Obelisk research','/Subject':'Mathematics, verification and publication strategy'})
w.add_outline_item('Overview',0);w.add_outline_item('What changed',1);w.add_outline_item('J17   The 84-bit correction',2)
for i,b in enumerate(books):
 start=off[i];assert len(w.pages)==start
 w.append(b,import_outline=False)
 title=w.add_outline_item(str(i+1)+'   '+names[i],start,is_open=False)
 d=json.loads(Path('tmp/Obelisk-'+vols[i]+'.json').read_text())
 def addsub(name,j):w.add_outline_item(name,start+j-1,parent=title)
 if i==0:
  for s,key in [('Executive matrix','ranks'),('Problem 6.2','front'),('Sleepers and casualties','survive'),('Architectural synthesis','origin'),('Publication sequence','plan'),('Verification','evidence')]:addsub(s,d[key])
  for x in json.loads(Path('tmp/Matrix.json').read_text()):addsub(x['code']+'   '+x['title'],d['p'+x['code']])
 if i==1:
  for s,j in [('Orbit law',7),('Adaptive preparations',11),('Gauging',13),('Identity and receipts',14),('Critical binary exponentials',16),('Entropy extrema',20),('Nonlinear encoder cost',21),('Entropy and influence',27),('P orthogonal to NP',30),('Formal scope',33)]:addsub(s,j)
 if i==2:
  for s,j in [('B03a',3),('Weight five',13),('Distance four',26),('Future records',38),('Memory',45),('Quantum acquisition',65),('First return',82),('S1',95),('Noisy parity',104),('S10',113),('Coding',127),('Archive',139),('Proof verification',145)]:addsub(s,j)
 if i==3:
  for k,name in enumerate(['Selected entries','Updates','Restored studies','J01–J17','Manuscripts','Branch editions','Further results','Conversation sources','Archive sources']):addsub(name,d['g'+str(k)])
for j in range(1,len(w.pages)):buttons.append((j,(0,578,77,600),0))
for j,rect,tar in buttons:w.add_annotation(page_number=j,annotation=Link(rect=rect,target_page_index=tar))
file='output/pdf/Obelisk-Complete.pdf'
w.write(file)
r=PdfReader(file);assert len(r.pages)==p
ids={page.indirect_reference.idnum:i for i,page in enumerate(r.pages)}
def links(book):
 for j,page in enumerate(book.pages):
  for a in page.get('/Annots',[]):
   a=a.get_object()
   if '/Dest' in a:yield (j,ids[a['/Dest'][0].idnum])
   else:yield (j,a['/A']['/URI'])
got=collections.Counter(links(r))
wanted=collections.Counter((j,k)for j,_,k in buttons)
for start,b in zip(off,books):
 ids={page.indirect_reference.idnum:i for i,page in enumerate(b.pages)}
 for j,d in links(b):wanted[(j+start,d+start if type(d)==int else d)]+=1
print('Pages',p,'starts',[j+1 for j in off],'all links',sum(got.values()),'web',sum(v for (_,k),v in got.items() if isinstance(k,str)),'lost',sum((wanted-got).values()),'extra',sum((got-wanted).values()))
assert got==wanted
