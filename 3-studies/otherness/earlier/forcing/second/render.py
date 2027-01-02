"""Typeset the four-page reference with ReportLab and DejaVu fonts.
Pass an output path. Set DEJAVU_DIR if the fonts are not installed locally.
"""
import os
import sys
from pathlib import Path
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor as C
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.utils import simpleSplit

fonts = [
    Path(os.environ.get("DEJAVU_DIR", ".")),
    Path("/usr/share/fonts/truetype/dejavu"),
    Path.home() / "Library/Fonts",
    Path.home() / ".cache/codex-runtimes/codex-primary-runtime/dependencies/native/libreoffice-headless/libreoffice/LibreOfficeDev.app/Contents/Resources/fonts/truetype",
]
for key, name in {"s":"Sans","b":"Sans-Bold","m":"SansMono","r":"Serif",
                  "i":"Serif-Italic","k":"Serif-Bold"}.items():
    path = next(p / ("DejaVu" + name + ".ttf") for p in fonts if
                (p / ("DejaVu" + name + ".ttf")).is_file())
    fm.registerFont(TTFont(key, str(path)))

W,H = 612,792
L,R = 48,564
out = Path(sys.argv[1] if len(sys.argv)>1 else "Charge-from-comparison.pdf")
out.parent.mkdir(parents=True, exist_ok=True)
c = canvas.Canvas(str(out), pagesize=(W,H), invariant=1)
c.setTitle("Charge from comparison | Obelisk")
c.setAuthor("Obelisk research")
ink, teal, brown = "#11283B","#006D68","#A04425"
muted, rule, pale, bg = "#485F6C","#C8D5D4","#E7F3EF","#FBFAF6"
def text(x,y,s,font="s",size=10.4,col=ink,align="left",width=None):
    w=fm.stringWidth(s,font,size)
    if width is not None and w>width+0.3:
        print("overflow",round(w-width,1),s)
    c.setFillColor(C(col))
    c.setFont(font,size)
    draw={"left":c.drawString,"right":c.drawRightString,"center":c.drawCentredString}[align]
    draw(x,H-y,s)

def box(x,y,w,h,col):
    c.setFillColor(C(col))
    c.rect(x,H-y-h,w,h,fill=1,stroke=0)
def line(y,x=L,end=R,col=rule,lw=0.65):
    c.setStrokeColor(C(col))
    c.setLineWidth(lw)
    c.line(x,H-y,end,H-y)
def body(y,s,x=L,w=R-L,size=10.6,lead=15.8,limit=None,col=ink,font="s"):
    lines=simpleSplit(s,font,size,w)
    for j,row in enumerate(lines):
        text(x,y+j*lead,row,font,size,col,width=w)
    end=y+lead*(len(lines)-1)
    if limit and end>limit: print("vertical",end-limit,s[:60])
    return end
def topic(y,n,title):
    text(L,y,n,"b",9,teal)
    text(L+30,y,title,"b",12.6,ink)
def equation(y,s,h=47,size=15):
    box(L,y,R-L,h,pale)
    box(L,y,2,h,teal)
    text(W/2,y+h/2+size*.33,s,"r",size,teal,"center",R-L-18)
def start(n,label,title,summary):
    box(0,0,W,H,bg)
    box(L,30,14,3,teal)
    text(L+21,35,"OBELISK    /    RESEARCH NOTES","b",8.2,teal)
    text(R,35,label.upper(),"b",8.2,muted,"right")
    line(48)
    text(L,94,title,"r",28,ink,width=R-L)
    body(122,summary,size=12.4,lead=18.4,col=muted,font="r",limit=161)
    text(L,765,"SECOND-ORDER DISTINCTIONS     /     12 DEC 2026","b",7.9,muted)
    text(R,765,f"0{n}    /    04","m",8.7,teal,"right")
    line(744)
def section(y,k,s):
    text(L,y,k,"b",8.5,brown)
    body(y+19,s,size=10.2,lead=14.5,limit=730)
def table(y,heads,rows,widths,row=27,mono=(),emph=(),x=L,fs=10):
    w=sum(widths)
    box(x,y,w,23,ink)
    for i,values in enumerate([heads]+rows):
        off=x
        bline=y+15.3 if i==0 else y+23+row*(i-1)+row/2+3.7
        if i>0:
            if i%2==0: box(x,y+23+row*(i-1),w,row,"#EFF3F0")
            line(y+23+row*i,x,x+w)
        for j,(value,span) in enumerate(zip(values,widths)):
            face="b" if not i or j in emph else "m" if j in mono else "s"
            col="#FFFFFF" if not i else teal if j in emph else ink
            text(off+9,bline,value,face,8.5 if not i else fs,col,width=span-13)
            off+=span

start(1,"Combinatorics  /  Symmetry","Charge from comparison",
      "Two distinctions can agree, overlap or be disjoint. Comparing these three outcomes gives exactly the four charges of Obelisk v6.")
topic(182,"01","What survives renaming")
body(205,"A distinction is an unordered pair of different ports. Assume every such pair is available and that two disjoint pairs exist. Hold one pair R = {a,b} fixed. Write ab for {a,b}, and take c and d outside R and distinct.",limit=241)
table(258,["Label","Relation to R","Example","Shared ports"],[
    ["I","Identical","ab","a and b"],["O","Overlapping","ac","a"],["D","Disjoint","cd","none"]],
    [74,181,116,145],row=28,emph=(0,),mono=(2,))
body(389,"Renaming ports preserves which endpoints coincide. Conversely, two comparisons of the same kind admit a matching of their endpoints that extends to a permutation of all ports. These are exactly the three classes, even in an infinite population.",limit=426)
topic(463,"02","Compare the outcomes")
body(486,"Ask which class labels apply to exactly one of the two observations. A repeat records the empty set. A change records the two different labels, in either order.",limit=509)
equation(528,"Δ(r, s) = {r} △ {s}")
body(599,"The symbol △ keeps elements present on only one side. This choice forgets direction and identifies all unchanged comparisons. It yields ∅, {I,O}, {O,D} and {D,I}.",limit=625)
section(661,"RUNNING EXAMPLE","Against R = ab, the observations ab, ac, cd give I, O, D. The changes are {I,O} and {O,D}. The end-to-end change is {I,D}. The middle label O cancels because it changes twice.")
c.showPage()

start(2,"Logic  /  Category theory","Why the product is unique",
      "Join two changes through a common observation. Require the result to report exactly what changed between the endpoints.")
topic(180,"03","Logic of comparison")
body(203,"For each label t ask whether the current answer is t. Let pₜ(r) be the truth value of r = t. Membership of t in a change is the exclusive OR of two answers.",limit=226)
equation(245,"[t ∈ Δ(r, s)] = pₜ(r) ⊕ pₜ(s)")
body(315,"In a chain r, s, t the test on the middle answer occurs twice and cancels. This argument works separately for each test. Thus symmetric difference implements the endpoint rule.",limit=351)
topic(383,"04","Composition of arrows")
body(406,"Take one arrow r → s for each ordered pair of labels. Its value is Δ(r, s). A composable pair of arrows must satisfy the equation below. This is the composition law of a functor from the pair groupoid to the one-object group of charges.",limit=444)
equation(462,"Δ(r, s)  +  Δ(s, t)  =  Δ(r, t)")
body(533,"Every pair of nonempty changes shares a label because each uses two of the three labels. Place a shared label in the middle. A repeat handles the empty change. Thus every ordered pair of charges occurs in a chain. The equation fixes all 16 products.",limit=574)
body(609,"For I → O → D, both appearances of O cancel. Hence {I,O} + {O,D} = {I,D}. With four labels, two disjoint changes would have no common middle.",limit=637)
section(669,"WHY THE FIRST COMPARISON ALONE IS INSUFFICIENT","In ab → bc → ab, ab → bc → ac and ab → bc → cd, the successive relations are O, O. The outside relations are I, O and D. No single product on the raw relation labels can give all three answers.")
c.showPage()

start(3,"Algebra  /  Information theory","Two bits and a pairing",
      "A change flips either zero or two tests. This gives a binary even-parity code, with symmetric difference as addition.")
topic(178,"05","The algebra and its encoding")
body(201,"Use bit order I, O, D. The O bit is the exclusive OR of the I and D bits. Keeping D and I in that order gives the v6 encoding below. The assignment of names is a convention.",limit=237)
table(248,["Change","Test bits","v6 bits","Charge","v6 name"],[
    ["∅","000","00","0","neither"],["{I,O}","110","01","X","isn’t"],
    ["{O,D}","011","10","Z","is"],["{D,I}","101","11","XZ","both"]],
    [102,90,90,108,126],row=24.5,mono=(1,2),emph=(3,))
body(393,"Two bits distinguish four possible changes and one bit cannot. Addition is bitwise XOR. In the example, 110 ⊕ 011 = 101. The same equation in v6 is X + Z = XZ.",limit=416)
topic(451,"06","Otherness asks whether exactly one test is shared")
body(474,"Let B(u,v) be the parity of the intersection. For u = (a,b) and v = (c,d) in v6 bits, B(u,v) equals ad ⊕ bc. It is true exactly for distinct active changes.",limit=512)
for x,title,header,values in [
    (L,"FUSION", "+",["0 X Z XZ","X 0 XZ Z","Z XZ 0 X","XZ Z X 0"]),
    (321,"OTHERNESS", "B",["0 0 0 0","0 0 1 1","0 1 0 1","0 1 1 0"])]:
    text(x,533,title,"b",8.6,teal)
    table(542,[header,"0","X","Z","XZ"],[[k]+r.split() for k,r in zip(["0","X","Z","XZ"],values)],
          [48,48,48,48,51],row=20,mono=(1,2,3,4),emph=(0,),x=x,fs=9.4)
body(678,"Each charge cancels itself, so the group is the Klein four-group. The pairing separates the charges. Reading the X and Z columns alone distinguishes all four rows.",size=10.4,limit=727)
c.showPage()

start(4,"Quantum information  /  Verification","The quantum representation",
      "The same overlap test decides whether two representatives commute or anticommute. A choice of phases also records which changes are active.")
topic(180,"07","One explicit matrix representation")
body(203,"Let X, Y and Z on the right denote the usual Pauli matrices, and let i be the imaginary unit. Choose representatives L for each charge.",limit=226)
equation(241,"L(0) = Id       L(X) = iX       L(Z) = iZ       L(XZ) = iY",size=13.6)
body(313,"Multiplication up to sign gives fusion. In the running example, (iX)(iZ) = iY and (iZ)(iX) = −iY. Reversing the factors detects the one shared class, O.",limit=348)
box(L,365,R-L,47,pale)
box(L,365,2,47,teal)
comm = [("L(u)L(v) = (−1)",15.4,394),("B(u,v)",10.3,386),(" L(v)L(u)",15.4,394)]
at = W/2-sum(fm.stringWidth(st,"r",sz) for st,sz,_ in comm)/2
for st,sz,yy in comm:
    text(at,yy,st,"r",sz,teal)
    at+=fm.stringWidth(st,"r",sz)
topic(446,"08","What fixes the square sign")
body(469,"Let q(u) be 1 for a change and 0 for a repeat. Each nonidentity representative squares to −Id. This q matches qCone in v6 and recovers the pairing through",limit=502)
equation(517,"B(u,v) = q(u + v) ⊕ q(u) ⊕ q(v)",h=40,size=14)
body(581,"Four functions satisfy this equation. Only qCone treats the three active changes alike. That extra symmetry exchanges the roles of whole changes. A renaming of ports leaves I, O and D individually fixed.",limit=620)
body(646,"The matrix realization adds a phase convention. The argument supplies no state, dynamics or measurement probabilities.",limit=670)
line(687)
text(L,705,"VERIFICATION","b",8,teal)
text(L+88,705,"Lean 4.36 checks the v6 tables and exact matrix identities. Python and SQL replay the chains.","s",8.05,ink,width=428)
text(L,722,"REFERENCE","b",8,teal)
text(L+88,722,"D. Gottesman, Stabilizer Codes and Quantum Error Correction (1997), ch. 3, Eq. (3.23).","s",8.3,teal,width=428)
c.linkURL("https://arxiv.org/pdf/quant-ph/9705052#page=32",(L+88,H-726,R,H-712),relative=0)
c.showPage()
c.save()
