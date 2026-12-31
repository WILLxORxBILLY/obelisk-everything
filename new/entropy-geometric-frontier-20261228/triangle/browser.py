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
                p.locator('#'+id).screenshot(style="nav{visibility:hidden}",path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        def fits():
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert not errs,errs
        def slide(id,n):
            p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        for id in ('root','move','names','pulse','fibre','inverse'):photo(id)
        fits()
        assert '4/147' in txt('coords')
        last=p.locator('#space1').inner_html()
        el=p.locator('#space2');el.scroll_into_view_if_needed();r=el.bounding_box()
        x,y=r['x']+90,r['y']+110
        p.mouse.move(x,y);p.mouse.down();p.mouse.move(x+73,y-17,steps=3);p.mouse.up()
        assert last!=p.locator('#space1').inner_html()
        click('reset');click('eq');assert '0.600876' in txt('entropyNote')
        click('rim');click('cone');click('apex');slide('depth',110);slide('share',250);slide('az',184)
        click('puncture');assert '3/4' in txt('spectrum') and '1/3' in txt('energy')
        click('fair');assert 'agree' in txt('energy')
        click('full');click('asym');slide('wm',0);slide('wm',1000);fits()
        click('msb');assert 'preserved' in txt('period')
        sel('chart',0);assert 'lost' in txt('period')
        click('sign');click('slide');assert txt('an')=='1'
        click('slide');assert txt('an')=='0'
        for i in range(6):
            sel('chart',i);slide('addr',7);slide('code',511);click('advance')
            assert txt('qn')!='511'
            click('four');fits()
        click('tripleB');assert 'lost' in txt('trip')
        click('tripleA');assert 'preserved' in txt('trip')
        assert '222' in txt('step')
        click('mate');assert txt('pn')=='263'
        sel('duo',1);assert 'displacement 5' in txt('symmetry')
        p.locator('#grid button').nth(511).click()
        assert txt('pn')=='511'
        click('diff');assert txt('pn')=='0'
        assert '21/512' in txt('dots') and '256 bits' in txt('budget')
        for j in range(2):
            sel('mode',j)
            for i in range(10):
                slide('nb',i);slide('label',2**i-1)
                slide('product',1+i*56)
                assert str(286+8*2**i) in txt('bill')
                assert ('NaN' not in txt('fibre'))
                fits()
        assert p.evaluate("""Object.values(charts).every(c=>c.period.slice(1).every((k,t)=>{
          const S=c.phase.map(q=>par(q&(t+1)));
          return S.every((x,i)=>x==S[i%k])&&S.some((x,i)=>x!=S[i%(k/2)])}))""")
        assert '512 phase weights recovered' in txt('inverseInfo')
        for j in range(4):
            sel('prior',j);click('gap8');assert '255' in txt('recovery')
            click('gap9');assert 'recovered exactly' in txt('inverseInfo'),(j,errs,txt('inverseInfo'),txt('spacing'))
            fits()
        for k in range(3):
            sel('cw',k)
            for n in range(4):
                sel('law',n)
                assert ('Yes' in txt('eqcost'))==(n==0 or (k==2 and n!=3))
                fits()
        slide('lag',256);click('gap1');click('gap4')
        for el in p.locator('#plates details:not(#prev)').all():
            el.locator('summary').click();fits()
        assert p.evaluate("document.images.length===10&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        p.locator('#prev summary').click()
        prior=p.frame_locator('#old')
        prior.locator('#eq').click()
        assert '0.600876' in prior.locator('#ent').inner_text()
        fits();assert not errs,errs
        print(width,'offline | 3D fold, paired spectra, 3066 periods, two advance pairs, twenty cuts, 4 integer inversions, 12 crossing laws, 10 plates and previous atlas passed')
        p.close()
    b.close()
