from pathlib import Path
import json
ink='#152e38';teal='#007468';red='#b13e23';pale='#e1f3ef';gray='#526a73'
def label(x,y,t,color=ink,z=18,w=400,a='start'):
    return f'<text x="{x}" y="{y}" fill="{color}" font-size="{z}" font-weight="{w}" text-anchor="{a}">{t}</text>'
def box(x,y,w,h,c):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="4" fill="{c}"/>'
def write(name,t):
    Path(name+'.svg').write_text(f'<svg xmlns="http://www.w3.org/2000/svg" width="960" height="510" viewBox="0 0 960 510" font-family="Liberation Sans, Arial, sans-serif">{box(0,0,960,510,"white")}{t}</svg>\n')
def head(a,b):
    return label(15,37,a,ink,29,700)+label(15,72,b,gray,19)
def mid(x,y,t,c=ink,z=18):
    return label(x,y,t,c,z,600,'middle')
s=head('How many index bits can a prescription demand?','Binary affine actions   /   dots show the all-minus construction, bars show the worst-case bounds.')
for j in range(0,35,5):
    y=424-j*10
    s+=box(74,y,851,1,'#d3e1e0')+mid(46,y+6,j,gray)
for i,r in enumerate(Path('syndrome.log').read_text().splitlines()[3:]):
    n,m,t,k,h,_=map(int,r.split());x=136+i*102
    if n==6:h=k
    y=424-(n-4)//2*10
    s+=box(x-5,424-h*10-3,10,10*(h-k)+6,teal)+box(x-14,424-h*10-2,28,4,teal)+box(x-14,424-k*10-2,28,4,teal)
    s+=mid(x,410-h*10,str(k)if k==h else f'{k}–{h}',teal)+mid(x,455,n)
    s+=f'<circle cx="{x}" cy="{y}" r="6" fill="{red}"/>'
s+=mid(490,495,'Letters in the chart',ink,19)
write('Scaling',s)
c=json.loads(Path('data.json').read_text())['charts'][5]
s=head('Five independent ways to repair a lost face','Nine letters   /   each row lists eight zero-based face addresses. No address is repeated.')
s+=label(16,124,'EXTRA LETTERS',teal,16,700)+label(251,124,'XOR THESE EIGHT DIRECT ANSWERS TO RECOVER FACE 168',teal,16,700)
for i,(v,r) in enumerate(zip([0,5,6,7,8],c['repair'][168])):
    y=155+i*58
    s+=box(15,y,170,44,ink)+mid(100,y+29,f'{v} and {[5,6,7,8,0][i]}','white',19)
    s+=mid(212,y+28,'→',teal,27)
    for j,t in enumerate(r):
        x=250+j*85
        s+=box(x,y,76,44,pale)+mid(x+38,y+29,t,teal,19)
s+=label(15,476,'Together with the direct answer, six votes correct two arbitrary errors or five erasures.',ink,20)
write('Repair',s)
