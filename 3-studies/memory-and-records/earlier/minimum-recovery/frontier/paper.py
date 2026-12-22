"""Vector research note. Run from this directory using ReportLab and DejaVu."""
from pathlib import Path
import os
from math import cos, sin, pi
from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics as met
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import Paragraph
from xml.sax.saxutils import escape

font_base = Path(os.environ.get("DEJAVU_DIR", str(Path.home()/".cache/codex-runtimes/codex-primary-runtime/dependencies/native/libreoffice-headless/libreoffice/LibreOfficeDev.app/Contents/Resources/fonts/truetype")))
for name, fname in [('S','Sans'),('B','Sans-Bold'),('R','Serif'),('I','Serif-Italic'),('C','SansMono')]:
    met.registerFont(TTFont(name,str(font_base/('DejaVu'+fname+'.ttf'))))
met.registerFontFamily('S',normal='S',bold='B',italic='I',boldItalic='B')
ink='#10283B'; mid='#425A6B'; blue='#2455BF'; teal='#007E79'; gold='#B34D20'; rule='#B5CBD3'; pale='#EFF6F6'; fog='#E6EDF7'
W,H=612,792
left=43; right=569; col=526
out=Path('output/pdf');out.mkdir(parents=True,exist_ok=True)
pdf=Canvas(str(out/'Obelisk-Thresholds.pdf'),pagesize=(W,H))
pdf.setTitle('Obelisk | When otherness composes')
pdf.setAuthor('Obelisk research notes')
pdf.setCreator('Obelisk')
pdf.setSubject('Parity, orthogonal comparison tables and composition thresholds')
def fill(color):pdf.setFillColor(HexColor(color))
def line(x,y,X,Y,color=rule,w=.65):
    pdf.setStrokeColor(HexColor(color));pdf.setLineWidth(w);pdf.line(x,y,X,Y)
def rect(x,y,w,h,color):
    fill(color);pdf.rect(x,y,w,h,stroke=0,fill=1)
def dot(x,y,r,color):
    fill(color);pdf.circle(x,y,r,fill=1,stroke=0)
def text(x,y,t,font='S',s=10,color=ink,align='left'):
    fill(color);pdf.setFont(font,s)
    w=met.stringWidth(t,font,s)
    xx=x-(w if align=='right' else w/2 if align=='center' else 0)
    if xx < 15 or xx+w>W-15: print('bounds',xx,xx+w,t)
    for c in set(t):
        if ord(c) not in met.getFont(font).face.charWidths:print('glyph',font,c,ord(c))
    pdf.drawString(xx,y,t)
def para(t,s=10.3,leading=15,after=8,color=ink,x=left,width=col):
    global y
    for c in set(t):
        if ord(c) not in met.getFont('S').face.charWidths:print('glyph',c,ord(c))
    p=Paragraph(escape(t),ParagraphStyle('p',fontName='S',fontSize=s,leading=leading,textColor=HexColor(color),splitLongWords=0))
    _,h=p.wrap(width,1000)
    p.drawOn(pdf,x,y-h);y-=h+after
def eq(t,s=13):
    global y
    rect(left,y-32,col,32,pale);rect(left,y-32,2.4,32,teal)
    text(W/2,y-21,t,'S',s,ink,'center');y-=42
def title(t,tag=''):
    global y
    y-=6;text(left,y-14,t,'R',15.2,blue)
    if tag:text(right,y-13,tag,'B',8,teal,'right')
    y-=23
def start(i,top,t):
    global y,page
    page=i
    text(left,754,'OBELISK    /    MATHEMATICAL NOTES','B',8.3,blue)
    text(right,754,top.upper(),'C',8.5,mid,'right')
    line(left,743,right,743)
    text(left,705,t,'R',25.5,ink);y=688
def end(t):
    print('page',page,'ends',round(y,1))
    line(left,48,right,48)
    text(left,31,t,'S',8.1,mid)
    text(right,31,'0'+str(page)+'   /   06','C',8.3,blue,'right')
    pdf.showPage()
def data(head,rows,at,dy=19):
    global y
    rect(left,y-dy,col,dy,ink)
    for h,x in zip(head,at):text(x,y-dy+6,h,'B',8.4,'#FFFFFF')
    y-=dy
    for j,row in enumerate(rows):
        if j%2==0:rect(left,y-dy,col,dy,pale)
        for t,x in zip(row,at):text(x,y-dy+6,t,'S',9.2,ink)
        y-=dy
    y-=8
def bits(x):return format(x,'03b')
def cube(cx,cy,scale,angle,elevation):
    a=angle*pi/180;e=elevation*pi/180
    pts=[]
    for i in range(8):
        u,v,w=[1 if k=='1' else -1 for k in bits(i)]
        s=w*cos(a)-u*sin(a)
        pts.append((cx+scale*(u*cos(a)+w*sin(a)),cy+scale*(v*cos(e)-s*sin(e)),v*sin(e)+s*cos(e)))
    return pts
def tetra(cy):
    pts=cube(169,cy,50,45,24)
    ids={0:1,3:2,5:33,6:34}
    for i in ids:
        for j in ids:
            if i<j:line(*pts[i][:2],*pts[j][:2],rule,1.1)
    for i in sorted(ids,key=lambda x:pts[x][2]):
        x,z,_=pts[i];color=gold if i==0 else blue
        for k in range(16):
            th=k*pi/8
            dot(x+20*cos(th),z+20*sin(th),1.8,color)
        dot(x,z,13.6,color)
        text(x,z-3.3,str(ids[i]),'B',9.8,'#FFFFFF','center')
    text(298,cy+59,'64 PROBES    /    PAIR 4, 39','B',8.4,teal)
    text(298,cy+29,'−h₁ + h₂ + h₃₃ + h₃₄','S',16)
    line(298,cy+21,477,cy+21,mid)
    text(385,cy+5,'2','S',11,ink,'center')
    text(298,cy-18,'Each vertex is a contributing row.','S',9.6)
    text(298,cy-33,'Each dot is one probe where that row','S',9.6)
    text(298,cy-48,'alone dissents after sign correction.','S',9.6)
    text(298,cy-68,'16 probes per vertex.','B',9.6,gold)

start(1,'01     /     The result','When otherness composes')
para('One question drives this note. If two objects answer differently, does some object already give precisely those differences as its answers? The answer can be decided without choosing a preferred parity.',11.4,16.6,7)
title('The Sign-Free Threshold Theorem','LEAN VERIFIED')
para('Let D be a nonempty finite symmetric table of bits, with n rows and columns indexed by the same objects. Self-comparisons are zero. Any two distinct rows agree on exactly half the probes. An edge is a pair with D(a,b) = 1.')
para('Code 0 as +1 and 1 as −1 to get the sign row h(a). For each edge compare the product f = h(a) h(b) with every candidate row hᵢ. Record its excess of matches over mismatches, divided by n.')
eq('cᵢ = (1/n) Σₜ f(t) hᵢ(t)                 L = Σᵢ |cᵢ|',14)
para('Every pair has a unique row representing its disagreement exactly if and only if every edge has L < 2. Equivalently, it suffices that fewer than four candidates have nonzero excess on each edge. Both strict thresholds are sharp.')
title('The Four-Witness Theorem','LEAN VERIFIED')
para('At L = 2 with a silent (all-zero) row, four coefficients survive. Three equal +1/2 and one equals −1/2. After reversing the negative row, exactly one of the four answers disagrees with f at each probe. Each row is the dissenter on exactly one quarter of the probes.')
tetra(y-90);y-=189
para('The fraction above equals the sign product of rows 4 and 39 in the twisted 64-profile example. Equivalently, a majority of rows 2, 33 and 34 recovers the missing answer on every probe. No single row does.',9.8,14.2,6,mid)
para('Scope. Pair balance and the threshold are mathematical conditions. Bare otherness alone does not impose either condition.',9.8,14.2,6,teal)
end('Gap.lean   /   Orientation.lean   /   Boundary.lean   /   Dissent.lean')

start(2,'02     /     Local proof','Why the first failure costs two')
title('The First Gap Theorem','LEAN VERIFIED')
para('Pair balance makes the sign rows an orthogonal basis. Expand f = h(a) h(b) as Σᵢ cᵢ hᵢ. Orthogonality gives Σᵢ cᵢ² = 1. If f is a row up to an overall sign, L = 1. Otherwise put aᵢ = |cᵢ| on the nonzero support and reverse each negative row. Let S(t) be the indices of corrected rows that disagree with f at t.')
eq('Σᵢ∈S(t) aᵢ = (L − 1)/2 = μ             for every probe t',12.3)
para('Indeed the signed sum of the weights at every probe is 1 after multiplying by f(t). Every supported row must disagree somewhere, so every weight is at most μ. Therefore 1 = Σᵢ aᵢ² ≤ μL. Solving gives L ≥ 2. Cauchy’s inequality gives L² ≤ the number of nonzero coefficients. At equality L = 2, every positive weight equals 1/2. Hence there are four, and every S(t) has one member.')
para('The fraction of probes on which corrected row i dissents is (1 − aᵢ)/2. At the boundary this is 1/4. With a silent row, evaluating f at its column gives Σᵢ cᵢ = 1. Consequently the four signs are three positive and one negative.')
title('The Orientation Theorem','LEAN VERIFIED')
para('Assume L < 2 on every edge. Then on an edge a,b we have h(a) h(b) = ±hᵢ. Here i cannot be b, since that would make row a constant, contradicting its different answers at a and b. Orthogonality against h(b) now gives Σₜ h(a,t) = 0.')
para('Every row with a neighbor is therefore balanced. If every row had a neighbor, the constant vector would be perpendicular to an entire basis. A silent row must exist. It is unique by pair balance. At its column all signs are +1. This forces the positive orientation of every product that is a row up to sign.')
title('The Edge Parity Theorem','LEAN VERIFIED')
para('To include nonedges, suppose a triple product has negative sum T. The three rows must be distinct and active, and no pair can be an edge. For three such rows, the number of probes with all three answers equal to one is (n − T)/8. Expand the product of their three indicator functions. The one-row and two-row terms vanish by balance.')
para('Pick one such probe w. The products of rows a and b separately with w exist, since both are edges to w. Their joint product stays unchanged. The new first row now sees c positively because it adds w’s one to a’s zero at c. That would put the same negative triple sum on an edge, impossible. Hence every coefficient is nonnegative. Since the coefficients and their squares both sum to one, exactly one equals one. The converse follows by direct expansion.')
end('Integer proofs use raw sums n cᵢ throughout. The displayed normalization only shortens the formulas.')

start(3,'03     /     Global proof','What survives a change of origin')
title('The Change of Origin Theorem','LEAN VERIFIED')
para('Choose a reference r. Record the parity of each triangle through it. Flipping any selection of row signs and the same column signs leaves this record unchanged.')
eq('Dʳ(x,y) = D(x,y) ⊕ D(x,r) ⊕ D(y,r)',13.5)
para('The reference is now silent. The new table retains pair balance, since row differences are preserved or complemented. A row representing x and y in this table represents the XOR of x, y and r in the original, up to one bit common to all probes. If composition works at r, two successive sums at r represent any triple. Naming any member of that triple as the next reference then gives binary composition there. Pair balance forbids duplicate or complementary rows, so the result is unique. The intrinsic operation takes three inputs. Fixing the third gives binary composition.')
title('The Four-Row Threshold Theorem','LEAN VERIFIED')
para('Row a qualifies as a partner of reference r when, for every b, fewer than four choices of c give a nonzero sum below. Include r itself among its partners.')
eq('Σₜ h(r,t) h(a,t) h(b,t) h(c,t)',14)
para('In the table based at r, this is precisely the test for whether a composes with every row. Each sum changes by at most a sign under a switch. It is enough to count the nonzero results.')
title('The One-Eighth Theorem','WRITTEN PROOF')
para('If a single reference has more than n/8 partners, every triple has a unique representative up to a constant bit. At exactly n/8 the conclusion can fail.')
para('Proof. Let A be the set of binary rows based at r, and K the set of words k with A ⊕ k = A. Since zero belongs to A, K is contained in A. It is a binary subspace. Its elements correspond precisely to partners. Write |K| = 2ᵈ and m = n/|K|. The set A is a union of m cosets of K.')
para('The sign matrix H is symmetric with H² = nI and trace n. Its eigenvalues are ±√n, so their multiplicity difference equals √n. Hence n is a square. If m < 8 its odd part is a square below eight, so m = 1, 2 or 4.')
para('The binary rank of Dʳ is at least log₂ n by distinctness and at most d + m − 1 by using one representative of each nonzero coset. It is even, since each nonzero alternating form splits off a two-dimensional nonsingular plane until only its radical remains. The lower bound is even and the upper bound exceeds it by at most one. The rank is exactly log₂ n. All words in the span occur. This proves closure.')
end('Anchor.lean   /   Orthogonal.lean   /   Partners.lean   /   kernel.py')

start(4,'04     /     Sharpness','Eight partners can still fail')
title('The Switched Block Theorem','WRITTEN PROOF  +  EXACT CHECKS')
para('Take m = 2ʳ with r ≥ 3, and label the m² objects by pairs of r-bit words (x,y). The dot products below are binary. Add one symmetric alteration, affecting just the two indicated blocks. For the display, take three-bit words so that m = 8.')
eq('D((x,y),(u,v)) = x·v ⊕ y·u ⊕ [ {y,v} = {3,5} ]',12.6)
cy=y-84
p=cube(166,cy,51,63,20)
for i in range(8):
    for j in range(i):
        if (i^j) in (1,2,4):line(*p[i][:2],*p[j][:2],rule,1.05)
line(*p[3][:2],*p[5][:2],gold,1.5)
for i in sorted(range(8),key=lambda k:p[k][2]):
    x,z,_=p[i]
    colr=blue if i==0 else gold if i in (3,5) else mid
    dot(x,z,12,colr)
    text(x,z-2.9,bits(i),'C',8.8,'#FFFFFF','center')
text(296,cy+53,'ONE VERTEX PER SECOND WORD','B',8.1,mid)
for i,(lab,s,colr) in enumerate([('000','8 universal rows',blue),('011, 101','The two affected labels',gold),('Other','5 remaining groups of 8',mid)]):
    text(296,cy+23-23*i,lab,'C',9.5,colr)
    text(361,cy+23-23*i,s,'S',9.5,ink)
text(296,cy-51,'Cube edges change one bit of y.','S',9.3,mid)
text(296,cy-65,'The orange diagonal marks the switch.','S',9.3,mid)
y-=175
para('Pair balance survives. For two labels with different second words, summing signs over u cancels. For the same second word, summing over v cancels. The all-zero label is silent.')
para('For a proposed composition, comparing coefficients of u forces the candidate’s second word to be the XOR of the two input words. The remaining correction lives on v = 3,5. It cannot be a nonzero linear form, which has weight m/2 ≥ 4. Thus the sum fails exactly when three distinct nonzero second words y, z and y ⊕ z contain 3 or 5. Only y = 0 works with every partner, giving precisely m universal rows.')
title('The Vanishing Failure Theorem','WRITTEN PROOF  +  EXACT CHECKS')
para('Each exceptional word lies in (m − 2)/2 such triples. One contains both. Their union has m − 3 triples, each accounting for three pairs of second words. Half the m² choices of first words give a positive edge. The failure fraction among all positive edges is therefore 6(m − 3)/(m² − 1), which tends to zero.')
data(['Profiles','Universal rows','Failed positive pairs','Success'],[
    ('64','8','480 of 1,008','52.38%'),
    ('256','16','4,992 of 16,320','69.41%'),
    ('1,048,576','1,024','1,605,894,144 of 274,877,644,800','99.42%')],[51,135,254,503],19)
para('The large example is computed by multiplicity over second-word pairs.',9.4,13,0,mid)
end('The switched table here is different from the twisted table on page 1. Both have 64 profiles.')

start(5,'05     /     Classification','The next possible failures')
title('The Low Spectrum Theorem','WRITTEN PROOF')
para('For any product f that is no signed row, the only possible values through L = 5/2 are 2, 7/3 and 5/2. This classification uses only the orthogonal sign basis. The displayed smallest examples concern symmetric zero-diagonal tables with silence.')
data(['L','Nonzero coefficient magnitudes','First example','Positive pair'],[
    ('2','4 halves','64','4, 39'),
    ('7/3','1 two-thirds and 5 thirds','144','12, 13'),
    ('5/2','1 three-quarters and 7 quarters','64','10, 16'),
    ('5/2','3 halves and 4 quarters','64','10, 16')],[52,107,357,466],20)
para('Use the weights and dissent sets of page 2. Over the uniform list of probes, weight u dissents with frequency (1 − u)/2. For weights u and v at distinct indices, simultaneous dissent has frequency (1 − u − v)/4 by expanding their two dissent indicators and using orthogonality. Thus u + v equals 1 or is at most μ, the total dissent weight per probe.',10,14,6)
para('Assume μ ≤ 3/4. Let a ≥ b be the two largest weights. If a + b ≤ μ and a ≤ μ/2, the sum of squares is at most μL/2 < 1. For a > μ/2 it is at most a² + (μ − a)(L − a), which differs from μL/2 by (a − μ/2)(2a − L) ≤ 0. Thus a + b = 1. In particular 1/4 ≤ b ≤ 1/2.',10,14,6)
para('After removing a, let k count all copies of b. Every residual weight is at most δ = μ − a. Put R = 2 − (k + 1)b. The residual squared sum is bR, the residual sum is R + 2δ, and bR ≤ δ(R + 2δ). Hence 0 ≤ R ≤ 2δ²/(1 − μ) ≤ 1/2. This forces k ≥ 2.',10,14,6)
para('If b = 1/2 then R = (3 − k)/2. Three copies after a exhaust the square sum, giving L = 2. Two force equality in the bound, μ = 3/4 and four remaining quarters. If b = 1/4 then a = μ = 3/4 and δ = 0, forcing seven quarters after a.',10,14,6)
para('In the remaining range, the two copies of b force 2b ≤ μ, so b ≤ 3/8, δ ≤ 1/8 and R ≤ 1/8. Consequently k ≥ 4. Each probe can have at most two dissenting copies of b, and none when a dissents. Averaging gives k(1 − b) ≤ 2(2 − b), whence k ≤ 5.',10,14,6)
para('If k = 4 then b = 3/8 by the bound on R. The frequency of neither a nor any b dissenting would be 1 − b/2 − 4(1 − b)/2 + 6(1 − 2b)/4 < 0, impossible. If k = 5, the average forces b ≥ 1/3 and R ≥ 0 forces b ≤ 1/3. Thus R = 0 and L = 7/3. This exhausts the cases.',10,14,6)
y-=22
text(left,y,'ALL POSSIBLE VALUES UP TO 5/2','B',8.3,mid)
y-=37
line(58,y,554,y,rule,1.4)
for value,lab,card in [(1,'1','one row'),(2,'2','4 rows'),(7/3,'7/3','6 rows'),(5/2,'5/2','7 or 8')]:
    x=58+(value-1)*496/1.5
    dot(x,y,4.6,blue if value==1 else gold)
    text(x,y+11,lab,'B',10,ink,'center')
    text(x,y-18,card,'S',8.4,mid,'center')
y-=30
end('The two 64-profile examples at 5/2 use different tables. The endpoint patterns are verified in second.py.')

start(6,'06     /     Evidence','How to check the thresholds')
title('The Order Divisibility Theorem','WRITTEN PROOF')
para('In a table with silence, a fractional nonzero coefficient involves three distinct active rows. For a triple with raw sum T = n cᵢ, each even corner of its response cube occurs (n + T)/8 times and each odd corner (n − T)/8 times. This follows by expanding the three bit indicators. Hence 8 divides n ± T.')
para('A half forces 16 to divide n. A two-thirds coefficient forces 24 to divide n, hence 144 divides the square n. A quarter forces 32 to divide n, hence 64 divides the square n. The only smaller square multiple of 16 below 64 is 16. The order-16 exclusion uses the earlier classification of silent balanced tables, restated in the proof package.')
title('Exact witnesses','COMPUTED')
para('For the example on page 1, label a row by the two three-bit words (u,v) encoded as 8u + v. Let π cycle 1 to 2 to 3 to 1 and fix the other words. Define g(u,v) = u·π(v) over the binary field. The entry at p,q is g(p) ⊕ g(q) ⊕ g(p ⊕ q). All 2,016 distinct pairs were tested, including the 1,440 missing sums.')
para('The next constructions use square sign matrices Kᵢ of order d with orthogonal rows, first column positive and K₀ having a positive first row. Use d = 12 for 144 profiles or d = 8 for 64. The full table is determined by')
eq('H[(i,j),(p,q)] = Kᵢ[j,p] Kₚ[q,i]',13.5)
para('This is symmetric with diagonal +1. For different first indices the inner product vanishes after summing over q. For equal first indices it vanishes over p for different rows. The exact column permutations and the twelve-row seed are in second.py.')
title('Verification record')
data(['Evidence','Scope'],[
    ('11 Lean modules','4 dependencies and 7 new modules, warnings as errors'),
    ('62,052 distinct pair instances','10 labeled tables, all unordered pairs in each'),
    ('64 block alterations','Exhaustive within the six specified switch positions'),
    ('Written proofs','Global one-eighth bound, larger gaps and minimum orders')],[51,229],21)
para('Run bash check.sh with the path to a Lean 4.36 project containing built Mathlib. The package includes the sources, finite checks and expected logs. All claims concern comparison tables. No probability law or physical dynamics is assumed.',9.9,14.3,4,mid)
end('Obelisk    /    December 2026                                          Proof sources and independent counts accompany this note.')
pdf.save()
