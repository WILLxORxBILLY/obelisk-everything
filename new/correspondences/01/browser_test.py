"""Optional Playwright regression. Run with --write to export the default plates."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1060,'height':1100})
    errors=[]
    page.on('pageerror',lambda err: errors.append(str(err)))
    page.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['surface','boundary','matching']):
        page.locator('nav button').nth(i).click()
        svg=page.locator('#'+name+' svg')
        assert svg.is_visible()
        data=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:
            Path(name+'.svg').write_text(data)
        else:
            assert data==Path(name+'.svg').read_text()
        for w in [375,1060]:
            page.set_viewport_size({'width':w,'height':1024})
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    for n in range(4,9):
        page.select_option('#order',str(n))
        for k in [0,2]:
            page.select_option('#family',index=k)
            b=(n-2)*(n-3)//2 if k==0 else 0
            assert '≥ '+str(n+b) in page.locator('#matching svg').text_content()
    page.select_option('#order','5')
    page.select_option('#family',index=1)
    assert '≥ 7' in page.locator('#matching svg').text_content()
    page.click('#swaps button')
    assert '≥ 5' in page.locator('#matching svg').text_content()
    page.locator('nav button').nth(1).click()
    for label,bits in [('Zero',0),('Triple only',3),('Two planes',4)]:
        page.get_by_text(label,exact=True).click()
        assert str(bits)+' bits' in page.locator('#boundary output').inner_text()
    page.locator('nav button').first.click()
    page.select_option('#blocks',index=1)
    for k in range(7):
        page.locator('#genus').fill(str(k))
        assert str(max(2-k,0))+' unresolved' in page.locator('#surface output').inner_text()
        assert '8replicas' in page.locator('#surface svg').text_content()
    assert not errors,errors
    browser.close()
print('PASS three SVG plates, costs, states, swap controls, orders 4 to 8 and widths 375 / 1060')
