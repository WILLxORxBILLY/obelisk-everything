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
c=Canvas('output/pdf/Obelisk-Physical-Selection.pdf',pagesize=(W,H))
c.setTitle('Does otherness select free fall? | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('Global symmetry and a three-record test')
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
 lab(right,763,f'{i}   /   3',9,'AB',ac,'right')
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
page(1,'Does otherness select free fall?')
y=para(110,'Two reversible laws can use the same comparison table, respect every global symmetry of that table and still disagree on what happens next. A comparison across three records exposes the difference.',12,17.6,col=muted)
y=heading(y+13,'The record')
y=para(y,'Count occurrences of the Boolean rules 00, 01, 10 and 11 in a bag <i>p</i>. Let <i>t</i> be its total and <i>s</i> the total of another bag <i>q</i>. For any signed change <i>v</i>, the unequal-pair count is <i>Q</i>(<i>v</i>) = (∑<sub>i</sub> <i>v</i>_i)² − ∑<sub>i</sub> <i>v</i>_i². Grant the full normalized score from the previous construction.')
y=eq(y+6,'<i>K</i>(<i>p</i>, <i>q</i>) = 1 + 2<i>Q</i>(<i>p</i> − <i>q</i>) / (3<i>ts</i>).',15,23)
y=heading(y+12,'One past, two continuations')
y=para(y,'Start with <i>p</i> = (15, 3, 3, 3) and <i>q</i> = (30, 6, 6, 6). Their score is <i>a</i> = 19/16. In the first continuation, reverse the residual of the old comparison profile about the new one. In the second, double every count again. Let <i>r</i> be the next record.')
y+=13
cols=[x+6,x+144,x+303,x+410]
line(y,color=ac)
for a,t in zip(cols,['CONTINUATION','THIRD RECORD','SECOND TO THIRD','FIRST TO THIRD']):lab(a,y+15,t,8.4)
y+=23;line(y)
for row in [('Geodesic','(98, 10, 10, 10)','19/16','233/128'),('Replication','(60, 12, 12, 12)','19/16','236/128')]:
 for a,t in zip(cols,row):lab(a,y+17,t,11.1,'G',ink)
 y+=25;line(y)
y=para(y+12,'For each test bag <i>b</i>, the first continuation has profile <i>K</i>(<i>r</i>, <i>b</i>) = 2<i>aK</i>(<i>q</i>, <i>b</i>) − <i>K</i>(<i>p</i>, <i>b</i>). Testing against <i>p</i> gives 2<i>a</i>² − 1. Replication instead gives <i>K</i>(<i>p</i>, 4<i>p</i>). The difference is 3/128.')
y=claim(y+14,'ONE EXTRA BIT FOR THESE TWO CANDIDATES','Ask whether the observed first-to-third score exceeds 233/128. That one bit separates these candidates. Knowing the scores of all possible pairs still leaves open which bag actually occurred third.',85)
y=para(y+14,'The table holds two past samples fixed. Their implied initial velocities can differ. Page 3 gives a separate comparison that holds positions and velocities fixed instead. Both tests are predictions within the model. No experimental outcome is assumed.',11.15,16.6,col=muted)
y=para(y+11,'For any initial bag define <i>f</i> = 4<i>Q</i>(<i>p</i>)/(3<i>t</i>²). Doubling gives <i>a</i> = 1 + <i>f</i>/4. The gap is <i>f</i>(1 − <i>f</i>)/8 wherever both continuations exist. It vanishes for a uniform bag, where both continuations coincide.') 
finish(1,y)

page(2,'What the entire table remembers')
y=para(110,'Could the replication law require a direction hidden outside the comparison table? On the full domain of positive real bags, the table itself supplies the structure needed by that law.',11.95,17.5,col=muted)
y=heading(y+13,'Recover a space from pair scores')
y=para(y,'For <i>p</i> = (<i>a</i>, <i>b</i>, <i>c</i>, <i>d</i>), take total <i>t</i> and triple <i>X</i> = (<i>a</i> + <i>b</i> − <i>c</i> − <i>d</i>, <i>a</i> − <i>b</i> + <i>c</i> − <i>d</i>, <i>a</i> − <i>b</i> − <i>c</i> + <i>d</i>)/√3. Write <i>Z</i> = <i>X</i>/<i>t</i>. This is a strict convex combination of four tetrahedron vertices on the unit sphere. Thus |<i>Z</i>| &lt; 1. Set <i>f</i> = 1 − |<i>Z</i>|².')
y=eq(y+5,'<i>P</i> = <i>F</i>(<i>p</i>) = (1/<i>t</i>, <i>Z</i>, −<i>tf</i>),',13.9,22)
y=eq(y,'<i>B</i>((<i>u</i>, <i>Z</i>, <i>w</i>), (<i>v</i>, <i>Y</i>, <i>r</i>)) = <i>Z</i> ⋅ <i>Y</i> − (<i>ur</i> + <i>vw</i>)/2.',13.9,22)
y=para(y+6,'Expanding gives <i>B</i>(<i>F</i>(<i>p</i>), <i>F</i>(<i>q</i>)) = <i>K</i>(<i>p</i>, <i>q</i>) and <i>B</i>(<i>P</i>, <i>P</i>) = 1. The image is open on this unit quadric. The first four entries recover the bag. The tangent metric is <i>g</i> = (−<i>dt</i>² + |<i>dX</i>|²)/<i>t</i>².')
y=heading(y+13,'Separate the bounded profiles')
y=para(y,'Each vector <i>A</i> gives a profile <i>p</i> ↦ <i>B</i>(<i>A</i>, <i>F</i>(<i>p</i>)). For uniform bags, <i>Z</i> = 0 and the profile has the form α<i>t</i> + β/<i>t</i>. Boundedness for all positive totals forces α = β = 0 by taking the two ends of the range. Conversely the three middle components give bounded profiles because |<i>Z</i>| &lt; 1.')
y=para(y+8,'A profile vanishing everywhere therefore has only middle components, and those vanish because <i>Z</i> ranges over an open set. Hence the lifted bags span the five-dimensional space. Any bijection preserving all scores extends linearly to a <i>B</i>-isometry. Indeed, a relation between lifted bags is zero exactly when pairing it with every bag gives zero.')
y=claim(y+14,'AN INTRINSIC SPLIT','Every global score symmetry preserves boundedness and hence the middle subspace and its orthogonal complement. The projection <i>H</i> = (1/<i>t</i>, 0, −<i>tf</i>) onto that complement and <i>f</i> = <i>B</i>(<i>H</i>, <i>H</i>) are therefore recoverable from the table.',87)
y=para(y+12,'This uses the full positive domain, including arbitrarily small and large totals. On a small bounded neighborhood the same argument would lose the distinction.',10.9,16.3,col=muted)
y=heading(y+14,'Why a local reflection is different')
y=para(y,'At any centre <i>P</i>, the map <i>L</i> ↦ 2<i>B</i>(<i>P</i>, <i>L</i>)<i>P</i> − <i>L</i> preserves nearby scores and reverses all tangent directions. It can send distant bags outside the positive domain. For example, at a centre with <i>Z</i> ≠ 0, uniform bags of growing total acquire unbounded middle entries under this map.')
finish(2,y)

page(3,'A family of competing laws')
y=para(110,'Write <i>V</i> = <i>P</i>′ along a curve on the quadric. Its tangent acceleration is the projection of <i>P</i>″ onto the tangent plane, namely <i>A</i> = <i>P</i>″ + <i>B</i>(<i>V</i>, <i>V</i>)<i>P</i>. A geodesic has <i>A</i> = 0.',11.95,17.4,col=muted)
y=heading(y+14,'Construct the rival from the same data')
y=para(y,'Set <i>W</i> = <i>P</i> − <i>H</i>/<i>f</i>. It is tangent because <i>B</i>(<i>P</i>, <i>H</i>) = <i>f</i>. For any real parameter λ, consider the smooth second-order law')
y=eq(y+6,'<i>A</i> = λ [<i>B</i>(<i>V</i>, <i>V</i>) <i>W</i> − <i>B</i>(<i>V</i>, <i>W</i>) <i>V</i>].',15,24)
y=para(y+6,'Every global score symmetry carries solutions to solutions by page 2. The expression is unchanged under velocity reversal and pairs to zero with <i>V</i>, so it preserves squared speed. For null velocity the acceleration is along the velocity, so all laws retain the same light paths up to parametrization.')
y=para(y+8,'<b>λ = 0.</b> This gives geodesic evolution. At equally spaced samples the geodesic lies in the plane spanned by its initial point and velocity. Its constant-coefficient equation <i>P</i>″ = −<i>B</i>(<i>V</i>, <i>V</i>)<i>P</i> gives the profile reversal on page 1.')
y=para(y+8,'<b>λ = 1.</b> Replicate the initial bag by exp(<i>s</i>). In lifted coordinates this multiplies its first entry by exp(−<i>s</i>) and last by exp(<i>s</i>), keeping <i>Z</i> fixed. Then <i>P</i>″ = <i>H</i>, <i>B</i>(<i>V</i>, <i>V</i>) = −<i>f</i> and <i>B</i>(<i>V</i>, <i>W</i>) = 0. Both sides of the law equal <i>H</i> − <i>fP</i>.')
y=heading(y+14,'Match the launch exactly')
y=para(y,'Take initial bags (<i>t</i>, <i>X</i>) = (1, ε<i>b</i>) with <i>b</i> a unit triple. Give each the replication velocity (1, ε<i>b</i>) in both trials. At ε = 0 the two laws give the same central path. For replication the transverse derivative of the lifted position in ε is the constant vector <i>E</i> = (0, <i>b</i>, 0).')
y=para(y+7,'For geodesic motion the initial lifted velocity has squared norm −1 + ε². At ε = 0, both this norm squared and the initial lifted velocity have zero ε derivative. Differentiating the geodesic equation gives <i>J</i>″ = <i>J</i>, <i>J</i>(0) = <i>E</i>, <i>J</i>′(0) = 0. The separation is cosh(<i>s</i>) <i>E</i>.')
y=claim(y+13,'WHAT IS MISSING','The same static scores and launch data allow relative accelerations of zero and one. Requiring every local reflection to govern motion would exclude the rival. Otherness supplies no such physical requirement.',85)
y=para(y+12,'To see the hidden premise, suppose tangent acceleration depends only on position and velocity. Time reversal makes it even in velocity. Covariance under the local reflection at every centre makes it odd. Jointly those requirements force zero tangent acceleration.',10.85,16.1,col=muted)
finish(3,y)
c.save()
