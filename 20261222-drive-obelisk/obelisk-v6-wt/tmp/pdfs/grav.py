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
c=Canvas('output/pdf/Obelisk-Gravity-Orthogonality.pdf',pagesize=(W,H))
c.setTitle('Gravity through orthogonality | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('A five-velocity gravitational compass and the complexity of a missing tide')
ink=C('#162937'); ac=C('#006B64'); muted=C('#475F6B'); rule=C('#BBCECD'); tint=C('#EFF6F4')
x=57; right=W-x; width=right-x
def line(y,x1=x,x2=right,color=rule,th=.65):
 c.setStrokeColor(color); c.setLineWidth(th); c.line(x1,H-y,x2,H-y)
def lab(a,y,txt,size=9.2,font='AB',color=ac,align='left'):
 c.setFillColor(color);c.setFont(font,size)
 {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[align](a,H-y,txt)
def style(s):
 s=re.sub(r'([⊥⊢∧∈⇔⊕∀→∃∉ℕ≥⊆∞₀₁₂₃₄₅₆₇₈₉∑≤∧∇∂⋅√≠∧∧×]+)',r'<font name="M">\1</font>',s)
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
 lab(right,763,f'{i}   /   5',9,'AB',ac,'right')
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
page(1,'Gravity through orthogonality')
y=para(111,'Release a small cross of freely falling test masses. Its arms begin at right angles. How much of the local gravitational field can we reconstruct by watching those angles change?',12.15,17.6,col=muted)
y=claim(y+15,'THEOREM   /   A FIVE-VELOCITY GRAVITATIONAL COMPASS','At a spacetime event, five observer velocities suffice to recover 19 of the 20 independent curvature components from angle changes. Four give at most 17. With five, only a scalar curvature term remains hidden. One volume acceleration fixes it.',88)
y=heading(y+16,'What the observer measures')
y=para(y,'Assume a smooth four-dimensional Lorentzian spacetime with signature (−,+,+,+). For unit timelike velocity <i>u</i>, transport an orthonormal spatial frame along the central geodesic. Let <i>J</i> map initial infinitesimal separations to their values at proper time <i>s</i>. Start with zero relative velocity. Our curvature convention gives')
y=eq(y+5,'<i>J</i>″ = −<i>KJ</i>,     <i>J</i>(0) = I,     <i>J</i>′(0) = 0,     <i>K</i>(<i>x</i>, <i>y</i>) = <i>R</i>(<i>x</i>, <i>u</i>, <i>y</i>, <i>u</i>).',13.3)
y=para(y+6,'Choose perpendicular spatial unit vectors <i>x</i> and <i>y</i>. Write <i>c</i>(<i>s</i>) for the cosine of the angle between <i>Jx</i> and <i>Jy</i>. The numerator starts at zero with zero slope. The denominator starts at one. Differentiating twice and using the symmetry of <i>K</i> gives')
y=eq(y+5,'<i>c</i>″(0) = −2<i>K</i>(<i>x</i>, <i>y</i>).',16.5,25)
y+=9
for j,(u,v,caption) in enumerate([(21,21,'Initial right angle'),(16,16,'Equal contraction'),(30,14,'Directional stretch')]):
 mid=x+width*(j+0.5)/3
 cy=H-y-26
 c.setStrokeColor(rule);c.setLineWidth(0.85);c.setDash(2,2)
 for i in (1,-1):
  c.line(mid-21,cy-21*i,mid+21,cy+21*i)
 c.setDash()
 for i in (1,-1):
  c.setStrokeColor(ac if i==1 else ink);c.setFillColor(ac if i==1 else ink);c.setLineWidth(1.6)
  c.line(mid-u,cy-v*i,mid+u,cy+v*i)
  for sign in (1,-1):c.circle(mid+sign*u,cy+sign*i*v,2.35,fill=1,stroke=0)
 lab(mid,y+64,caption,9.4,'AB',muted,'center')
y+=70
y=heading(y+14,'The information a right angle carries')
y=para(y,'The three axis pairs measure the three off-diagonal entries. Rotate a pair to (<i>e</i>₁ + <i>e</i>₂)/√2 and (<i>e</i>₁ − <i>e</i>₂)/√2. Its cosine acceleration is <i>K</i>₂₂ − <i>K</i>₁₁. A second rotation gives <i>K</i>₃₃ − <i>K</i>₁₁. These five numbers determine exactly the trace-free part of the tidal matrix.')
y=para(y+10,'Uniform expansion or compression leaves every angle unchanged. A yes-or-no record of perpendicularity also loses the size of the change. The theorem uses marked arms, a calibrated clock and real-valued cosine accelerations at one event.',11.15,16.5,col=muted)
y=ref(y+15,'Background   /   Puetzfeld and Obukhov (2016), geodesic deviation and the gravitational compass','https://arxiv.org/abs/1511.08465')
finish(1,y)

page(2,'Why five velocities are necessary')
y=para(110,'Let <i>R</i> be the difference of two curvature tensors on the same Lorentzian tangent space. Which differences leave all selected readings unchanged?',11.95,17.4,col=muted)
y=heading(y+13,'One ambiguity survives every velocity')
y=para(y,'Write <i>G</i>(<i>x</i>, <i>u</i>, <i>y</i>, <i>v</i>) = <i>g</i>(<i>x</i>, <i>y</i>)<i>g</i>(<i>u</i>, <i>v</i>) − <i>g</i>(<i>x</i>, <i>v</i>)<i>g</i>(<i>u</i>, <i>y</i>). For a unit timelike <i>u</i>, its tidal matrix is −I. Every multiple of <i>G</i> is invisible to all cosine accelerations. Conversely, zero angular readings for velocity <i>u</i> imply <i>K</i> = <i>a</i> I on its rest space. For arbitrary <i>x</i>, <i>y</i>, projection into that space gives')
y=eq(y+4,'<i>R</i>(<i>x</i>, <i>u</i>, <i>y</i>, <i>u</i>) = <i>a</i> [<i>g</i>(<i>x</i>, <i>y</i>) + <i>g</i>(<i>x</i>, <i>u</i>)<i>g</i>(<i>y</i>, <i>u</i>)].',13.2,22)
y=para(y+5,'For distinct future unit velocities <i>u</i> and <i>v</i>, evaluate the shared sectional term <i>R</i>(<i>v</i>, <i>u</i>, <i>v</i>, <i>u</i>) in both frames. The same nonzero factor <i>g</i>(<i>u</i>, <i>v</i>)² − 1 multiplies either coefficient, so they agree. Adding <i>aG</i> now makes every measured tidal matrix zero.')
y=heading(y+14,'Four velocities leave two more degrees of freedom')
y=para(y,'Take four independent velocities as a basis numbered 1 through 4. After removing the scalar mode, every component with a repeated index vanishes by the zero tidal matrices and curvature symmetries. Only three signed entries remain, subject to the first Bianchi identity.')
y=eq(y+5,'<i>A</i> = <i>R</i>₁₂₃₄,     <i>B</i> = <i>R</i>₁₃₄₂,     <i>C</i> = <i>R</i>₁₄₂₃,     <i>A</i> + <i>B</i> + <i>C</i> = 0.',13.2)
y=para(y+5,'Every such triple defines an algebraic curvature tensor with zero tides in those four frames. Together with <i>G</i> the kernel has dimension three. Rank is therefore 17. Independent quadruples are dense, so every 18-row minor also vanishes for dependent quadruples by continuity.')
y=heading(y+14,'The fifth velocity closes the gap')
y=para(y,'Choose a fifth future unit velocity <i>w</i> with all four coefficients nonzero. After the same subtraction, its tide vanishes. Entries (1, 2) and (1, 3) in the velocity basis give')
y=eq(y+4,'0 = <i>w</i>₃<i>w</i>₄ (<i>C</i> − <i>B</i>),             0 = <i>w</i>₂<i>w</i>₄ (<i>A</i> − <i>C</i>).',13.5,22)
y=para(y+5,'Thus <i>A</i> = <i>B</i> = <i>C</i> = 0. The original difference lies exactly in the span of <i>G</i>. Finally, for relative volume <i>V</i> = det <i>J</i>, we have −<i>V</i>″(0) = tr <i>K</i>. This reading changes by −3λ under addition of λ<i>G</i>, so one scalar completes recovery.')
y=claim(y+13,'COUNTEREXAMPLE   /   ANGLES ALONE','Flat curvature and λ<i>G</i> for any nonzero λ give identical angular data for every observer. Their relative volume accelerations are 0 and 3λ. This isolates the exact limit of the experiment.',72)
finish(2,y)

page(3,'An explicit set of 20 readings')
y=para(110,'The construction below uses only rational frame coefficients. Each row gives a unit future velocity in one common orthonormal coordinate system. The measurement numbers refer to that observer’s own spatial frame.',11.85,17.3,col=muted)
y=heading(y+14,'Choose the arms')
y=para(y,'For velocity (<i>t</i>, <i>v</i>), take the three spatial frame vectors to be (<i>v</i>_i, <i>e</i>_i + <i>v</i>_i <i>v</i>/(1 + <i>t</i>)), where <i>e</i>_i are the standard spatial axes. These are the columns of a pure Lorentz boost. In this frame number the five cosine accelerations as follows.')
y=eq(y+6,'(1)  −2<i>K</i>₁₂       (2)  −2<i>K</i>₁₃       (3)  −2<i>K</i>₂₃       (4)  <i>K</i>₂₂ − <i>K</i>₁₁       (5)  <i>K</i>₃₃ − <i>K</i>₁₁',12.4,22)
y+=13
def table(y,labels,rows,cols,ht):
 line(y,color=ac)
 for a,t in zip(cols,labels):lab(a,y+15,t,8.8)
 y+=22;line(y)
 for row in rows:
  for a,t in zip(cols,row):lab(a,y+ht*.68,t,11.25,'G',ink)
  y+=ht;line(y)
 return y
y=table(y,['OBSERVER','VELOCITY   (t, x, y, z)','ANGLES TO KEEP','COUNT'],[
 ('1','(1, 0, 0, 0)','1, 2, 3, 4, 5','5'),('2','(5/4, 3/4, 0, 0)','1, 2, 3, 4, 5','5'),('3','(5/4, 0, 3/4, 0)','1, 2, 3, 5','4'),('4','(5/4, 0, 0, 3/4)','1, 2, 3','3'),('5','(2, 1, 1, 1)','1, 2','2')],[x+6,x+100,x+288,x+445],23)
y=para(y+11,'Append −<i>V</i>″(0) for observer 1. In the first four velocities as a basis, observer 5 has coefficients (−3, 4/3, 4/3, 4/3). All four are nonzero, as required on page 2.')
y=heading(y+14,'Reproduce the determinant')
y=para(y,'Use ordered bivectors 01, 02, 03, 23, 31, 12 in the common frame. Curvature is a symmetric 6 × 6 matrix. Number rows and columns from zero. Read the upper triangle in row order, omitting entry (2, 5), which equals −<i>R</i>₀₃ − <i>R</i>₁₄ by Bianchi. Here the subscripts index the matrix.')
y=para(y+8,'For each frame let <i>W</i> have columns (spatial arm) ∧ (velocity). Compute <i>K</i> = <i>W</i><super>T</super><i>RW</i> and take the indicated linear combinations in table order, then the trace. The resulting matrix <i>D</i> maps the 20 curvature coordinates to the 20 readings.')
y=eq(y+6,'det <i>D</i> = −9,685,512,225 / 4,194,304.',15.25,24)
y=para(y+7,'Lean verifies the inverse by explicit linear combinations. Each reading is one real linear functional, so fewer than 20 cannot determine arbitrary algebraic curvature. Deleting any row from this list leaves a one-dimensional ambiguity.',11.05,16.4,col=muted)
finish(3,y)

page(4,'A vacuum tide in a beam of light')
y=para(110,'For light, take the two transverse separations of neighboring rays. A circular beam can start stretching in one direction and shrinking in the other while its area has zero second derivative.',12.05,17.5,col=muted)
y=heading(y+14,'A right angle detects that stretch')
y=para(y,'Use a parallel orthonormal screen transverse to the null tangent <i>k</i>, modulo <i>k</i>. Choose an affine parameter and start with <i>J</i>(0) = I, <i>J</i>′(0) = 0. The same calculation gives three readings for the symmetric screen matrix <i>K</i> with entries <i>R</i>(<i>e</i>_i, <i>k</i>, <i>e</i><sub>j</sub>, <i>k</i>).')
y=eq(y+5,'<i>C</i> = −2<i>K</i>₁₂,        <i>D</i> = <i>K</i>₂₂ − <i>K</i>₁₁,        <i>T</i> = −(det <i>J</i>)″(0) = tr <i>K</i>.',13.25)
y=para(y+6,'Here <i>C</i> and <i>D</i> use the axis and diagonal pairs. Their values determine the screen tide up to a multiple of I. The area reading <i>T</i> fixes both diagonals as (<i>T</i> − <i>D</i>)/2 and (<i>T</i> + <i>D</i>)/2.')
y=heading(y+14,'A tangential ray outside a spherical mass')
y=para(y,'Assume the Schwarzschild metric in geometric units. At radius <i>r</i> &gt; 2<i>M</i>, set <i>f</i> = 1 − 2<i>M</i>/<i>r</i>. The metric is −<i>f dt</i>² + <i>dr</i>²/<i>f</i> + <i>r</i>² <i>d</i>Ω². Differentiation of the metric gives, in the static orthonormal frame, the curvature matrix in page 3 order, with spatial axis 1 radial,')
y=eq(y+4,'<i>R</i> = (<i>M</i>/<i>r</i>³) diag(−2, 1, 1, 2, −1, −1).',14.3,23)
y=para(y+5,'Launch with <i>k</i> = <i>e</i>₀ + <i>e</i>₂, fixing the frequency to one in the static frame. Use screen axes <i>e</i>₁ and <i>e</i>₃. Contraction yields <i>K</i> = (<i>M</i>/<i>r</i>³) diag(−3, 3). Thus <i>T</i> = <i>C</i> = 0 even though <i>D</i> = 6<i>M</i>/<i>r</i>³. The diagonal pair sees a change the area misses.')
y=claim(y+14,'THE CALIBRATED OBSERVABLE','Write χ = <i>r</i>²<i>D</i>. Then χ = 6<i>M</i>/<i>r</i> and <i>r</i>⁴ <i>R</i><sub>abcd</sub> <i>R</i><super>abcd</super> = 4χ²/3. The contraction is four times the sum of the six squared diagonal entries before scaling by <i>r</i>⁴.',73)
y=heading(y+14,'Where the physical assumption enters')
y=para(y,'For Obelisk’s packet model, let <i>E</i> count early arrivals and set 2<i>M</i>/<i>r</i> = <i>E</i>/(6<i>q</i>) during a quiet interval. This identifies a packet response with a metric coefficient. It gives χ = <i>E</i>/(2<i>q</i>). Neither logical distinction nor the reconstruction theorem selects this coupling.')
y=ref(y+12,'Background   /   Fleury, Larena and Uzan (2015), optical tidal matrix and Jacobi equation','https://arxiv.org/pdf/1508.07903#page=6')
finish(4,y)

page(5,'When does a record force a tide?')
y=para(110,'Suppose the observer has only final counter totals. Can some compatible history give χ = 0? The difficulty lies in reconstructing the source. Once the early count is known, the formula takes one division.',11.9,17.35,col=muted)
y=heading(y+12,'Two possible histories behind the same totals')
y=para(y,'Take three classes of <i>q</i> &gt; 0 elements and a list of triples <i>C</i><sub>j</sub>, one element per class. Interleave the classes by numbering the elements from 0 to 3<i>q</i> − 1 in cyclic class order. Each variable below is a packet firing bit. The list and timing labels are known. Each sum is a counter that reports one hit. Indices wrap around.')
y=eq(y+5,'<i>z</i>_i + <i>b</i>_i = 1,                 <i>b</i>_i + <i>z</i><sub>i+1</sub> = 1,',13,21)
y=eq(y,'<i>z</i>_i + ∑<sub>j : i ∈ Cj</sub> <i>x</i><sub>j</sub> = 1,             <i>b</i>_i + <i>c</i><sub>floor(i/3)</sub> = 1.',13,21)
y=para(y+6,'Assign these four counters respectively to registers <i>i</i> + 1, <i>i</i>, <i>i</i>, <i>i</i> + 2 modulo three. Each packet hits one counter per register. The first two sums force all <i>z</i> bits equal. Then <i>b</i> = 1 − <i>z</i> and <i>c</i> = <i>z</i>. Packets <i>z</i>, <i>c</i> are early and <i>b</i>, <i>x</i> are late.')
y=para(y+7,'<b>All early.</b> With <i>z</i> = 1 there are 4<i>q</i> early packets, so χ = 2. This history always works.<br/><b>All late.</b> With <i>z</i> = 0 the selected triples must cover every element exactly once. Any such cover gives χ = 0. For <i>q</i> = 1 with one triple, both histories work. Reading <i>c</i>₀ tells them apart.')
y=para(y+7,'The construction has linear incidence count. A proposed cover is easy to check. Thus allowing a flat history is NP-complete by three-dimensional matching. Forcing χ = 2 is coNP-complete. Use explicit input lists and reject malformed records in polynomial time.')
y=claim(y+12,'SEQUENCE CRITERION   /   CONDITIONAL','P ≠ NP exactly when there is a sequence of record pairs such that one record in each pair forces χ = 2 and the other permits χ = 0, yet every fixed polynomial-time Boolean test eventually agrees on the two records.',86)
y=para(y+10,'<b>Proof.</b> Enumerate polynomial-time tests. If any finite prefix separates every pair with opposite answers, a fixed truth table on those test results decides the NP-complete question in P. Otherwise choose one opposite pair agreeing on each successively longer prefix. Conversely, a decider in P would separate every pair forever. The threshold may depend on the test.')
y=para(y+7,'Here orthogonality means eventual agreement of tests. The link to geometric orthogonality is the calibrated question about χ. The existence of the separating sequence remains open.',10.6,15.5,col=muted)
y=ref(y+10,'Karp (1972)   /   Reducibility Among Combinatorial Problems, problem 17','https://www.cs.umd.edu/~gasarch/BLOGPAPERS/Karp.pdf#page=15')
finish(5,y)
c.save()
