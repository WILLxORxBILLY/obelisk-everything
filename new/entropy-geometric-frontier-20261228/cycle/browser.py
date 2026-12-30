from pathlib import Path
import os
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True)
        p.set_default_timeout(4500)
        errs=[]
        p.on("pageerror",lambda err:errs.append(str(err)))
        p.on('request',lambda r:errs.append(r.url[:40]))
        p.set_content((root/"Atlas.html").read_text())
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def photo(id):
            if 'PROOFS' in os.environ:
                p.locator('#'+id).screenshot(path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        def fits():
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert not errs,errs
        def slide(id,n):
            p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        assert '512 distinct' in txt('check')
        fits()
        for id in ('address','rank','tree','live','cost'):photo(id)
        click('anti')
        assert txt('phase')=='264'
        sel('a',7);assert 'Address 111' in txt('raw')
        sel('which',1);assert '507' in txt('check')
        sel('which',2);assert '495 distinct' in txt('check') and '265' in txt('check')
        click('half');assert '256 and' in txt('diff')
        click('zero');assert 'weights 0' in txt('diff')
        slide('lag',1);assert txt('joint').count('128')==2
        click('nine');assert all(s in txt('joint') for s in ['129','197','odd'])
        assert 'matches 512' in txt('score')
        for n in range(257,266):
            slide('dim',n);assert ('128 / 128' in txt('terminal'))==(n==265)
        for i in range(10):
            sel('order',i)
            assert str(2**(2+i)+3+i) in txt('general')
            if i>1:click('more')
            slide('edge',999)
            fits()
        assert p.evaluate("""D.c.slice(2,12).every(d=>d.tree.every(([x,y,j])=>[0,1].every(a=>{
          function roll(z){for(let i=0;i<j;i++)z=((z*2)&(d.phases-1))|(1^bit(z&d.mask));return z}
          return (roll(x^a)^roll(y^a))===1})))""")
        assert '382' in txt('fibre')
        click('plus');click('less')
        for i in range(6):
            sel('lift',i);sel('ra',i+1);slide('rt',511);click('back')
            assert 'Prepared boundary' in txt('boundary')
            click('end');assert 'verified at phase 0' in txt('boundary')
            click('again');assert txt('start')=='0'
        if width==1260:
            assert p.evaluate("""D.l.every((r,l)=>range(512).every(i=>{
                let a=i%8,b=runBlock(l,i,a),x=Number(b.states[0]&4095n)
                return x===raw(a,traces[0].slice(i,i+9)) && b.hits.length===r.actors.length
            }))""")
        for q,v in [(0,'528'),(2,'382'),(256,'273'),(264,'265')]:
            slide('q',q);assert v in txt('prices')
        for el in p.locator('section details').all():
            el.locator('summary').click()
            fits()
        assert p.evaluate("document.images.length===8&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        p.locator('#history summary').click()
        old=p.frame_locator('#mount')
        old.locator('#four').click()
        assert old.locator('#j').input_value()=='4'
        fits()
        assert not errs,errs
        print(width,'offline | packet, opposite phases, rank, lag, joins, six actuators, costs, eight plates, Report 22 passed')
        p.close()
    b.close()
