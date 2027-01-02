import math
a=.9480592069075255;rho=a**3
def f(x):
 return sum(y*math.log2(y)/2 if y else 0 for y in [1-x,1+x])
def val(t):
 w=3*(t*f(a)/rho if t<rho else f(t**(1/3)))-f(t)
 return w,3*f(t**(1/3))-f(t),w if t>=rho else 3*f(a)-f(rho)
out=['<svg viewBox="0 0 400 340" width="400" height="340" style="break-inside:avoid;display:block" xmlns="http://www.w3.org/2000/svg" font-size="13" font-family="Helvetica Neue" fill="#294552">']
def label(x,y,t,color='#294552',align='start'):out.append(f'<text x="{x}" y="{y}" fill="{color}" text-anchor="{align}">{t}</text>')
def path(d,color,w=1,dash='none'):out.append(f'<path d="{d}" fill="none" stroke="{color}" stroke-width="{w}" stroke-dasharray="{dash}"/>')
def X(t):return 35+344*t
def Y(v):return 242-104*v
for i in range(5):
 y=Y(i/2);path(f'M35 {y}H379','#c1d1d2');label(26,y+4,'%g'%(i/2),align='end')
 x=X(i/4);label(x,261,'%g'%(i/4),align='middle')
x=X(rho);path(f'M{x} 31V242','#607783',1,'3 4')
label(x,20,'switch 0.852',align='middle')
label(12,19,'Bits')
colors=['#112f43','#008572','#bc5328']
for j in [2,1,0]:
 points=' '.join(f'{X(i/600):.3f},{Y(val(i/600)[j]):.3f}'for i in range(601))
 path('M'+points,colors[j],2.7)
for i,t in enumerate(['Minimum source information','Competing execution cost','Execution of the source optimum']):
 y=284+21*i
 path(f'M35 {y-5}H63',colors[i],2.8)
 label(71,y,t,colors[i])
out.append(f'<circle cx="35" cy="{Y(val(0)[2])}" r="3.5" fill="white" stroke="#bc5328" stroke-width="2"/></svg>')
open('chart.svg','w').write(''.join(out))
