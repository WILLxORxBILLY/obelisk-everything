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
            assert not errs,errs
            if os.getenv('PROOFS'):p.locator('#'+id).screenshot(style="nav{visibility:hidden}",path=os.environ['PROOFS']+'/ui'+str(width)+id+'.png')
        photo('law')
        assert '0.027211' in txt('read') and '90°' in txt('quarter')
        click('project');assert '16/21' in txt('stats')
        click('eq');assert "0.600876" in txt("entropyNote")
        click('pole');photo('root')
        click('lost');assert '0.987741' in txt('read') and '5' in txt('cells') and '8' in txt('cells') and 'Off' in txt('context')
        click('back');assert '90°' in txt('quarter')
        click('clock');assert '118' in txt('cells') and '4071/4096' in txt('quarter')
        for j in range(8):
            sel('lawsel',j)
            for l in range(8):
                if l==5 and j>3:continue
                sel('lab',l);assert 'NaN' not in txt('read')
        sel('sign',1);slide('seed',0);click('project')
        slide('level',10);assert '7155' in txt('total');sel('rule',1);slide('batch',8);photo('time')
        click("grow");p.wait_for_timeout(830);click("grow")
        assert p.locator('#level').input_value()!='0'
        assert '746,528' in txt('biasN') and '299824' in txt('neighbours')
        assert p.locator("#grid svg").bounding_box()["width"]>270 and p.locator("#grid circle").count()==516
        photo('walk');click('opp');slide('edge',511);slide('blocks',1);assert '1,538' in txt('biasN')
        for j in range(18):sel('rec',j)
        assert '· 51.' in txt('leak')
        slide('diff',4);assert '3 nonzero' in txt('leak')
        slide('diff',5);sel('rec',9);slide('rank',4);slide('seed',36);photo('records');assert '192' in txt('tour') and '330' in txt('tour')
        click('readrec');assert '97' in txt('cells')
        click('flat');assert '512' in txt('explain')
        click('refusal');assert 'refused' in txt('explain')
        click('active');assert 'phase 0 ' in txt('explain');photo('chart')
        p.locator("details").evaluate_all("els=>els.forEach(el=>el.open=true)")
        p.wait_for_function("Array.from(document.images).filter(x=>x.naturalWidth>100).length==11")
        assert not errs,errs
        assert p.evaluate("document.documentElement.scrollWidth <= innerWidth")
        print(width,'all laws, folded geometry, dynamics, signed visits, 18 records, 18-bit installation, 11 plates')
    b.close()
