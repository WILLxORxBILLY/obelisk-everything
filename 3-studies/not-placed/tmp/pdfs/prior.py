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
c=Canvas('output/pdf/Obelisk-Completeness-Prior-Art.pdf',pagesize=(W,H))
c.setTitle('Prior art for the signed calculus | Obelisk')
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
 lab(right,39,'LOGIC   /   PRIOR ART',9,'AB',muted,'right')
 line(51,color=ac,th=1.05)
 lab(x,94,title,26.8,'G',ink)
 line(745)
 lab(x,763,'OBELISK     /     MATHEMATICAL NOTES',8.3,'AB',muted)
 lab(right,763,f'{i}   /   2',9,'AB',ac,'right')
def eq(y,t,sz=15,ld=23):
 return para(y,t,sz,ld,ctr=True)
refs=[
('J. Paul Roth and Richard M. Karp. Minimization Over Boolean Graphs (1962). §2.1, Prop. 1.', 'https://citeseerx.ist.psu.edu/document?doi=f9a19a3b6175c32baaaa3daeb5afd11504187eba&repid=rep1&type=pdf#page=4'),
('Jie-Hong R. Jiang and Robert K. Brayton. Functional Dependency for Verification Reduction. §3.1, Prop. 1.','https://www2.eecs.berkeley.edu/bears/2004/STARS/jiang-functional.pdf#page=3'),
('J. Baixeries, M. Kaytoue and A. Napoli. Characterizing Functional Dependencies in Formal Concept Analysis with Pattern Structures. Proposition 1.', 'https://liris.cnrs.fr/Documents/Liris-6427.pdf'),
('Fan Yang and Jouko Väänänen. Propositional Logics of Dependence (2016). Dependence atoms.', 'https://research-portal.uu.nl/ws/portalfiles/portal/242974008/1-s2.0-S0168007216300203-main.pdf#page=9'),
('M. Perkowski and A. Mishchenko. Logic Synthesis for Regular Layout using Satisfiability. §2.1.', 'https://people.eecs.berkeley.edu/~alanmi/publications/2002/bool02_3x3.pdf#page=2'),
('Edward Fredkin and Tommaso Toffoli. Conservative Logic (1982). Figure 2 and the gate truth table.', 'https://www.cs.princeton.edu/courses/archive/fall04/cos576/papers/fredkin_toffoli82.pdf#page=6'),
('John Harrison. Handbook of Practical Logic and Automated Reasoning. §2.12, Compactness.', 'https://kwarc.info/teaching/sWuV/harrison_handbook-of-practical-logic.pdf#page=129')]
def sources(first,last):
 y=623 if first==1 else 636
 line(y)
 lab(x,y+17,'SOURCES   /   SELECT A TITLE TO OPEN THE TEXT',8.4)
 y+=25
 for n in range(first,last+1):
  txt,url=refs[n-1]
  lab(x,y+9,'['+str(n)+']',9.1)
  y1=para(y,txt,9.35,12.8,left=x+20,w=width-20,face='A',col=muted)
  c.linkURL(url,(x,H-y1-1,right,H-y+1),relative=0,thickness=0)
  y=y1+5
 print('sources',y)
page(1,'Prior art for the signed calculus')
y=para(111,'The core equivalence follows from earlier results in Boolean decomposition. The double orthogonal complement also has a direct precedent in formal concept analysis.',12.1,17.8,col=muted)
y=heading(y+17,'1.  Recovery by distinguishing pairs')
y=para(y,'Let <i>S</i> be a finite set of binary questions, <i>r</i>(<i>x</i>) their answer vector on realization <i>x</i>, and <i>b</i> a binary target. Obelisk writes <i>b</i> ∈ <i>S</i>^pp when any two realizations with the same vector have the same target value. In functional decomposition, this says')
y=eq(y+5,'[∀<i>x</i>, <i>y</i>   <i>r</i>(<i>x</i>) = <i>r</i>(<i>y</i>)  implies  <i>b</i>(<i>x</i>) = <i>b</i>(<i>y</i>)]     ⇔     <i>b</i> = <i>g</i> ∘ <i>r</i>  for some <i>g</i>.'.replace('∘','<font name="M">∘</font>'),12.5,21)
y=para(y+8,'<b>Roth and Karp (1962).</b> Proposition 1 of their paper asks when a function can be computed through an intermediate map. Take their auxiliary input set <i>Y</i> to be a singleton, their map α to be <i>r</i>, and their output to be <i>b</i>. Their compatibility condition becomes exactly the agreement test above. Jiang and Brayton give the Boolean vector version explicitly. [1, 2]')
y=para(y+9,'<b>What if the realization space is infinite?</b> Roth and Karp use finite sets. For <i>n</i> retained questions, replace each realization by its row (<i>r</i>(<i>x</i>), <i>b</i>(<i>x</i>)). There are at most 2<super><i>n</i>+1</super> distinct rows. Duplicates cannot affect agreement or the existence of a formula. The finite result therefore suffices here.')
y=heading(y+17,'2.  The same double closure')
y=para(y,'Baixeries, Kaytoue and Napoli use pairs of rows as objects and attributes as tests. A pair has an attribute precisely when its two rows agree on that attribute. Their Proposition 1, following Ganter and Wille, gives the same two operations. [3]')
y=para(y+9,'First collect all pairs agreeing on <i>S</i>. Then collect the attributes on which all those pairs agree. With <i>b</i> included as a candidate attribute, membership in this second set is exactly <i>b</i> ∈ <i>S</i>^pp. Dropping diagonal pairs and reversed duplicates has no effect.')
y=para(y+9,'Yang and Väänänen describe the same condition through a propositional dependence atom. A set of possible answer rows is called a team. On those rows the target must be a Boolean function of the specified inputs. [4]')
print('body 1',y)
sources(1,4)
c.showPage()
page(2,'What the signed comparison adds')
y=para(111,'The Obelisk proof realizes a known Boolean expansion by comparing a mark with its conditionally reversed copy. The gate has a concrete reversible-circuit counterpart.',12.1,17.8,col=muted)
y=heading(y+17,'3.  The proof uses the positive Davio expansion')
y=para(y,'For a tested bit <i>q</i>, let <i>F</i><sub>0</sub> and <i>F</i><sub>1</sub> be the two branch functions. Perkowski and Mishchenko give the following expansion in §2.1. It matches the proof in <font name="Mono">Calculus.lean</font> term for term. [5]')
y=eq(y+6,'<i>F</i> = <i>F</i><sub>0</sub> ⊕ (<i>q</i> ∧ (<i>F</i><sub>1</sub> ⊕ <i>F</i><sub>0</sub>))',15.2,23)
y=para(y+6,'The signed test [<i>u</i> ≠ (−1)<super><i>v</i></super><i>u</i>] supplies the AND in this identity. Iterating over the retained bits expresses any decoder. Values on answer rows that never occur can be chosen freely.')
y=heading(y+15,'4.  Three marks inside a controlled swap')
y=para(y,'Encode 0, +1 and −1 by the two-bit words 00, 10 and 01. A swap fixes 00 and exchanges 10 with 01. Apply the Fredkin gate to data (<i>u</i>, 0), with its control set to swap precisely when <i>v</i> = 1. Fredkin and Toffoli use the opposite control convention, so feed their gate 1 − <i>v</i>. [6]')
y=para(y+9,'The data word changes exactly when <i>u</i> = <i>v</i> = 1. This encoding shows how the signed operation sits inside a known gate. The comparison of the two words is a separate readout. The reversible operation uses three reachable data words, excluding the control.')
y=para(y+9,'<b>The narrower bound.</b> In the Obelisk model, the reversible action must fix the first mark and move the second. Its image of the second mark must be distinct from both. I found no exact earlier statement of this restricted lower bound in the sources reviewed. It follows immediately from injectivity, so the search provides little basis for a priority claim.')
y=para(y+9,'<b>Infinite records.</b> A formula mentions finitely many coordinates [7]. The all-zero stream and a stream with a single 1 beyond those coordinates give the formula identical inputs. They disagree on whether a 1 ever occurs.')
y=para(y+10,'<b>Attribution.</b> The defensible contribution is a Lean formalization connecting agreement on records to a specific signed implementation of a classical Boolean construction.')
print('body 2',y)
sources(5,7)
c.showPage();c.save()
