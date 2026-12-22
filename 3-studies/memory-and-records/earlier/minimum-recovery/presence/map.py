"""Draw the actual 1024 ten-test signatures as a labeled vector figure."""
from html import escape
from pathlib import Path
from audit_presence import twisted, span
R=[sum(twisted(divmod(i,8),divmod(j,8))<<j for j in range(64)) for i in range(64)]
V=span(R)
P=[5,8,16,21,4,39,1,2,6,12]
def bits(v):
    return ''.join(str((v>>i)&1) for i in P)
M={bits(v):v for v in V}
assert len(M)==1024
F=R[4]^R[39]
G=R[4]^R[15]^R[48]
bg='#091726'
txt='#f0f5ff'
dim='#b3c5da'
line='#29415d'
empty='#54718d'
cyan='#66ead5'
gold='#ffbe61'
violet='#c49aff'
S=['<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080" role="img" aria-label="Map of all 1024 profiles and the two possible objects F and G">']
def rect(x,y,w,h,c,r=0):
    S.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>')
def dot(x,y,r,c):
    S.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>')
def text(x,y,t,n,c=txt,w=400,anchor='start',mono=False):
    font='Menlo,monospace' if mono else 'Helvetica Neue,Arial,sans-serif'
    S.append(f'<text x="{x}" y="{y}" fill="{c}" font-size="{n}" font-weight="{w}" text-anchor="{anchor}" font-family="{font}">{escape(str(t))}</text>')
def diamond(x,y,r):
    S.append(f'<polygon points="{x},{y-r} {x+r},{y} {x},{y+r} {x-r},{y}" fill="{violet}"/>')
rect(0,0,1920,1080,bg)
text(66,58,'OBELISK    /    THE INDEPENDENT REALIZATION THEOREM',18,cyan,600)
text(1856,58,'64 ORIGINAL ROWS     /     10 INDEPENDENT TESTS',18,dim,500,'end')
text(64,132,'Which consequences have an object?',58,txt,600)
text(66,186,'Every dot is a distinct answer pattern. The four probes split the full set into sixteen groups of 64.',26,dim)
rect(66,218,1790,1,line)
text(66,264,'1,024 possible profiles',29,txt,600)
dot(476,256,7,cyan)
text(497,263,'64 present',22,dim)
dot(681,256,5,empty)
text(702,263,'960 missing',22,dim)
text(66,304,'Group labels give the answers at probes 5, 8, 16 and 21.',21,dim)
for k in range(16):
    word=f'{k:04b}'
    x,y=66+222*(k%4),334+165*(k//4)
    if k==15: rect(x-7,y-7,214,159,'#193451',12)
    n=sum(v in R for a,v in M.items() if a[:4]==word)
    text(x+2,y+17,word,20,gold if k==15 else txt,500,mono=True)
    text(x+194,y+17,f'{n} present',17,dim,400,'end')
    for j in range(64):
        v=M[word+f'{j:06b}']
        xx=x+12+24*(j%8)
        yy=y+38+14.4*(j//8)
        if v==G: diamond(xx,yy,7)
        else: dot(xx,yy,6 if v in R or v==F else 3.6,gold if v==F else cyan if v in R else empty)
text(66,1036,'Within each group, read the last six bits in binary order from 000000 to 111111.',19,dim)
rect(970,250,1,786,line)
text(1032,264,'1111',29,gold,600,mono=True)
text(1135,264,'No original row survives',29,txt,600)
text(1032,304,'These 64 profiles all agree with the distinction on four probes.',21,dim)
text(1315,363,'Answers at probes 6 and 12',20,dim,500)
text(1032,418,'Probes',19,dim)
text(1032,446,'4, 39, 1, 2',19,dim)
for j in range(4):
    text(1286+146*j,407,f'{j:02b}',20,dim,500,'middle',True)
for j in range(16):
    y=437+24.3*j
    text(1190,y+6,f'{j:04b}',17,dim,400,'end',True)
    if j in (12,13): rect(1218,y-11,582,22,'#16324b',4)
    for k in range(4):
        x=1286+146*k
        v=M['1111'+f'{j:04b}{k:02b}']
        if v==F:
            dot(x,y,9,gold)
            text(x+20,y+6,'F',19,gold,600)
        elif v==G:
            diamond(x,y,10)
            text(x+20,y+6,'G',19,violet,600)
        else: dot(x,y,5.5,empty)
rect(1032,844,820,1,line)
for n,(v,color,name,formula) in enumerate([(F,gold,'F','4 ⊕ 39'),(G,violet,'G','4 ⊕ 15 ⊕ 48')]):
    y=897+n*45
    text(1032,y,name,24,color,600)
    text(1090,y,formula,24,txt)
    text(1540,y,bits(v),24,color,500,mono=True)
text(1032,996,'The two profiles agree at 48 of the 64 original probes.',22,txt)
text(1032,1036,'Either can be added alone while preserving every old equation.',22,dim)
S.append('</svg>')
Path(__file__).with_name('profiles.svg').write_text('\n'.join(S)+'\n')
