"""Offline atlas regression. All physical orbits compared with the independent graph."""
from check import walk,B,Q
import itertools,shutil,sys,os
from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent.parent
def audit(t):
    def fit():
        wide=t.evaluate("""() => Array.from(document.querySelectorAll("body,aside,.visual,section,table,button,select")).filter(x=>x.scrollWidth>x.clientWidth+2).map(x=>x.id||x.nodeName)""")
        assert not wide,wide
        clip=t.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(x=>{
          const a=x.getBBox(),b=x.ownerSVGElement.viewBox.baseVal
          return a.x<0||a.y<0||a.x+a.width>b.width||a.y+a.height>b.height
        }).map(x=>x.textContent)""")
        assert not clip,clip
    def save(j,name):
        svg=t.locator('#v'+str(j)+' svg').evaluate("e=>new XMLSerializer().serializeToString(e)")+'\n'
        path=root/'evidence'/('causal-'+name+'.svg')
        if '--write' in sys.argv:path.write_text(svg)
        assert path.read_text()==svg
        if os.environ.get('SPOT'):
            t.locator('#v'+str(j)).screenshot(path=os.path.join(os.environ['SPOT'],'causal-'+name+'.png'))
    assert t.locator('svg').count()==4
    fit()
    t.click('#six')
    assert '6 / 6' in t.inner_text('#state')
    for j,k in enumerate(['return','junction','shift','age'],1):
        save(j,k)
    print('Four SVG plates reproduced')
    for w in (320,768,1280):
        t.set_viewport_size({'width':w,'height':900})
        for rule in ('bounce','third','tour'):
            t.select_option('#rule',rule)
            t.click('#step')
            t.click('#six')
            assert ('6 / 6' if rule=='tour' else '2 / 6') in t.inner_text('#state'),(rule,t.inner_text('#state'))
            fit()
        t.click('#reset')
        t.click('#left')
        assert 'unvisited' in t.inner_text('#testtree')
        t.click('#right')
        fit()
        t.click('#resetTree')
        t.click('#rank6')
        t.select_option('#disp','0')
        t.click('#none')
        assert 'free' in t.inner_text('#verdict')
        t.click('#min')
        assert 'forced' in t.inner_text('#verdict') and t.inner_text('#rivals').endswith('{ 0 }')
        t.uncheck('#role')
        t.click('#min')
        assert t.locator('[data-probe][aria-pressed=true]').count()==4
        t.click('#rank4')
        t.check('#role')
        t.click('#min')
        assert 'Displacement' in t.inner_text('#verdict')
        t.click('#zero')
        t.click('#lap')
        t.check('#any')
        assert '366' in t.inner_text('#prices')
        t.uncheck('#any')
        fit()
        print('Viewport',w,'all four sections passed')
    for mode in ('bounce','third','tour'):
        path=t.evaluate('r=>experiment(r)',mode)
        for k,s in enumerate(path):
            values=s['s'][:]
            assert all(B(a,b) for a,b in zip(values,values[1:]))
            i=next(i for i,(a,b) in enumerate(zip(values,path[(k+1)%len(path)]['s'])) if a!=b)
            assert s['w']==values[i-1:i+1]
            values[i]^=values[i-1]
            assert values==path[(k+1)%len(path)]['s']
    total=0
    for r in (4,6):
        probes=[4,8,12] if r==4 else [4,8,16,32,12,52]
        cases=[]
        shifts=list(range(0,1<<r,4))
        for h in shifts:
            js=t.evaluate('h=>tour(h)',h)
            assert js==[dict(s=list(s[:3]),q=s[3],w=list(w)) for s,w in walk(1,2,h)]
            for role in (False,True):
                for mask in range(1<<len(probes)):
                    C=[v for j,v in enumerate(probes) if mask>>j&1]
                    cases.append([r,h,role,C])
        answers=t.evaluate("q=>q.map(args=>matches(...args))",cases)
        for (_,h,role,C),answer in zip(cases,answers,strict=True):
            assert answer==[k for k in shifts if (not role or Q(h)==Q(k))
                            and all(B(a,h^k)==0 for a in C)]
        total+=len(cases)
    assert t.evaluate('()=>range(115).flatMap(i=>[prices(i+6,false),prices(i+6,true)])')==[
        [6,42,6*(i+1)] if a else [6,12,6*(i//6+1)] for i in range(6,121) for a in (0,1)]
    print(total,'displacement queries, 20 full orbits and 230 completion prices agree')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        t=b.new_page(offline=True,reduced_motion='reduce',viewport=dict(width=1080,height=900))
        t.set_default_timeout(5000)
        errors=[]
        t.on('pageerror',lambda e: errors.append(str(e)))
        t.set_content((root/'causal.html').read_text())
        assert not errors, errors
        audit(t)
        assert not errors,errors
        b.close()
