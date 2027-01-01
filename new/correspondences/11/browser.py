import shutil,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from six import *
from fibres import trace
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['square','carrier','price','graph']):
        p.locator('nav button').nth(i).click()
        for w in (360,1100):
            p.set_viewport_size({'width':w,'height':1100})
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        svg=p.locator('section:visible svg')
        s=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:
            Path(name+'.svg').write_text(s)
            svg.screenshot(path='/tmp/elev'+name+'.png')
        assert s==Path(name+'.svg').read_text()
    assert p.evaluate('profiles')==trace(8)[0]
    for i,a in enumerate([[160,192,128,32],[157,190,136,29]]):
        assert p.evaluate("i=>{$('chart').selectedIndex=i;return cost()}",i)==a
    for s,t in enumerate([seed,dim]):
        for u in [0,1]:
            vals=p.evaluate("""([s,u])=>{$('dim').checked=s;$('reverse').checked=u;return A(32).map(i=>{$('mask').value=i;return ref()})}""",[s,u])
            assert vals==[list(t if u else braid(t,W[i])) for i in W]
    for m in range(4):
        a=p.evaluate("""m=>{$('mode').selectedIndex=m;return A(9).map(i=>{$('count').value=i;return sq()})}""",m)
        assert a[4]==[[7,int(m in [0,2])]]*2 and a[8]==[[7,0]]*2
    assert p.evaluate("A(6).map(i=>{$('added').value=i;return graph()})")==[10,15,21,28,36,45]
    p.locator('#outside').check()
    assert 'every nonzero' in p.locator('#o3').inner_text()
    assert not errors,errors
    b.close()
print('PASS four plates, two widths, all 512 words, two histograms, 128 register trials, 36 square trials')
