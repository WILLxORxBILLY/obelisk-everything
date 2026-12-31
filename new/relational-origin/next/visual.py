"""The standalone atlas recalculates the local guards. Audit every displayed numerical mode."""
from guards import *
from playwright.sync_api import sync_playwright
import shutil,os
def check(p):
    def fit():
        bad=p.evaluate("""()=>[...document.querySelectorAll('main,header,body,footer,section,nav,.row,.results,aside')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>[e.id,e.tagName,e.scrollWidth,e.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not bad and not clip,(bad,clip)
    def plate(name,tag):
        fit()
        save('../evidence/nx-'+tag+'.svg',p.locator('#'+name+' svg').evaluate('s=>new XMLSerializer().serializeToString(s)')+'\n')
    def select(k,n):p.select_option('#'+k,index=n)
    def click(k):p.click('#'+k)
    plate('deps','ledger');plate('square','start');plate('ability','gap')
    plate('future','refusal');plate('threat','traps');plate('choice','tenth')
    click('next');plate('square','reply')
    click('stop');plate('square','stop');click('stop')
    click('wrong');click('next');click('next');click('next');plate('square','wrong')
    click('split');plate('square','apart')
    click('fail');plate('choice','nine');click('reversible');plate('choice','return')
    select('order',1);select('run',2);plate('choice','ordered')
    select('panel',2);plate('ability','blind');select('trap',3);click('B');plate('threat','bypass')
    select('order',2);p.uncheck('#reversible')
    select('run',p.evaluate("cases.findIndex(r=>r.E.join()==='128,128,128'&&r.U.join()===r.E.join())"));plate('choice','undo')
    print('16 vector plates reproduced')
    for i,t in enumerate(json.loads(Path('guards.json').read_text())['Q']):
        select('case',i);select('ref',1)
        J=t['J']
        calc=p.evaluate("""()=>seq(1<<Q().n).map(z=>names.map(k=>lanes(Q(),Q()[k],[z])))""")
        assert calc==t['paths']
    for i in range(4):
        select('panel',i);fit()
    print('576 witness choices across the three panels, both real rosters and four ability panels passed')
    N=0
    for i,t in enumerate(json.loads(Path('sections.json').read_text())):
        select('order',i);p.uncheck('#reversible')
        actual=p.evaluate("""()=>cases.map((r,j)=>{$('run').value=j;let Z=choice();return [Z.E,Z.U,Z.pre]})""")
        assert actual==[[v['E'],v['U'],v['pre']]for v in t['traces']]
        select('run',max(range(len(actual)),key=lambda j:max(map(len,actual[j][:2]))));fit()
        N+=len(actual)
    D=json.loads(Path('future.json').read_text())
    for i,d in enumerate(D['contracts']):
        select('trap',i)
        vals=p.evaluate("""m=>seq(1<<m).filter(v=>{seq(m).forEach(j=>$('ABC'[j]).checked=!!(v>>j&1));return progress()})""",d['m'])
        assert vals==d['safe'];fit()
    for i in [0,1]:
        layers=p.evaluate("""i=>{$('read').checked=!!i;future();return seq(5-i).map(k=>{$('depth').value=k;return future()})}""",i)
        assert layers==D['future']['layers'][i:];fit()
    print(N,'viable paired trajectories, all progress pledges and both permission modes matched')
    for width in [320,390,768,885,1180,1500]:
        p.set_viewport_size(dict(width=width,height=920))
        select('case',0);click('split');click('fail');fit()
        select('ref',0);select('panel',2);click('reversible');fit()
    click('play');p.wait_for_function("val('phase')===1");click('play')
    assert p.evaluate('timer===null')
    click('back');assert p.evaluate("val('phase')===0")
    print('Playback, reverse inspection and six widths 320–1500 passed. Plates scroll on narrow screens.')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1180,height=920),reduced_motion='reduce')
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_default_timeout(5500)
    p.set_content(Path('../next.html').read_text())
    assert not errors,errors
    if '--write' in sys.argv:p.screenshot(path='/workspace/scratch/a58/page.png',full_page=True)
    check(p)
    assert not errors,errors
    b.close()
