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
c=Canvas('output/pdf/Obelisk-P-versus-NP-Orthogonality.pdf',pagesize=(W,H))
c.setTitle('P versus NP through orthogonality | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('Eventual agreement, finite definability and the 3-SAT separation criterion')
ink=C('#162937'); ac=C('#006B64'); muted=C('#475F6B'); rule=C('#BBCECD'); tint=C('#EFF6F4')
x=57; right=W-x; width=right-x
def line(y,x1=x,x2=right,color=rule,th=.65):
 c.setStrokeColor(color); c.setLineWidth(th); c.line(x1,H-y,x2,H-y)
def lab(a,y,txt,size=9.2,font='AB',color=ac,align='left'):
 c.setFillColor(color);c.setFont(font,size)
 {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[align](a,H-y,txt)
def style(s):
 s=re.sub(r'([⊥⊢∧∈⇔⊕∀→∃∉ℕ≥⊆∞]+)',r'<font name="M">\1</font>',s)
 s=s.replace('_n','<sub><i>n</i></sub>').replace('_i','<sub><i>i</i></sub>').replace('<sub>0</sub>','<font name="M">₀</font>').replace('<sub>1</sub>','<font name="M">₁</font>')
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
 lab(right,39,'LOGIC   /   COMPLEXITY',9,'AB',muted,'right')
 line(51,color=ac,th=1.05)
 lab(x,94,title,26.8,'G',ink)
 line(745)
 lab(x,763,'OBELISK     /     MATHEMATICAL NOTES',8.3,'AB',muted)
 lab(right,763,f'{i}   /   2',9,'AB',ac,'right')
def eq(y,t,sz=15,ld=23):
 return para(y,t,sz,ld,ctr=True)
page(1,'P versus NP through orthogonality')
y=para(110,'Can satisfiability distinguish every pair in a sequence while each polynomial-time test eventually fails to tell the two inputs apart? A yes answer is equivalent to P ≠ NP. The question remains open.',12.05,17.5,col=muted)
y=heading(y+14,'Why a single pair cannot work')
y=para(y,'For any two distinct binary strings, an algorithm can test equality with the first string in linear time. Hence the only pairs on which every test in P agrees are identical pairs. The same holds for NP. To compare the classes, we change the order of the quantifiers.')
y=heading(y+14,'Eventual agreement')
y=para(y,'Let <i>X</i> be any set, <i>q</i> a question from <i>X</i> to {0, 1}, and <i>d</i> a sequence of pairs (<i>x</i>_n, <i>y</i>_n) in <i>X</i> × <i>X</i>. Throughout this note, orthogonality means eventual agreement.')
y=eq(y+6,'<i>q</i> ⊥ <i>d</i>    ⇔    ∃ <i>N</i>   ∀ <i>n</i> ≥ <i>N</i>,    <i>q</i>(<i>x</i>_n) = <i>q</i>(<i>y</i>_n).',14.5,23)
y=para(y+7,'The complement <i>S</i>^p consists of the sequences orthogonal to every question in <i>S</i>. <b>Each question may have its own threshold.</b> The double complement <i>S</i>^pp consists of the questions orthogonal to every sequence in <i>S</i>^p.')
y=para(y+9,'Write <i>S</i> ⊢ <i>b</i> when a finite formula in questions from <i>S</i> computes <i>b</i> on all of <i>X</i>. Allow the constants 0 and 1, disagreement (XOR), and the signed comparison [<i>u</i> ≠ (−1)<super><i>v</i></super><i>u</i>]. This comparison gives AND on bits. XOR with 1 gives negation. Thus we can express any finite truth table.')
y+=15
box(y,80)
lab(x+15,y+19,'THEOREM     /     FINITE FORMULAS AND EVENTUAL AGREEMENT',9.15)
para(y+26,'For any countable family <i>S</i> of binary questions and any binary target <i>b</i>,',11.2,16,left=x+15,w=width-30)
eq(y+44,'<i>S</i> ⊢ <i>b</i>    ⇔    <i>b</i> ∈ <i>S</i>^pp.',18.2,27)
y+=95
y=para(y,'<b>Proof.</b> A formula uses only finitely many questions. For any sequence in <i>S</i>^p, take the maximum of their thresholds, or zero for a constant formula. Beyond that point the two inputs agree on every question used, so the formula gives equal answers.')
y=para(y+9,'Conversely, suppose no formula computes <i>b</i>. Cover <i>S</i> by increasing finite lists. At each stage <i>n</i>, there must be a pair agreeing on the entire list but differing on <i>b</i>. Otherwise the answers on that list would determine <i>b</i> by a finite truth table. Unused rows could receive any value.')
y=para(y+9,'Choose such a pair at each stage. Every fixed question eventually stays on the list, so this sequence lies in <i>S</i>^p. Yet <i>b</i> disagrees on every pair. Thus <i>b</i> lies outside <i>S</i>^pp.  □')
print('page one bottom',y)
c.showPage()
page(2,'A separation criterion for 3-SAT')
y=para(110,'A single sequence must work against every fixed polynomial-time test.',12.05,17.5,col=muted)
y=heading(y+15,'Applying the theorem to complexity classes')
y=para(y,'P consists of the languages decidable in deterministic polynomial time. In NP, yes instances admit polynomial-length certificates verifiable in polynomial time. We have P ⊆ NP.')
y=para(y+9,'P is countable because each program has a finite description. A fixed finite formula in polynomial-time tests still runs in polynomial time. Thus <b>P</b>^pp = <b>P</b>. If the sequence complements of P and NP agree, every question in NP belongs to <b>P</b>^pp and hence to P. The converse is immediate.')
y=eq(y+6,'<b>P</b> = <b>NP</b>   ⇔   <b>P</b>^p = <b>NP</b>^p.',15.8,24)
y+=12
box(y,88)
lab(x+15,y+19,'COROLLARY     /     SEPARATING PAIRS',9.15)
z=para(y+26,'<b>P ≠ NP</b> if and only if there is a sequence of pairs (<i>A</i>_n, <i>B</i>_n) of valid 3-CNF formulas such that <i>A</i>_n is satisfiable and <i>B</i>_n is unsatisfiable at every stage, while every fixed deterministic polynomial-time test eventually gives the same answer on both encodings.',11.2,16.2,left=x+15,w=width-30)
print('box space',y+88-z)
y+=103
y=para(y,'<b>Forward direction.</b> If P ≠ NP, then 3-SAT lies outside P by NP-completeness. Apply the construction on page 1 with <i>S</i> = <b>P</b> and target 3-SAT. Include a polynomial-time syntax check on every finite list. Since a yes instance is valid, the matching no instance must also be valid. Put the satisfiable member first in each pair.')
y=para(y+9,'<b>Reverse direction.</b> A polynomial-time 3-SAT decider would distinguish every pair. This contradicts eventual agreement. Since 3-SAT belongs to NP, such a sequence would separate P from NP.  □')
y=heading(y+15,'What remains open')
y=para(y,'Enumerate programs with explicit polynomial time limits. At stage <i>n</i>, search for a valid pair of opposite satisfiability on which the first <i>n</i> programs agree. Exhaustive assignment checks each candidate. Proving that this search terminates at every stage would itself prove <b>P ≠ NP</b>. The equivalence supplies no such termination proof.')
print('page two body',y)
y+=16
line(y)
lab(x,y+17,'VERIFICATION AND SOURCE',9.1)
y=para(y+24,'Lean 4.36.0 checked the general theorem and the class comparison in <font name="Mono">Asymptotic.lean</font> (<font name="Mono">closure</font>, <font name="Mono">escape</font>, <font name="Mono">classes</font>). The application to P, NP and 3-SAT is a written mathematical argument.',10.0,14.4,col=muted)
y+=7
ref='https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf'
lab(x,y+9,'Stephen Cook, The P versus NP Problem. Clay Mathematics Institute (PDF).',9.6,'AB',ac)
c.linkURL(ref,(x,H-y-13,x+375,H-y+2),relative=0,thickness=0)
print('page two bottom',y+13)
c.showPage();c.save()
