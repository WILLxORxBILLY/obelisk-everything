"""Build the fourteen-bundle snapshot offline. All heatmap signs use rational inputs."""
from pathlib import Path
from fractions import Fraction as Q
import json,csv,math
src=Path('../../realization/atlas/Realization.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
def rows(f):
    with open('../'+f+'.csv') as h:return list(csv.reader(h))[1:]
def log(v):
    x=Q(v)
    return math.log10(x.numerator)-math.log10(x.denominator)
M=[[[Q(v)for v in r]for r in h]for h in json.load(open('../union/kernel.json'))]
def kernel(s):
    def k(i,h):
        n,f=[(6,1),(6,1),(6,1),(5,3*(s-Q('.4'))),(4,8*(s-Q('.4'))*(s-Q('.5')))][i]
        a=[f*(2*s-Q('.9'))**j for j in range(n)]
        c=max(0,(Q('.3969')-s)*Q('2.5'))
        a += [c**j for j in [2,3,4]]
        return sum(v*b*d for b,r in zip(a,h,strict=True)for v,d in zip(r,a,strict=True))*(Q('.9999994') if c else 1)**2
    return [k(i,h) for i,h in enumerate(M)]
def zones(u):return u,(5*u*u-1)/4,(7*u**3-3*u)/4,(33*u**5-30*u**3+5*u)/8,(21*u**4-14*u**2+1)/8
def grid():
    zs=[(z,zones(z))for z in (Q(i,100) for i in range(-100,101))]
    for i in range(101):
        s=Q(i,100);b=kernel(s)
        f=Q('.14')*(1-s)**2-Q('.94')*s*s-Q('.0004')*(s-Q('.4'))**2*(s-Q('.5'))**2
        def row(m,r):
            e=f+max(0,(1+m)*(2*s-1+m))-sum(v*q for v,q in zip(b,r))
            assert e>=0 or (m<-Q('.6') and m>-1 and e>=-Q('.05')) or (Q('.2')<m<Q('.9') and e>=-Q('.075'))
            return round(float(min(0,e)),12)
        yield [row(*z)for z in zs]
data=dict(cuts=[[float(Q(t))for t in r]for r in rows('interface/cuts')],heat=list(grid()),spectral=[[float(Q(t))for t in r]for r in rows('spectral/bands')],
          path=[[int(r[0])]+[int(t)*1e-24 for t in r[1:]]for r in rows('tangent/path')],
          band=rows('observer/band'),stars=rows('observer/stars'),
          budget=[[log(t)for t in r]for r in rows('adaptive/budgets')])
extra='const data14='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · The lower crossing','Obelisk · Independent populations')
patch('13　·　THE LOWER CROSSING　 /　75 – 81','14　·　INDEPENDENT POPULATIONS　 /　82 – 88')
patch("const labels=['Sign bias'",extra+"const labels=['Joint gaps','Moving D','Split floor','Readout','Resolution','Interfaces','Split modes','Sign bias'")
patch('[bias13,gaps13','[joint14,debt14,split14,obs14,budget14,rows14,modes14,bias13,gaps13')
patch('main.hidden=i>=76;ifr.hidden=i<76','main.hidden=i>=83;ifr.hidden=i<83')
patch('if(i>=76){ifr','if(i>=83){ifr')
patch('atob(old[i-76])','atob(old[i-83])')
patch('if(i===22)main','if(i===29)main')
patch('Reports 07–81','Reports 07–88')
patch('nav button:nth-child(-n+8){border-color:#7fcac0;font-weight:650}', 'nav button:nth-child(-n+7){border-color:#7fcac0;font-weight:650}')
Path('Survivors.html').write_text(src)
print('86 offline views. Seven new panels on Reports 82–88.')
