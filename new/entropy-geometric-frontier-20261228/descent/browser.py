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
        def slide(id,k):
            p.locator('#'+id).evaluate("(el,k)=>{el.value=k;el.dispatchEvent(new Event('input'))}",k)
        assert not errs,errs
        assert '4505909752790800397761' in txt('sharp')
        for id in ['geo','pulse','design','gate','time','cost','fourth']:photo(id)
        p.click('#pole')
        assert 'TV = 0' in txt('sharp') and '0.857143' in txt('coords')
        slide('latitude',-130980);slide('signs',7)
        assert 'TV = 0' in txt('sharp')
        p.click('#rational');slide('signs',8)
        assert '3.757' in txt('sharp')
        assert 'rank 8 of 8' in txt('rank')
        p.click('#single');slide('budget',26)
        assert 'rank 7 of 8' in txt('rank')
        slide('budget',27);assert 'rank 8 of 8' in txt('rank')
        for n,want in [(1,9),(2,3)]:
            sel('interface',n);assert 'closure at '+str(want) in txt('rank')
        p.click('#quartet')
        assert '1,2,4,7' in txt('circuit')
        for i in range(8):sel('inspect',i)
        for i in range(12):sel('cycle',i)
        assert 'Packet 11' in txt('orbits') and 'Beal 12' in txt('orbits')
        for i,k in [(1,15),(2,9),(0,3)]:
            sel('scale',i);slide('degree',k-1)
            assert 'Packet 11' in txt('orbits')
            slide('degree',k);assert 'Packet 12' in txt('orbits')
        for i in range(6):sel('type',i)
        assert '531' in txt('likelihood') and '1/2832334848' in txt('adv')
        sel('reuse',1);assert 'TV = 0' in txt('adv')
        sel('reuse',0);slide('reads',9);assert 'TV = 0' in txt('adv')
        for k in range(3):
            sel('bin',k)
            for j in range(2):
                sel('restore',j)
                assert p.evaluate("""()=>{
                  for(let i=0;i<A.sign.length;i++){
                    $('seed').selectedIndex=i;reset();
                    for(const a of A[idx('restore')?'restored':'running'].sequence)step(a);
                    if(!alive.includes(privateRow))return false
                    if(idx("restore")?alive.some(s=>A.A.some(a=>A.sign[a[s]]!==A.sign[a[privateRow]])):alive.length!==1)return false
                  }
                  return true}""")
                p.click('#reset')
        fits()
        for i in range(4):
            sel('repair',i)
            if i>=2:sel('pell',6)
            slide('horizon',1000);sel('tol',5);fits()
            assert ('No return' if i<2 else 'H = ') in txt('decision')
        slide('bits',100);assert 'limited by precision' in txt('scales')
        p.click('#balance');assert 'equal scales' in txt('scales')
        p.click('#H1');assert 'tick 6' in txt('basis')
        p.click('#H13');assert 'tick 4' in txt('basis')
        p.click('#original');assert 'AD = 0' in txt('equality')
        p.click('#extreme');assert 'attainable' in txt('equality')
        for el in p.locator('section details').all():
            el.locator('summary').click()
            fits()
        assert p.evaluate("Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        p.locator('#history summary').click()
        old=p.frame_locator('#mount')
        old.locator('#obs').select_option(index=1)
        assert old.locator('#mode option').count()>0
        fits()
        assert not errs,errs
        print(width,'offline | all seven panels, actions, fixed schedules, plate loads and earlier carrier passed')
        p.close()
    b.close()
