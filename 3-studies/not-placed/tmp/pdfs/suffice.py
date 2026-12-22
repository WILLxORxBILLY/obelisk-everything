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
c=Canvas('output/pdf/Obelisk-Comparison-Sufficiency.pdf',pagesize=(W,H))
c.setTitle('Which comparisons suffice? | Obelisk')
c.setAuthor('Obelisk')
c.setSubject('Four-rule experiments, three balanced references and two clocks for motion')
ink=C('#162937'); ac=C('#006B64'); muted=C('#475F6B'); rule=C('#BBCECD'); tint=C('#EFF6F4')
x=57; right=W-x; width=right-x
def line(y,x1=x,x2=right,color=rule,th=.65):
 c.setStrokeColor(color); c.setLineWidth(th); c.line(x1,H-y,x2,H-y)
def lab(a,y,txt,size=9.2,font='AB',color=ac,align='left'):
 c.setFillColor(color);c.setFont(font,size)
 {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[align](a,H-y,txt)
def style(s):
 s=re.sub(r'([⊥⊢∧∈⇔⊕∀→∃∉ℕ≥⊆∞₀₁₂₃₄₅₆₇₈₉∑≤∧∇∂⋅√≠∏×ℝ∇∇∥↦]+)',r'<font name="M">\1</font>',s)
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
page(1,'Which comparisons suffice?')
y=para(110,'Obelisk’s two named exchanges leave a disagreement rate hidden. One four-cycle makes it recoverable. The recovered rate supplies a second way to measure time, with different predictions for free motion.',12.05,17.45,col=muted)
y=heading(y+13,'The observable')
y=para(y,'A bag <i>p</i> counts the Boolean rules 00, 01, 10 and 11. Write <i>t</i> for its total and <i>s</i> for the total of another bag <i>q</i>. The count <i>Q</i>(<i>p</i>) = <i>t</i>² − ∑<sub>i</sub> <i>p</i>_i² counts ordered pairs with different labels. The within-bag disagreement rate and the earlier comparison score are')
y=eq(y+5,'<i>m</i>(<i>p</i>) = <i>Q</i>(<i>p</i>)/<i>t</i>²,               <i>K</i>(<i>p</i>, <i>q</i>) = 1 + 2<i>Q</i>(<i>p</i> − <i>q</i>)/(3<i>ts</i>).',14,22)
y=claim(y+12,'THEOREM 1   /   IDENTIFIED RELABELINGS','Given the scores between a bag and its identified relabelings by a group <i>G</i>, one can recover <i>m</i> for every positive bag exactly when every label can reach every other label under <i>G</i>.',72)
y=para(y+12,'<b>Proof.</b> Write <i>r</i> = <i>p</i>/<i>t</i>. For a permutation σ the score is 1 − (2/3)|<i>r</i> − σ<i>r</i>|². If the action is transitive, averaging σ<i>r</i> gives the uniform distribution. The average score is therefore 4<i>m</i>/3. Otherwise a nonuniform distribution constant on each orbit has all scores one, just like a uniform distribution. Their rates differ.')
y=heading(y+13,'What Obelisk actually supplies')
y=para(y,'The named exchanges swap 01 with 10 and 00 with 11. They fix both (5, 1, 1, 5) and (3, 3, 3, 3), whose rates are 23/36 and 3/4. The repository also constructs all six four-cycles. For any one of them, <i>C</i>, the scores at <i>C</i> and its inverse coincide. The average becomes')
y=eq(y+6,'<i>m</i>(<i>p</i>) = (3/16) [1 + 2<i>K</i>(<i>p</i>, <i>Cp</i>) + <i>K</i>(<i>p</i>, <i>C</i>²<i>p</i>)].',14.4,23)
y=para(y+6,'<b>Two direct scores are minimal.</b> One permutation has either multiple orbits or a single four-cycle. In cyclic order, (4, 2, 4, 2) and (5, 3, 1, 3) have the same score against that cycle and different rates. This bound counts fixed, unmixed permutation probes.')
y=para(y+9,'The probes can be local in the real extension. Replacing σ<i>p</i> by (1 − <i>h</i>)<i>p</i> + <i>h</i>σ<i>p</i> multiplies the score deficit by <i>h</i>². A known nonzero mixing fraction lets us undo this factor. Identifying which operation produced the second bag is extra information.',10.95,16.3,col=muted)
y=para(y+8,'Allowing a marked mixture of all four cyclic images changes the minimum. Their average <i>u</i> has equal counts. A single score gives <i>m</i> = (3/4)[2<i>K</i>(<i>p</i>, <i>u</i>) − 1]. This requires access to that mixture. The rule algebra alone makes no claim about its physical availability.',10.95,16.3,col=muted)
finish(1,y)

page(2,'Three ties recover the rate')
y=para(110,'There is another experiment when relabelings are unavailable. Mark three reference bags whose internal pairs split equally between agreement and disagreement. We do not need their counts or a record of how they were made.',11.9,17.5,col=muted)
y=claim(y+13,'THEOREM 2   /   FIXED REFERENCES','Let the three marked ties have successive scores 7/6 and 7/6, and outer score 7/4. If a probe scores <i>x</i>, <i>y</i>, <i>z</i> against them in order, its exact rate is',68)
y=eq(y+6,'<i>m</i> = [9(<i>x</i> + <i>z</i> − 2<i>y</i>)² − (<i>z</i> − <i>x</i>)²] / 2.',15.3,25)
y=para(y+6,'For example, take (12, 4, 1, 1), twice that bag, and four times that bag. The first two probes below are exchanged by local reversal. Each scores one against the first reference, yet their rates lie on opposite sides of 1/2. The last two probes agree even on the first two scores.')
y+=11
cols=[x+5,x+157,x+228,x+300,x+414]
line(y,color=ac)
for a,t in zip(cols,['PROBE COUNTS','FIRST','MIDDLE','LAST','RATE']):lab(a,y+15,t,8.7)
y+=22;line(y)
for row in [('(30, 4, 1, 1)','1','35/36','29/24','7/24'),('(6, 4, 1, 1)','1','49/36','55/24','5/8'),('(13, 13, 12, 12)','41/27','17/18','2261/2700','937/1250'),('(15, 17, 2, 20)','41/27','17/18','89/108','37/54')]:
 for a,t in zip(cols,row):lab(a,y+16,t,10.9,'G',ink)
 y+=22;line(y)
y=heading(y+15,'The coordinates used in the proof')
y=para(y,'Write <i>Z</i> for the three differences between pair totals, each divided by (√3)<i>t</i>. For (a, b, c, d) the first difference is a + b − c − d, with the other two obtained by pairing a with c or d. Put <i>f</i> = 4<i>m</i>/3 = 1 − |<i>Z</i>|². The following lift factors the comparison score.')
y=eq(y+6,'<i>P</i> = (1/<i>t</i>, <i>Z</i>, −<i>tf</i>),       <i>B</i>((<i>u</i>, <i>Z</i>, <i>w</i>), (<i>v</i>, <i>Y</i>, <i>r</i>)) = <i>Z</i> ⋅ <i>Y</i> − (<i>ur</i> + <i>vw</i>)/2.',12.75,22)
y=para(y+6,'Expansion gives <i>B</i>(<i>P</i>, <i>P</i>) = 1 and <i>B</i>(<i>P</i>, <i>L</i>) = <i>K</i>(<i>p</i>, <i>q</i>) for the lift <i>L</i> of <i>q</i>. The positive real bags form an open part of this quadric. At a tie, <i>f</i> = 2/3.')
y=para(y+10,'The theorem assumes exact tie certification and exact pair scores. A negative answer to a strict majority question also permits rates below half. It cannot certify a tie by itself.',10.95,16.25,col=muted)
y=para(y+8,'Local versions exist near every interior tie. For adjacent scores 1 + δ with δ &gt; 0, require an outer score 1 + 4δ + 3δ². Taking δ arbitrarily small brings all three references together. The exact formula in the proof package changes with δ.',10.95,16.25,col=muted)
finish(2,y)
page(3,'Why the calibration works')
y=para(110,'The scores must certify that the three references differ only in scale. Otherwise the example on page 2 would prove a formula only for specially prepared copies.',11.9,17.4,col=muted)
y=heading(y+12,'The three scores force alignment')
y=para(y,'At a tie write <i>Z</i> = <i>n</i>/√3 for a unit vector <i>n</i>, and τ = log(<i>t</i>√(2/3)). Then <i>K</i> = (2/3) cosh(Δτ) + (1/3) <i>n</i> ⋅ <i>n</i>′. For a pair define <i>A</i> = sinh(|Δτ|/2) and <i>D</i> = |<i>n</i> − <i>n</i>′|/(2√2). This gives')
y=eq(y+4,'3(<i>K</i> − 1)/4 = <i>A</i>² − <i>D</i>².',14,22)
y=para(y+5,'For the two adjacent pairs let (<i>A</i>, <i>D</i>) be (<i>a</i>, <i>b</i>) and (<i>c</i>, <i>d</i>). Thus <i>a</i>² − <i>b</i>² = <i>c</i>² − <i>d</i>² = <i>h</i> = 1/8. The outer chord <i>s</i> satisfies |<i>b</i> − <i>d</i>| ≤ <i>s</i> ≤ <i>b</i> + <i>d</i>. Set <i>u</i> = √(1 + <i>a</i>²), <i>v</i> = √(1 + <i>c</i>²). Squaring gives <i>ac</i> ≥ <i>h</i> + <i>bd</i> and <i>uv</i> ≥ 1 + <i>ac</i>.')
y=para(y+6,'If both outer τ values lie on the same side of the middle, the outer <i>A</i>² is (<i>av</i> − <i>cu</i>)² ≤ (<i>a</i> − <i>c</i>)² ≤ <i>s</i>². The outer score would be at most one. On opposite sides the addition formula instead gives')
y=eq(y+5,'(<i>av</i> + <i>cu</i>)² − <i>s</i>² ≥ (<i>a</i> + <i>c</i>)² + 4<i>a</i>²<i>c</i>² − (<i>b</i> + <i>d</i>)² ≥ 4<i>h</i> + 4(<i>h</i> + <i>b</i>²)(<i>h</i> + <i>d</i>²).',12.4,22)
y=para(y+5,'The outer score 7/4 gives exactly 4<i>h</i>(1 + <i>h</i>) on the left. Hence <i>b</i> = <i>d</i> = 0. All directions coincide. The adjacent scale ratio is two since cosh(Δτ) = 5/4.')
y=heading(y+12,'Read the hidden rate')
y=para(y,'For probe total <i>t</i> and middle total <i>s</i>, its score against scale <i>r</i> times the middle bag is <i>Ar</i> + <i>B</i>/<i>r</i> + <i>J</i>, where <i>A</i> = <i>s</i>/(3<i>t</i>), <i>B</i> = <i>tf</i>/(2<i>s</i>) and <i>J</i> is the dot product of the middle coordinates. At scales 1/2, 1, 2 the three measured values give')
y=eq(y+4,'<i>A</i> + <i>B</i> = 2(<i>x</i> + <i>z</i> − 2<i>y</i>),        <i>A</i> − <i>B</i> = 2(<i>z</i> − <i>x</i>)/3.',13.3,22)
y=para(y+5,'Subtract the squares to get 4<i>AB</i>. Since <i>m</i> = 9<i>AB</i>/2, this proves the page 2 formula. Reversing the order of the outer samples changes only the sign of the second expression.')
y=heading(y+12,'Why two fixed ties cannot suffice')
y=para(y,'Let <i>L</i> span the reference lifts and Π project onto the first and last coordinates. Then <i>f</i> = <i>B</i>(Π<i>P</i>, <i>P</i>). If the scores determined <i>f</i> on an open set, its derivative would vanish along every variation at fixed scores and unit norm. At <i>P</i> outside <i>L</i>, these variations fill the orthogonal complement of <i>L</i> + span(<i>P</i>). Thus Π<i>P</i> ∈ <i>L</i> + span(<i>P</i>).',10.95,16.15)
y=para(y+6,'This dependence holds throughout the ambient space by homogeneity and polynomial identities. Replacing <i>P</i> by <i>P</i> + <i>l</i> for <i>l</i> in <i>L</i> then forces Π<i>L</i> to lie in <i>L</i>. On the quotient every vector is an eigenvector. The projection acts as zero or identity, so <i>L</i> contains the two outer axes or all three middle axes. Two ties can do neither.',10.95,16.15)
finish(3,y)
page(4,'The clock still needs a physical test')
y=para(110,'Once the rate is recovered, the same comparisons support two distinct clocks. One counts all possible pairs in a bag. The other counts only pairs that actually disagree.',12.05,17.45,col=muted)
y=heading(y+13,'Two ways to normalize the same change')
y=para(y,'For positive bags define <i>K</i>₀ = <i>K</i> and <i>K</i>₁ by the formulas below. Both start with the same signed change. Their denominators use total counts and unequal-pair counts respectively.')
y=eq(y+6,'<i>K</i>₀ − 1 = 2<i>Q</i>(<i>p</i> − <i>q</i>)/(3<i>ts</i>),        <i>K</i>₁ − 1 = <i>Q</i>(<i>p</i> − <i>q</i>)/(2√(<i>Q</i>(<i>p</i>)<i>Q</i>(<i>q</i>))).',12.9,22)
y=para(y+6,'Both are symmetric under exchange of the bags and unchanged by common replication or simultaneous relabeling. Put <i>X</i> = <i>tZ</i> and η = −<i>dt</i>² + |<i>dX</i>|². The second-order parts of 2(1 − <i>K</i>₀) and 2(1 − <i>K</i>₁) give the two metrics')
y=eq(y+6,'<i>g</i>₀ = η/<i>t</i>²,            <i>g</i>₁ = η/(<i>t</i>² − |<i>X</i>|²) = <i>g</i>₀/<i>f</i>.',14.1,23)
y=heading(y+13,'The rival motion follows from the second clock')
y=para(y,'Write (<i>t</i>, <i>X</i>) = exp(ρ)<i>U</i>, where η(<i>U</i>, <i>U</i>) = −1. Then η(<i>U</i>, <i>dU</i>) = 0 and <i>g</i>₁ = −<i>dρ</i>² + η(<i>dU</i>, <i>dU</i>). Replicating every count by exp(<i>s</i>) translates ρ by <i>s</i> and leaves <i>U</i> fixed. It is therefore an affine geodesic of <i>g</i>₁.')
y=para(y+8,'More generally take <i>g</i><sub>λ</sub> = <i>f</i><super>−λ</super><i>g</i>₀. Write <i>W</i> = −grad<sub>0</sub>(log <i>f</i>)/2. For the same paths measured at constant <i>g</i>₀ speed, the connection change gives the earlier family of accelerations')
y=eq(y+6,'∇<super>0</super><sub>V</sub><i>V</i> = λ [<i>g</i>₀(<i>V</i>, <i>V</i>) <i>W</i> − <i>g</i>₀(<i>V</i>, <i>W</i>) <i>V</i>].',14.1,23)
y=para(y+7,'The affine parameter of <i>g</i><sub>λ</sub> satisfies <i>dτ</i>/<i>ds</i> = <i>f</i><super>−λ/2</super> up to a constant factor. Both clocks give the same unparametrized light paths. Their predictions for massive probes can differ.')
y=heading(y+13,'One ratio that distinguishes the clocks')
y=para(y,'Prescribe the same increase in log total for two fixed compositions. Choose a balanced reference with <i>m</i> = 1/2 and a uniform bag with <i>m</i> = 3/4. Along replication, <i>f</i> is constant and the squared speed in <i>g</i>₀ is −<i>f</i>. The elapsed-time ratio, balanced over uniform, is')
y=eq(y+5,'<i>R</i> = (2/3)<super>(1−λ)/2</super>.',14.8,23)
y=claim(y+11,'A CONDITIONAL PREDICTION','The first clock predicts √(2/3), about 0.816. The second predicts 1. Deciding between them requires an independent time reading and a physical realization of the prescribed paths. No such reading enters the comparison algebra.',85)
finish(4,y)
c.save()
