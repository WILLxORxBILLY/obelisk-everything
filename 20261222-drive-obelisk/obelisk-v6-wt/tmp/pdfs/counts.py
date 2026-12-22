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
c=Canvas('output/pdf/Obelisk-Otherness-and-Deviation.pdf',pagesize=(W,H))
c.setTitle('Otherness and geodesic deviation | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('From four truth tables to a curved comparison space')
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
 lab(right,763,f'{i}   /   4',9,'AB',ac,'right')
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
page(1,'Otherness and geodesic deviation')
y=para(110,'Can a count of disagreements distinguish one time direction from three spatial directions? Yes. Can that count also tell us which motions physical probes will follow? Two explicit motions give different answers.',12,17.5,col=muted)
y=heading(y+14,'Start with the four rules')
y=para(y,'A comparison has two possible answers. The Boolean rules on that answer are 00, 01, 10 and 11. These are Obelisk’s four names. Compare two rules by asking whether their truth tables differ anywhere. A rule disagrees with exactly the other three.')
y=para(y+8,'For bags <i>p</i> and <i>q</i> of rules, count every ordered cross-pair that disagrees. Concatenating bags adds the counts in either argument. The count therefore extends uniquely to differences of bags by ordinary subtraction. Its value on two copies of a signed change <i>v</i> is')
y=eq(y+5,'<i>Q</i>(<i>v</i>) = ∑<sub>i ≠ j</sub> <i>v</i>_i <i>v</i><sub>j</sub> = (∑<sub>i</sub> <i>v</i>_i)² − ∑<sub>i</sub> <i>v</i>_i².',14.2,24)
y=para(y+6,'This is computable from ordinary counts. For <i>v</i> = <i>p</i> − <i>q</i>, add the two within-bag disagreement counts and subtract twice the cross-bag count. A negative value records a contrast between counts.')
y=heading(y+13,'Where the three directions come from')
y=para(y,'There are three partitions of four names into two pairs. Take the total <i>t</i> and the three differences between pair totals, with either orientation. For <i>v</i> = (<i>a</i>, <i>b</i>, <i>c</i>, <i>d</i>) write')
y=eq(y+4,'<i>t</i> = <i>a</i> + <i>b</i> + <i>c</i> + <i>d</i>,         <i>x</i> = <i>a</i> + <i>b</i> − <i>c</i> − <i>d</i>,',13.5,21)
y=eq(y,'<i>y</i> = <i>a</i> − <i>b</i> + <i>c</i> − <i>d</i>,         <i>z</i> = <i>a</i> − <i>b</i> − <i>c</i> + <i>d</i>.',13.5,21)
y=para(y+5,'Repeating this transform gives four times the original vector. No component has been lost. Direct expansion now gives the signature.')
y=claim(y+12,'THE COUNTING IDENTITY','<b>4<i>Q</i> = 3<i>t</i>² − <i>x</i>² − <i>y</i>² − <i>z</i>².</b> Adding equally to all bins gives the positive direction. Every nonzero change with zero total gives a negative value. A single-bin change is null. The real extension has Lorentzian signature.',85)
y=para(y+12,'This calculation requires no prior cone, metric or clock. It applies to the specific operation of counting unequal whole rules. On <i>m</i> labels it gives one positive direction and <i>m</i> − 1 negative directions. The choice of which objects to count matters.',11,16.4,col=muted)
finish(1,y)

page(2,'How a curved space arises')
y=para(110,'Keep the four counts positive. For two bags with totals <i>t</i> and <i>s</i>, there are <i>ts</i> cross-pairs. Measure the signed contrast per cross-pair. This choice removes the effect of replicating both bags by a common factor.',11.9,17.4,col=muted)
y=eq(y+8,'<i>K</i>(<i>p</i>, <i>q</i>) = 1 + 2<i>Q</i>(<i>p</i> − <i>q</i>) / (3<i>ts</i>).',15.4,24)
y=para(y+7,'Adding the four counts against single rules gives three times the total. The offset sets self-comparison to one. The multiplier fixes units. Clearing denominators handles rational bags, and continuity extends the score to positive real counts.')
y=heading(y+14,'Read the second-order change')
y=para(y,'Put <i>X</i> = (<i>x</i>, <i>y</i>, <i>z</i>)/√3. Then 2(1 − <i>K</i>) equals (|Δ<i>X</i>|² − Δ<i>t</i>²)/(<i>ts</i>). Keeping the quadratic coefficient when the second bag approaches the first gives')
y=eq(y+5,'<i>g</i> = (−<i>dt</i>² + |<i>dX</i>|²) / <i>t</i>².',15.75,25)
y=para(y+6,'This is an open region of the planar chart of de Sitter space in unit curvature scale. Positivity of the four bins restricts the chart. The variable <i>t</i> is still a count coordinate. Along <i>X</i> = 0, the elapsed metric time between two totals is |log(<i>s</i>/<i>t</i>)|.')
y=heading(y+14,'Factor the score to recover the geometry')
y=para(y,'The following five entries arise by expanding the numerator of <i>K</i>. For a scalar <i>u</i>, a triple <i>Z</i> and a scalar <i>w</i>, define the pairing <i>B</i> by the second line.')
y=eq(y+5,'<i>F</i>(<i>t</i>, <i>X</i>) = (1, <i>X</i>, |<i>X</i>|² − <i>t</i>²) / <i>t</i>,',13.75,22)
y=eq(y,'<i>B</i>((<i>u</i>, <i>Z</i>, <i>w</i>), (<i>v</i>, <i>Y</i>, <i>r</i>)) = <i>Z</i> ⋅ <i>Y</i> − (<i>ur</i> + <i>vw</i>)/2.',13.75,22)
y=para(y+6,'Multiplication gives <i>B</i>(<i>Fp</i>, <i>Fq</i>) = <i>K</i>(<i>p</i>, <i>q</i>). In particular <i>B</i>(<i>F</i>, <i>F</i>) = 1. The first four entries recover <i>t</i> and <i>X</i>. The image is open in this unit quadric, and <i>B</i>(<i>dF</i>, <i>dF</i>) = <i>g</i>. Thus the ambient pairing was obtained by factoring the count formula.')
y=claim(y+14,'WHAT NORMALIZATION CHANGES','Keeping the raw contrast instead gives a flat metric with the same null cone. Even replication invariance permits division by (<i>t</i> + <i>s</i>)² or by other homogeneous functions. The denominator <i>ts</i> counts the available cross-pairs.',85)
y=ref(y+12,'Planar coordinates   /   Spradlin, Strominger and Volovich, Les Houches Lectures on de Sitter Space, §2','https://arxiv.org/pdf/hep-th/0110007#page=7')
finish(2,y)

page(3,'From a sign flip to relative motion')
y=para(110,'A bag has a comparison profile, the function that gives its score against every possible test bag. Reverse the sign of what remains after subtracting a common part.',11.95,17.4,col=muted)
y=heading(y+13,'An exact operation before taking limits')
y=para(y,'Write <i>P</i>, <i>Q</i> for two lifted bags and <i>f</i><sub>P</sub> for the first profile. Put <i>a</i> = <i>B</i>(<i>P</i>, <i>Q</i>). The residual <i>f</i><sub>P</sub> − <i>a f</i><sub>Q</sub> vanishes at <i>Q</i>. Negate just this residual. The resulting profile is represented by 2<i>aQ</i> − <i>P</i>. Expanding <i>B</i> shows this operation is involutive and preserves every pair score. It stays in the bag chart locally.')
y=para(y+7,'Use the newest profile as the next centre. Consecutive scores remain equal to <i>a</i>, so the orbit has an exact recurrence. For example, the bags (1, 1, 1, 1) and (2, 1, 1, 1) give (11/3, 1, 1, 1) next.')
y=eq(y+5,'<i>P</i><sub>n+1</sub> − 2<i>P</i>_n + <i>P</i><sub>n−1</sub> = 2(<i>a</i> − 1)<i>P</i>_n.',14.4,23)
y=heading(y+12,'Obtain the continuous orbit')
y=para(y,'Choose any tangent <i>V</i> at <i>P</i> and put σ = <i>B</i>(<i>V</i>, <i>V</i>). Let <i>C</i>(<i>s</i>) be the series ∑<sub>k ≥ 0</sub> (−σ)<super>k</super><i>s</i><super>2k</super>/(2<i>k</i>)! and <i>S</i> its integral from zero. These are the cosine and scaled sine, their hyperbolic versions, or 1 and <i>s</i> at σ = 0. Set <i>P</i>(<i>s</i>) = <i>C</i>(<i>s</i>)<i>P</i> + <i>S</i>(<i>s</i>)<i>V</i>.')
y=para(y+7,'The addition identities give unit norm, consecutive score <i>C</i>(<i>h</i>) and the recurrence above at every step size <i>h</i>. This constructs an exact smooth interpolation. Differentiating gives <i>P</i>″ = −σ<i>P</i>. The acceleration is purely normal.')
y=heading(y+13,'Vary the seed')
y=para(y,'Projecting ordinary derivatives onto the tangent plane gives ∇<sub>U</sub><i>W</i> = ∂<sub>U</sub><i>W</i> + <i>B</i>(<i>U</i>, <i>W</i>)<i>P</i>. Projection preserves the metric product rule and the added term is symmetric, so this is the Levi-Civita connection. Hence these orbits are affine geodesics. Commuting projected derivatives gives <i>R</i>(<i>J</i>, <i>V</i>)<i>V</i> = σ<i>J</i> − <i>B</i>(<i>J</i>, <i>V</i>)<i>V</i>.')
y=para(y+7,'For a smooth variation <i>J</i> of the orbit and <i>V</i> = <i>P</i>′, differentiation gives <i>J</i>″ = −σ<i>J</i> − 2<i>B</i>(<i>J</i>′, <i>V</i>)<i>P</i>. Projecting twice cancels the normal term and adds <i>B</i>(<i>J</i>, <i>V</i>)<i>V</i>. This yields geodesic deviation.')
y=eq(y+6,'∇<sub>V</sub>∇<sub>V</sub><i>J</i> + <i>R</i>(<i>J</i>, <i>V</i>)<i>V</i> = 0.',15,24)
y=claim(y+14,'DEVIATION BEFORE THE LIMIT','Pair the varied recurrence with a fixed vector perpendicular to the plane of <i>P</i> and <i>V</i>. The term containing the change of <i>a</i> drops out. The transverse component obeys the same second difference law, with coefficient 2(<i>a</i> − 1). Dividing by <i>h</i>² sends that coefficient to −σ.',86)
finish(3,y)

page(4,'What otherness leaves undecided')
y=para(110,'Keep all four rules, all counts and even the full normalized comparison score. Can two motions agree initially and still give different relative accelerations? Yes, even if we require reversible motion.',11.95,17.4,col=muted)
y=heading(y+14,'The same initial data')
y=para(y,'Take the central path (<i>t</i>, <i>X</i>) = (exp <i>s</i>, 0). Its tangent <i>V</i> has squared norm −1. Fix a Euclidean unit triple <i>b</i>. The transverse vector <i>E</i>(<i>s</i>) = (0, exp(<i>s</i>) <i>b</i>) has constant unit length and is parallel along this path. Its lifted components are simply (0, <i>b</i>, 0).')
y=para(y+8,'Launch neighboring bags from (1, ε<i>b</i>) with velocity (1, ε<i>b</i>). For small ε all counts remain positive locally. The initial separation field is <i>E</i>(0) and its initial covariant derivative is zero. Use those same positions and velocities for both prescriptions.')
y=heading(y+13,'Two different predictions')
y=para(y,'<b>Profile reversal.</b> Use the smooth orbits on page 3. Their transverse equation is <i>j</i>″ − <i>j</i> = 0 with <i>j</i>(0) = 1 and <i>j</i>′(0) = 0. Thus <i>J</i> = cosh(<i>s</i>) <i>E</i>.')
y=para(y+8,'<b>Common replication.</b> Multiply every bin by exp(<i>s</i>). This preserves every simultaneous comparison <i>K</i> and has an inverse. The neighboring paths are (exp <i>s</i>, ε exp(<i>s</i>) <i>b</i>). Differentiating in ε gives <i>J</i> = <i>E</i>. Thus ∇<sub>V</sub>∇<sub>V</sub><i>J</i> = 0, but <i>R</i>(<i>J</i>, <i>V</i>)<i>V</i> = −<i>E</i>. These paths fail the free-fall equation.')
y=claim(y+14,'THE RECOVERY TEST','The primitive record and the initial data agree. Relative acceleration is one in the first family and zero in the second. Any question computed solely from that shared record must give the same answer in both. It cannot select the physical motion.',85)
y=heading(y+14,'What has been reconstructed')
y=para(y,'The unequal-pair count determines a Lorentzian form. Even that form is one observable among several. If <i>D</i> is the same mismatch matrix, summing squares of the four responses gives <i>D</i><super>T</super><i>D</i> with eigenvalues 9, 1, 1, 1. Both statistics use exactly the same primitive bits.')
y=para(y+8,'The normalized construction produces constant curvature. It has no independent directional vacuum tide. To make a physical theory, one must still identify the measured interval and the motion of a free probe. The calculations provide no empirical selection of either.',11,16.25,col=muted)
y=ref(y+12,'Jacobi fields   /   A Course in Riemannian Geometry, Lemma 8.1','https://www.maths.tcd.ie/~dwilkins/Courses/425/RiemGeom.pdf#page=61')
finish(4,y)
c.save()
