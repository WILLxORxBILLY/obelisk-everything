"""Offline browser assertions, exhaust selectors and export deterministic SVG plates."""
from model import *
from playwright.sync_api import sync_playwright
import shutil,os
def check(p):
    def fit():
        bad=p.evaluate("""()=>[...document.querySelectorAll('main,header,body,footer,section,nav,.row,.results,aside')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>[e.id,e.tagName,e.scrollWidth,e.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not bad and not clip,(bad,clip)
    def plate(name,tag):
        fit()
        save('../evidence/live-'+tag+'.svg',p.locator('#'+name+' svg').evaluate('s=>new XMLSerializer().serializeToString(s)')+'\n')
    def select(k,n):p.select_option('#'+k,index=n)
    def click(k):p.click('#'+k)
    plate('entry','wedge');plate('bank','refusal');plate('versions','negative');plate('deps','map')
    for k,id in enumerate(('wedge','outside','turn','term','direct')):
        select('mode',k);plate('entry',id)
    select('mode',0)
    click('pos');plate('versions','positive')
    select('world',1);plate('versions','substitute')
    select('world',0)
    click('wide');plate('versions','four');select('tag',1);plate('versions','five')
    click('entry100');plate('bank','exchange')
    click('hard');plate('bank','prepare')
    click('static');plate('bank','stale')
    click('entry96')
    plate("signplate","roots");click("s150");plate("signplate","child");click("s165");plate("signplate","three");click("repair");plate("signplate","paid");click("repair");click("entry96")
    # All 12,320 executions computed inside the offline page. Compare the complete
    # audit on the paired routes with the separate Python live-authorization model.
    result=p.evaluate("""()=>D.plans.map(f=>{
       let packed=[],wrong=0
       for(let w of D.words){
         const t=build(f,w)
         if(t.parity!==sgn(w))wrong++
         if(['ABCDDABC','ABCDDCBA'].includes(word(w)))
           packed.push(t.S.slice(1).map(s=>[s.p,s.i,s.l,s.b,s.X,s.k,s.diff,s.V]))
       }
       if(wrong!==20)throw Error('prediction scope')
       return packed
    })""")
    assert len(result)==280
    for f,L in zip(fixtures(),result,strict=True):
        for w,Z in zip(words,L,strict=True):assert exercise(f,w)[0]==Z
    from version import pattern,tag,P5,F5
    for i,w in enumerate(wide):
        data=p.evaluate("""i=>{$('history').value=i;refresh();return versions()}""",i)
        L=pattern(w)
        assert data[:3]==[tag(L,P5,F5),list(L),0]
        fit()
    for i,j in times(range(6),range(4)):
        p.evaluate("""([i,j])=>{$('world').value=i;$('tag').value=j;versions()}""",[i,j])
        fit()
    click('entry100')
    for i in range(p.evaluate('path.S.length')):
        p.evaluate("i=>show(i)",i);fit()
    for width in (320,390,768,885,1180,1500):
        p.set_viewport_size(dict(width=width,height=920))
        click('wide');select('tag',3);click('refuse');fit()
    click('start');click('forth');click('back');click('play')
    p.wait_for_function("val('seek')===1");click('play')
    assert p.evaluate("timer===null")
    click('end');assert p.evaluate("val('seek')===path.S.length-1")
    print('Offline viewer 280 × 44 windows, 560 full trace matches, 44 color checks, 24 world/tag settings, playback')
    assert len(list(Path("../evidence").glob("live-*.svg")))==19
    print('Six widths 320–1500 px, SVG text bounds, 19 standalone SVG plates, no page errors')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1180,height=920),reduced_motion='reduce')
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_default_timeout(20000)
    p.set_content(Path('../live.html').read_text())
    assert not errors,errors
    if '--write' in sys.argv:p.screenshot(path='/workspace/scratch/a67/page.png',full_page=True)
    check(p)
    assert not errors,errors
    b.close()
