"""Offline regression and SVG export. Run inside aperture."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json,os,sys,shutil
from native import wanted
from twins import C,T,L,V,add
def check(p):
    def fit():
        errs=p.evaluate("""()=>[...document.querySelectorAll('body,section,main,.bar,button,select,figure')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>e.id||e.nodeName)""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(e=>{
        const a=e.getBBox(),s=e.ownerSVGElement.viewBox.baseVal;
        return a.x<0||a.x+a.width>s.width||a.y<0||a.y+a.height>s.height}).map(e=>e.textContent)""")
        assert not errs and not clip,(errs,clip)
    def save(id,name):
        node=p.locator('#'+id+' svg')
        text=node.evaluate("x=>new XMLSerializer().serializeToString(x)")+'\n'
        path=Path('../evidence/ap-'+name+'.svg')
        if '--write' in sys.argv:path.write_text(text)
        assert path.read_text()==text
    fit()
    for name in ('cube','dense','matrix','diamond','rotor'):save(name,name)
    p.click('#step')
    save('cube','center')
    p.select_option('#rule','shadow')
    save('diamond','shadow')
    p.select_option('#wiring','cube')
    save('matrix','paired')
    print('Eight SVG plates checked')
    J=json.loads(Path('joint.json').read_text())
    for x in V:
        if x!=L[x]:continue
        p.select_option('#launch',str(x))
        paths=p.evaluate('paths')
        for name,F,route in zip(('cube','dense'),(C,T),paths,strict=True):
            if str(x) in J['runs'][name]['launches']:
                assert route==J['runs'][name]['launches'][str(x)]
            a,d=x,0
            for r in route:
                assert r['before']==[a,d]
                R,H,G=wanted(F,a,d)
                assert [R,H,G]==[r[k] for k in ('ready','hubs','commits')]
                a^=add(G);d^=add(G)
                assert r['after']==[a,d]
            assert (a,d)==(0,x) and not G and len(route)<=3
        fit()
    print('16 stationary preparations on both frames, including all eight native trajectories')
    for name,obj in J['matrices'].items():
        p.select_option('#wiring',name)
        bad=p.evaluate("seq(9).filter(i=>{omit=i;return matrix()>0})")
        assert bad==obj['failed']
    print('27 transfer panels checked against the native packet')
    for goal in ('some','all'):
        p.select_option('#goal',goal)
        for rule in ('guard','priority','shadow','open'):
            p.select_option('#rule',rule)
            d,at=p.evaluate("()=>{const d=dist[0];for(let i=0;i<16;i++)auto();return [d,at]}")
            skip=rule=='shadow' or (rule=='open' and goal=='all')
            assert (d,at)==((None,0) if skip else (1,1) if goal=='some' else (2,3))
            fit()
    print('All eight permission and obligation pairs checked, including shadow retries and inverse bounce')
    for i,n in enumerate((12,16)):
        p.select_option('#graph',str(i))
        for j in range(n):
            p.select_option('#lap',str(j))
            assert p.evaluate("""()=>{const c=$('rotor').textContent;for(let i=0;i<8;i++)tick();return c===$('rotor').textContent}""")
    print('28 controller orbits replayed')
    for w in (320,760,1280):
        p.set_viewport_size(dict(width=w,height=830))
        p.select_option('#launch','23');p.click('#step');p.click('#step')
        assert p.evaluate('time===2')
        p.click('#reboot');p.select_option('#rule','open')
        p.select_option('#goal','all');p.click('#one');p.click('#one')
        assert p.evaluate('at===0&&path.length===2')
        p.select_option('#wiring','split');p.click('#omits button[value="0"]')
        p.click('#tick');fit()
        print('Controls and fit passed at',w)
    p.emulate_media(reduced_motion='no-preference')
    p.click('#reboot');p.click('#play')
    p.wait_for_function('time===1')
    assert p.locator('animateMotion').count()==3
    p.click('#play')
    assert p.evaluate('owner===null')
    p.click('#go');p.wait_for_function('path.length>2')
    p.click('#resetPath')
    p.click('#rotate');p.wait_for_function('index>1')
    p.click('#rotate')
    assert p.evaluate('owner===null')
    p.click('#sweep');p.wait_for_function('omit===0');p.click('#sweep')
    assert p.evaluate('owner===null')
    print('Live animation, pause, reset and scan controls passed')
with sync_playwright() as app:
    b=app.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,reduced_motion='reduce',viewport=dict(width=1100,height=840))
    p.set_default_timeout(5500)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('../aperture.html').read_text())
    assert not errors,errors
    check(p)
    assert not errors,errors
    b.close()
