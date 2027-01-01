"""Offline browser assertions, exhaust selectors and export deterministic SVG plates."""
from gates import *
from compose import trace,serial,alternative
from seam import answer,edges
from playwright.sync_api import sync_playwright
import shutil,os
def check(p):
    def fit():
        bad=p.evaluate("""()=>[...document.querySelectorAll('main,header,body,footer,section,nav,.row,.results,aside')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>[e.id,e.tagName,e.scrollWidth,e.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not bad and not clip,(bad,clip)
    def plate(name,tag):
        fit()
        save('../evidence/sc-'+tag+'.svg',p.locator('#'+name+' svg').evaluate('s=>new XMLSerializer().serializeToString(s)')+'\n')
    def select(k,n):p.select_option('#'+k,index=n)
    def click(k):p.click('#'+k)
    for i,n in enumerate(['joint','split','omit','triple','copy','stop']):
        select('fault',i);plate('joint',n)
    select('fault',1)
    plate('supply','detour');select('feed',0);plate('supply','held')
    select('feed',2);plate('supply','stale')
    plate('partition','apart');click('together');plate('partition','one')
    click('twice');plate('partition','twice')
    plate('gate','refuse');plate('fresh','strict');plate('map','map')
    click('read');plate('gate','terminal');click('broad');plate('fresh','broad')
    select('menu',0);select('roots',1);click('read');plate('gate','temporal')
    p.check('#phase');select('fix',1);click('read');click('next');plate('gate','repair')
    for i,j in product(range(6),range(4)):
        out=p.evaluate("([i,j])=>{$('fault').selectedIndex=i;$('remove').selectedIndex=j;return cut()}",[i,j])
        assert out==[bool((j==0 or i==2 or i==4 and j==2)and i!=5),[1,1,0,3,1,0][i],[1,1,0,3,0,0][i],i==0]
    for i,j in product(range(3),range(4)):
        out=p.evaluate("([i,j])=>{$('feed').selectedIndex=i;$('link').selectedIndex=j;return supply()}",[i,j])
        assert out==answer(3,edges(3,[1]if i==1 else [],[1]if i==2 else []),[j-1]if j else [])
    cards=p.evaluate("""()=>seq(512).map(i=>{
        $('first').value=i%16;$('second').value=(i>>4)%16;$('op').selectedIndex=i>>8;return summary()})""")
    for i,(z,b) in enumerate(cards):
        f=alternative if i>=256 else serial
        assert f(trace(4,[i%16]),trace(4,[(i>>4)%16]))==(z,tuple(b))
    for t,ten,fault,hit in product(ROSTER,range(2),range(2),range(2)):
        A=p.evaluate("([t,q,f,h])=>D.words.map((_,i)=>compute(t,i,q,f,h).L)",[t,ten,fault,hit])
        for w,L in zip(WIDE,A,strict=True):assert L==gate(t,w,ten,fault,hit)[0],(t,letters(w),ten,fault,hit)
    for i in range(44):
        cols=p.evaluate("""i=>{$('history').selectedIndex=i;refresh();return versions()}""",i)
        _,V,_=gate('E',WIDE[i])
        assert len(set(zip(V,cols)))==10
    for i in range(p.evaluate('path.L.length')+1):p.evaluate('n=>show(n)',i);fit()
    for w in [320,390,768,885,1180,1500]:
        p.set_viewport_size(dict(width=w,height=886));click('negative');click('read');fit()
    click('home');click('play');p.wait_for_function("val('pos')===1");click('play')
    assert p.evaluate('timer===null')
    click('end');assert p.evaluate("val('pos')===path.L.length")
    assert len(list(Path('../evidence').glob('sc-*.svg')))==19
    print('Offline 704 gate scripts (all cuts), 44 signed windows, 512 compositions, 24 interruption and 12 route controls')
    print('19 SVG plates, six viewport widths 320–1500 px, text bounds and playback checks passed')
with sync_playwright() as pw:
    br=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=br.new_page(offline=True,viewport=dict(width=1180,height=920),reduced_motion='reduce')
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_default_timeout(20000)
    p.set_content(Path('../succession.html').read_text())
    assert not errors,errors
    if '--write' in sys.argv:p.screenshot(path='/workspace/scratch/a71/preview.png',full_page=True)
    check(p)
    assert not errors,errors
    br.close()
