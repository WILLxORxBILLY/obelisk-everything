from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
from itertools import product
import shutil, math
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1100,'height':900})
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content(Path('lab.html').read_text())
    def fits():
        assert page.evaluate("""() => Array.from(document.querySelectorAll('svg text')).every(x=>{
          const b=x.getBBox();return b.x>=0 && b.y>=0 && b.x+b.width<=960 && b.y+b.height<=x.ownerSVGElement.viewBox.baseVal.height
        })""")
    fits()
    for name in ('entropy','braid','gauge'):
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
    xs=page.evaluate('states')
    for a,b in product([0,1],repeat=2):
        page.evaluate('([a,b])=>{$("p").checked=a;$("q").checked=b;gaugePlot()}', [a,b])
        assert page.inner_text('#ge').split()[1:4]==list(map(str,[b,a,a^b]))
    for a in 'abc':
        for n in range(13):
            trails=page.evaluate('([a,n])=>{$("anchor").value=a;$("n").value=n;return states.map(x=>{$("init").value=x;braidPlot();return $("be").value})}',[a,n])
            comp=[]
            for x in xs:
                t=list(x)
                ans=''
                for j in range(n+1):
                    if j in (0,1,2,4):ans+=str(int(t[0]!=a))
                    if j==n:break
                    i=int('001001001001'[j])
                    u,v=('abc'.index(z)for z in t[i:i+2])
                    t[i:i+2]=['abc'[(2*u-v)%3],'abc'[u]]
                comp.append((''.join(t),ans))
            for l,(z,y)in zip(trails,comp):
                assert '→ '+z in l and str(sum(q==y for _,q in comp))+' compatible' in l
    for r in (0,.05,.5,1,3):
        page.evaluate('x=>{$("r").value=x;entropyPlot()}',r)
        fits()
        data=page.evaluate('r=>Array.from({length:121},(_,j)=>calc(j/4,r))',r)
        for i,(v,w,z)in enumerate(data):
            m=i/4
            g=.5*math.log1p(math.exp(-2*r))
            lam=math.exp(-2*g)
            b=math.exp(g+(1-lam)*r-lam*m)
            mu=1-lam; c=g+mu*r
            P=4*math.exp((c+mu*(math.log(2)-m))/lam)
            length=b*(2*P)**(-mu)
            if m>=2:
                assert length<=.250000001
                assert math.isclose(math.exp((c-lam*(m+math.log(length)))/mu),2*P*length,rel_tol=1e-9)
                assert 2*P*length*(math.log(2)+mu)<=12*math.exp(-m)
            assert math.isclose(v,min(g,b*math.log(2)+mu*math.log1p(b),2*P*length*(math.log(2)+mu) if m>=2 else g))
            t=m-g+w
            prob=math.prod(1-t*(-math.expm1(-k)/k if k else 1) for k in [m,m+r])/4
            H=-prob*math.log(prob)-(1-prob)*math.log1p(-prob)
            assert math.isclose(w,min(g,H),abs_tol=1e-12)
            if not r:assert math.isclose(z,min(g,math.log1p(4*math.exp(-m))))
    page.set_viewport_size({'width':375,'height':750})
    assert page.evaluate('document.body.scrollWidth<=innerWidth')
    assert not errors,errors
    browser.close()
print('3 SVGs, 4 anomaly classes, 312 registers, 605 entropy settings, mobile bounds')
