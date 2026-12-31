from pathlib import Path
import os
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':905},offline=True)
        p.set_default_timeout(4500)
        errs=[]
        p.on("pageerror",lambda err:errs.append(str(err)))
        p.on('request',lambda r:errs.append(r.url[:50]))
        p.set_content((root/"Atlas.html").read_text())
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def slide(id,n):p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        def photo(id):
            if 'PROOFS' in os.environ:
                p.locator('#'+id).screenshot(style="nav{visibility:hidden}",path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        def fits():
            assert not errs,errs
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
            assert 'NaN' not in txt('law')+txt('calls')+txt('flags')+txt('address')
        fits()
        for id in ('law','root','calls','scale','flags','address','ternary'):photo(id)
        assert '4/147' in txt('stats')
        p.locator('#law summary').click()
        assert '1048576/38535021' in txt('exact')
        for k in range(9):
            sel('models',k);fits()
            assert '512 / 512' in txt('extra')
            assert ('Pass' in txt('extra').split('All together')[-1])==(k==0)
        click('count');assert '1/150528' in txt('prob')
        click('exception');click('same')
        click('eq');assert '0.600876' in txt('entropyNote')
        click('rim');click('cone');click('apex');slide('depth',195);slide('share',225);slide('az',209)
        last=p.locator('#space1').inner_html()
        el=p.locator('#space2');el.scroll_into_view_if_needed();r=el.bounding_box()
        x,y=r['x']+90,r['y']+95
        p.mouse.move(x,y);p.mouse.down();p.mouse.move(x+76,y-11,steps=3);p.mouse.up()
        assert last!=p.locator('#space1').inner_html()
        click('reset');click('pole')
        slide('addr',7);slide('phase',511);slide('delay',511);click('step')
        assert txt('jt')=='0'
        click('setbase');assert 'uniformity' in txt('sol')
        click('outside');assert 'No positive' in txt('sol')
        click('interior');assert 'Individual' in txt('sol')
        slide('ratio',0);assert 'every delay' in txt('sol')
        click('two');assert 'Fail' in txt('flagTest')
        slide('flag',270);assert 'Fail' in txt('flagTest')
        click('orig');assert 'Pass' in txt('flagTest')
        click('other');fits()
        assert p.evaluate("""M.every((m,k)=>{
          const w=m.flats.flatMap(([x,n])=>range(n).map(()=>Q(x))),a=Q(m.a);
          return C.flags.filter(row=>err(a,Q(1).sub(a).sub(Q(2).times(sum(row.map(i=>w[i]))))).n===0n).length===C.tests[k].count
        })""")
        for k in range(4):
            sel('route',k)
            for j in range(1,8):
                slide('contrast',j)
                assert ('loses' in txt('answer'))==(k<2 or (k==2 and j!=4)),(k,j,txt('answer'))
            fits()
        click('showgoal');click('link01');p.locator('#ternary summary').click();assert '4/147' in txt('exread'),(txt('exread'),txt('rv'),errs)
        click('six');assert 'Pass' in txt('rv')
        click('late');assert 'delay 511' in txt('rv')
        click('showalt');click('nextedge');assert '2,846 of 4,381' in txt('rv')
        fits()
        sel('copylaw',7);slide('record',289);fits();photo('ternary')
        assert p.evaluate("""M.every((_,k)=>{
          let counts=[0,0,0];
          TR.questions.forEach((row,i)=>{let d=reading(k,i);if(!d.gap.n)counts[i<285?0:i===285?1:2]++;if(!Number.isFinite(+d.gap))throw Error('fraction display')});
          return counts.join(',')===TR.passCounts[k].join(',')
        })""")
        for el in p.locator('#plates details').all():
            el.locator('summary').click();fits()
        assert p.evaluate("document.images.length===10&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        fits();print(width,'offline | 9 laws, 2574 exact flag verdicts, four slides, 3D camera, 28 modes, 39429 ternary residuals, 10 plates passed')
        p.close()
    b.close()
