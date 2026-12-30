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
        def slide(id,k):p.locator('#'+id).fill(str(k))
        assert not errs,errs
        for id in ('turn','meet','run','pivot','limits','frame','dec'):photo(id)
        p.click("#rim")
        assert "√61/8" in txt("geo")
        p.click("#counted")
        assert "4/√21" in txt("geo")
        for v in range(5):
            slide("degree",v)
            assert txt("closure").startswith("Rank "+str([1,6,11,12,12][v])+" of")
        for h in (1,9,64):
            slide('horizon',h)
            assert str(3840*h) in txt('receipt')
        for t in range(16):
            sel("address",t%8)
            sel("sgn",t//8)
            for h in (0,4,5):
                slide("stage",h)
                assert str(4096 if h==0 else 256)+" remain" in txt("act")
        for i,r in enumerate(('0','4084/204085','4084/204085','48/2401')):
            sel('obs',i)
            for j in range(17):
                slide('j',j)
                assert 'W = '+r in txt('total')
                assert str(min(j+1,(4,6,6,4)[i])) in txt('mass')
            fits()
        p.click('#four')
        p.click('#pulse')
        assert 'flips' in txt('joint')
        sel('wire',1)
        assert 'unchanged' in txt('joint')
        for i in range(4):
            sel('program',i)
            for a in range(8):
                sel('adr',a)
                slide('seed',511-a)
                p.click('#next')
            slide('width',9)
            if i==3: assert 'Period 512' in txt('frequency') and '256/512' in txt('frequency')
            slide('width',10)
            assert 'fails' in txt('frequency')
        for i,expect in enumerate(([542]*5,[789,729,692,435,403],[24576]*5)):
            sel('bin',i)
            for j,v in enumerate(expect):
                sel('access',j)
                assert 'K = '+str(v)+' against' in txt('error')
            for k in range(2,11):
                slide('k',k)
                fits()
        for k in (0,1,120,239,240):slide('a',k)
        sign=txt('det')
        sel('side',1)
        assert sign!=txt('det') and '16' in txt('det')
        p.click('#clear')
        for k in (4,5,0,2,1):p.click('[data-pos="'+str(k)+'"]')
        assert '16' in txt('det')
        for k in range(1,24):
            slide('draws',k)
            if k==5: assert '5/54' in txt('chance')
        for j in range(12):
            sel('design',j)
            for k in (0,1,2,3,21):
                slide('count',k)
                if k==3: assert '142/10' in txt('unresolved')
        for j in range(6):sel('steps',j)
        assert '521' in txt('rate')
        for el in p.locator('section details').all():
            el.locator('summary').click()
            fits()
        assert p.evaluate("document.images.length===8&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        p.locator('#history summary').click()
        old=p.frame_locator('#mount')
        old.locator('#pole').click()
        assert old.locator('#latitude').input_value()=='0'
        fits()
        assert not errs,errs
        print(width,'offline | seven experiments, ranks, access, traces, controls, eight plates and Report 21 passed')
        p.close()
    b.close()
