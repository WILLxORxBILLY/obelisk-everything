"""Offline interaction checks and static plates, run from report-03."""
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
        page.wait_for_function("document.querySelectorAll('svg').length==31",timeout=3000)
        for k,name in enumerate(['split','each','partial','lift','clocks','experiment','proof','parallel']):
            page.locator('#'+name).screenshot(path=f'figures/0{k+1}-{name}.png')
        for n in [0,3500,7789,7790,12000]:
            page.fill('#least',str(n))
            assert ('excludes' in page.inner_text('#eachText'))==(n<=7789)
        print("5 row thresholds checked")
        for key,plan in json.loads(Path('data/growth.json').read_text())['plans'].items():
            page.select_option('#planG',key)
            for t in [0,6,32]:
                page.fill('#depthG',str(t))
                assert str(plan['values'][t])+' states' in page.inner_text('#countG')
        print('21 sharp dimension checks')
        controls=json.loads(Path("data/controls.json").read_text())
        cases=json.loads(Path("certificates/profiles.json").read_text())
        for label,d in cases['cases'].items():
            page.select_option('#scenario',label)
            expect='Minimum size / '+str(d['minimum']) if d['minimum'] else 'No bounded lift'
            assert expect in ' '.join(page.inner_text('#minimum').split())
        for item in cases['filter']:
            page.fill('#filterN',str(item['n']))
            assert item['posterior'] in page.inner_text('#posterior')
        for val in controls['masks']:
            page.evaluate("""v=>{for(let i=0;i<6;i++){let b=$('flip'+i);if((b.getAttribute('aria-pressed')==='true')!==!!(v&(32>>i))) b.click()}}""",val['mask'])
            assert ' '.join(page.inner_text('#maskText').split())==f"Rank {val['rank']} / Classical and quantum minimum {val['rows']}"
        for rule in range(16):
            page.select_option('#rule',format(rule,'04b'))
            assert 'Contrast' in page.inner_text('#ruleBox')
        for n in range(10):
            page.fill('#design',str(n))
            assert page.inner_text('#designNum')==str(n+1)+' / 10'
            assert 'NaN' not in page.inner_text('#costBox')
        for key in ['near','far']:page.click('#'+key)
        for policy in controls['telescope']:
            page.select_option('#tape',policy)
            assert f"{sum(map(int,policy[1:]))/4:.2f}" in page.inner_text('#tapeBox')
        print("7 graphs, 17 posteriors, 64 flip menus, 16 rules, 10 designs, both scales, 3 tapes")
        data=json.loads(Path('../report-02/certificates/exact.json').read_text())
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
            if w==390: page.screenshot(path='figures/09-mobile.png',full_page=True)
        assert not problems,problems
        print('16 transitions, 4 spectra, 6 error schedules, 4 widths, no external requests or page errors')
        browser.close()
if __name__=='__main__':run()
