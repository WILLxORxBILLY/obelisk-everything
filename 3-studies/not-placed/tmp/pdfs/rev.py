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
c=Canvas('output/pdf/Obelisk-Local-Reversal.pdf',pagesize=(W,H))
c.setTitle('When does reversal commute with evolution? | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('A local definability theorem and a four-count counterexample')
ink=C('#162937'); ac=C('#006B64'); muted=C('#475F6B'); rule=C('#BBCECD'); tint=C('#EFF6F4')
x=57; right=W-x; width=right-x
def line(y,x1=x,x2=right,color=rule,th=.65):
 c.setStrokeColor(color); c.setLineWidth(th); c.line(x1,H-y,x2,H-y)
def lab(a,y,txt,size=9.2,font='AB',color=ac,align='left'):
 c.setFillColor(color);c.setFont(font,size)
 {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[align](a,H-y,txt)
def style(s):
 s=re.sub(r'([⊥⊢∧∈⇔⊕∀→∃∉ℕ≥⊆∞₀₁₂₃₄₅₆₇₈₉∑≤∧∇∂⋅√≠∧∧×ℝ∇∇∥↦]+)',r'<font name="M">\1</font>',s)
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
 lab(right,39,'GRAVITY   /   RECOVERY',9,'AB',muted,'right')
 line(51,color=ac,th=1.05)
 lab(x,94,title,26.8,'G',ink)
 line(745)
 lab(x,763,'OBELISK     /     MATHEMATICAL NOTES',8.3,'AB',muted)
 lab(right,763,f'{i}   /   2',9,'AB',ac,'right')
def eq(y,t,sz=15,ld=23):
 return para(y,t,sz,ld,ctr=True)
def ref(y,t,url):
 lab(x,y+10,t,9.4,'AB',ac)
 c.linkURL(url,(x,H-y-14,x+pm.stringWidth(t,'AB',9.4),H-y+1),relative=0,thickness=0)
 return y+15
def finish(i,y):
 print('page',i,y)
 c.showPage()
def claim(y,title,t,h=88):
 box(y,h);lab(x+14,y+18,title,9)
 z=para(y+25,t,11.15,16.3,left=x+14,w=width-28)
 print('box slack',y+h-z)
 return y+h
page(1,'What reversal preserves')
y=para(110,'A uniquely defined prediction inherits the symmetries of the comparisons used to define it. The crucial question is which comparisons the prediction may use. Obelisk’s four rule counts give a way to tell the difference.',11.95,17.45,col=muted)
y=claim(y+13,'THEOREM   /   LOCAL COMPARISONS','On a neighborhood closed under reversal, suppose a formula uniquely selects an output using only the normalized scores, equality and logical operations. Reversing all its inputs reverses its output. This conclusion requires no equation of motion.',85)
y=heading(y+13,'Proof by following the calculation')
y=para(y,'Let <i>S</i> be a bijection of the neighborhood preserving each score <i>K</i>(<i>p</i>, <i>q</i>). Every scalar test of the score matrix gives the same result after applying <i>S</i> to all arguments. Equality also survives. Negation and conjunction preserve agreement. For an existence statement, <i>S</i> carries each witness to a new witness and its inverse carries it back.')
y=para(y+7,'Thus if the graph formula holds at (<i>x</i>, <i>F</i>(<i>x</i>)), it holds at (<i>Sx</i>, <i>SF</i>(<i>x</i>)). Uniqueness gives <i>F</i>(<i>Sx</i>) = <i>SF</i>(<i>x</i>). All named inputs must move together. A fixed extra reference would change this argument.')
y=heading(y+13,'A question the local scores lose')
y=para(y,'Let <i>p</i> list the counts of rules 00, 01, 10 and 11, with total <i>t</i>. Define <i>Q</i>(<i>p</i>) = <i>t</i>² − ∑<sub>i</sub> <i>p</i>_i², the number of unequal ordered pairs. For a second bag <i>q</i> of total <i>s</i>, the normalized score is <i>K</i>(<i>p</i>, <i>q</i>) = 1 + 2<i>Q</i>(<i>p</i> − <i>q</i>)/(3<i>ts</i>). Ask whether a majority of the pairs <i>inside</i> one bag are unequal.')
y+=12
cols=[x+6,x+130,x+259,x+394]
line(y,color=ac)
for a,t in zip(cols,['RECORD','FOUR COUNTS','UNEQUAL PAIRS','MAJORITY?']):lab(a,y+15,t,8.6)
y+=22;line(y)
for row in [('Centre','(12, 4, 1, 1)','162 / 324 = 1/2','Tie'),('Before reversal','(30, 4, 1, 1)','378 / 1296 = 7/24','No'),('After reversal','(6, 4, 1, 1)','90 / 144 = 5/8','Yes')]:
 for a,t in zip(cols,row):lab(a,y+16,t,10.85,'G',ink)
 y+=23;line(y)
y=para(y+12,'Every score here equals one because only one count changes. Page 2 verifies the reversal and shows the majority change persists in arbitrarily small neighborhoods.',11.1,16.35,col=muted)
y=heading(y+14,'What an extra operation reveals')
y=para(y,'If a scaled copy <i>cp</i> is marked as such, then <i>K</i>(<i>p</i>, <i>cp</i>) − 1 = 2(<i>c</i> − 1)² <i>Q</i>(<i>p</i>)/(3<i>ct</i>²). For any positive <i>c</i> ≠ 1, this recovers the within-bag rate. Identifying the copy supplies information absent from local scores alone.')
finish(1,y)

page(2,'Why the physical step stays open')
y=para(110,'Write <i>Z</i> for the three differences between pair totals, each divided by (√3)<i>t</i> for total <i>t</i>. Put <i>f</i> = 1 − |<i>Z</i>|² = 4<i>Q</i>(<i>p</i>)/(3<i>t</i>²). The comparison table factors through the following coordinates.',11.6,17.1,col=muted)
y=eq(y+5,'<i>P</i> = (1/<i>t</i>, <i>Z</i>, −<i>tf</i>),       <i>B</i>((<i>u</i>, <i>Z</i>, <i>w</i>), (<i>v</i>, <i>Y</i>, <i>r</i>)) = <i>Z</i> ⋅ <i>Y</i> − (<i>ur</i> + <i>vw</i>)/2.',12.55,21)
y=para(y+6,'Expansion gives <i>K</i>(<i>p</i>, <i>q</i>) = <i>B</i>(<i>P</i>, <i>L</i>) for their lifts. As <i>B</i>(<i>P</i>, <i>P</i>) = 1, reversal <i>S</i>(<i>L</i>) = 2<i>B</i>(<i>P</i>, <i>L</i>)<i>P</i> − <i>L</i> fixes <i>P</i>, preserves <i>B</i> and negates every tangent vector at <i>P</i>.')
y=heading(y+13,'The counterexample at every scale')
y=para(y,'For bags (<i>t</i> − 6, 4, 1, 1), set <i>u</i> = 1/<i>t</i>. The lift has middle entries (1 − 4<i>u</i>, 1 − 10<i>u</i>, 1 − 10<i>u</i>)/√3 and last entry −16 + 72<i>u</i>. It is affine in <i>u</i>. Since the scores on this line equal one, reversal about <i>u</i>₀ = 1/18 exchanges <i>u</i>₀ − <i>d</i> and <i>u</i>₀ + <i>d</i>. The within-bag rate is')
y=eq(y+5,'<i>m</i>(<i>u</i>₀ ± <i>d</i>) = 12(<i>u</i>₀ ± <i>d</i>) − 54(<i>u</i>₀ ± <i>d</i>)² = 1/2 ± 6<i>d</i> − 54<i>d</i>².',12.6,22)
y=para(y+5,'For every 0 &lt; <i>d</i> &lt; 1/18, one rate exceeds half and the other falls below it. The integer table uses <i>d</i> = 1/36. Locality here refers to the positive real extension of the counts.')
y=heading(y+12,'A reversible law can use this information')
y=para(y,'The earlier rival law uses <i>W</i> = <i>P</i> − <i>H</i>/<i>f</i>, where <i>H</i> = (1/<i>t</i>, 0, −<i>tf</i>). For tangent <i>U</i>, <i>df</i>(<i>U</i>) = 2<i>B</i>(<i>H</i>, <i>U</i>), so <i>W</i> is −½ times the metric gradient of log <i>f</i>. Thus the rival can read the local variation of the within-bag mismatch rate. Its tangent acceleration is')
y=eq(y+4,'<i>A</i>(<i>V</i>) = <i>B</i>(<i>V</i>, <i>V</i>) <i>W</i> − <i>B</i>(<i>V</i>, <i>W</i>) <i>V</i>.',14.05,22)
y=para(y+5,'At the centre take the velocity of common replication, <i>V</i> = (−1/<i>t</i>, 0, −<i>tf</i>). Then <i>A</i>(−<i>V</i>) = <i>A</i>(<i>V</i>) = −<i>fW</i>. Reversal sends this acceleration to its negative. The difference has squared norm 4<i>f</i>(1 − <i>f</i>) = 8/9. The law is time reversible and fails local reversal covariance.')
y=heading(y+13,'Where circularity would enter')
y=para(y,'For a law of position and velocity alone, time reversibility makes tangent acceleration even in velocity. Commutation with each centre reversal makes it odd. Both together force zero tangent acceleration. Imposing commutation here would already settle the free-fall question.')
y=claim(y+13,'THE MISSING PREMISE','The score language enforces commutation for its unique outputs. To apply that result to nature one would have to justify why a physical law can use only that language, even though the underlying counts distinguish the reversed records.',85)
finish(2,y)
c.save()
