"""Offline interaction checks and static plates, run from report-02."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import json,shutil
from fractions import Fraction
def run():
    with sync_playwright() as p:
        browser=p.chromium.launch(executable_path=shutil.which("chromium"),headless=True,args=['--no-sandbox'])
        page=browser.new_page(viewport={'width':1280,'height':1024},device_scale_factor=1.5)
        problems=[]
        page.on('pageerror',lambda err:problems.append(str(err)))
        page.on('request',lambda request:problems.append(request.url) if not request.url.startswith(('file:','blob:')) else None)
        page.set_content(Path("index.html").read_text())
        page.wait_for_function("document.querySelectorAll('svg').length==20",timeout=3000)
        for k,name in enumerate(['lift','clocks','experiment','proof','parallel']):
            page.locator('#'+name).screenshot(path=f'figures/0{k+1}-{name}.png')
        data=json.loads(Path('certificates/exact.json').read_text())
        for x,ans in [('-1','6.00'),('0','4.00'),('1','2.00')]:
            page.fill('#table',x)
            assert 'K = '+ans in page.inner_text('#readings')
        for x in (0,74,75,100):
            page.fill('#tolerance',str(x))
            assert ('forced' in page.inner_text('#traces'))==(x<75)
        for n in [1,13,512]:
            page.fill('#timeT',str(n))
            _,l,u,q,w=data['growth'][n-1]
            assert f'{l} … {u} states' in page.inner_text('#sizes')
            assert f'{q} … {w} dimensions' in page.inner_text('#sizes')
        for cell in range(8):
            page.select_option('#cell',format(cell,'03b'))
            for word,vals in data['wordSignals'].items():
                page.evaluate("""word=>{ $('clear').click(); for(let x of word) $(x==='0'?'hold':'pulse').click() }""",word)
                val=float(page.inner_text('#signal').split('=')[-1])
                assert abs(val-float((1-Fraction(vals[cell]))/2))<1e-7
        print("120 terminal pulse tests, 3 tables, 4 trace budgets, 3 horizons")
        for i in (0,1):
            for j in (0,1):
                for a in (0,1):
                    for c in (0,1):
                        for pos,v in enumerate([i,j,a,c]):
                            page.locator('#controls div').nth(pos).locator('button').nth(v).click()
                        assert page.evaluate('[current.origin,j,current.a,current.c]')==[i,j,1-2*a,1-2*c]
                        assert page.evaluate('document.getElementById("dest").textContent')=='J = '+str(j)
                        assert page.evaluate('current.code.length')==48
        page.locator('#wide').click()
        page.locator('#theta').fill('90')
        assert '0.6000' in page.locator('#prob').inner_text()
        for k in range(4):
            page.select_option('#spectrum',str(k))
            assert int(page.locator('#idx').get_attribute('max'))==[32,16,32,48][k]
        for k in range(2,10):
            page.locator("#deg").fill(str(k))
            assert page.locator("#degOut").inner_text()==f"{k} / 9"
        for key in ['6','12','24','36','exp','0']:
            page.select_option('#delta',key)
            assert page.locator('#limit svg').is_visible()
        page=browser.new_page(viewport={"width":1280,"height":1000})
        page.set_content(Path("index.html").read_text())
        for w in [390,768,1024,1280]:
            page.set_viewport_size({'width':w,'height':1000})
            page.wait_for_timeout(130)
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
            if w==390: page.screenshot(path='figures/06-mobile.png',full_page=True)
        assert not problems,problems
        print('16 transitions, 4 spectra, 6 error schedules, 4 widths, no external requests or page errors')
        browser.close()
if __name__=='__main__':run()
