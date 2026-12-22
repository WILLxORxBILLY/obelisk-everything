from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor as C
from reportlab.pdfbase import pdfmetrics as pm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import Paragraph
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_LEFT,TA_CENTER
import re
for name,path in [('G','Georgia'),('GI','Georgia Italic'),('GB','Georgia Bold'),('GBI','Georgia Bold Italic'),('A','Arial'),('AB','Arial Bold'),('M','Arial Unicode'),('Mono','Courier New')]:
 pm.registerFont(TTFont(name,'/System/Library/Fonts/Supplemental/'+path+'.ttf'))
pm.registerFontFamily('G',normal='G',bold='GB',italic='GI',boldItalic='GBI')
W,H=612,792
c=Canvas('output/pdf/Obelisk-Completeness-Theorem.pdf',pagesize=(W,H))
c.setTitle('Completeness of the signed calculus | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('Finite binary records, orthogonality and formula definability')
ink=C('#162937'); ac=C('#006B64'); muted=C('#475F6B'); rule=C('#BBCECD'); tint=C('#EFF6F4')
x=57; right=W-x; width=right-x
def line(y,x1=x,x2=right,color=rule,th=.65):
 c.setStrokeColor(color); c.setLineWidth(th); c.line(x1,H-y,x2,H-y)
def lab(a,y,txt,size=9.2,font='AB',color=ac,align='left'):
 c.setFillColor(color);c.setFont(font,size)
 {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[align](a,H-y,txt)
def style(s):
 s=re.sub(r'([⊥⊢∧∈⇔⊕∀→∃∉ℕ]+)',r'<font name="M">\1</font>',s)
 s=s.replace('<sub>0</sub>','<font name="M">₀</font>').replace('<sub>1</sub>','<font name="M">₁</font>')
 return s.replace('^pp' ,'<super>⊥⊥</super>'.replace('⊥⊥','<font name="M">⊥⊥</font>')).replace('^p','<super><font name="M">⊥</font></super>')
def para(y,t,sz=11.1,ld=16.6,left=x,w=width,face='G',col=ink,ctr=False):
 p=Paragraph(style(t),ParagraphStyle('base',fontName=face,fontSize=sz,leading=ld,textColor=col,alignment=TA_CENTER if ctr else TA_LEFT,splitLongWords=0))
 h=p.wrap(w,850)[1];p.drawOn(c,left,H-y-h)
 return y+h
def heading(y,t):
 lab(x,y+13,t,14.8,'GB',ink);return y+22
def box(y,h):
 c.setFillColor(tint);c.rect(x,H-y-h,width,h,fill=1,stroke=0)
 c.setFillColor(ac);c.rect(x,H-y-h,2.4,h,fill=1,stroke=0)
def page(i,title):
 c.bookmarkPage('p'+str(i));c.addOutlineEntry(title,'p'+str(i))
 lab(x,39,'O B E L I S K',10.3)
 lab(right,39,'LOGIC   /   RECOVERY',9,'AB',muted,'right')
 line(51,color=ac,th=1.05)
 lab(x,94,title,26.8,'G',ink)
 line(745)
 lab(x,763,'OBELISK     /     MATHEMATICAL NOTES',8.3,'AB',muted)
 lab(right,763,f'{i}   /   2',9,'AB',ac,'right')
def eq(y,t,sz=15,ld=23):
 return para(y,t,sz,ld,ctr=True)
page(1,'Completeness of the signed calculus')
y=para(111,'Which binary questions can we answer from a finite record? Exactly those whose answers stay fixed whenever the record stays fixed. The proof gives a formula for each such question.',12.1,17.8,col=muted)
y=heading(y+18,'Questions and hidden differences')
y=para(y,'Let <i>X</i> be any set of possible realizations. A question is a function <i>q</i> : <i>X</i> → {0, 1}. Let <i>S</i> be a family of retained questions. Write <i>q</i> ⊥ (<i>x</i>, <i>y</i>) when <i>q</i>(<i>x</i>) = <i>q</i>(<i>y</i>). The first orthogonal complement collects the pairs the record cannot distinguish. The second collects the questions that agree on all those pairs.')
y=eq(y+6,'<i>S</i>^p = {(<i>x</i>, <i>y</i>) ∈ <i>X</i> × <i>X</i>  |  <i>q</i>(<i>x</i>) = <i>q</i>(<i>y</i>) for every <i>q</i> ∈ <i>S</i>}',12.4,19)
y=eq(y+2,'<i>S</i>^pp = {<i>b</i> : <i>X</i> → {0, 1}  |  <i>b</i>(<i>x</i>) = <i>b</i>(<i>y</i>) for every (<i>x</i>, <i>y</i>) ∈ <i>S</i>^p}',12.4,19)
y=heading(y+15,'The calculus')
y=para(y,'Build finite formulas from constants 0 and 1, questions in <i>S</i>, binary disagreement ⊕ (XOR), and the signed comparison <i>C</i>. Brackets give 1 when the enclosed statement holds and 0 otherwise.')
y=eq(y+4,'<i>C</i>(<i>u</i>, <i>v</i>) = [<i>u</i> ≠ (−1)<super><i>v</i></super><i>u</i>] = <i>u</i> ∧ <i>v</i>',14.6)
y=para(y+5,'Write <i>S</i> ⊢ <i>b</i> if some formula evaluates to <i>b</i>(<i>x</i>) for every <i>x</i> ∈ <i>X</i>. This means the record lets us compute the answer, whether that answer is 0 or 1.')
y+=14
box(y,82)
lab(x+15,y+19,'THEOREM     /     FINITE COMPLETENESS',9.2)
para(y+26,'For every finite family <i>S</i> and every binary question <i>b</i> on <i>X</i>,',11.25,16,left=x+15,w=width-30)
eq(y+45,'<i>S</i> ⊢ <i>b</i>    ⇔    <i>b</i> ∈ <i>S</i>^pp',18.5,28)
y+=99
y=para(y,'<b>Soundness.</b> Suppose two realizations agree on every retained question. All leaves of a formula have the same values on both. Each operation preserves this agreement, so induction on the formula gives equal outputs. Hence <i>b</i> ∈ <i>S</i>^pp.')
y=para(y+9,'<b>Completeness.</b> Suppose <i>b</i> ∈ <i>S</i>^pp. Build a decision tree that asks every question in <i>S</i> in a fixed order. At each reachable leaf, all realizations agree on <i>b</i>. Label that leaf with their common answer. Label each unreachable leaf 0. For a branch testing <i>q</i> with subformulas <i>F</i><sub>0</sub> and <i>F</i><sub>1</sub>, use')
y=eq(y+4,'<i>F</i><sub>0</sub> ⊕ <i>C</i>(<i>q</i>, <i>F</i><sub>1</sub> ⊕ <i>F</i><sub>0</sub>).',14.6)
y=para(y+5,'When <i>q</i> = 0 this returns <i>F</i><sub>0</sub>. When <i>q</i> = 1 the two copies of <i>F</i><sub>0</sub> cancel, leaving <i>F</i><sub>1</sub>. Replacing branches from the leaves up gives a finite formula for <i>b</i> on all of <i>X</i>.  □')
print('page 1 bottom',y)
c.showPage()
page(2,'Why the hypotheses matter')
y=para(111,'Two limits govern the result. The calculus needs relative sign and finite support.',12.1,17.8,col=muted)
y=heading(y+18,'A comparison that implements AND')
y=para(y,'Represent the first bit by a mark, either 0 or 1. When the second bit is 1, reverse the sign of the mark. Compare the result with the original. A change occurs only in the last row.')
top=y+14
ww=259
for i,t in enumerate(['u','v','Signed mark','Changed?']):
 lab(x+[21,61,130,219][i],top+13,t,9.5,'AB',ac,'center')
line(top+20,x,x+ww,ac)
for j,row in enumerate([['0','0','0','0'],['0','1','0','0'],['1','0','1','0'],['1','1','−1','1']]):
 yy=top+20+22*j
 if j==3:
  c.setFillColor(tint);c.rect(x,H-yy-22,ww,22,fill=1,stroke=0)
 for i,t in enumerate(row):
  lab(x+[21,61,130,219][i],yy+15,t,10.5,'GB' if j==3 else 'G',ac if j==3 else ink,'center')
 line(yy+22,x,x+ww)
a=x+ww+22
lab(a,top+13,'WHAT THE READOUT MUST KEEP',8.7)
k=para(top+24,'The comparison must distinguish 1 from −1. Comparing magnitudes would give 0 in every row. A simultaneous reversal of both marks preserves their equality or difference.',10.6,15.4,left=a,w=right-a)
print('table',top+108,k)
y=para(max(top+108,k)+14,'<b>Why XOR alone fails.</b> Each input and each constant has an even number of ones in its four-row truth table. XOR preserves this parity. AND has a single 1, so XOR and constants cannot express it.')
y=para(y+10,'<b>Why three marks suffice.</b> Let the first bit select one of two marks and the second control a reversible operation. To implement AND, the operation must fix the mark for 0 and move the mark for 1. By injectivity, the moved mark cannot land on the fixed one. Three distinct marks are therefore necessary in this scheme. Fixing 0 and exchanging 1 with −1 attains the bound.')
y=heading(y+19,'The exact boundary for infinite records')
y=para(y,'A formula exists exactly when a finite subfamily of <i>S</i> determines the answer. Every formula uses a finite list of questions. Conversely, the theorem applies to any such list.')
y=para(y+9,'Consider a stream of infinitely many bits. All coordinates together determine whether a 1 ever occurs. Yet every finite formula gives the same answer on the all-zero stream and on a stream with a single 1 beyond the last position it inspects.')
y+=19
line(y)
lab(x,y+19,'FORMAL VERIFICATION',9.2)
y=para(y+27,'Lean 4.36.0 verified <font name="Mono">LogicOfSigns.completeness</font> in <font name="Mono">Calculus.lean</font>. All five local modules passed with warnings treated as errors against the compiled Obelisk v6 and Mathlib dependencies.',10.1,14.4,col=muted)
y=para(y+7,'<font name="Mono">Cohen.lean</font>, <font name="Mono">Other.lean</font> and <font name="Mono">Perp.lean</font> supply the recovery, sign and orthogonality definitions. <font name="Mono">Limit.lean</font> proves the parity, three-mark and infinite-stream results.',9.9,14.2,col=muted)
print('page 2 bottom',y)
c.showPage();c.save()
