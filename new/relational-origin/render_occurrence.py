"""Render the local occurrence explorer and check its graph against all deletions."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,json
from occurrence import B
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
    print('Chromium',browser.version)
    for width in (1220,390):
        p=browser.new_page(viewport={'width':width,'height':870},offline=True)
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('occurrence.html').read_text())
        def click(id):p.locator('#'+id).click()
        def val(id):return p.locator('#'+id).inner_text()
        def capture(id):
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth')==width
            p.mouse.move(2,2)
            p.screenshot(path=f'evidence/{id}-{width}.png',full_page=True)
        if width==1220:
            assert p.evaluate('all.map(x=>all.map(y=>B(x,y)))')==[[B(x,y) for y in range(16)] for x in range(16)]
            data=p.evaluate('''()=>{let best=16,sets=[]; for(let i=0;i<32768;i++){
                const d=P.filter(x=>i>>(x-1)&1);
                const {path}=walk(new Set(d));
                if(path.length)continue;
                if(d.length<best){best=d.length;sets=[]}
                if(d.length===best)sets.push(d);
                }return sets}''')
            expect=[D for D in json.loads(Path('evidence/minima.json').read_text()) if (1 in D)!=(2 in D)]
            assert sorted(data)==sorted(expect)
            print('browser matrix 256 entries, all 32768 deletions, minimum for endpoints 1 and 2',data)
        assert 'No route' in val('route')
        capture('actors')
        click('cutPad3')
        assert 'Actors in order' in val('route') and val('route').endswith('3')
        click('setB');assert 'No route' in val('route')
        click('union');assert val('count')=='9 / 15'
        click('none');assert val('edges')=='60 lines'
        click('first')
        assert val('remain')=='0 / 16'
        capture('return')
        click('good');assert val('remain')=='4 / 16'
        click('back');assert val('remain')=='4 / 16'
        click('clear');assert val('remain')=='16 / 16'
        click('callPad1');assert val('remain')=='8 / 16'
        assert p.locator('.allow').count()==1
        click('callPad1');assert val('remain')=='8 / 16'
        click('bad');assert val('remain')=='0 / 16'
        click('second');assert not errors
        print(width,'both tabs and reference changes pass')
        p.close()
    browser.close()
