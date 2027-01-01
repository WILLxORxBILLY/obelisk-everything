"""Produce a ninth static plate from the sweep and sparse controls."""
from pathlib import Path
from html import escape
import re,ast
s=Path(__file__).resolve().parents[1]
raw=(s/'evidence/sweep.log').read_text().splitlines()
c=[(int(x.split()[1]),ast.literal_eval(x[x.index('{'):])['peak']) for x in raw if x.startswith('Cycle')]
a=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1040 510" role="img"><title>Exact sparse boundary and retained frontier</title>']
def rect(x,y,w,h,col):a.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="6" fill="{col}"/>')
def msg(x,y,t,size=17,color='#112f44',weight=400):a.append(f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" font-weight="{weight}" font-family="Arial,sans-serif">{escape(str(t))}</text>')
def edge(x,y,u,v,col):a.append(f'<path d="M{x},{y} L{u},{v}" fill="none" stroke="{col}" stroke-width="3"/>')
teal='#00645c';rust='#973c13';navy='#132f42'
rect(0,0,1040,510,'#edf3f4');rect(12,12,1016,84,navy)
msg(36,45,'FIXED QUOTA TWO    /    EXACT PRODUCTIVITY',16,'#9ae3d6',700)
msg(36,77,'Degree two admits an ordered sweep. Degree three encodes exact cover.',25,'white')
rect(12,108,505,388,'white');rect(529,108,499,388,'white')
msg(35,146,'A cycle with two exposed actors',21,navy,700)
xs=[64,140,216,292,368,444]
for x,y in zip(xs,xs[1:]):edge(x,217,y,217,navy)
a.append('<path d="M64 216 V174 H444 V216" fill="none" stroke-width="2.7" stroke="#973c13"/>')
for i,x in enumerate(xs):
    col=teal if i in (0,3) else '#718a93' if i<4 else '#edf3f4'
    a.append(f'<circle cx="{x}" cy="217" r="17" fill="{col}"/>')
    msg(x-5,223,i,16,'white' if i<4 else navy,700)
msg(37,268,'Keep 0 and 3  •  Forget 1 and 2  •  Introduce 4 next',16,teal,700)
msg(37,307,'Peak keys when counting signed placements',18,navy,700)
for j,(n,num) in enumerate(c):
    y=324+j*31;msg(37,y+15,f'n = {n}',16)
    rect(109,y,max(2,300*num/c[-1][1]),16,teal)
    msg(425,y+15,f'{num:,}',16,navy,700)
msg(37,474,'E followed by two hits of actor 0 at the central cut',15)
msg(552,146,'Membership links, three per vertex',21,navy,700)
pos=[575+80*i for i in range(6)]
sets=[(0,1,2),(0,1,3),(0,4,5),(1,4,5),(2,3,4),(2,3,5)]
assert all(sum(i in t for t in sets)==3 for i in range(6))
for i,T in enumerate(sets):
    for j in T:edge(pos[i],192,pos[j],282,rust if i==0 else '#a7bac1')
for y,col,p in [(192,rust,'S'),(282,teal,'x')]:
    for j,x in enumerate(pos):
        rect(x-20,y-15,40,30,col);msg(x-11,y+5,p+str(j),15,'white',700)
msg(552,334,'At the cut, every tester must see an odd count.',17)
msg(552,366,'Two choices supply six incidences.',17)
msg(552,398,'That leaves exactly one per element.',17,teal,700)
rect(551,423,455,50,'#f9e9de')
z=ast.literal_eval((s/'evidence/strips.log').read_text().splitlines()[-1].split('NO/YES ')[1])
msg(563,454,f'All {sum(z)} simple 6-element cases     {z[1]} yes    /    {z[0]} no',17,rust,700)
print(''.join(a)+'</svg>')
