from playwright.sync_api import sync_playwright
from pathlib import Path
import json
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('matching.html').read_text())
    assert page.evaluate('lines')==json.loads(Path('bridge.json').read_text())['lines']
    assert page.evaluate('checks.size')==1200
    for width in [1260,375]:
        page.set_viewport_size({'width':width,'height':960})
        for j in range(3):
            page.locator('nav button').nth(j).click()
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            if j==0:
                page.click('#next')
                page.locator('#left button').nth(2).click()
                assert page.locator('#cross .minus').count()==5
                assert page.locator('#hidden span').count()==100
                page.click('#reset')
            if j==1:
                for menu in ['hidden','cross']:
                    page.select_option('#menu',menu)
                    while page.is_enabled('#take'):page.click('#take')
                    assert page.evaluate('alive.join()==String(index)')
            if j==2:
                for d,n in [(17,0),(18,18),(33,0),(34,34),(54,0)]:
                    page.select_option('#damage',str(d))
                    assert page.locator('#lost .gone').count()==n
    # All four local chirality options and both trees, all leaves.
    page.locator("nav button").nth(1).click()
    for m in (0,1,32,33):
        for k,(menu,worst,total) in enumerate([('hidden',7,358),('cross',9,403)]):
            page.select_option('#menu',menu)
            lengths=page.evaluate('''m=>{mask=m;index=0;draw();return range(60).map(i=>{
                alive=range(60);historyLog=[];refresh();
                while(query!==null)answer(test(states[i],query));
                if(alive.length!==1||alive[0]!==i)throw Error("wrong leaf");
                return historyLog.length
            })}''',m)
            assert max(lengths)==worst and sum(lengths)==total,(m,menu,lengths)
    assert not errors,errors
    print('Two viewport widths, 1200 Pasch checks, five erasures, 480 exact acquisition paths passed.')
    browser.close()
