from pathlib import Path
from playwright.sync_api import sync_playwright
import json
import os
with sync_playwright() as browser_api:
    br=browser_api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'))
    print('Headless Chromium',br.version)
    page=br.new_page(viewport={'width':1440,'height':1010})
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.route('**/*', lambda req:req.abort())
    page.set_content(Path('index.html').read_text())
    assert not errors,errors
    for width in [1440,1024,920,768,430,375,320]:
        page.set_viewport_size({'width':width,'height':1000})
        assert page.evaluate('document.body.scrollWidth<=innerWidth'),width
        if width in [1440,375]:page.screenshot(path=f'evidence/view-{width}.png',full_page=True)
        print(width,'no page overflow')
    page.set_viewport_size({'width':1350,'height':960})
    assert page.locator('#defect').inner_text()=='15/16'
    assert page.locator('#total').inner_text()=='−2'
    page.locator('#options button').nth(1).click()
    assert page.locator('#defect').inner_text()=='15/16'
    assert page.locator('#memory').inner_text()=='11'
    page.locator('#flips button').nth(1).click()
    page.locator('#flips button').nth(3).click()
    assert page.locator('#total').inner_text()=='10'
    page.locator('#reset').click()
    costs=page.evaluate('''()=>Array.from({length:126},(_,i)=>{change(i-25);return [$('memory').textContent,$('quantum').textContent]})''')
    at={-20:20,-10:15,0:11,20:10,50:6,100:2}
    for p,(states,dimension) in enumerate(costs,-25):
        price=at.get(p,'No fit' if p< -20 else 21 if p< -10 else 16 if p<0 else 12 if p<20 else 11 if p<50 else 7)
        assert [states,dimension]==[str(price),'2' if p==100 else '4'],(p,states,dimension)
    print('126 costs and dimensions, sign reversal and flips OK')
    from math import comb
    for n in range(5,52,2):
        got=page.evaluate("n=>{$('size').value=n;scale();return $('sizes').rows[0].cells[1].textContent}",n)
        assert int(got.replace(',',''))==2*comb(n,n//2)
    for m in range(2,13):
        actual=page.evaluate("m=>{$('period').value=m;phase=0;clock();for(let i=0;i<m;i++)$('tick').click();return [phase,$('clock').children.length,$('law').rows[0].cells[1].textContent]}",m)
        assert actual==[0,m,str(m-2)]
    for j in range(12):
        page.locator('#clearD').click()
        for _ in range(4):
            if page.locator('#probe').is_disabled():break
            page.locator('#probe').click()
        assert page.locator('#answer').inner_text().startswith(f'Identified design {j+1} in ')
        assert page.evaluate('remaining.length')==1
        page.locator('#nextD').click()
    print('12 designs decoded correctly')
    with page.expect_download() as pending:
        page.locator('#save').click()
    assert json.loads(pending.value.path().read_bytes())==dict(shared=json.loads(Path("evidence/shared.json").read_bytes()),tri=json.loads(Path("evidence/triangles.json").read_bytes()),data=json.loads(Path('evidence/data.json').read_bytes()),clocks=json.loads(Path('evidence/delays.json').read_bytes()))
    assert not errors,errors
    print('24 scales, 11 clock cycles and download bytes parsed OK')
    page.locator('#options button').nth(2).click()
    for _ in range(4):
        if page.locator('#probe').is_enabled():page.locator('#probe').click()
    for mode in [1,2,0]:
        page.locator('#prefixes button').nth(mode).click()
        for n in range(1,10):
            page.evaluate("n=>{$('budget').value=n;reuse()}",n)
            assert page.locator('#triples .used').count()==n
            assert page.locator('#dist').inner_text()==('16/375' if mode==0 and n==9 else '0')
    assert page.locator('#families line').count()==60
    print("Three reuse rules x nine budgets and twelve cycles OK")
    for w in [1360,375]:
        page.set_viewport_size({'width':w,'height':975})
        for key,selector in [('triangles','#surface'),('shared','#shared')]:
            page.locator(selector).screenshot(path=f'evidence/{key}-{w}.png')
    assert not errors,errors
    br.close()
