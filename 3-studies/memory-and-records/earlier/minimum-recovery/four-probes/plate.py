"""Generate the literal sign matrix for the split reading. Requires Python 3.9+."""
from html import escape
from pathlib import Path
from verify import at, sign, table, twisted, weight

R = table(lambda i,j: twisted(divmod(i,8), divmod(j,8)),64)
U = table(lambda i,j: (weight((i//8)&j)+weight((j//8)&i))%2,64)
axis = [R[8], R[16], R[32], R[4]^R[5], R[39]^R[5]^R[32], R[4]]
perm = [sum(at(w,i)<<k for k,w in enumerate(axis)) for i in range(64)]
C = table(lambda i,j: at(U[perm[i]],perm[j]),64)
T=R[4]^R[39]
assert R[4]==C[4] and R[39]==C[39] and T==C[34] and T not in R
def signs(word):
    return [sign(at(word,t)) for t in range(64)]

a,b,c,d = [signs(R[t]) for t in (2,34,33,1)]
d=[-x for x in d]
u,v=[[sum(pair)//2 for pair in zip(x,y)] for x,y in ((a,b),(c,d))]
assert [x+y for x,y in zip(u,v)]==signs(T)
assert all((x==0)!=(y==0) for x,y in zip(u,v))

bg='#091625'
paper='#f2f7ff'
sub='#adc0d6'
mint='#68ebc5'
corn='#ffbc69'
sky='#84bfff'
cell='#283d56'
svg=['<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080" role="img" aria-labelledby="title desc">',
     '<title id="title">The Identical Distinction Theorem</title>',
     '<desc id="desc">Every column is one of the 64 probes. Rows 4 and 39 give the same answers in both tables. In the control, row 34 reads the whole target. In the twisted table each of two pairs of signed rows reads one half and vanishes on the other half.</desc>']
def rect(x,y,w,h,fill,r=0):
    svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}"/>')
def text(x,y,label,size=21,fill=paper,weight=450,anchor='start',mono=False):
    family='Menlo, monospace' if mono else 'Helvetica Neue, Arial, sans-serif'
    svg.append(f'<text x="{x}" y="{y}" fill="{fill}" font-size="{size}" font-family="{family}" font-weight="{weight}" text-anchor="{anchor}">{escape(str(label))}</text>')
rect(0,0,1920,1080,bg)
text(68,54,'OBELISK     /     COMPARISON ALGEBRA     /     ROWS 4 AND 39',17,sky,650)
text(1850,54,'64 PROBES     /     2 TABLES',17,sub,500,'end')
text(66,121,'The Identical Distinction Theorem',54,paper,600)
text(68,165,'Every column is a probe. The two endpoint rows stay fixed while the other comparisons change.',25,sub)
for x,fill,caption in [(68,cell,'Answer 0   /   sign +1'),(423,mint,'Answer 1   /   sign −1'),(804,'#14263b','Zero after cancellation')]:
    rect(x,196,22,22,fill,4)
    text(x+34,214,caption,20)
text(1850,214,'Gold labels mark the four refuting probes.',20,corn,450,'end')

def left(t):
    return 304+t*24+(t//8)*6

def band(y,name,vals,kind='sign',bold=False):
    text(68,y+7,name,22 if bold else 21,paper if bold else sub,600 if bold else 450)
    for t,value in enumerate(vals):
        color={1:cell,-1:mint,0:'#14263b'}[value]
        x=left(t)
        rect(x,y-16,22,32,color,3)
        s=('0' if value==1 else '1') if kind=='bit' else {1:'+',-1:'−',0:'·'}[value]
        text(x+11,y+6,s,17,(paper if value==1 else bg if value==-1 else '#59718a'),550,'middle',True)

def head(y,tag,title,note):
    rect(68,y-22,6,25,sky,3)
    text(90,y,tag,19,sky,650)
    text(304,y,title,25,paper,550)
    text(1880,y,note,21,sub,450,'end')

text(68,269,'Probe',18,sub)
for t in range(64):
    chosen=t in [5,8,16,21]
    text(left(t)+11,269,str(t),16,corn if chosen else sub,650 if chosen else 400,'middle',True)
    if chosen:
        rect(left(t),276,22,2,corn)
band(304,'Row 4',signs(R[4]),'bit')
band(343,'Row 39',signs(R[39]),'bit')
band(390,'Disagreement',signs(T),'bit',True)
rect(68,429,1812,1,cell)
head(477,'CONTROL','One original row answers every probe','Its signs encode the disagreement above.')
band(519,'Row 34',signs(C[34]),bold=True)
rect(68,559,1812,1,cell)
head(605,'TWISTED','Each pair cancels on half the probes','Row 32 selects the active half.')
band(650,'Row 2',a)
band(689,'Row 34',b)
band(730,'First average',u,bold=True)
band(791,'Row 33',c)
band(830,'Reversed row 1',d)
band(871,'Second average',v,bold=True)
rect(68,909,1812,1,cell)
band(950,'Sum of averages',[x+y for x,y in zip(u,v)],bold=True)
text(68,1024,'The sum reproduces the control row on every column. Orthogonality fixes all four coefficients.',25,mint,500)
svg.append('</svg>')
Path(__file__).with_name('split.svg').write_text('\n'.join(svg)+'\n')
